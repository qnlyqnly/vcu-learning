# MATLAB / Simulink Tests

本期以 MATLAB / Simulink 为主：

- `matlab/run_reference_demo.m`：调用 `check_test_data.m`，检查 CSV 工况、参考逻辑和断言检查点。
- `matlab/run_mil_batch_template.m`：连接用户本机已有、已配置评估逻辑的模型 / Harness 后，运行仿真并读取 AssessmentSet。

请注意：
- MATLAB 数据检查不运行 Simulink。
- 只有在本机真实模型中执行仿真并取得评估结果，才能记录为 MIL 执行结果。
- `Total`、`Passed`、`Failed`、`Untested` 应按实际输出记录，不得手工改成 PASS。
