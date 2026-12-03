# MATLAB / Simulink Test API 说明

本期批量运行模板参考 MathWorks 官方程序化工作流：

1. 使用 `sim(modelName)` 运行已经配置评估逻辑的模型。
2. 使用 `sltest.getAssessments(modelName)` 获取模型中的评估结果集。
3. 使用 `getSummary(assessmentSet)` 汇总 Total、Untested、Passed、Failed 和 Result。

官方文档：

- [`sltest.getAssessments`](https://www.mathworks.com/help/sltest/ref/sltest.getassessments.html)
- [`getSummary`](https://www.mathworks.com/help/sltest/ref/getsummary.html)
- [Simulink Test 自动化测试脚本](https://www.mathworks.com/help/sltest/automation.html)
- [通过脚本创建和运行测试用例](https://www.mathworks.com/help/sltest/ug/create-and-run-test-cases-with-scripts.html)

## 使用前提

- MATLAB / Simulink 已安装。
- 本机具备对应 Simulink Test 功能与许可。
- 被测模型已配置好测试输入和评估逻辑（例如 `verify` 语句或 Model Verification 库模块）。
- `modelName` 必须是本机真实存在、可加载并可由 `sim` 运行的模型名称。

## 重要区别

本项目脚本采用“运行模型 → 读取模型 AssessmentSet → 汇总结果”的简单流程。它不是通过 Test Manager 的 `.mldatx` 测试文件启动完整测试套件，也没有实现 Test Manager 的 TestCase / TestIteration 管理。

如果使用 Test Manager 测试文件、参数迭代、多个 Test Case 或并行仿真，应按对应 MATLAB 版本的官方 API 单独设计，不能把本模板当成完整测试管理框架。
