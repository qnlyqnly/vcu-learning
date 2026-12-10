# 第17期：在线标定参数与二维 Map 的区别

本项目是 CSDN 文章《汽车 ECU 标定是什么？在线参数与 Map 标定的区别详解》的配套练习。

- CSDN 文章负责解释工程背景、概念和常见误区。
- GitHub 配套负责提供可打开、可修改、可检查的虚构教学资产。
- CSDN 正式文章：[https://blog.csdn.net/qian123456wang/article/details/172119907](https://blog.csdn.net/qian123456wang/article/details/172119907)

## 本期只解决一个问题

怎样从表格结构上分清：

1. 一个在线标定参数只有一个当前设定值；
2. 一个二维 Map 由横轴、纵轴和一组网格值组成。

本期不连接 A2L、标定上位机、ECU 或实车，也不评价任何控制策略的效果。

## 目录

```text
17-ecu-calibration-online-map/
├── README.md
├── VALIDATION.md
├── templates/
│   └── ECU标定_在线参数与Map虚构示例.xlsx
├── data/
│   ├── online_parameters.csv
│   └── map_values.csv
├── matlab/
│   └── check_calibration_demo.m
└── docs/
    └── operation_checklist.md
```

## 环境

- Excel 或 WPS：用于打开工作簿、修改黄色单元格并观察公式结果。
- MATLAB R2022b / R2024b：用于运行可选检查脚本。

工作簿已经完成静态检查和公式检查；MATLAB 脚本尚未在 R2022b 或 R2024b 中实际运行。

## 从 Excel 开始

1. 打开 `templates/ECU标定_在线参数与Map虚构示例.xlsx`。
2. 先看“使用说明”工作表。
3. 打开“在线标定”工作表，只修改黄色的“示例设定值”。
4. 观察“范围检查”是否显示“范围内”或“超范围”。
5. 打开“Map标定”工作表，先找到横轴、纵轴，再看黄色网格。
6. 修改一个黄色网格值，确认网格仍然完整。

注意：数值在范围内、网格已经填满，只能说明表格的基本检查通过，不能说明标定效果、稳定性或实车安全已经验证。

## 可选：用 MATLAB 检查

在项目根目录执行：

```matlab
addpath('matlab');
report = check_calibration_demo("templates/ECU标定_在线参数与Map虚构示例.xlsx");
```

预期检查内容：

- 读到 6 个在线标定参数；
- 6 个示例设定值均位于各自上下限之间；
- 读到 5 × 6，共 30 个 Map 网格值；
- 网格中没有空值、`NaN` 或无穷大。

## 数据来源与公开边界

工作簿、CSV、参数名、单位、范围和数值均为独立设计的虚构教学数据，不对应任何公司、客户、车型、控制器或供应商产品。

本项目不包含：

- 公司或客户的标定参数、A2L、HEX、S19、模型和脚本；
- 真实 ECU 的地址、测量量、内部变量或日志；
- 付费课程的课件、视频、源码或模型；
- 真实标定软件连接、ECU 下载或实车测试结果。

详细验证状态见 [VALIDATION.md](VALIDATION.md)。
