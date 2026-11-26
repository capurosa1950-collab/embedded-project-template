# AGENTS.md - 项目级 AI 工作引导与规范

> 本文件位于项目根目录，任何支持规则发现的 AI 编程助手（Antigravity, Cursor, Claude Code, Copilot）打开本项目时都会自动读取本指令。

---

## 1. 优先读取全局知识库记忆
在修改代码、分析电路或排查问题前，请先读取本机个人嵌入式知识库（若存在）：
- 全局准则：`D:\embededTemplate\embedded-knowledge-base\AGENTS.md`
- 芯片与开关避坑库：`D:\embededTemplate\embedded-knowledge-base\chips\`
- 通信协议排错经验：`D:\embededTemplate\embedded-knowledge-base\protocols\`

## 2. 优先读取本项目核心上下文
动手修改任何代码或硬件前，请先查阅本项目以下两个文件：
- **引脚与外设分配**：`00_Docs/Pinout.md`
- **系统规格与电气指标**：`00_Docs/Specs.md`
- **芯片参考手册**：`00_Docs/Reference/`

## 3. 工程目录边界与脚本隔离
- `01_Hardware/`：硬件原理图、PCB 与 BOM（单一数据源，勿在别处保存重复图纸）
- `02_Firmware/`：单片机与模组固件源码
- `03_Software/`：PC 端上位机与测试软件
- `05_Tools/`：正式编译、烧录与打包脚本（**AI 严禁向此目录写入临时脚本**）
- `06_Release/`：量产发布固件基线与 `Packing_Spec.md` 标准出货清单
- `99_AI_Scripts/`：**AI 辅助分析、解析与临时脚本专用隔离区**
