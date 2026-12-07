# 第16期 · 汽车电子入门系列：从怀挡认识 ECU 接口与 CAN 通信

> CSDN 配套项目。CSDN 正文负责概念讲解；本目录提供可独立检查的虚构接口表、示例 DBC、CAN 数据帧和 AUTOSAR Port 映射练习。
>
> **CSDN 正式文章：[阅读第16期文章](https://blog.csdn.net/qian123456wang/article/details/171851433?spm=1001.2014.3001.5501)。**

对应文章：《汽车电子基础：从怀挡认识 ECU 硬件接口、CAN 通信与 AUTOSAR 软件接口（结合 Vector）》。

## 本项目做什么

以电子怀挡为例，把“实物接口—CAN 报文—VCU 软件接口”串起来：

1. 看一份**虚构的**连接器针脚表示例，区分供电、地和 CAN_H/CAN_L。
2. 读一份**虚构的** DBC，理解挡位请求、有效性和故障标志如何映射到 CAN 数据字节。
3. 用 Python 标准库解析示例帧，生成解码结果 CSV。
4. 看一份 AUTOSAR Sender-Receiver Port 映射表，区分 PPort 与 RPort。
5. 对照 CANoe / DaVinci 的工作边界，知道实际项目中应该查哪些资料。

本项目不提供真实车型的怀挡协议、真实针脚定义、真实 CAN ID 或供应商数据。

## 学习链路

![接口层次](diagrams/interface_layers.svg)

![CAN 信号字节布局](diagrams/can_signal_byte0.svg)

![从 CAN 到应用 SWC 的简化链路](diagrams/can_to_swc.svg)

## 目录结构

| 路径 | 用途 |
| --- | --- |
| `data/virtual_connector_pinout.csv` | 虚构的怀挡连接器针脚表示例 |
| `data/virtual_shifter_frames.csv` | 虚构 CAN 数据帧，供离线解码 |
| `data/swc_port_mapping.csv` | AUTOSAR SWC、PPort、RPort 对应关系 |
| `examples/virtual_shifter.dbc` | 虚构教学 DBC |
| `scripts/decode_shifter_frames.py` | Python 标准库解码脚本 |
| `tools/check_examples.py` | 检查 DBC、CSV、针脚表和 Port 映射的一致性 |
| `docs/interface_layers.md` | 硬件、电气、通信和软件接口的区别 |
| `docs/vector_workflow.md` | CANoe 与 DaVinci 的学习/观察路径 |
| `exercises/README.md` | 分步骤练习 |
| `VALIDATION.md` | 验证范围和未验证事项 |

## 快速开始

需要 Python 3.9 或更高版本；不需要安装第三方 Python 包。

在项目根目录运行：

```bash
python tools/check_examples.py
python scripts/decode_shifter_frames.py
```

预期检查输出：

```text
PASS: virtual connector pinout contains 6 teaching-only entries
PASS: DBC definition matches the sample CAN frame layout
PASS: 7 virtual CAN frames decoded consistently
PASS: AUTOSAR PPort/RPort pairs use matching interfaces
LIMIT: these checks do not run CANoe, DaVinci, a real ECU, or a vehicle
```

解码结果写入 `outputs/decoded_frames.csv`。该文件由脚本生成，不需要提交为测试证据。

## 示例 DBC 的信号定义

本项目自行定义一个 8 字节教学报文：

- 示例 CAN ID：`0x321`（标准帧，虚构）
- 示例周期：20 ms（虚构）
- Byte 0 bit 0–2：`GearReq`
- Byte 0 bit 3：`GearValid`
- Byte 0 bit 4：`FaultFlag`
- Byte 0 bit 5–7：保留
- Byte 1–7：保留

`GearReq` 的教学编码：

| 原始值 | 示例含义 |
| ---: | --- |
| 0 | Invalid |
| 1 | P |
| 2 | R |
| 3 | N |
| 4 | D |
| 5–7 | Reserved |

例如，Byte 0 为 `0x0C` 时，低 3 bit 为 4（D 请求），bit 3 为 1（有效），bit 4 为 0（无故障）。这只是本仓库的虚构教学定义，不对应任何真实怀挡。

## 工具边界

- **CANoe**：用于连接兼容的 Vector 网络接口，观察 Trace、加载 DBC 解析信号，并开展网络仿真/测试。没有真实硬件时，也可以使用离线日志或仿真配置学习界面和数据分析。
- **DaVinci Developer Classic**：主要用于 AUTOSAR Classic 软件组件、Port、Interface、Composition 等设计。
- **DaVinci Configurator Classic**：主要用于 ECU 级基础软件及相关配置、验证和生成工作。实际分工受工具版本、项目配置和 OEM 工作流影响。
- DBC 与 AUTOSAR ARXML 是不同类型的描述文件，不能把 DBC 加载到 DaVinci 后就视为完成 SWC/RTE 配置。
- CANoe 报文解析成功不代表 RTE / SWC 已集成完成。

## 验证边界

- Python 检查只验证本项目虚构 CSV、DBC 字段约定和示例解码逻辑。
- 未连接 Vector VN 硬件，未在 CANoe 中导入 DBC 或连接实车/台架。
- 未在 DaVinci Developer / Configurator 中创建或生成真实工程。
- 未运行 MATLAB、Simulink、MIL、SIL、PIL、HIL 或实车测试。
- 本项目不是可直接用于量产车辆的换挡控制方案。

## 与 CSDN 的分工

- **CSDN**：解释 ECU 接口、怀挡工作原理、CAN/LIN、CANoe 和 DaVinci 的概念。
- **GitHub**：提供可检查的虚构针脚表、DBC、CAN 帧、离线解码脚本和 AUTOSAR Port 映射练习。

[返回项目目录](../README.md) · [返回仓库首页](../../../README.md)
