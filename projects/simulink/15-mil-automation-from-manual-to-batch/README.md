# 第15期 · 从手动到自动：Simulink MIL 自动化测试实战

> 配套 CSDN：<https://blog.csdn.net/qian123456wang/article/details/171768598>

本仓库是 CSDN 文章的工程配套，不重复搬运正文。内容以 **MATLAB / Simulink** 为主：测试工况、Test Harness、Test Sequence、Test Assessment、MATLAB 自动化运行脚本、结果统计和 Excel 报告模板。

**配图说明：**九张 PNG 均为原创软件界面风格教学示意，不是实际 MATLAB/Simulink 运行截图。图05、图07、图09中的 Pass / 12/12 为演示或文章记录，不能作为本仓库执行证据；图08省略了结果表组装，完整代码以 MATLAB 模板为准。

## 本期练习目标

把一次 MIL 测试拆成可理解、可复现的流程：

1. 先在 Simulink 中手动运行一次，确认模型、Harness、输入和断言正常。
2. 用 Test Sequence 组织可重复的输入工况。
3. 用 Test Assessment 或 `verify` 等评估机制检查预期结果。
4. 用 MATLAB 脚本启动仿真并读取 AssessmentSet。
5. 用循环重复执行测试，并记录每次运行的 Total、Passed、Failed、Untested。
6. 将运行结果导出为 CSV / Excel 报告。

![图01：MIL自动化测试完整流程](figures/第15期_图01_MIL自动化测试完整流程.png)

## 文件结构与用途

| 目录/文件 | 用途 |
| --- | --- |
| `matlab/vcu_enable_reference.m` | 独立最小参考逻辑：允许输出 = 使能请求且无故障 |
| `matlab/check_test_data.m` | 用 MATLAB 检查 CSV 工况、参考逻辑和断言检查点 |
| `matlab/run_reference_demo.m` | MATLAB 参考逻辑检查入口；不运行 Simulink |
| `matlab/run_mil_batch_template.m` | 面向用户本机已有模型 / Harness 的批量运行模板 |
| `data/` | 四阶段教学工况、四条断言检查点、文章公开结果汇总快照 |
| `templates/MIL_Batch_Result_Template.xlsx` | 空白批量测试结果记录模板 |
| `docs/` | 工况定义和 MathWorks API 使用说明 |
| `exercises/README.md` | 从手动运行到 MATLAB 脚本批量运行的步骤 |
| `VALIDATION.md` | 已检查与仍待本机验证的项目 |

## 重要边界：MATLAB 参考检查不等于 MIL

本仓库没有上传 `.slx` 或 `.mldatx`，因为没有可公开且已在 MATLAB 中实际生成、打开并验证的本期模型文件。

- `run_reference_demo.m` 只通过 MATLAB 检查参考函数与 CSV 数据，**不代表 MIL 通过**。
- `run_mil_batch_template.m` 是自动化脚本模板。必须将 `modelName` 改为本机真实存在、已配置评估逻辑的模型名，并先手动运行确认。
- 模板通过 `sim(modelName)` 运行模型，再使用 `sltest.getAssessments(modelName)` 和 `getSummary(...)` 读取评估结果。
- `runCount = 3` 只是重复运行同一个配置；**重复运行不等于覆盖三种不同工况**。
- CSDN 正文记录的 3 次运行、每次 4 条断言通过，在 `data/published_practice_summary.csv` 中仅作为文章结果汇总快照；它不是本仓库脚本生成的运行日志。

## 快速开始

### A. 用 MATLAB 检查测试数据与参考逻辑

1. 启动 MATLAB。
2. 将 Current Folder 切换到本项目根目录。
3. 在命令窗口执行：

```matlab
addpath('matlab');
run_reference_demo
```

4. 查看命令窗口中的检查结果。
5. 打开 `outputs/MATLAB_Data_Check_Result.csv`，检查四个教学工况的参考输出。

这一步是 MATLAB 数据与参考逻辑检查，不调用 Simulink，不是 MIL 测试。

### B. 对本机已有 MIL 模型 / Harness 做批量运行

1. 先在 Simulink 中打开本机已经配置好的模型或 Harness。
2. 确认 Test Sequence 输入工况能按预期变化。
3. 确认 Test Assessment / `verify` 断言确实被触发，且没有意外的 Untested。
4. 手动点击 Run，先完成一次检查。
5. 打开 `matlab/run_mil_batch_template.m`。
6. 将 `modelName` 改成**实际包含评估逻辑、可由 `sim` 运行的模型名称**。
7. 保持 `runCount = 1`，先验证一次脚本运行。
8. 一次运行正常后，再按需要增加运行次数。
9. 检查 `outputs/` 中生成的 CSV 和 XLSX 结果。

![图02：Test Harness测试环境结构](figures/第15期_图02_TestHarness测试环境结构.png)

![图03：Test Sequence四阶段测试工况](figures/第15期_图03_TestSequence四阶段测试工况.png)

![图04：Test Assessment四条断言](figures/第15期_图04_TestAssessment四条断言.png)

![图05：手动运行与结果观察](figures/第15期_图05_手动运行与结果观察.png)

![图06：MATLAB sim启动仿真](figures/第15期_图06_MATLAB_sim启动仿真.png)

![图07：读取AssessmentSet与结果汇总](figures/第15期_图07_读取AssessmentSet与结果汇总.png)

![图08：批量运行脚本与Excel导出](figures/第15期_图08_批量运行脚本与Excel导出.png)

![图09：Excel批量测试结果报告](figures/第15期_图09_Excel批量测试结果报告.png)

## 四阶段教学逻辑

本项目使用完全独立的简化逻辑：

```text
ControlEnable = EnableRequest AND NOT FaultFlag
```

| 阶段 | 时间 | FaultFlag | EnableRequest | 期望输出 |
| --- | --- | ---: | ---: | ---: |
| 正常工况 | 0–2 s | 0 | 1 | 1 |
| 故障注入 | 2–4 s | 1 | 1 | 0 |
| 故障恢复 | 4–6 s | 0 | 1 | 1 |
| 再次故障 | 6–8 s | 1 | 1 | 0 |

这只是用于练习“输入工况—预期结果—自动判定”的组合逻辑示例，不是完整 VCU 高压控制策略，也不包含接触器时序、预充电压阈值、延时或真实车辆参数。

详细定义见 [`docs/test_case_design.md`](docs/test_case_design.md)。

## 软件与版本说明

- MATLAB 参考脚本使用 `readtable`、`table` 和 `writetable`。
- 自动读取评估结果使用 `sltest.getAssessments` 和 `getSummary`。
- 批量运行模板要求本机安装并具备对应的 Simulink / Simulink Test 功能和许可。
- 不同版本的模型、Harness 和测试配置可能不同；先在本机单次手动运行，再使用脚本。
- 本仓库没有声称已在 MATLAB R2022b / R2024b 执行，不声称 MIL、SIL、PIL、HIL 或实车测试通过。

## 与 CSDN 的分工

- **CSDN**：解释从手动测试走向自动化的原因、各工具职责、操作思路和注意事项。
- **GitHub**：提供 MATLAB 参考逻辑、MATLAB 数据检查脚本、批量运行模板、测试数据和 Excel 报告模板。

[返回 Simulink 项目目录](../README.md) · [返回仓库首页](../../../README.md)
