# Pending method-evolution proposal

- Project: `extreme-rain-insurance-city-market-share-reallocation`
- Stage: `data`
- Evidence: `/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/02_data/acquisition/cma_city_rain_20260820/feasibility_screen.json`
- Status: `pending`

## Observation
现有本地保险—天气主样本和正式份额结果已经通过；宏观/CMA路线若未先核验字段、覆盖、键和原始文件指纹，重复下载只会增加成本且不能修复主问题。CMA应作为独立天气测度稳健性，不应被包装成IV。

## Consequence
将CMA从未定义的“补数据”转为有明确覆盖与匹配门槛的非核心测量稳健性合同；更新主线状态和可回滚路径。

## Proposed rule
在已有主结果的项目中，任何新增数据先通过数据指纹去重与构念等价性合同；若只改变测量而不改变识别，应登记为稳健性路线，不得用下载成功或跨源预测力宣称IV或因果升级。

## Scope
经济学、金融、会计和管理的面板研究，在主数据已经可估计且新增数据用于稳健性、机制或边界检验时。

## Counterexample
若新增数据是事前预设且具有独立外生来源、明确第一阶段和排除限制的工具变量，仍需单独的IV合同和识别闸门，不能套用测量稳健性规则。

## Fresh test
下一次数据补充前运行route-triage，核对source/table/period/fields/filters/format/expected key；在不改变主样本的前提下比较覆盖、匹配率和主系数方向。

Approve only after reviewing the artifact and running the fresh test.
