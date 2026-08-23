#!/usr/bin/env python3
"""Build the preregistered insured-rain event calendar and return panel."""

from __future__ import annotations

import hashlib
import json
from datetime import date
from pathlib import Path

import numpy as np
import pandas as pd


ROOT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
RAIN = ROOT / "02_data/processed/ERA5_Land_省域极端降雨_1981_2024_v1/era5_land_province_daily_precipitation_1981_2024.csv.gz"
PREMIUM = ROOT / "02_data/processed/财险公司省级业务配置面板_2005_2024_v3/insurer_province_year_panel_2005_2024_v1.dta"
PRICES = ROOT / "02_data/processed/保险股日行情_腾讯公开接口_2007_2019_v1/insurance_and_market_daily_prices_2007_2019.csv"
OUT = ROOT / "02_data/processed/全国承保相关极端降雨事件_2008_2019_v1"

ANALYSIS_YEARS = range(2008, 2020)
HIST_START, HIST_END = 1981, 2010


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as fh:
        for block in iter(lambda: fh.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)

    rain = pd.read_csv(RAIN, compression="gzip", parse_dates=["date"])
    rain = rain[["province_name", "date", "year", "daily_precipitation_mm", "wet_day_p99_mm"]].copy()
    if rain.duplicated(["province_name", "date"]).any():
        raise RuntimeError("rain province-date key is not unique")
    rain["excess_p99"] = np.maximum(
        rain["daily_precipitation_mm"] / rain["wet_day_p99_mm"] - 1.0, 0.0
    )

    prem = pd.read_stata(PREMIUM, convert_categoricals=False)
    check = prem[["year", "province_name", "province_market_premium_mn_x", "province_market_premium_mn_y"]].copy()
    diff = (check["province_market_premium_mn_x"] - check["province_market_premium_mn_y"]).abs().max()
    if pd.notna(diff) and diff > 1e-7:
        raise RuntimeError(f"province market premium x/y conflict: {diff}")
    nunique = prem.groupby(["year", "province_name"])["province_market_premium_mn_x"].nunique(dropna=False)
    if (nunique > 1).any():
        raise RuntimeError("province market premium is not constant within province-year")
    market = (
        prem[["year", "province_name", "province_market_premium_mn_x"]]
        .drop_duplicates(["year", "province_name"])
        .rename(columns={"province_market_premium_mn_x": "province_market_premium_mn"})
    )

    historical = rain.query("@HIST_START <= year <= @HIST_END").copy()
    actual_parts = []
    threshold_audit = []
    weight_rows = []

    for year in ANALYSIS_YEARS:
        weights = market.loc[market["year"].eq(year - 1), ["province_name", "province_market_premium_mn"]].copy()
        weights = weights.loc[weights["province_market_premium_mn"].notna() & weights["province_market_premium_mn"].gt(0)]
        weights["weight"] = weights["province_market_premium_mn"] / weights["province_market_premium_mn"].sum()
        weights["analysis_year"] = year
        weight_rows.append(weights)

        hist_y = historical.merge(weights[["province_name", "weight"]], on="province_name", how="inner", validate="many_to_one")
        hist_y["weighted_excess"] = hist_y["weight"] * hist_y["excess_p99"]
        hist_shock = hist_y.groupby("date", as_index=False)["weighted_excess"].sum()
        hist_p99 = float(hist_shock["weighted_excess"].quantile(0.99))

        act_y = rain.loc[rain["year"].eq(year)].merge(
            weights[["province_name", "weight"]], on="province_name", how="inner", validate="many_to_one"
        )
        act_y["weighted_excess"] = act_y["weight"] * act_y["excess_p99"]
        act_shock = act_y.groupby("date", as_index=False)["weighted_excess"].sum()
        act_shock = act_shock.rename(columns={"weighted_excess": "insured_rain_shock"})
        act_shock["analysis_year"] = year
        act_shock["historical_p99"] = hist_p99
        act_shock["candidate_event"] = (act_shock["insured_rain_shock"] > hist_p99).astype(int)
        actual_parts.append(act_shock)

        threshold_audit.append(
            {
                "analysis_year": year,
                "weight_year": year - 1,
                "provinces": int(weights["province_name"].nunique()),
                "weight_sum": float(weights["weight"].sum()),
                "historical_days": int(hist_shock["date"].nunique()),
                "historical_p99": hist_p99,
                "actual_candidate_days": int(act_shock["candidate_event"].sum()),
            }
        )

    daily_shock = pd.concat(actual_parts, ignore_index=True).sort_values("date")
    candidates = daily_shock.loc[daily_shock["candidate_event"].eq(1)].copy().sort_values("date")
    gap = candidates["date"].diff().dt.days
    candidates["episode_id"] = (gap.isna() | gap.gt(2)).cumsum()
    peak_idx = candidates.groupby("episode_id")["insured_rain_shock"].idxmax()
    events = candidates.loc[peak_idx, ["episode_id", "date", "insured_rain_shock", "historical_p99", "analysis_year"]].copy()
    events = events.rename(columns={"date": "weather_peak_date"}).sort_values("weather_peak_date")
    events["event_id"] = np.arange(1, len(events) + 1)

    prices = pd.read_csv(PRICES, parse_dates=["date"])
    prices = prices.sort_values(["symbol", "date"])
    prices["close"] = pd.to_numeric(prices["close"], errors="coerce")
    prices["return_pct"] = prices.groupby("symbol")["close"].transform(lambda x: 100 * np.log(x / x.shift(1)))
    # The public raw-price feed marks ex-dividend/split dates in a seventh
    # payload field. Raw close-to-close returns on those dates are mechanically
    # contaminated, so keep them missing rather than fabricating a zero return.
    prices.loc[prices["corporate_action"].eq(1), "return_pct"] = np.nan

    calendars = {
        "HK": np.array(sorted(prices.loc[prices["symbol"].eq("hkHSI"), "date"].unique())),
        "CN": np.array(sorted(prices.loc[prices["symbol"].eq("sh000300"), "date"].unique())),
    }

    def next_trade_day(peak: pd.Timestamp, market_name: str):
        cal = calendars[market_name]
        pos = np.searchsorted(cal, np.datetime64(peak), side="right")
        return pd.Timestamp(cal[pos]) if pos < len(cal) else pd.NaT

    events["hk_event_date"] = events["weather_peak_date"].map(lambda x: next_trade_day(x, "HK"))
    events["cn_event_date"] = events["weather_peak_date"].map(lambda x: next_trade_day(x, "CN"))
    if events["hk_event_date"].duplicated().any() or events["cn_event_date"].duplicated().any():
        raise RuntimeError("multiple weather episodes map to the same event trading day")

    event_map = {
        "HK": set(events["hk_event_date"].dropna()),
        "CN": set(events["cn_event_date"].dropna()),
    }
    prices["event"] = [int(d in event_map[m]) for d, m in zip(prices["date"], prices["market"])]

    # One-trading-day-before placebo, determined solely by each market calendar.
    placebo_map = {"HK": set(), "CN": set()}
    for market_name, event_col in [("HK", "hk_event_date"), ("CN", "cn_event_date")]:
        cal = calendars[market_name]
        for event_date in events[event_col].dropna():
            pos = np.searchsorted(cal, np.datetime64(event_date), side="left")
            if pos > 0:
                placebo_map[market_name].add(pd.Timestamp(cal[pos - 1]))
    prices["placebo_pre1"] = [int(d in placebo_map[m]) for d, m in zip(prices["date"], prices["market"])]

    window_rows = []
    for market_name, event_col in [("HK", "hk_event_date"), ("CN", "cn_event_date")]:
        cal = calendars[market_name]
        for row in events[["event_id", event_col]].dropna().itertuples(index=False):
            event_id, event_date = row
            pos = np.searchsorted(cal, np.datetime64(event_date), side="left")
            for rel in range(-5, 6):
                j = pos + rel
                if 0 <= j < len(cal):
                    window_rows.append(
                        {
                            "event_id": int(event_id),
                            "market": market_name,
                            "event_date": pd.Timestamp(event_date),
                            "relative_trading_day": rel,
                            "date": pd.Timestamp(cal[j]),
                        }
                    )
    window_map = pd.DataFrame(window_rows)

    market_returns = prices.loc[prices["role"].eq("market"), ["market", "date", "return_pct"]].rename(
        columns={"return_pct": "market_return_pct"}
    )
    prices = prices.merge(market_returns, on=["market", "date"], how="left", validate="many_to_one")
    prices = prices.loc[prices["date"].between("2008-01-01", "2019-12-31")].copy()

    daily_shock.to_csv(OUT / "insured_rain_daily_shock_2008_2019.csv", index=False, encoding="utf-8-sig")
    events.to_csv(OUT / "insured_rain_event_calendar_2008_2019.csv", index=False, encoding="utf-8-sig")
    pd.concat(weight_rows, ignore_index=True).to_csv(OUT / "lagged_province_premium_weights.csv", index=False, encoding="utf-8-sig")
    pd.DataFrame(threshold_audit).to_csv(OUT / "historical_threshold_audit.csv", index=False, encoding="utf-8-sig")
    prices.to_csv(OUT / "insurance_return_event_panel_2008_2019.csv", index=False, encoding="utf-8-sig")
    window_map.to_csv(OUT / "event_trading_window_map_m5_p5.csv", index=False, encoding="utf-8-sig")

    stata = prices[
        [
            "symbol", "security_name", "role", "market", "date", "close", "return_pct",
            "market_return_pct", "event", "placebo_pre1", "corporate_action",
        ]
    ].copy()
    stata["date"] = (stata["date"] - pd.Timestamp("1960-01-01")).dt.days.astype("int32")
    stata.to_stata(
        OUT / "insurance_return_event_panel_2008_2019.dta",
        write_index=False,
        version=118,
        variable_labels={
            "return_pct": "100 times log daily return",
            "market_return_pct": "same-market benchmark return",
            "event": "first trading day strictly after weather-episode peak",
            "placebo_pre1": "one market trading day before event",
            "corporate_action": "vendor-marked ex-dividend/split date; return kept missing",
        },
    )
    stata_window = window_map.copy()
    for col in ["date", "event_date"]:
        stata_window[col] = (stata_window[col] - pd.Timestamp("1960-01-01")).dt.days.astype("int32")
    stata_window.to_stata(
        OUT / "event_trading_window_map_m5_p5.dta", write_index=False, version=118
    )

    event_path = OUT / "insured_rain_event_calendar_2008_2019.csv"
    panel_path = OUT / "insurance_return_event_panel_2008_2019.dta"
    manifest = {
        "created": date.today().isoformat(),
        "weather_source": str(RAIN),
        "premium_weight_source": str(PREMIUM),
        "price_source": str(PRICES),
        "historical_reference": "1981-2010",
        "event_rule": "actual insured-rain shock > year-specific historical P99; candidate dates <=2 calendar days merged; peak retained; first subsequent trading day",
        "event_count": int(len(events)),
        "event_calendar_sha256": sha256(event_path),
        "stata_panel_sha256": sha256(panel_path),
        "rows_stata_panel": int(len(stata)),
        "missing_market_returns": int(stata.loc[~stata["role"].eq("market"), "market_return_pct"].isna().sum()),
        "corporate_action_rows": int(stata["corporate_action"].sum()),
        "event_corporate_action_overlap": int(stata.loc[stata["event"].eq(1), "corporate_action"].sum()),
    }
    (OUT / "event_panel_manifest.json").write_text(
        json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    print(json.dumps(manifest, ensure_ascii=False, indent=2))
    print(events[["event_id", "weather_peak_date", "hk_event_date", "cn_event_date", "insured_rain_shock"]].to_string(index=False))


if __name__ == "__main__":
    main()
