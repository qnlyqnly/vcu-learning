# Vector 工具学习路径：CANoe 与 DaVinci 各做什么

本文件是版本无关的学习清单，不是某一版本的逐按钮操作手册。菜单名称、授权、硬件支持和配置方式可能随 Vector 版本及项目环境变化。

## A. CANoe：观察和分析通信

### 真实网络/台架基本准备

1. 确认网络类型（CAN 或 CAN FD）、通道、比特率和终端电阻要求。
2. 确认 Vector VN 接口型号、通道分配和收发器配置。
3. 按硬件手册连接 CAN_H、CAN_L 和参考地；先确认接线与网络电气安全。
4. 在 CANoe 配置中选择正确硬件通道和比特率。
5. 加载经项目确认的 DBC。
6. 启动测量，先被动观察 Trace。
7. 需要看物理值时，再通过 Signal/Data/Graphics 等窗口观察 DBC 解码结果。
8. 保存日志，记录操作条件、时间和配置版本。

### 离线练习

- 可先使用本项目 `data/virtual_shifter_frames.csv` 学习原始字节到信号的解码。
- `examples/virtual_shifter.dbc` 是虚构教学 DBC；可在支持 DBC 的工具中尝试导入，但本项目没有声称已通过 CANoe/CANdb++ 实测。
- 不要把虚构 ID `0x321` 或 20 ms 周期带入真实车辆。

### 安全边界

初学时优先使用离线日志或隔离台架被动监听。不要在行驶车辆或未获批准的网络上主动发送挡位控制报文。

## B. DaVinci Developer Classic：设计软件组件接口

可重点认识：

- SWC：软件组件。
- Sender-Receiver Interface：数据接口。
- PPort / RPort：提供端口与需求端口。
- Composition：组件组合及连接关系。

练习时先看 `data/swc_port_mapping.csv`，确认每个 Interface 有一端 Provided 和一端 Required，且数据元素一致。

## C. DaVinci Configurator Classic：ECU 配置

通常用于 ECU 级 BSW、通信模块、RTE 等配置、验证和生成工作。具体模块与工作流取决于项目使用的 AUTOSAR 版本、供应商交付物和 Vector 工具版本。

不要把“在 Developer 中创建了 Port”说成“CAN 信号已经在实车 ECU 上完成通信映射”。真实集成还需要系统描述、ECU Extract、通信栈配置、信号映射、RTE 生成和集成验证等环节。

## 官方参考

- [Vector：DaVinci Developer Classic](https://www.vector.com/en/product/microsar-classic/davinci-developer-classic/)
- [Vector：DaVinci Configurator Classic](https://www.vector.com/en/product/microsar-classic/davinci-configurator-classic/)
- [Vector：CANoe 离线日志与信号分析](https://www.vector.com/en/business-unit/testing-validation-diagnostics/resources/canoe-quick-tip-evaluate-signal-and-frame-based-logging-data/)

以上来源用于核对工具分工，不构成本项目的工具运行或硬件测试记录。
