# 动手练习：从手动运行到 MATLAB 脚本批量运行

本练习以 MATLAB / Simulink 为主线。先检查教学数据，再连接本机已有的 MIL 模型 / Harness。

## A. 用 MATLAB 检查教学数据

1. 启动 MATLAB。
2. 将 Current Folder 切换到本期项目根目录。
3. 在命令窗口输入：

   ```matlab
   addpath('matlab');
   run_reference_demo
   ```

4. 查看命令窗口的 PASS 提示。
5. 打开 `outputs/MATLAB_Data_Check_Result.csv`，核对四个工况的期望输出和参考输出。

注意：这一步只运行 MATLAB 参考函数与 CSV 数据检查，没有运行 Simulink，不是 MIL。

## B. 在本机模型 / Harness 中先手动运行一次

1. 打开你本机已经配置好的 Simulink 模型。
2. 找到并打开对应 Test Harness，或者打开已经包含 Test Sequence / Assessment 的测试模型。
3. 检查 Test Sequence：确认测试输入在预定时间变化。
4. 检查 Test Assessment 或 `verify`：确认检查条件与预期输出一致。
5. 点击 Run，先运行一次。
6. 用 Scope 观察输入和输出随时间变化；用评估结果确认每条断言是否被触发。
7. 检查 `Untested`，未触发的断言不能当作通过。
8. 保存本机真实运行记录。公司内部模型、信号、截图和日志不要上传公开仓库。

## C. 把 MATLAB 批量脚本接到本机模型

1. 在 MATLAB Editor 打开 `matlab/run_mil_batch_template.m`。
2. 找到：

   ```matlab
   modelName = 'REPLACE_WITH_YOUR_HARNESS_MODEL';
   ```

3. 将占位文本替换成**实际包含评估逻辑、且可以由 `sim` 运行的模型名称**。不要猜名称。
4. 保持 `runCount = 1`。
5. 保存脚本。
6. 在 MATLAB 命令窗口执行：

   ```matlab
   run('matlab/run_mil_batch_template.m')
   ```

7. 检查 `outputs/MIL_Batch_Result.csv` 和 `outputs/MIL_Batch_Result.xlsx`。
8. 核对 Total、Passed、Failed、Untested、OverallResult 和 ExecutionStatus。
9. 一次运行结果正确后，再将 `runCount` 改为 3，重复执行。
10. 如果结果为 `NO_ASSESSMENTS`、`NOT_PASS`、`CHECK` 或 `ERROR`，先排查原因，不要改写为 PASS。

## D. 理解重复运行和场景覆盖的区别

本模板对同一个模型配置重复运行多次，主要练习 MATLAB 脚本驱动、结果读取和报告导出。

如果要覆盖不同工况，需要在 Test Sequence 中设计不同场景，或使用 Simulink Test Test Manager 的 Test Case / Iteration 机制；不能只把同一个用例重复运行多次，就声称覆盖了多个工况。
