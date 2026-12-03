# 教学测试场景与断言定义

## 1. 被测逻辑

本项目只使用一个最小组合逻辑：

```text
ControlEnable = EnableRequest AND NOT FaultFlag
```

- `EnableRequest = 1`：外部允许请求有效。
- `FaultFlag = 1`：故障标志有效。
- `ControlEnable = 1`：允许输出。
- `ControlEnable = 0`：不允许输出。

该逻辑仅用于练习输入、预期输出和断言的对应关系。它不是完整 VCU 高压控制策略，不含状态保持、预充过程、继电器反馈、超时、互锁或故障分级。

## 2. 四阶段输入工况

| ScenarioID | 时间 | FaultFlag | EnableRequest | 期望 ControlEnable | 目的 |
| --- | --- | ---: | ---: | ---: | --- |
| S01 | 0–2 s | 0 | 1 | 1 | 正常工况 |
| S02 | 2–4 s | 1 | 1 | 0 | 故障注入 |
| S03 | 4–6 s | 0 | 1 | 1 | 故障恢复 |
| S04 | 6–8 s | 1 | 1 | 0 | 再次故障 |

数据来源：本项目原创教学数据，非企业协议、非实车采集、非量产标定。

## 3. 四条检查点

| AssessmentID | 检查时间 | 所属场景 | 期望输出 |
| --- | ---: | --- | ---: |
| A01 | 1 s | S01 | 1 |
| A02 | 3 s | S02 | 0 |
| A03 | 5 s | S03 | 1 |
| A04 | 7 s | S04 | 0 |

这些是本项目的**断言定义/期望检查点**，不是已经在 Simulink 中执行并通过的记录。

## 4. 和 Test Sequence / Test Assessment 的关系

- Test Sequence：按时间组织输入信号变化。
- Test Assessment：在对应时间或条件下检查输出是否符合预期。
- `assessment_checkpoints.csv`：帮助读者先把输入阶段和检查点写清楚，再去 Test Sequence / Test Assessment 中配置。
- 本项目不包含 `.slx`，因此不会声称 CSV 自动导入后就能生成完整测试模型。
