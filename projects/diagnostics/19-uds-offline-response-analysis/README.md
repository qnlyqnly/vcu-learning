# 第19期：UDS 响应离线判断与 VIN 多帧重组

本项目是 CSDN 文章《汽车 UDS 诊断全流程：从 CAN 寻址、多帧传输到读故障码、权限判断与测试验证》的配套练习。

- CSDN 文章侧重诊断链路、MeCa UDSTool 界面、UDS 服务和工程判断。
- GitHub 配套侧重可重复检查的虚构报文、MATLAB 离线脚本和手工判读清单。
- CSDN 正式文章：[https://blog.csdn.net/qian123456wang/article/details/172560161](https://blog.csdn.net/qian123456wang/article/details/172560161)

## 本项目只解决一个问题

拿到一组 UDS 请求和响应后，怎样离线判断它属于：

1. 肯定响应；
2. 最终否定响应；
3. `0x78 ResponsePending`，需要继续等待；
4. 当前观察窗口内没有响应。

在此基础上，再用同一组虚构数据完成一次 VIN 的 ISO-TP 多帧重组，并核对 DTC 状态字节中的 Bit3 和 Bit0。

本项目不连接真实 ECU，不使用公司诊断地址、VIN、DTC 或日志。

## 目录

```text
19-uds-offline-response-analysis/
├── README.md
├── VALIDATION.md
├── data/
│   ├── response_cases.csv
│   ├── vin_multiframe_frames.csv
│   ├── expected_results.csv
│   └── dtc_status_cases.csv
├── matlab/
│   └── run_uds_offline_checks.m
├── docs/
│   └── manual_checklist.md
└── diagrams/
    └── uds_response_decision.mmd
```

## 先手工判断一条响应

以请求 `22 F2 B0`、响应 `7F 22 34` 为例：

| 字节 | 数值 | 含义 |
| --- | --- | --- |
| Byte 0 | `7F` | 否定响应标识 |
| Byte 1 | `22` | 原请求服务 SID |
| Byte 2 | `34` | NRC：需要身份认证 |

因此，本例属于“最终否定响应”，不应当判成 CAN 完全不通，也不应当判成 `0x78` 等待状态。

完整手工顺序见 `docs/manual_checklist.md`。

## MATLAB 离线复现

目标环境：MATLAB R2022b 或 R2024b，不需要 Simulink。

在项目根目录执行：

```matlab
addpath("matlab");
report = run_uds_offline_checks(pwd);
```

脚本将执行：

- 6 组响应类型分类；
- 肯定响应 SID 与请求 SID 的 `+0x40` 关系检查；
- 否定响应中原请求 SID 的回显检查；
- `0x78` 与最终否定响应的区分；
- 20 Byte UDS 应用层数据重组；
- 虚构 VIN `TESTVNA1234567890` 的 ASCII 解析；
- DTC 状态字节 Bit3（ConfirmedDTC）和 Bit0（TestFailed）核对。

预期输出摘要：

```text
响应分类：6/6 一致
ISO-TP应用层长度：20 Byte
VIN：TESTVNA1234567890
DTC状态位：4/4 一致
```

MATLAB 脚本尚未在 R2022b 或 R2024b 中实际运行。

## 如何理解结果边界

- `positive` 只说明 SID 关系符合本练习，业务数据仍需单独核对。
- `pending` 表示收到 `7F + 原SID + 78`，应按项目时序继续等待最终响应。
- `no_response` 只表示当前记录中没有响应，不能直接推断 ECU 主动拒绝。
- VIN 重组成功只说明虚构帧顺序和长度一致，不代表真实车辆 VIN 已读取成功。

## 公开与保密边界

所有 CAN ID、DID、VIN、DTC、请求、响应和期望结果均为独立设计的虚构教学数据。

本项目不包含：

- 公司或客户的诊断规范、真实地址、VIN、DTC 和原始日志；
- MeCa 内部配置、Seed/Key 算法、密钥或刷写数据；
- 车辆照片、人物手部、内部界面截图或付费课程资料；
- 已完成 ECU、台架、HIL 或实车验证的声明。

详细验证状态见 [VALIDATION.md](VALIDATION.md)。
