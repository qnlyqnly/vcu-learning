# 第21期：T-BOX 车速报文到云平台的离线验证练习

本项目是 CSDN 文章《从零搭建新能源汽车T-BOX通信测试台架——从硬件接线、CAN通信到云平台数据验证》的配套练习。

- CSDN 文章侧重台架组成、接线检查、CAN 发送、平台字段和升级任务的排查顺序。
- GitHub 配套侧重一条完全虚构的 `0x321` 教学帧、MATLAB 编解码、离线测试数据、参考曲线和台架记录模板。
- CSDN 正式文章：[https://blog.csdn.net/qian123456wang/article/details/172945694](https://blog.csdn.net/qian123456wang/article/details/172945694)

## 本项目只解决一个问题

在不连接真实 T-BOX、VCU 或云平台的情况下，怎样先把“车速目标值—CAN 两字节—独立解码结果—停发状态”核对清楚，再把同一套输入带到获授权的教学台架。

本项目不提供终端刷写、远程升级或真实平台操作，也不对应任何车型、终端型号或企业协议。

## 虚构教学协议

| 项目 | 教学定义 |
| --- | --- |
| CAN ID | 标准帧 `0x321` |
| DLC | 8 Byte |
| 车速位置 | Byte0～Byte1 |
| 字节序 | Intel 小端，Byte0 为低字节 |
| 精度 | `0.01 km/h/bit` |
| 偏移量 | `0 km/h` |
| 教学发送周期 | `100 ms` |

换算关系：

```text
raw = Byte0 + 256 × Byte1
speed_kmh = raw × 0.01
```

例如 36 km/h 对应 `raw = 3600 = 0x0E10`，小端数据区前两字节为 `10 0E`。

## 目录

```text
21-tbox-can-cloud-validation/
├── README.md
├── VALIDATION.md
├── data/
│   └── speed_test_cases.csv
├── matlab/
│   ├── decode_vehicle_speed.m
│   ├── encode_vehicle_speed.m
│   └── run_tbox_offline_checks.m
├── diagrams/
│   ├── reference_speed_curve.svg
│   └── tbox_validation_chain.mmd
└── docs/
    ├── run_guide.md
    └── bench_test_record_template.csv
```

## 三组离线测试

`data/speed_test_cases.csv` 包含：

1. 正常序列：`0 → 36 → 18 → 72 → 0 km/h`；
2. 反序测试：把 36 km/h 的 `10 0E` 改成 `0E 10`，按小端解码得到 `41.10 km/h`；
3. 停发测试：`frame_present = 0`，表示没有目标帧，不能把它当成持续收到 `0 km/h`。

参考曲线见 [reference_speed_curve.svg](diagrams/reference_speed_curve.svg)。曲线中的数值是模拟结果，不是云平台截图或硬件采样。

## MATLAB 运行

目标环境：MATLAB R2022b 或 R2024b，不需要 Simulink 或 Vehicle Network Toolbox。

在项目根目录执行：

```matlab
addpath("matlab");
report = run_tbox_offline_checks(pwd);
```

脚本将：

- 复算 5 个正常车速点；
- 用编码函数反查 Byte0、Byte1；
- 验证反序帧解码为 `41.10 km/h`；
- 验证停发状态没有被写成零车速；
- 在 `output/` 生成结果 CSV 和 PNG 曲线。

预期摘要：

```text
全部离线用例：7/7 一致
正常序列编解码：5/5 一致
反序测试：0E 10 -> 41.10 km/h
停发测试：未生成车速值
```

详细点击和运行步骤见 [run_guide.md](docs/run_guide.md)。

## 从离线练习进入台架

当获授权的独立低压教学台架可用时，复制 [bench_test_record_template.csv](docs/bench_test_record_template.csv)，逐段记录：

- 发送开始和结束时间；
- CAN 入口帧数与独立解码值；
- 终端当前生效的采集配置版本；
- 平台字段来源、首次匹配时间和结果；
- 0 km/h 与目标帧停发的不同表现。

只有实际执行后才能填写“硬件通过”或“平台通过”。

## 公开与保密边界

所有 CAN ID、字节、周期、终端别名和期望结果均为独立设计的模拟数据。本项目不包含公司或客户协议、真实终端编号、车辆标识、平台账号、内部截图、现场照片、升级包、日志或付费资料。

详细状态见 [VALIDATION.md](VALIDATION.md)。

