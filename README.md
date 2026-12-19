<div align="center">

# WinDesk Suite · Windows 10/11 桌面系统增强与效率工程套装

**顶部液态灵动岛（Python / PySide6） × 底部增强 Dock 与智能分类桌面（C# / WPF / .NET 4.8）**

[![OS](https://img.shields.io/badge/Platform-Windows%2010%20%2F%2011%20x64-0078D6?logo=windows11&logoColor=white)](#系统架构与协同机制)
[![Stack](https://img.shields.io/badge/Tech-C%23%20%2F%20WPF%20%2B%20Python%20%2F%20PySide6-6C63FF)](#技术栈与工程规模)
[![Win32](https://img.shields.io/badge/System-Win32%20%2F%20UIA%20%2F%20Process%20Isolation-10B981)](#核心工程难点攻克)
[![License](https://img.shields.io/badge/License-MIT-F59E0B)](LICENSE)

[✨ 套装成员](#-套装成员与仓库导航) · [🏗️ 系统架构](#️-系统架构与协同机制) · [🔧 核心工程亮点](#-核心工程难点攻克) · [📊 工程量化指标](#-技术栈与工程规模) · [🚀 快速部署](#-快速部署与体验)

<br>

<img src="assets/desktop-showcase.jpg" width="900" alt="WinDesk Suite Windows 11 实机桌面效果：顶部 Wisland Plus 液态灵动岛滚动歌词 + 两侧 ClearDesk Plus 毛玻璃收纳与性能组件 + 底部清透 Dock">

*Windows 11 实机桌面效果：顶部 Wisland Plus 灵动岛实时歌词 · 左右 ClearDesk Plus 折叠收纳与性能监控 · 底部清透玻璃 Dock*

</div>

---

## 项目背景

Windows 桌面美化与效率工具长期存在四个典型工程痛点：
1. **多浮窗全屏冲突**：顶部状态浮窗在浏览网页、看全屏视频或游戏时频繁遮挡画面，手动退出又导致后台通知、歌词与监控中断；
2. **原生任务栏崩溃不可逆**：深度接管或隐藏 Windows 11 任务栏的桌面工具，一旦主进程异常崩溃或被任务管理器强杀，原生状态栏与桌面工作区无法自动恢复；
3. **开机冷启动慢与空闲功耗高**：多服务常驻工具在开机阶段串行初始化重型依赖，空闲时持续高刷截屏造成明显 CPU/GPU 占用；
4. **桌面图标整理侵入性强**：传统整理工具往往直接移动桌面真实文件或修改目录结构，容易触发 UAC 权限弹窗或破坏游戏/软件更新器。

**WinDesk Suite** 基于两个优秀的 MIT 开源项目（`AsamiAkito/wisland` 与 `visual-life/ClearDesk`）进行深度二次架构改造，形成一套跨技术栈协同工作的 Windows 桌面效率套件，在保留上游完整提交历史与开源协议合规的前提下，**合计改造 44 个核心源码文件、新增 20 个独立功能模块与测试套件、净增 5,700+ 行生产代码与自动化测试**。

---

## 🧩 套装成员与仓库导航

| 子项目 | 技术栈 | 核心定位 | 深度定制亮点 | 仓库与发行包 |
| :--- | :--- | :--- | :--- | :--- |
| **[Wisland Plus](https://github.com/knight9lin/wisland-plus)** | Python 3.10+<br>PySide6 · Win32 · UIA | 屏幕边缘液态毛玻璃灵动岛 & 个人效率中枢 | Z 序全屏感知与渲染休眠、延迟导入两阶段冷启动、DotIsle 效率与左下角轻提醒生态、Win11 原生 `LiveCaptions` + DeepSeek/Gemini 免本地模型实时字幕、任务栏歌词与多中转站 AI 额度监控 | 👉 **[源码仓库](https://github.com/knight9lin/wisland-plus)**<br>📦 **[Releases](https://github.com/knight9lin/wisland-plus/releases)** |
| **[ClearDesk Plus](https://github.com/knight9lin/ClearDesk-Plus)** | C# · WPF<br>.NET Framework 4.8 · WinRT/Win32 | 桌面无侵入智能分类整理 & 增强型动态 Dock | 零改动桌面文件智能软件分类（2×2 毛玻璃文件夹 + `.lnk/.url` 去重）、实时捕获「新增与下载」智能收件箱、桌面图标直拖入文件夹与折叠态弹簧展开、独立进程隔离任务栏防强杀恢复守护、零延迟登录计划任务启动、快捷控制中心与 Dock 多窗口切换器 | 👉 **[源码仓库](https://github.com/knight9lin/ClearDesk-Plus)**<br>📦 **[Releases](https://github.com/knight9lin/ClearDesk-Plus/releases)** |

---

## 🏗️ 系统架构与协同机制

两个子项目以**松耦合、职责正交**的方式协同运行于 Windows 10/11 桌面层，避免单一巨石进程崩溃波及整个桌面体验：

```mermaid
flowchart TB
    subgraph OS["Windows 10 / 11 系统层 (Win32 / DWM / UI Automation / Task Scheduler)"]
        ZOrder["窗口 Z 序 & 工作区管理\n(SPI_SETWORKAREA / Xaml Island)"]
        SysEvents["系统事件与硬件接口\n(WPN 通知 / USB / WLAN / BT / DDC-CI)"]
        LiveCap["Win11 原生实时字幕\n(LiveCaptions.exe)"]
    end

    subgraph Top["顶部效率层 · Wisland Plus (Python / PySide6)"]
        HideFSM["Z 序全屏隐藏状态机\n(200ms 检测 · 暂停渲染不退进程)"]
        RemindBus["事件驱动提醒总线\n(验证码 / 蓝牙低电 / 健康 / OSD / 插件)"]
        SubPipe["混合实时字幕流水线\n(UIA 采集 -> DeepSeek / Gemini 流式翻译)"]
        QuotaHub["AI 额度监控\n(DeepSeek / Codex / OpenRouter / NewAPI)"]
    end

    subgraph Bottom["底部桌面层 · ClearDesk Plus (C# / WPF)"]
        CatEngine["无侵入应用分类与实时收件箱\n(.lnk/.url 去重 · 桌面/下载实时抓取 · 直拖归类)"]
        DockCC["增强 Dock & 控制中心\n(全屏保留 · 多窗口切换 · Wi-Fi / BT / 亮度)"]
        BootOpt["零延迟登录计划任务\n+ 后台异步初始化"]
    end

    subgraph Guard["进程隔离自愈层 (独立 C# 进程)"]
        Recovery["TaskbarRecoveryHost.exe\n(父进程存活监听 -> 强杀自动还原任务栏)"]
    end

    ZOrder --> HideFSM
    ZOrder <--> DockCC
    SysEvents --> RemindBus
    SysEvents <--> DockCC
    LiveCap --> SubPipe
    DockCC -. "进程隔离心跳/句柄监听" .-> Recovery
    Recovery -. "异常退出/强杀即刻恢复" .-> ZOrder
```

---

## 🔧 核心工程难点攻克

### 1. 进程树强杀场景下的 Windows 11 任务栏自愈架构（ClearDesk Plus）
- **痛点**：原版采用同名子进程 `ClearDesk.exe --guard` 做崩溃守护，任务管理器执行“结束进程树”时主进程与守护进程会被一并强杀；同时旧版恢复逻辑未重新置顶 Win11 Xaml Island 任务栏并广播工作区变更。
- **方案**：拆分独立编译产物 `TaskbarRecoveryHost.exe`，通过父子进程隔离机制独立驻留并持有恢复上下文快照；一旦主进程非正常终止，守护进程立即还原任务栏裁剪区、刷新 Xaml Island 层级并广播 `WM_SETTINGCHANGE(SPI_SETWORKAREA)` 使最大化窗口回缩至正常边界。

### 2. 无侵入式多维度应用自动分类、实时收件箱与直拖归类（ClearDesk Plus）
- **痛点**：用户桌面通常混杂上百个 `.lnk` 与 `.url`（Steam/Epic/WeGame 等游戏快捷方式），直接搬移文件易触发权限问题或破坏软件升级器；新安装程序与浏览器新下载文件分散在桌面和下载目录，查找与整理繁琐。
- **方案**：在 `AppCategorizer.cs` 与 `RecentCaptureService.cs` 中构建零文件侵入的虚拟分类与实时监听层——综合解析快捷方式展示名、`.lnk` 目标安装路径目录特征、`.url` 协议头，辅以 `mtime` 缓存实现毫秒级归类与同名去重，并以离屏合成 2×2 微缩图标毛玻璃文件夹呈现在桌面收纳格与启动台中；并发监听桌面与 Windows Known Folder「下载」目录（自动过滤 15+ 类未完成下载临时文件）汇入顶置 **「新增与下载」** 文件夹；支持从桌面直接拖放图标（强制 `Link/Copy` 防误删）至目标分类文件夹，并提供折叠态悬停弹簧展开与 `← 返回` 跨分类拖放。

### 3. 全屏 Z 序感知渲染休眠 & 两阶段极速冷启动（Wisland Plus）
- **痛点**：全屏看视频、浏览最大化网页时浮窗遮挡视觉；传统检测易误判透明覆盖层或系统浮窗；冷启动阶段同步导入全部模块导致开机等待明显。
- **方案**：基于 Win32 Z 序遍历当前显示器桌面图标层之上的可见顶层窗口，精准过滤穿透层与系统组件，200ms 内完成全屏/最大化判定；触发隐藏时仅调用 `hide()` 并挂起毛玻璃截取与高刷渲染定时器，后台服务零中断；启动阶段改为延迟导入 + 两阶段异步调度，结合 `eco_mode` 大幅压低静止功耗。

### 4. 零本地大模型实时字幕与低开销事件驱动提醒（Wisland Plus）
- **痛点**：本地语音识别模型体积约 630 MB 且推理占用显著；高频轮询硬件状态消耗电量和 CPU。
- **方案**：新增基于 Windows UI Automation 的 `cloud_live.py` 桥接系统原生 `LiveCaptions.exe` 配合 DeepSeek 流式增量翻译，同时提供 Gemini 多模态流水线；USB 外设插拔与键盘锁状态切换（CapsLock / NumLock）改用事件驱动零轮询；提示音使用 Python 标准库实时合成内存正弦波 WAV，零外部音频资源依赖。

---

## 📊 技术栈与工程规模

| 维度 | Wisland Plus | ClearDesk Plus | 合计 |
| :--- | :--- | :--- | :--- |
| **核心语言与框架** | Python 3.10+ · PySide6 · Win32 API · UIA | C# · WPF · .NET Framework 4.8 · WinRT/Win32 | 跨语言双端协同 |
| **源码改造规模** | 修改 24 文件 · 新增 13 模块（`+2,793 / -288` 行） | 修改 20 文件 · 新增 7 模块与测试（`+3,002 / -119` 行） | **44 文件修改 · 20 新增模块 · +5,795 行** |
| **自动化验证** | `unittest` 全量 29 项单元测试通过 | Roslyn 确定性编译通过 + `Self` 自检套件全通 | **双端测试全绿** |
| **分发形态** | 源码独立 `.venv` 自动初始化包 + SHA-256 | 绿色可执行包（含独立恢复守护进程）+ SHA-256 | 开箱即用 |

---

## 🚀 快速部署与体验

### 方式一：直接下载成品 Release 包（推荐）
1. **部署 ClearDesk Plus**：前往 [ClearDesk-Plus Releases](https://github.com/knight9lin/ClearDesk-Plus/releases) 下载 `ClearDesk-Plus-v2.4.3-plus.1-win-x64.zip`，完整解压后双击运行 `ClearDesk.exe`。
2. **部署 Wisland Plus**：前往 [wisland-plus Releases](https://github.com/knight9lin/wisland-plus/releases) 下载 `wisland-plus-v1.3.0-plus-win-source.zip`，解压后双击 `setup.bat` 初始化隔离环境（需 Python 3.10+），完成后双击 `wisland.vbs` 无窗口启动。

### 方式二：PowerShell 一键拉取双仓库源码
```powershell
git clone https://github.com/knight9lin/WinDesk-Suite.git
cd WinDesk-Suite
.\install-suite.ps1 -TargetDir "D:\WinDeskSuite"
```

---

## 📜 上游致谢与开源合规

本项目严格遵守开源社区规范，完整保留两套上游项目的原始 Git 提交记录与 **MIT License**：
- 灵动岛上游：**[AsamiAkito/wisland](https://github.com/AsamiAkito/wisland)**（实时字幕与词本原流水线致谢 **[kayson-39/YishengTranslator-White](https://github.com/kayson-39/YishengTranslator-White)**）
- 桌面整理上游：**[visual-life/ClearDesk](https://github.com/visual-life/ClearDesk)**

本合集入口仓库同样遵循 [MIT License](LICENSE) 开源。
