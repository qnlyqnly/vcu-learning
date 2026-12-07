# 接口分层：不要把插头、CAN 与 SWC Port 混为一谈

## 1. 物理接口

连接器、端子、针脚和线束解决“设备怎样接起来”。

针脚表至少需要核对：连接器视图方向、针脚编号、端子型号、线径/线色要求、屏蔽与搭铁方式。不要只凭照片或线色接线。

## 2. 电气接口

电源、地、数字量输入/输出、模拟量输入/输出和 PWM 描述电气功能。

- KL30 / KL15 / KL31 是常见端子标识，不意味着每个 ECU 都采用相同供电拓扑。
- DI/DO/AI/AO 是功能类别，实际电压范围、输入阻抗、驱动能力和保护要求必须查硬件规格。
- PWM 是脉冲信号形式，不能简单等同于模拟量输出。

## 3. 通信接口

CAN_H/CAN_L 是 CAN 差分总线的两根信号线。CAN 报文 ID、DLC、数据字节和信号定义属于通信描述层面的内容。LIN 是另一种车载网络，物理层和通信调度方式不同。

DBC 用于描述 CAN 网络中的报文和信号；它不等于接插件针脚表，也不等于 AUTOSAR ARXML。

## 4. 软件接口

AUTOSAR Classic 中，SWC 可以通过 Port 和 Interface 交换数据。Sender-Receiver 通信常见：

- PPort：提供数据的一端。
- RPort：需要数据的一端。
- Sender-Receiver Interface：定义数据元素和数据类型。

软件 Port 不是 ECU 插头针脚，也不是 CAN_H/CAN_L。

## 5. 对照本项目

- `data/virtual_connector_pinout.csv`：仅练习物理/电气接口表的阅读。
- `examples/virtual_shifter.dbc`：练习 CAN 报文与信号的关系。
- `data/swc_port_mapping.csv`：练习 AUTOSAR PPort/RPort 对接。
