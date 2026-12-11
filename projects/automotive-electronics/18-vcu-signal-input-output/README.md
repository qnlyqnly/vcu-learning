# 第18期：VCU 输入输出信号分类练习

本项目是 CSDN 文章《汽车电子：整车信号是如何进入VCU，又如何被VCU控制的？——从DI、AI、CAN到DO、PWM，理解整车控制器的信号交互》的配套练习。

- CSDN 文章负责解释整车信号如何进入和离开 VCU。
- GitHub 配套负责提供一份可以逐行检查的虚构信号清单、接口规则和 MATLAB 检查脚本。
- CSDN 正式文章：[https://blog.csdn.net/qian123456wang/article/details/172257209](https://blog.csdn.net/qian123456wang/article/details/172257209)

## 本期只解决一个问题

看到一个整车信号时，怎样判断它是：

- 通过 DI、AI 或 CAN 接收进入 VCU；
- 还是通过 DO、PWM 或 CAN 发送离开 VCU。

本期不讨论复杂控制策略，也不对应任何真实车型针脚、报文或控制器参数。

## 六类接口先记住方向

| 接口类型 | 相对 VCU 的方向 | 最简单的理解 |
| --- | --- | --- |
| DI | 输入 | VCU 读取开关量 |
| AI | 输入 | VCU 读取连续电压或模拟量 |
| CAN_RX | 输入 | VCU 从 CAN 总线接收其他 ECU 的信号 |
| DO | 输出 | VCU 输出开关控制 |
| PWM | 输出 | VCU 用占空比调节执行器 |
| CAN_TX | 输出 | VCU 把请求或状态发送给其他 ECU |

这里的“输入”和“输出”始终以 VCU 为观察中心。

## 目录

```text
18-vcu-signal-input-output/
├── README.md
├── VALIDATION.md
├── data/
│   ├── interface_rules.csv
│   └── io_signal_catalog.csv
├── diagrams/
│   └── vcu_signal_flow.svg
├── docs/
│   └── operation_checklist.md
└── matlab/
    └── check_io_signal_catalog.m
```

## 从信号清单开始

打开 `data/io_signal_catalog.csv`，按下面顺序检查每一行：

1. 看 `direction`：相对 VCU 是“输入”还是“输出”。
2. 看 `interface_type`：属于 DI、AI、CAN_RX、DO、PWM 或 CAN_TX。
3. 看 `external_device`：信号来自谁，或者发给谁。
4. 看 `minimum`、`maximum` 和 `sample_value`：示例值是否在虚构范围内。
5. 对照 `data/interface_rules.csv`，检查接口类型和方向是否匹配。

信号关系图见 `diagrams/vcu_signal_flow.svg`。

## 可选：用 MATLAB 检查

环境目标：MATLAB R2022b 或 R2024b，不需要 Simulink。

在项目根目录执行：

```matlab
addpath("matlab");
summary = check_io_signal_catalog( ...
    "data/io_signal_catalog.csv", ...
    "data/interface_rules.csv");
```

预期结果：

- 读到 12 条虚构信号；
- 六类接口各有 2 条信号；
- 所有接口类型与输入/输出方向一致；
- 变量名没有重复；
- 所有示例值位于各自虚构范围内。

MATLAB 脚本尚未在 R2022b 或 R2024b 中实际运行。

## 公开边界

全部信号名称、设备名称、数值范围和示例值均为独立设计的虚构教学数据。

本项目不包含：

- 公司或客户的低压原理图、针脚表、通信协议和 DBC；
- 真实 VCU 模型、变量地址、标定参数、CAN ID 或报文数据；
- 内部截图、日志、现场照片或付费课程资产；
- 已完成硬件接线、台架、CAN 总线或实车验证的声明。

详细状态见 [VALIDATION.md](VALIDATION.md)。
