# 验证记录与边界

## 2026-12-07 发布审核实际执行的检查

发布审核环境使用 Python 3.12.16，在项目根目录实际运行了：

```bash
python tools/check_examples.py
python scripts/decode_shifter_frames.py
```

检查器实际输出：

```text
PASS: virtual connector pinout contains 6 teaching-only entries
PASS: DBC definition matches the sample CAN frame layout
PASS: 7 virtual CAN frames decoded consistently
PASS: AUTOSAR PPort/RPort pairs use matching interfaces
LIMIT: these checks do not run CANoe, DaVinci, a real ECU, or a vehicle
```

解码脚本实际生成了 `outputs/decoded_frames.csv`，包含7条虚构教学帧的解码结果（不含表头）。已核对 P/R/N/D、无效信号、故障标志和保留编码；生成结果不提交到仓库。

发布审核另已核对：README 三个 SVG 相对链接、SVG XML 格式、针脚表每行的“虚构教学示例_禁止接线”标记，以及 DBC、CSV、脚本和 Port 映射的一致性。Python 缓存和解码输出由项目内 `.gitignore` 排除。

## 验证状态

| 项目 | 状态 | 说明 |
| --- | --- | --- |
| CSV 字段与虚构针脚表 | Python 检查通过 | 不可用于真实接线 |
| DBC 关键定义与样例帧 | Python 静态一致性检查通过 | 未在 CANoe/CANdb++ 导入实测 |
| Python 离线解码 | Python 3.12.16 实际运行通过 | 仅覆盖本项目自定义的 Byte 0 位定义 |
| PPort/RPort 对接关系 | Python 检查通过 | 不是 DaVinci 工程或 ARXML |
| CANoe 实际硬件通信 | 未验证 | 未连接 VN 硬件或实车/台架 |
| DaVinci 工程配置/代码生成 | 未验证 | 未创建真实工程 |
| MATLAB/Simulink/MIL/SIL/HIL | 不属于本项目验证范围 | 不声称通过 |

## 重要限制

- CAN ID `0x321`、20 ms 周期、针脚号、信号编码均为虚构教学值。
- 不包含真实怀挡型号、供应商协议、客户资料或公司内部模型。
- Python 检查通过不等于 DBC 已被 Vector 工具导入，也不等于真实 ECU 通信正常。
- DBC 与 AUTOSAR ARXML 不是同一种文件；CANoe 报文解析成功不代表 RTE / SWC 已集成完成。
- 未运行 MATLAB、Simulink、MIL、SIL、PIL、HIL 或实车测试。
- 本项目不构成真实车辆换挡控制策略或安全验证结论。
