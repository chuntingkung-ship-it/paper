#!/usr/bin/env python3
"""Build the 31-province insurer allocation panel and pre-shock controls.

The insurer market-share table reports five plan-listed cities separately from
their parent provinces.  A cross-check against the city business table shows
that parent-province premium plus the plan-listed city premium reconstructs
the province total.  This script therefore aggregates at insurer-province-year
before computing market shares.  Raw files are read only.
"""
from __future__ import annotations

import hashlib
import json
from datetime import datetime, timezone
from pathlib import Path

import numpy as np
import pandas as pd


PROJECT = Path(__file__).resolve().parents[1]
ROOT = PROJECT.parent
MARKET = PROJECT / "02_data/processed/INSD_财险Stata中间层_v1/insd_property_market_share_2005_2024_analysis_candidate_v1.dta"
ECONOMIC = ROOT / "02_data/raw/保险数据/各省、自治区、直辖市、计划单列市经济和社会发展情况/各省、自治区、直辖市、计划单列市经济和社会发展情况.xlsx"
CARS = ROOT / "02_data/raw/e45.省级私人汽车拥有量2000-2024/省级私人汽车拥有量.dta"
RAIN = PROJECT / "02_data/processed/ERA5_Land_省域极端降雨_1981_2024_v1/era5_land_province_year_extreme_rain_1981_2024.csv.gz"
OUT = PROJECT / "02_data/processed/财险公司省级业务配置面板_2005_2024_v3"


REGION_TO_PROVINCE = {
    "北京": "北京市", "天津": "天津市", "上海": "上海市", "重庆": "重庆市",
    "河北": "河北省", "山西": "山西省", "辽宁": "辽宁省", "吉林": "吉林省",
    "黑龙江": "黑龙江省", "江苏": "江苏省", "浙江": "浙江省", "安徽": "安徽省",
    "福建": "福建省", "江西": "江西省", "山东": "山东省", "河南": "河南省",
    "湖北": "湖北省", "湖南": "湖南省", "广东": "广东省", "海南": "海南省",
    "四川": "四川省", "贵州": "贵州省", "云南": "云南省", "陕西": "陕西省",
    "甘肃": "甘肃省", "青海": "青海省", "内蒙古": "内蒙古自治区",
    "广西": "广西壮族自治区", "西藏": "西藏自治区", "宁夏": "宁夏回族自治区",
    "新疆": "新疆维吾尔自治区", "深圳": "广东省", "厦门": "福建省",
    "宁波": "浙江省", "青岛": "山东省", "大连": "辽宁省",
}

ECONOMIC_TO_PROVINCE = {
    "北京": "北京市", "北京市": "北京市", "天津": "天津市", "天津市": "天津市",
    "上海": "上海市", "上海市": "上海市", "重庆": "重庆市", "重庆市": "重庆市",
    "河北": "河北省", "河北省": "河北省", "山西": "山西省", "山西省": "山西省",
    "辽宁": "辽宁省", "辽宁省": "辽宁省", "吉林": "吉林省", "吉林省": "吉林省",
    "黑龙江": "黑龙江省", "黑龙江省": "黑龙江省", "江苏": "江苏省", "江苏省": "江苏省",
    "浙江": "浙江省", "浙江省": "浙江省", "安徽": "安徽省", "安徽省": "安徽省",
    "福建": "福建省", "福建省": "福建省", "福建（含厦门）": "福建省",
    "江西": "江西省", "江西省": "江西省", "山东": "山东省", "山东省": "山东省",
    "河南": "河南省", "河南省": "河南省", "湖北": "湖北省", "湖北省": "湖北省",
    "湖南": "湖南省", "湖南省": "湖南省", "广东": "广东省", "广东省": "广东省",
    "海南": "海南省", "海南省": "海南省", "四川": "四川省", "四川省": "四川省",
    "贵州": "贵州省", "贵州省": "贵州省", "云南": "云南省", "云南省": "云南省",
    "陕西": "陕西省", "陕西省": "陕西省", "甘肃": "甘肃省", "甘肃省": "甘肃省",
    "青海": "青海省", "青海省": "青海省", "内蒙古": "内蒙古自治区",
    "广西": "广西壮族自治区", "新疆": "新疆维吾尔自治区", "西藏": "西藏自治区",
    "宁夏": "宁夏回族自治区",
}
PLAN_CITIES = {"深圳", "厦门", "宁波", "青岛", "大连"}


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for block in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def canonical_name(values: pd.Series) -> str:
    values = values.dropna().astype(str)
    if values.empty:
        return ""
    counts = values.value_counts()
    return str(counts.index[0])


def build_economic_controls() -> pd.DataFrame:
    raw = pd.read_excel(ECONOMIC)
    raw["province_name"] = raw["地区"].astype(str).map(ECONOMIC_TO_PROVINCE)
    # City rows are not province totals and are deliberately not assigned.
    raw = raw.loc[raw["province_name"].notna()].copy()
    if raw.duplicated(["province_name", "年份"]).any():
        examples = raw.loc[raw.duplicated(["province_name", "年份"], keep=False), ["年份", "地区", "province_name"]]
        raise AssertionError(f"economic source has ambiguous province-year rows: {examples.head().to_dict('records')}")
    out = raw.rename(columns={
        "年份": "year",
        "生产总值（亿元）": "gdp_100m",
        "第二产业增加值（亿元）": "second_industry_100m",
        "固定资产投资总额（亿元）": "fixed_asset_investment_100m",
        "常住人口（万人）": "population_10k",
        "城镇居民人均可支配收入（元）": "urban_disposable_income",
    })[["province_name", "year", "gdp_100m", "second_industry_100m", "fixed_asset_investment_100m", "population_10k", "urban_disposable_income"]]
    out["second_industry_share"] = out["second_industry_100m"] / out["gdp_100m"]
    out["fixed_asset_investment_gdp"] = out["fixed_asset_investment_100m"] / out["gdp_100m"]
    out["ln_gdp"] = np.log(out["gdp_100m"])
    out["ln_population"] = np.log(out["population_10k"])
    return out


def build_car_controls() -> pd.DataFrame:
    raw = pd.read_stata(CARS, convert_categoricals=False)
    out = raw.rename(columns={
        "省份": "province_name", "年份": "year", "省级代码": "province_code",
        "私人汽车拥有量万辆": "private_cars_10k", "年末常住人口万人": "car_source_population_10k",
        "每万人私人汽车拥有量": "private_cars_per_10k_people",
    })[["province_name", "province_code", "year", "private_cars_10k", "car_source_population_10k", "private_cars_per_10k_people"]]
    if out.duplicated(["province_name", "year"]).any() or out.private_cars_10k.isna().any():
        raise AssertionError("car source is not complete and unique at province-year")
    out["ln_private_cars"] = np.log(out["private_cars_10k"])
    return out


def build_market_panel() -> tuple[pd.DataFrame, pd.DataFrame]:
    raw = pd.read_stata(MARKET, convert_categoricals=False)
    required = {"year", "insurer_code", "insurer_name", "region", "premium_total_mn", "market_share_pct"}
    if missing := required.difference(raw.columns):
        raise AssertionError(f"market input schema missing {sorted(missing)}")
    observed = raw.loc[raw.premium_total_mn.notna() & raw.market_share_pct.notna()].copy()
    observed["province_name"] = observed.region.map(REGION_TO_PROVINCE)
    if observed.province_name.isna().any():
        raise AssertionError(f"unmapped market regions: {sorted(observed.loc[observed.province_name.isna(), 'region'].unique())}")
    aggregation = (observed.assign(is_plan_city=observed.region.isin(PLAN_CITIES))
                   .groupby(["year", "province_name", "is_plan_city"], as_index=False)
                   .agg(records=("premium_total_mn", "size"), premium_mn=("premium_total_mn", "sum")))
    panel = (observed.groupby(["year", "province_name", "insurer_code"], as_index=False)
             .agg(premium_total_mn=("premium_total_mn", "sum"), insurer_name=("insurer_name", canonical_name),
                  source_region_count=("region", "nunique"), has_plan_city_component=("region", lambda x: int(x.isin(PLAN_CITIES).any()))))
    if panel.duplicated(["year", "province_name", "insurer_code"]).any():
        raise AssertionError("province aggregation did not produce a unique insurer-province-year key")
    market = (panel.groupby(["year", "province_name"], as_index=False)
              .agg(province_market_premium_mn=("premium_total_mn", "sum"),
                   insurer_count_observed=("insurer_code", "nunique"),
                   insurer_count_positive=("premium_total_mn", lambda x: int((x > 0).sum()))))
    panel = panel.merge(market, on=["year", "province_name"], validate="many_to_one")
    panel["province_market_share"] = panel.premium_total_mn / panel.province_market_premium_mn
    panel["province_market_share_pct"] = 100 * panel.province_market_share
    market_hhi = (panel.assign(share_sq=panel.province_market_share.pow(2))
                  .groupby(["year", "province_name"], as_index=False)
                  .share_sq.sum().rename(columns={"share_sq": "province_market_hhi"}))
    market = market.merge(market_hhi, on=["year", "province_name"], validate="one_to_one")
    panel = panel.merge(market_hhi, on=["year", "province_name"], validate="many_to_one")
    company_total = panel.groupby(["year", "insurer_code"], as_index=False).premium_total_mn.sum().rename(columns={"premium_total_mn": "insurer_net_premium_mn"})
    panel = panel.merge(company_total, on=["year", "insurer_code"], validate="many_to_one")
    panel["within_insurer_province_share"] = panel.premium_total_mn / panel.insurer_net_premium_mn
    panel["asinh_premium"] = np.arcsinh(panel.premium_total_mn)
    panel["ln_premium_nonnegative"] = np.nan
    nonnegative = panel.premium_total_mn >= 0
    panel.loc[nonnegative, "ln_premium_nonnegative"] = np.log1p(panel.loc[nonnegative, "premium_total_mn"])
    return panel, aggregation


def add_lags(frame: pd.DataFrame, columns: list[str]) -> pd.DataFrame:
    frame = frame.sort_values(["province_name", "year"]).copy()
    for column in columns:
        frame[f"{column}_lag1"] = frame.groupby("province_name")[column].shift(1)
        frame[f"{column}_lag2"] = frame.groupby("province_name")[column].shift(2)
    return frame


def main() -> None:
    if OUT.exists() and any(OUT.iterdir()):
        raise FileExistsError(f"refusing to overwrite {OUT}")
    for path in [MARKET, ECONOMIC, CARS, RAIN]:
        if not path.exists():
            raise FileNotFoundError(path)
    panel, aggregation = build_market_panel()
    economic = build_economic_controls()
    # The car file begins in 2000 so it can support pre-sample lags; the
    # insurance/economic analysis window is 2005--2024.
    cars = build_car_controls().loc[lambda x: x.year.between(2005, 2024)].copy()
    controls = economic.merge(cars, on=["province_name", "year"], how="outer", validate="one_to_one", indicator=True)
    if controls["_merge"].ne("both").any():
        raise AssertionError("economic and car controls do not have the same province-year support")
    controls = controls.drop(columns="_merge")
    market_controls = panel[["year", "province_name", "province_market_premium_mn", "province_market_hhi", "insurer_count_positive"]].drop_duplicates()
    controls = controls.merge(market_controls, on=["province_name", "year"], validate="one_to_one")
    # Premium is in million yuan and GDP in 100m yuan.
    controls["ins_penetration"] = controls.province_market_premium_mn / (controls.gdp_100m * 100.0)
    rain = pd.read_csv(RAIN)
    if rain.duplicated(["province_name", "year"]).any():
        raise AssertionError("rain panel is not unique at province-year")
    keep_rain = ["province_name", "year", "Rain_p99_365d", "Rain_p95_365d", "annual_precipitation_mm"]
    controls = controls.merge(rain[keep_rain], on=["province_name", "year"], how="left", validate="one_to_one")
    if controls.Rain_p99_365d.isna().any():
        raise AssertionError("rain merge has unmatched province-year observations")
    controls = add_lags(controls, [
        "ln_gdp", "ln_population", "second_industry_share", "fixed_asset_investment_gdp",
        "ln_private_cars", "private_cars_per_10k_people", "ins_penetration",
        "province_market_hhi", "insurer_count_positive", "Rain_p99_365d", "Rain_p95_365d",
        "annual_precipitation_mm",
    ])
    panel = panel.merge(controls, on=["province_name", "year"], validate="many_to_one")
    panel["insurer_province"] = panel.insurer_code.astype(str) + "__" + panel.province_name
    panel["insurer_year"] = panel.insurer_code.astype(str) + "__" + panel.year.astype(str)
    panel["observed_business_record"] = 1
    if panel.year.min() != 2005 or panel.year.max() != 2024 or panel.province_name.nunique() != 31:
        raise AssertionError("unexpected panel coverage")
    OUT.mkdir(parents=True)
    panel.to_stata(OUT / "insurer_province_year_panel_2005_2024_v1.dta", write_index=False, version=118)
    controls.to_stata(OUT / "province_year_controls_2005_2024_v1.dta", write_index=False, version=118)
    aggregation.to_csv(OUT / "plan_city_province_aggregation_audit.csv", index=False)
    panel.groupby("year").agg(observations=("year", "size"), insurers=("insurer_code", "nunique"), provinces=("province_name", "nunique"), insurer_province_pairs=("insurer_province", "nunique")).reset_index().to_csv(OUT / "sample_by_year.csv", index=False)
    manifest = {
        "created_at_utc": datetime.now(timezone.utc).isoformat(timespec="seconds"),
        "status": "analysis_input_pending_official_insurance_crosschecks_and_causal_design_gate",
        "unit": "property insurer x full administrative province x year",
        "coverage": {"years": [int(panel.year.min()), int(panel.year.max())], "provinces": int(panel.province_name.nunique()), "insurers": int(panel.insurer_code.nunique()), "observations": int(len(panel))},
        "aggregation_rule": "Shenzhen, Xiamen, Ningbo, Qingdao, and Dalian are aggregated into Guangdong, Fujian, Zhejiang, Shandong, and Liaoning, respectively. Province market shares are recomputed from the aggregated premiums.",
        "source_inputs": {str(x): sha256(x) for x in [MARKET, ECONOMIC, CARS, RAIN]},
        "controls_note": "All _lag1 and _lag2 fields are created on the unique province-year panel before joining to insurer observations. Lag 2 is the pre-shock control timing for specifications in which Rain(t-1) predicts business allocation in t. Missing second_industry_share before 2018 is retained as missing; it is not imputed.",
        "outcomes_note": "within_insurer_province_share is a share within observed insurer-region records and cannot be interpreted as an entry/exit measure. Negative premium adjustments are retained; asinh_premium does not clip them.",
    }
    (OUT / "panel_manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({"output": str(OUT), "coverage": manifest["coverage"]}, ensure_ascii=False))


if __name__ == "__main__":
    main()
