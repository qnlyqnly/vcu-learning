# 验证记录

## 已完成

- `io_signal_catalog.csv` 包含 12 条虚构信号。
- DI、AI、CAN_RX、DO、PWM、CAN_TX 各包含 2 条信号。
- 12 条信号的接口类型均存在于 `interface_rules.csv`。
- DI、AI、CAN_RX 均标记为“输入”。
- DO、PWM、CAN_TX 均标记为“输出”。
- 12 个变量名无重复。
- 12 个示例值均处于各自虚构最小值和最大值之间。
- CSV 字段数、行数和 UTF-8 编码已检查。
- `vcu_signal_flow.svg` 的 XML 结构已检查。
- MATLAB 脚本已经完成静态阅读，所需字段与 CSV 表头一致。

## 尚未完成

- 未在 MATLAB R2022b 中运行 `check_io_signal_catalog.m`。
- 未在 MATLAB R2024b 中运行 `check_io_signal_catalog.m`。
- 未连接真实 DI、AI、DO 或 PWM 硬件。
- 未加载真实 DBC，也未接入 CAN 总线。
- 未进行台架、HIL 或实车测试。

## 结果边界

CSV 检查通过，只能说明虚构信号清单的结构、方向和示例范围一致，不能证明真实控制器的针脚、电平、采样精度、驱动能力、CAN 编码或控制逻辑正确。
