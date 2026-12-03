# 第15期 GitHub 索引更新建议

目标仓库：`qnlyqnly/vcu-learning`  
目标分支：`main`  
本期目录：`projects/simulink/15-mil-automation-from-manual-to-batch/`  
CSDN：https://blog.csdn.net/qian123456wang/article/details/171768598

## 更新原则

- 先读取 main 最新版本，再做最小增量修改。
- 保留 01～13 期全部已有条目和原文，不重写旧索引。
- 本次只新增第15期，不创建不存在的第14期 GitHub 目录。
- 根 README、`projects/README.md`、`projects/simulink/README.md` 三处都要增加本期入口。
- 验证状态写清：MATLAB 数据检查脚本已提供、待用户本机运行；Simulink MIL 待本机真实模型验证。

## 根目录 README.md

在第13期之后新增：

```markdown
| **15** | 从手动到自动：Simulink MIL 自动化测试——批量执行、自动判定与 Excel 报告生成 | [阅读文章](https://blog.csdn.net/qian123456wang/article/details/171768598) | [MIL 自动化测试练习](projects/simulink/15-mil-automation-from-manual-to-batch/) | MATLAB数据检查脚本已提供；Simulink MIL待本机验证 |
```

在“新手推荐顺序”中增加：

```markdown
15. **第15期：从手动运行走向脚本批量测试。** 先检查测试输入与断言，再使用 MATLAB 脚本运行本机已有模型、读取 AssessmentSet 并导出报告；重复运行不等于不同工况覆盖。
```

在 Simulink 分类入口中增加本期链接。

若根 README 的期数范围有硬编码且不连续，改为“详见下方已整理项目”，不要为了连续而虚构第14期 GitHub 项目。

## projects/README.md

在第13期之后增加：

```markdown
- [15 · 从手动到自动：Simulink MIL 批量执行与自动判定](simulink/15-mil-automation-from-manual-to-batch/) · [CSDN文章](https://blog.csdn.net/qian123456wang/article/details/171768598) · MATLAB数据检查脚本已提供；Simulink MIL待本机验证。
```

保留原有项目行，不创建不存在的第14期目录。

## projects/simulink/README.md

在“已发布练习”表格末尾增加：

```markdown
| [第15期：从手动到自动——Simulink MIL 自动化测试实战](15-mil-automation-from-manual-to-batch/) | 四阶段教学工况、MATLAB参考逻辑与数据检查、批量运行脚本模板、Excel报告模板和九张原创示意图 | MATLAB数据检查待本机执行；Simulink MIL待本机验证；[CSDN第15期](https://blog.csdn.net/qian123456wang/article/details/171768598) |
```

在使用说明中补充：先运行 `addpath('matlab'); run_reference_demo` 检查数据，再按本期 `exercises/README.md` 连接本机已有模型 / Harness；不要声称仓库内包含已验证 `.slx`。
