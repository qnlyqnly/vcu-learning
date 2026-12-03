# Simulink · 建模与结构检查练习

这里按Simulink主题整理独立教学实验，从建块、命名和连线，逐步练习配置与检查。

## 已发布练习

| 主题 | 配套内容 | 验证状态 |
| --- | --- | --- |
| [第04期：一个模块50路Outport，批量创建、命名和连接](batch-outports/) | 5路入门、50路模拟子系统、统一配置、显式端口映射、结构检查与8关排错练习 | 已人工阅读代码与说明；MATLAB/Simulink实机验证尚未完成 |
| [第05期：CAN Pack、CAN Unpack、From 和 Goto](05-can-pack-unpack-routing/) | 虚构DBC、三组报文、信号流向图、搭建练习与标签名称初筛 | MATLAB与CAN Pack/Unpack尚未实测；[CSDN第05期](https://blog.csdn.net/qian123456wang/article/details/169555029) |
| [第08期：CAN 通道批量修改](08-can-channel-batch-edit/) | 三种方法、MATLAB映射脚本、虚构模块表与参数复读清单 | 静态核对；MATLAB执行与模型验证待完成；[CSDN第08期](https://blog.csdn.net/qian123456wang/article/details/170195987) |
| [第12期：Simulink 消抖与滤波对比实战](https://blog.csdn.net/qian123456wang/article/details/171094467?spm=1001.2014.3001.5501) | 开关量连续稳定样本消抖、一阶离散低通IIR、官方 Stateflow/FIR 模型学习入口、10项 MATLAB 断言与5张软件界面风格示意图 | Python独立参考检查通过；MATLAB/Simulink/Stateflow未实测 |
| [第13期：RS触发器与多ECU CAN信号转发](13-rs-flipflop-and-ecu-signal-organization/) | RS状态参考、类型转换、11路虚构信号分类、手动封装练习与八张原创教学示意图 | Python独立参考与CSV检查通过；MATLAB/Simulink未实测；[CSDN第13期](https://blog.csdn.net/qian123456wang/article/details/171372527) |
| [第15期：从手动到自动——Simulink MIL自动化测试实战](15-mil-automation-from-manual-to-batch/) | MATLAB参考逻辑、四阶段测试工况、MATLAB自动化运行脚本、Test Assessment结果读取、Excel报告模板和九张原创配图 | 静态审核完成；MATLAB参考检查与Simulink MIL均待本机验证；[CSDN第15期](https://blog.csdn.net/qian123456wang/article/details/171768598) |

第08期先阅读本期README，再运行独立表格映射示例；下方5路/50路步骤对应第04期。

第15期先在本期根目录执行 `addpath('matlab'); run_reference_demo` 检查参考逻辑与数据，再按[本期操作说明](15-mil-automation-from-manual-to-batch/exercises/README.md)手动运行本机已有模型 / Harness，之后尝试脚本运行、AssessmentSet汇总与Excel导出。参考检查不等于MIL通过，仓库不包含已验证的SLX。

## 怎样使用

[第12期实验与配图](12-debounce-and-filtering/)包含开关消抖和连续数值滤波两个独立实验。自制示例只需要基础 MATLAB，官方 Basic Filter 的 FIR 示例需要 Simulink 和 DSP System Toolbox。

1. 先读本期README，下载本期全部.m文件到独立练习文件夹。
2. 先完成5路入门，再运行50路示例。
3. 按practice.md修改配置、主动制造错接，观察检查器的反应。
4. 将真实运行版本、报错与结果填入VALIDATION.md。

CSDN第04期对应Outport批量建模主题，文章讲操作思路，本目录提供代码和实验。[阅读CSDN第04期文章](https://blog.csdn.net/qian123456wang/article/details/169361654?spm=1001.2014.3001.5502)。信号与模型均为虚构教学设计。

[返回仓库首页](../../README.md)
