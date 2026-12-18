# 第20期：CAN 通信异常分层排查离线练习

本项目是 CSDN 文章《汽车 CAN 总线通信异常分析：从阻抗匹配、终端电阻到电磁干扰抑制》的配套练习。

- CSDN 文章侧重解释反射、共模干扰、错误帧与 VCU 超时之间的工程关系。
- GitHub 配套提供一组可逐项复算的虚构数据、MATLAB 检查脚本和排查记录表。
- CSDN 正式文章：[https://blog.csdn.net/qian123456wang/article/details/172691851](https://blog.csdn.net/qian123456wang/article/details/172691851)

## 本项目只解决一个问题

当“断电测得约 60 Ω、分析仪也能看到报文，但 VCU 仍偶发超时”时，怎样把以下四类判断分开：

1. 断电电阻是否符合预期；
2. 单个物理末端的反射系数是否合理；
3. CAN_H、CAN_L 的差分与共模量是否被混淆；
4. 报文到达是否真的刷新了 VCU 的“最后一次有效更新”时间。

本项目不连接车辆或控制器。全部数值都是独立设计的模拟值，只用于学习计算和记录方法。

## 目录

```text
20-can-bus-abnormal-analysis/
├── README.md
├── VALIDATION.md
├── data/
│   ├── termination_parallel_cases.csv
│   ├── reflection_cases.csv
│   ├── differential_common_mode_cases.csv
│   ├── vcu_valid_update_timeline.csv
│   └── route_ferrite_comparison.csv
├── matlab/
│   └── run_can_abnormal_checks.m
├── docs/
│   └── troubleshooting_checklist.md
└── diagrams/
    └── diagnostic_layers.mmd
```

## 先分清两个“60 Ω”

断电后从 CAN_H 到 CAN_L 测到的总线等效电阻，按并联计算：

```text
R_eq = 1 / (1/R1 + 1/R2 + ...)
```

两只 120 Ω 终端并联得到 60 Ω。这是静态通路的等效结果，不等于行波到达某个末端时看到的负载一定是 60 Ω。

单个末端第一次反射的电压反射系数是：

```text
Gamma = (Z_load - Z0) / (Z_load + Z0)
```

在 `Z0 = 120 Ω` 的虚构练习中：末端负载为 120 Ω 时 `Gamma = 0`；末端负载为 60 Ω 时 `Gamma = -1/3`；开路时 `Gamma = +1`。所以“总线断电测得 60 Ω”和“某个末端负载 60 Ω”回答的是不同问题。

## 差分量和共模量

每一行电压数据按以下纯文本公式复算：

```text
Vdiff = CAN_H - CAN_L
Vcm   = (CAN_H + CAN_L) / 2
```

`data/differential_common_mode_cases.csv` 中包含正常显性位、两根线同向抬高、非对称干扰等虚构情况。共模发生变化时，差分量不一定变化；非对称耦合则可能同时改变两者。

## VCU 有效更新超时

`data/vcu_valid_update_timeline.csv` 约定：

- 标称报文周期为 20 ms；
- VCU 每 10 ms 检查一次；
- 只有 `frame_arrived = 1` 且 `data_valid = 1` 才刷新最后有效时间；
- 距最后一次有效更新达到 100 ms 时，`timeout = 1`；
- 这些门限仅为模拟值，不对应任何真实项目。

因此，“总线上出现一帧”不一定等于“VCU 接受并刷新了该帧”。

## 走线与磁环对照记录

`data/route_ferrite_comparison.csv` 给出 A、B、C、D 四组模拟记录：

- A：原走线，不加磁环；
- B：只调整走线；
- C：只加磁环；
- D：调整走线并加磁环。

表内的错误帧数、共模峰峰值、有效更新数和超时次数均为虚构值。它们只演示“每次只改变一个主要变量并完整记录”的方法，不能证明某种磁环或走线方案在真实车辆上有效。

## MATLAB 离线复现

目标环境：MATLAB R2022b 或 R2024b，不需要 Simulink。

在项目根目录执行：

```matlab
addpath("matlab");
report = run_can_abnormal_checks(pwd);
```

预期摘要：

```text
终端并联计算：4/4 一致
反射系数计算：5/5 一致
差分/共模计算：4/4 一致
VCU有效更新超时：15/15 一致
走线/磁环对照组：A/B/C/D 齐全
```

MATLAB 脚本尚未在 R2022b 或 R2024b 中实际运行。

## 公开与保密边界

本项目不包含真实 CAN ID、车型、控制器地址、通信矩阵、波形、现场日志、车辆照片、客户参数、内部模型或付费资料。详细状态见 [VALIDATION.md](VALIDATION.md)。

