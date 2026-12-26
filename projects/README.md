# Projects · 原创动手实验

- [01 · Excel → DBC 入门](01-excel-to-dbc/)：从通信矩阵模板到 DBC 文本，附8项自动测试。

后续新项目会逐个增加，不提前创建空目录。

## 按期数阅读：01 → 02 → 03 → 04 → 05 → 06 → 07 → 08 → 09 → 10 → 11 → 12 → 13 → 15 → 16 → 17 → 18 → 19 → 20 → 21 → 22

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
- [17 · 汽车 ECU 标定：在线参数与二维 Map 的区别](automotive-electronics/17-ecu-calibration-online-map/) · [CSDN文章](https://blog.csdn.net/qian123456wang/article/details/172119907) · Excel 公式、样式与视觉检查通过；MATLAB、标定软件、ECU与实车未验证。
- [18 · 整车信号如何进入和离开VCU：DI、AI、CAN、DO与PWM](automotive-electronics/18-vcu-signal-input-output/) · [CSDN文章](https://blog.csdn.net/qian123456wang/article/details/172257209) · CSV静态一致性与SVG结构检查通过；MATLAB、硬件、CAN总线和实车未验证。
- [19 · 汽车UDS诊断全流程：寻址、多帧、响应、DTC与权限](diagnostics/19-uds-offline-response-analysis/) · [CSDN文章](https://blog.csdn.net/qian123456wang/article/details/172560161) · 独立参考计算与静态检查通过；MATLAB、MeCa、ECU、CAN总线和实车未验证。
- [20 · 汽车CAN总线通信异常分析：阻抗、终端与电磁干扰](can-tools/20-can-bus-abnormal-analysis/) · [CSDN文章](https://blog.csdn.net/qian123456wang/article/details/172691851) · Python独立参考计算与静态检查通过；MATLAB、仪器、台架和实车未验证。
- [21 · 从零搭建新能源汽车T-BOX通信测试台架](tbox/21-tbox-can-cloud-validation/) · [CSDN文章](https://blog.csdn.net/qian123456wang/article/details/172945694) · Python独立参考7/7通过且静态检查完成；MATLAB、CAN设备、T-BOX和云平台未实测。
- [22 · 新能源汽车升挡后，电机转速下降，车速为什么没降？一文读懂动力传动系统与 VCU 控制逻辑](vehicle-dynamics/22-shift-speed-validity/) · [CSDN文章](https://blog.csdn.net/qian123456wang/article/details/173044277) · 独立复算 14 组输入与预期值，MATLAB、MIL 和实车未验证。


## 汽车电子入门系列

- [汽车电子入门专题目录](automotive-electronics/)
- [第16期：从怀挡认识 ECU 接口与 CAN 通信](automotive-electronics/column-shifter-ecu-interfaces/)：虚构针脚表、教学 DBC、CAN 帧离线解码、AUTOSAR PPort/RPort 映射与 Vector 工具学习清单。[CSDN 正式文章](https://blog.csdn.net/qian123456wang/article/details/171851433?spm=1001.2014.3001.5501)。
- [第17期：在线标定参数与二维 Map 的区别](automotive-electronics/17-ecu-calibration-online-map/)：虚构 Excel 标定表、CSV 数据、MATLAB 完整性检查和操作清单。[CSDN 正式文章](https://blog.csdn.net/qian123456wang/article/details/172119907)。
- [第18期：VCU输入输出信号分类](automotive-electronics/18-vcu-signal-input-output/)：虚构DI、AI、CAN_RX、DO、PWM、CAN_TX信号清单、方向规则、MATLAB检查与流程图。[CSDN正式文章](https://blog.csdn.net/qian123456wang/article/details/172257209)。

## 分类入口

| 技术方向 | 已发布期数与项目 | 练习内容 |
| --- | --- | --- |
| [汽车电子入门 / ECU 接口](automotive-electronics/) | [第16期：怀挡与 ECU 接口](automotive-electronics/column-shifter-ecu-interfaces/)；[第17期：在线参数与二维 Map](automotive-electronics/17-ecu-calibration-online-map/)；[第18期：VCU输入输出信号](automotive-electronics/18-vcu-signal-input-output/) | ECU 接插件、电源与输入输出接口、CAN/LIN、CANoe、AUTOSAR 软件接口、在线单值参数与二维 Map 结构认知、VCU 输入输出方向、DI/AI/DO/PWM 与 CAN 收发分类。 |
| [CAN 与 DBC](can-dbc/) | [第01期：Excel → DBC](01-excel-to-dbc/)；[第02期：CAN 报文与 DBC](02-can-dbc-basics/)；[第03期：信号边界与高低字节](can-dbc/signal-boundaries/) | 通信矩阵、报文与信号定义、位运算和字节解析。 |
| [Simulink](simulink/) | [第04期：批量连接 Outport](simulink/batch-outports/)；[第05期：CAN Pack/Unpack 与信号路由](simulink/05-can-pack-unpack-routing/)；[第08期：CAN 通道批量修改](simulink/08-can-channel-batch-edit/)；[第12期：消抖与滤波](simulink/12-debounce-and-filtering/)；[第13期：RS 触发器与 ECU 信号整理](simulink/13-rs-flipflop-and-ecu-signal-organization/)；[第15期：MIL 自动化测试](simulink/15-mil-automation-from-manual-to-batch/) | 批量建模、CAN 收发与路由、通道修改、信号处理、状态保持和测试自动化。 |
| [CAN 工具](can-tools/) | [第06期：CAN 总线与常用工具](can-tools/06-can-bus-tools-practice/)；[第20期：CAN通信异常分层排查](can-tools/20-can-bus-abnormal-analysis/) | 终端电阻、单端反射、差分/共模、示波器、ZCANPRO、MeCa、VCU有效更新超时与走线/磁环对照记录。 |
| [AUTOSAR / DaVinci](autosar/) | [第07期：SWC 组件与端口连接](autosar/07-davinci-toolchain/)；[第09期：ARXML 导入与 Composition 模型](autosar/09-arxml-to-simulink-composition/) | SWC、Interface、PPort/RPort、数据访问、类型映射和模型生成。 |
| [车辆动力学 / 功率扭矩计算](vehicle-dynamics/) | [第10期：动力系统公式与 MATLAB 练习](vehicle-dynamics/10-vcu-powertrain-formulas/)<br>[第22期：动力传动与升挡控制](vehicle-dynamics/22-shift-speed-validity/) | 电池功率、扭矩与转速、轮端驱动力、坡度和整车加速度、轮胎周长与换挡期间的车速有效性。 |
| [VCU 控制策略](vehicle-control/) | [第11期：高压上电与预充](vehicle-control/11-vcu-hv-precharge/) | 高压上电、预充状态机、接触器命令与反馈、故障测试。 |
| [诊断 / UDS](diagnostics/) | [第19期：UDS响应判断与VIN多帧](diagnostics/19-uds-offline-response-analysis/) | CAN寻址、ISO-TP多帧、肯定/否定响应、ResponsePending、VIN解析和DTC状态位。 |
| [T-BOX / 车联网](tbox/) | [第21期：T-BOX车速报文到云平台验证](tbox/21-tbox-can-cloud-validation/) | 教学CAN帧、MATLAB小端编解码、正常/反序/停发测试、参考曲线和台架记录。 |

各项目的实际验证状态见对应项目 README 和验证记录。
