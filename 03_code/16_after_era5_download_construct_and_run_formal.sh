#!/bin/zsh
set -euo pipefail

PROJECT="/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
RAW="$PROJECT/02_data/raw/ERA5_Land_CDS_省域面积加权小时降水_v1"
PY="/opt/anaconda3/bin/python3"
CONSTRUCTOR="$PROJECT/03_code/14_construct_era5_land_regulatory_region_extreme_rain.py"
BASELINE="$PROJECT/03_code/05_run_region_allocation_baseline_route_diagnostic.py"
RAIN="$PROJECT/02_data/processed/ERA5_Land_监管地区极端降雨_1981_2024_v2/era5_land_regulatory_region_year_extreme_rain_1981_2024.csv.gz"
OUT="$PROJECT/04_outputs/公司监管地区业务配置_ERA5_Land候选基准_v2"

while true; do
  verified=$(find "$RAW" -maxdepth 1 -name 'era5_land_tp_00utc_*.manifest.json' | wc -l | tr -d ' ')
  if [ "$verified" -ge 45 ]; then break; fi
  sleep 30
done

"$PY" "$CONSTRUCTOR"
"$PY" "$BASELINE" --formal --weather "$RAIN" --output-dir "$OUT"
echo "formal ERA5-Land candidate pipeline complete: $OUT"
