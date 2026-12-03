# 第15期 · 验证记录

## 本次准备阶段已完成的静态检查

- [x] 项目范围限定为 MATLAB / Simulink MIL 自动化测试流程。
- [x] 教学逻辑使用独立虚构信号 `FaultFlag`、`EnableRequest` 和 `ControlEnable`。
- [x] 四阶段 CSV 与四条检查点一一对应。
- [x] 已提供 MATLAB 数据检查脚本 `matlab/check_test_data.m`。
- [x] 已提供 MATLAB 参考逻辑入口 `matlab/run_reference_demo.m`。
- [x] 已提供面向用户本机模型 / Harness 的 MATLAB 批量运行脚本模板。
- [x] Excel 文件是空白报告模板，不是仿真生成的结果报告。
- [x] 九张 PNG 均为原创教学示意，不是实际软件截图或测试证据。
- [x] 未包含企业模型、公司协议、真实标定参数、内部日志或客户数据。
- [x] 未上传 `.slx` / `.mldatx`，没有把脚本或图片冒充 Simulink 模型。

## 发布前静态复核（2026-12-03）

- 已核对四个 MATLAB 文件、四个 CSV、九张 PNG 与空白 Excel 模板；未执行 MATLAB。
- `check_test_data` 已改为调用 `vcu_enable_reference`，避免参考入口只检查重复公式而遗漏参考函数。
- 批量模板增加运行次数有限值检查；保留 `sim` → `sltest.getAssessments` → `getSummary` → `writetable`。
- API 与汇总字段已对照 `docs/matlab_api_notes.md` 中的 MathWorks 官方文档；本机版本、许可、Harness 可运行性和结果刷新仍需实测。

## 仍待用户本机验证

- [ ] 在 MATLAB R2022b 或 R2024b 执行 `matlab/run_reference_demo.m`。
- [ ] 在本机模型 / Harness 中手动运行一次，确认输入与断言。
- [ ] 将本机实际模型名填入 `run_mil_batch_template.m`。
- [ ] 在本机执行 MATLAB 批量脚本并检查输出 CSV / XLSX。
- [ ] 确认每次运行都读取到本次仿真的 AssessmentSet，而不是旧结果。
- [ ] 对不同 Test Sequence 场景分别运行，形成不同工况覆盖。
- [ ] 如需覆盖率分析，另行配置模型覆盖率；本期没有执行覆盖率分析。

## 关于 CSDN 文章中的结果

CSDN 正文记录了 3 次运行、每次 4 条断言通过，合计 12/12。仓库中的 `data/published_practice_summary.csv` 仅结构化保存该公开文章所述的汇总数字，供读者查看；它不是本仓库脚本生成的运行日志，也不构成本仓库 MIL 执行证据。

## 当前状态

**MATLAB / Simulink MIL：待用户本机验证。**

本项目没有执行 SIL、PIL、HIL 或实车验证。
