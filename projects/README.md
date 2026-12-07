# Projects · 原创动手实验

- [01 · Excel → DBC 入门](01-excel-to-dbc/)：从通信矩阵模板到 DBC 文本，附8项自动测试。

后续新项目会逐个增加，不提前创建空目录。

## 按期数阅读：01 → 02 → 03 → 04 → 05 → 06 → 07 → 08 → 09 → 10 → 11 → 12 → 13 → 15 → 16

- [02 · CAN报文与DBC](02-can-dbc-basics/)
- [03 · 信号边界与高低字节](can-dbc/signal-boundaries/)
- [04 · 批量创建和连接Outport](simulink/batch-outports/)
- [05 · CAN Pack、Unpack、From和Goto](simulink/05-can-pack-unpack-routing/)
- [06 · CAN总线、终端电阻与常用工具](can-tools/06-can-bus-tools-practice/) · [CSDN文章](https://blog.csdn.net/qian123456wang/article/details/170033630)
- [07 · Vector DaVinci：SWC、Interface、Port与组件连接](autosar/07-davinci-toolchain/) · [CSDN文章](https://blog.csdn.net/qian123456wang/article/details/170187339)
- [08 · Simulink CAN通道批量修改](simulink/08-can-channel-batch-edit/) · [CSDN文章](https://blog.csdn.net/qian123456wang/article/details/170195987)
- [09 · AUTOSAR ARXML 导入与 Simulink Composition 模型生成](autosar/09-arxml-to-simulink-composition/) · [CSDN文章](https://blog.csdn.net/qian123456wang/article/details/170491918?spm=1001.2014.3001.5501)
- [10 · VCU动力系统公式与MATLAB数值练习](vehicle-dynamics/10-vcu-powertrain-formulas/) · [CSDN文章](https://blog.csdn.net/qian123456wang/article/details/170698701)
- [11 · VCU高压上电与预充：MATLAB离线仿真及故障测试](vehicle-control/11-vcu-hv-precharge/) · [CSDN文章](https://blog.csdn.net/qian123456wang/article/details/171017310) · Python独立参考14组通过；MATLAB/Simulink未实测。
- [12 · 汽车电子：Simulink 消抖与滤波对比实战](simulink/12-debounce-and-filtering/) · [CSDN文章](https://blog.csdn.net/qian123456wang/article/details/171094467?spm=1001.2014.3001.5501) · Python参考检查通过；MATLAB/Simulink/Stateflow待实测。
- [13 · RS触发器与多ECU CAN信号转发](simulink/13-rs-flipflop-and-ecu-signal-organization/) · [CSDN文章](https://blog.csdn.net/qian123456wang/article/details/171372527)（模型内信号整理；MATLAB/Simulink未实测）
- [15 · 从手动到自动：Simulink MIL自动化测试](simulink/15-mil-automation-from-manual-to-batch/) · [CSDN文章](https://blog.csdn.net/qian123456wang/article/details/171768598) · 静态审核完成；MATLAB参考检查与Simulink MIL均待本机验证。
- [16 · 汽车电子基础：从怀挡认识 ECU 硬件接口、CAN 通信与 AUTOSAR 软件接口（结合 Vector）](automotive-electronics/column-shifter-ecu-interfaces/) · [CSDN文章](https://blog.csdn.net/qian123456wang/article/details/171851433?spm=1001.2014.3001.5501) · Python 一致性检查通过，7条虚构帧解码核对通过；CANoe / DaVinci / 实车未实测。


## 汽车电子入门系列

- [汽车电子入门专题目录](automotive-electronics/)
- [第16期：从怀挡认识 ECU 接口与 CAN 通信](automotive-electronics/column-shifter-ecu-interfaces/)：虚构针脚表、教学 DBC、CAN 帧离线解码、AUTOSAR PPort/RPort 映射与 Vector 工具学习清单。[CSDN 正式文章](https://blog.csdn.net/qian123456wang/article/details/171851433?spm=1001.2014.3001.5501)。

## 分类入口

- [CAN与DBC](can-dbc/)
- [Simulink](simulink/)
- [CAN工具](can-tools/)：终端电阻、示波器、ZCANPRO与MeCa。
- [AUTOSAR / DaVinci](autosar/)：第07期组件连接与第09期ARXML导入、Composition模型生成练习。


- [车辆动力学 / 功率扭矩](vehicle-dynamics/)：第10期基础计算和MATLAB独立练习。
- [VCU控制策略](vehicle-control/)：第11期起的高压上电、接触器反馈、离线仿真与故障测试。
