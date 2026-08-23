#!/usr/bin/env python3
"""Pilot the BOM minimum design on the existing 36-region panel.

This is deliberately a Python fallback because no local Stata binary or
mcp-stata server is exposed in this session. It constructs t -> t+1 outcomes,
absorbs insurer-region and insurer-year fixed effects, adds region-specific
linear trends, and reports region-clustered inference. Outputs are diagnostic,
not publication-ready.
"""
from __future__ import annotations

import json
from pathlib import Path

import numpy as np
import pandas as pd
from scipy import stats


PROJECT = Path(__file__).resolve().parents[1]
INPUT = PROJECT / "04_outputs/公司监管地区业务配置_ERA5_Land候选基准_v2/insurer_region_era5_land_candidate_2005_2024_v1.dta"
OUT = PROJECT / "04_outputs/公司监管地区业务配置_BOM平均效应pilot_v1"


def absorb(values: np.ndarray, groups: list[pd.Series], tol: float = 1e-10, max_iter: int = 100) -> np.ndarray:
    out = values.astype(float, copy=True)
    codes = [pd.factorize(g, sort=True)[0] for g in groups]
    for _ in range(max_iter):
        old = out.copy()
        for code in codes:
            for j in range(out.shape[1]):
                means = pd.Series(out[:, j]).groupby(code, sort=False).transform("mean").to_numpy()
                out[:, j] -= means
        if np.max(np.abs(out - old)) < tol:
            break
    return out


def fit(d: pd.DataFrame, outcome: str, regressors: list[str]) -> dict:
    raw = d[[outcome] + regressors].to_numpy(dtype=float)
    within = absorb(raw, [d["insurer_region"], d["insurer_year"]])
    y, x = within[:, 0], within[:, 1:]
    beta = np.linalg.lstsq(x, y, rcond=None)[0]
    resid = y - x @ beta
    inv = np.linalg.pinv(x.T @ x)
    meat = np.zeros((len(regressors), len(regressors)))
    for _, idx in d.groupby("region", sort=False).groups.items():
        ix = np.asarray(idx)
        score = x[ix].T @ resid[ix]
        meat += np.outer(score, score)
    g = d["region"].nunique()
    n, k = len(y), len(regressors)
    correction = (g / max(g - 1, 1)) * ((n - 1) / max(n - k, 1))
    vcov = correction * inv @ meat @ inv
    se = np.sqrt(np.maximum(np.diag(vcov), 0))
    tstat = beta / se
    pval = 2 * stats.t.sf(np.abs(tstat), df=max(g - 1, 1))
    r2 = 1 - float(resid @ resid) / max(float(y @ y), np.finfo(float).eps)
    return {"beta": beta, "se": se, "p": pval, "n": n, "regions": g, "insurers": d.insurer_code.nunique(), "r2_within": r2}


def wild_bootstrap_p(d: pd.DataFrame, outcome: str, rain: str, reps: int = 999, seed: int = 20260818) -> dict:
    """Coefficient wild bootstrap under the null, clustered by region.

    This is a diagnostic fallback for the unavailable Stata boottest route.
    Nuisance region trends remain in the restricted model.
    """
    trend_cols = [c for c in d.columns if c.startswith("trend__")]
    cols = [outcome, rain] + trend_cols + ["insurer_region", "insurer_year", "region", "insurer_code", "year"]
    x = d[cols].dropna().copy().reset_index(drop=True)
    raw = x[[outcome, rain] + trend_cols].to_numpy(dtype=float)
    within = absorb(raw, [x["insurer_region"], x["insurer_year"]])
    y, X = within[:, 0], within[:, 1:]
    observed = fit(x, outcome, [rain] + trend_cols)
    beta_obs = float(observed["beta"][0])
    X0 = X[:, 1:]
    beta0 = np.linalg.lstsq(X0, y, rcond=None)[0]
    fitted0 = X0 @ beta0
    resid0 = y - fitted0
    inv = np.linalg.pinv(X.T @ X)
    codes = pd.factorize(x["region"], sort=True)[0]
    g = int(codes.max() + 1)
    rng = np.random.default_rng(seed)
    boot = []
    for start in range(0, reps, 100):
        b = min(100, reps - start)
        signs = rng.choice(np.array([-1.0, 1.0]), size=(g, b))
        y_star = fitted0[:, None] + resid0[:, None] * signs[codes, :]
        boot.append((inv @ X.T @ y_star)[0, :])
    draws = np.concatenate(boot)
    p = (np.abs(draws) >= abs(beta_obs)).sum()
    p = float((p + 1) / (len(draws) + 1))
    return {"reps": int(reps), "seed": int(seed), "wild_bootstrap_coef_p": p, "wild_q025": float(np.quantile(draws, 0.025)), "wild_q975": float(np.quantile(draws, 0.975))}


def prepare() -> pd.DataFrame:
    d = pd.read_stata(INPUT, convert_categoricals=False)
    d["insurer_code"] = d["insurer_code"].astype(str)
    d = d.sort_values(["insurer_code", "region", "year"]).reset_index(drop=True)
    d["insurer_region"] = d["insurer_code"] + "_" + d["region"].astype(str)
    # For a t -> t+1 outcome, the firm-year FE belongs to the outcome year.
    d["insurer_year"] = d["insurer_code"] + "_" + (d["year"] + 1).astype(str)
    group = d.groupby(["insurer_code", "region"], sort=False)
    d["next_year"] = group["year"].shift(-1)
    d["y_next_asinh"] = group["asinh_premium"].shift(-1)
    d["y_next_ln"] = group["ln_premium"].shift(-1)
    d["premium_growth_next"] = d["y_next_ln"] - d["ln_premium"]
    d.loc[d["next_year"] != d["year"] + 1, ["y_next_asinh", "y_next_ln", "premium_growth_next"]] = np.nan
    # Region trends are part of the design, not outcome controls.
    d["year_centered"] = d["year"] - d["year"].mean()
    regions = sorted(d["region"].dropna().unique())
    for r in regions:
        d[f"trend__{r}"] = d["year_centered"] * (d["region"] == r).astype(float)
    return d


def run_spec(d: pd.DataFrame, outcome: str, rain: str, include_lag: bool = False) -> dict:
    trend_cols = [c for c in d.columns if c.startswith("trend__")]
    regressors = [rain] + ([f"{rain}_lag1"] if include_lag else []) + trend_cols
    cols = [outcome] + regressors + ["insurer_region", "insurer_year", "region", "insurer_code", "year"]
    x = d[cols].dropna().copy().reset_index(drop=True)
    res = fit(x, outcome, regressors)
    # Keep the coefficients of interest and summarize the nuisance trend block.
    out = {"outcome": outcome, "rain": rain, "include_lag": include_lag, "n": res["n"], "regions": res["regions"], "insurers": res["insurers"], "r2_within": res["r2_within"]}
    for j, name in enumerate(regressors[: (2 if include_lag else 1)]):
        out[f"{name}_coef"] = float(res["beta"][j])
        out[f"{name}_se_region_cluster"] = float(res["se"][j])
        out[f"{name}_p_region_cluster_df_gminus1"] = float(res["p"][j])
    return out


def main() -> None:
    d = prepare()
    specs = []
    for outcome in ["y_next_asinh", "y_next_ln", "premium_growth_next"]:
        specs.append(run_spec(d, outcome, "Rain_p99_365d", include_lag=False))
    specs.append(run_spec(d, "y_next_asinh", "Rain_p99_365d", include_lag=True))
    specs.append(run_spec(d, "y_next_asinh", "Rain_p95_365d", include_lag=False))
    base_sample = d.loc[d["y_next_asinh"].notna()].copy()
    wild = wild_bootstrap_p(base_sample, "y_next_asinh", "Rain_p99_365d")
    OUT.mkdir(parents=True, exist_ok=True)
    pd.DataFrame(specs).to_csv(OUT / "pilot_coefficients.csv", index=False)
    d.to_stata(OUT / "pilot_sample_t_to_tplus1.dta", write_index=False, version=118)
    manifest = {
        "status": "pilot_with_boundary",
        "input": str(INPUT),
        "observations_input": int(len(d)),
        "regions_input": int(d.region.nunique()),
        "insurers_input": int(d.insurer_code.nunique()),
        "outcome_rule": "next reported observation only when year+1 is observed; missing is not coded as zero",
        "fixed_effects": ["insurer-region", "insurer-year"],
        "region_trends": True,
        "cluster": "region with G-1 t reference; supplementary 999-rep region-sign wild bootstrap",
        "specifications": specs,
        "wild_bootstrap_baseline": wild,
        "limitations": ["no official insurance cross-check", "capital buffer not merged", "Python wild bootstrap is a fallback and not Stata boottest", "not publication-ready"],
    }
    (OUT / "pilot_results.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    lines = [
        "# BOM 平均效应 pilot：极端降雨与财险区域业务调整",
        "",
        "本轮使用 36 个监管地区 ERA5-Land 候选天气和公司—地区面板，结果为 t+1 报告业务强度；仅保留 t+1 年确实存在的下一期记录，不把缺报补零。固定效应为公司×地区、公司×年份，加入地区线性趋势；标准误按地区聚类，p 值使用 G−1 自由度。",
        "",
        "## 诊断结果",
        "",
        pd.DataFrame(specs).to_markdown(index=False),
        "",
        "基准 `y_next_asinh` 的 999 次地区符号 wild-bootstrap：" + json.dumps(wild, ensure_ascii=False),
        "",
        "## 解释边界",
        "",
        "这是 Python fallback pilot，不是已通过全部数据闸门的正式论文结果。资本异质性尚未估计，官方保险口径核验、wild-cluster bootstrap 和结果构念审计仍待完成。",
    ]
    (OUT / "BOM平均效应pilot结果.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(json.dumps(manifest, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
