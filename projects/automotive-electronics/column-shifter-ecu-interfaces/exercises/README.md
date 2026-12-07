# 动手练习：从虚构怀挡接口表到 VCU 软件端口

所有数据均为本仓库独立设计的虚构教学数据。禁止用 `virtual_connector_pinout.csv` 直接接线。

## 练习 1：读针脚表

打开 `data/virtual_connector_pinout.csv`：

1. 找出供电、地、CAN_H、CAN_L 和屏蔽端。
2. 说明为什么仅凭针脚名称还不能直接接线。
3. 列出真实项目还需要向供应商索取的资料：连接器型号、端子视图方向、电压范围、保险要求、线束定义和屏蔽接地要求。

## 练习 2：读 DBC

打开 `examples/virtual_shifter.dbc`：

1. 找到 `BO_ 801 GearRequest`。
2. 找出三个信号的起始位和长度。
3. 解释 `GearReq` 为什么占 Byte 0 的 bit 0–2。
4. 根据 `VAL_` 定义读出 P/R/N/D 的虚构编码。
5. 说明 DBC 与供应商通信协议、接插件针脚表的区别。

## 练习 3：运行离线解码

在项目根目录执行：

```bash
python tools/check_examples.py
python scripts/decode_shifter_frames.py
```

打开 `outputs/decoded_frames.csv`，检查 P/R/N/D、无效标志、故障标志和保留编码是否正确。

## 练习 4：理解 PPort 与 RPort

打开 `data/swc_port_mapping.csv`：

1. 找出提供 `GearReq` 的 PPort。
2. 找出接收 `GearReq` 的 RPort。
3. 确认两端使用相同的 Interface 和 Data Element。
4. 解释为什么 `P_GearReq` 与 `R_GearReq` 不是物理针脚。

## 练习 5：工具分工

对照 `docs/vector_workflow.md`，回答：

- CANoe 的 Trace 窗口观察什么？
- DBC 在 CANoe 中起什么作用？
- DaVinci Developer 与 Configurator 的主要工作有什么区别？
- 为什么 CANoe 中看到报文，不代表 VCU 应用 SWC 已经正确收到信号？

## 自测题

1. ECU 的 Pin Definition 表和 DBC 文件分别解决什么问题？
2. CAN_H 与 CAN_L 是不是分别传输两个不同的信号数据？
3. 一个 SWC 的 RPort 接收 `GearReq`，另一 SWC 的 PPort 提供 `GearReq`，两端应如何匹配？
