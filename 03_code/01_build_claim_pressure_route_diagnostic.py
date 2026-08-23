#!/usr/bin/env python3
"""Audit, but do not estimate, the province-year insurance claim-pressure panel.

Raw inputs remain immutable in the parent project's raw/ and processed/ stores.
This script only creates a route-diagnostic panel under the dedicated candidate
project. It deliberately labels the output non-estimable until official source
tables and the ERA5-Land spatial aggregation have been verified.
"""
from __future__ import annotations

import hashlib
import json
from pathlib import Path

import pandas as pd


PROJECT = Path('/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配')
PARENT = PROJECT.parent
INSURANCE = PARENT / '02_data/raw/f25.省级保险收入和支出/省级保险收入和支出.dta'
RAIN = PARENT / '02_data/processed/NASA_POWER_省级极端降雨暴露_1981_2025_v1/province_year_extreme_rain_exposure.csv.gz'
OUT = PROJECT / '02_data/processed/省级财险赔付压力面板_route_diagnostic_v1'


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open('rb') as handle:
        for chunk in iter(lambda: handle.read(1024 * 1024), b''):
            digest.update(chunk)
    return digest.hexdigest()


def assert_unique(frame: pd.DataFrame, columns: list[str], name: str) -> None:
    duplicated = int(frame.duplicated(columns).sum())
    if duplicated:
        raise ValueError(f'{name} contains {duplicated} duplicate keys: {columns}')


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    insurance = pd.read_stata(INSURANCE).rename(columns={'省份': 'province_name', '年份': 'year'})
    insurance['year'] = insurance['year'].astype(int)
    insurance = insurance.rename(columns={
        '财产险保费收入亿元': 'property_premium_100m_rmb',
        '财产险支出亿元': 'property_claim_paid_100m_rmb',
    })[['province_name', 'year', 'property_premium_100m_rmb', 'property_claim_paid_100m_rmb']]
    assert_unique(insurance, ['province_name', 'year'], 'insurance')

    rain = pd.read_csv(RAIN)
    rain['year'] = rain['year'].astype(int)
    assert_unique(rain, ['province_name', 'year'], 'rain')
    rain = rain[['province_name', 'year', 'Rain_p99_365d', 'Rain_p95_365d', 'rain_total_mm_citypoint_mean',
                 'p99_mm_day_province_citypoint_mean', 'source', 'spatial_rule', 'not_area_weighted_era5_land']]

    panel = insurance.merge(rain, on=['province_name', 'year'], how='left', validate='one_to_one', indicator=True)
    if (panel['_merge'] != 'both').any():
        raise ValueError('Unmatched province-year keys in the contracted insurance-weather merge')
    panel = panel.drop(columns='_merge').sort_values(['province_name', 'year']).reset_index(drop=True)
    panel['lag_property_premium_100m_rmb'] = panel.groupby('province_name')['property_premium_100m_rmb'].shift(1)
    panel['claim_pressure_lag_premium'] = panel['property_claim_paid_100m_rmb'] / panel['lag_property_premium_100m_rmb']
    panel['current_paid_premium_ratio'] = panel['property_claim_paid_100m_rmb'] / panel['property_premium_100m_rmb']
    panel['lag_rain_p99_365d'] = panel.groupby('province_name')['Rain_p99_365d'].shift(1)
    analysis = panel.loc[panel['year'].between(2008, 2024)].copy()
    if len(analysis) != 31 * 17:
        raise ValueError(f'Expected a balanced 31 x 17 analytic panel, got {len(analysis)} rows')
    if analysis[['lag_property_premium_100m_rmb', 'claim_pressure_lag_premium', 'Rain_p99_365d', 'lag_rain_p99_365d']].isna().any().any():
        raise ValueError('Required analytical variables contain missing values')

    within = analysis.groupby('province_name').agg(
        years=('year', 'nunique'),
        outcome_unique=('claim_pressure_lag_premium', 'nunique'),
        rain_unique=('Rain_p99_365d', 'nunique'),
        lag_rain_unique=('lag_rain_p99_365d', 'nunique'),
    ).reset_index()
    if (within[['outcome_unique', 'rain_unique', 'lag_rain_unique']] < 2).any().any():
        raise ValueError('At least one province has no within-province identifying variation')

    panel.to_csv(OUT / 'province_year_claim_pressure_panel_2007_2024.csv.gz', index=False, compression='gzip')
    analysis.to_csv(OUT / 'province_year_claim_pressure_analysis_sample_2008_2024.csv.gz', index=False, compression='gzip')
    within.to_csv(OUT / 'within_province_variation_audit.csv', index=False)
    metrics = {
        'status': 'route_diagnostic_only_not_admissible_for_estimation',
        'observation_unit': 'province x year',
        'insurance_source_current_status': 'local_cached_extract_pending_official_yearbook_or_nbs_table_crosscheck',
        'weather_source_current_status': 'NASA_POWER_city_point_aggregation_pending_ERA5_Land_area_weighted_upgrade',
        'full_panel_years': [2007, 2024],
        'analysis_years': [2008, 2024],
        'full_rows': int(len(panel)),
        'analysis_rows': int(len(analysis)),
        'provinces': int(analysis['province_name'].nunique()),
        'merge_cardinality': 'one_to_one',
        'insurance_unmatched_rows': 0,
        'required_variable_missing_rows': int(analysis[['lag_property_premium_100m_rmb', 'claim_pressure_lag_premium', 'Rain_p99_365d', 'lag_rain_p99_365d']].isna().any(axis=1).sum()),
        'outcome_definition': 'property claim paid in year t divided by property premium in year t-1',
        'terminology_warning': 'claim paid is a payment-flow measure and is not an actuarial incurred-loss ratio',
        'weather_definition': 'annual count of days above province-specific 1981-2010 wet-day p99 threshold',
        'input_sha256': {'insurance_dta': sha256(INSURANCE), 'rain_panel': sha256(RAIN)},
        'blocking_gaps': [
            'Cross-check at least three years against traceable official China Insurance Yearbook or NBS source tables.',
            'Rebuild the precipitation measure with ERA5-Land province-area weighting and independently check it with CMA stations.',
            'Do not run or interpret a regression until both source gaps are closed.'
        ],
    }
    (OUT / 'panel_audit.json').write_text(json.dumps(metrics, ensure_ascii=False, indent=2) + '\n')


if __name__ == '__main__':
    main()
