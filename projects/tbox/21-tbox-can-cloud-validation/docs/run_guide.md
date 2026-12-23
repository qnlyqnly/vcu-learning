# MATLAB 离线运行说明

## 环境

- MATLAB R2022b 或 R2024b；
- 不需要 Simulink；
- 不需要 Vehicle Network Toolbox；
- 不连接 USB-CAN、T-BOX 或云平台。

## 第一步：确认文件

进入 `21-tbox-can-cloud-validation`，确认能看到：

- `data/speed_test_cases.csv`；
- `matlab/decode_vehicle_speed.m`；
- `matlab/encode_vehicle_speed.m`；
- `matlab/run_tbox_offline_checks.m`。

## 第二步：把当前文件夹切到项目根目录

在 MATLAB 左侧“当前文件夹（Current Folder）”中进入本项目目录。命令行输入：

```matlab
pwd
```

输出路径的最后一级应为 `21-tbox-can-cloud-validation`。

## 第三步：运行全部检查

在命令行输入：

```matlab
addpath("matlab");
report = run_tbox_offline_checks(pwd);
```

正常时应看到 7/7、5/5、41.10 km/h 和“未生成车速值”。项目下会新增：

```text
output/
├── offline_check_results.csv
└── simulated_speed_curve.png
```

## 第四步：单独试一次编解码

编码 36 km/h：

```matlab
frame = encode_vehicle_speed(36);
dec2hex(frame)
```

前两行应分别显示 `10` 和 `0E`，其余字节为 `00`。

再解码：

```matlab
speed = decode_vehicle_speed(frame)
```

预期 `speed = 36`。

## 常见错误

| 现象 | 检查方法 |
| --- | --- |
| 找不到 CSV | 确认当前文件夹是项目根目录，不是 `matlab` 子目录 |
| 找不到函数 | 重新执行 `addpath("matlab")` |
| 36 解成 41.10 | 检查 Byte0、Byte1 是否从 `10 0E` 写成 `0E 10` |
| 停发用例得到 0 | 不要为 `frame_present = 0` 人工补 `00 00` |
| 没生成 PNG | 查看命令行首个报错；不要把静态 SVG 当作 MATLAB 实跑结果 |

