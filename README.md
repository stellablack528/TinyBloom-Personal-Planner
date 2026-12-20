# TinyBloom 🌱

一个免费、开源、注重真实使用体验的个人计划管理应用。当前已开放 **Windows 桌面端**与 **Android 移动端**试运行，帮助用户把复杂目标拆分成更容易开始的小步骤。

> **Small Steps, Real Progress.**

[下载测试版](#最新测试版下载) · [已安装？查看更新方法](#已经安装了-tinybloom) · [Windows 桌面新功能](#windows-桌面新功能)

## 📸 产品预览

### 🌱 把每天的专注变成看得见的积累

TinyBloom 会记录每天的专注时长，并通过日历颜色深浅展示投入程度。点击任意日期可以回顾当天记录，同时查看本月累计时长和专注天数。

![TinyBloom 桌面端月度专注日历](docs/screenshots/focus-month-desktop.png)

> 截图使用隔离的演示数据。月度专注汇总已包含在 v0.4.1 Beta 1 中。

<p align="center">
  <img src="docs/screenshots/focus-month-mobile.png" width="360" alt="TinyBloom Android 移动端月度专注日历">
</p>

<p align="center"><em>同一套专注记录同时适配 Windows 桌面端与 Android 移动端。</em></p>

### 🗺️ 用目标地图拆解长期任务

![TinyBloom 长期任务目标地图](docs/screenshots/long-term-goal-map.png)

### 🌻 在花园自习室里创造正反馈

![TinyBloom 花园自习室](docs/screenshots/garden-study-room.png)

<details>
<summary><strong>查看 Midnight 深色主题与软件更新界面</strong></summary>

![TinyBloom Midnight 深色主题设置页](docs/screenshots/settings-midnight.png)

</details>

## 最新测试版下载

当前 Android 移动端与 Windows 桌面端统一为 **v0.4.1 Beta 2**。双端的长期任务现在可以手输目标日期，也可以从日历选择。Windows 版修复了应用在前台时的专注结束提示音。

[查看本版更新说明](docs/releases/v0.4.1-beta.2.md)

> 这是 Pre-release，适合愿意帮助测试和反馈问题的用户。升级前建议先在“设置 → 数据”中导出一份 JSON 备份。

### 已经安装了 TinyBloom

**v0.4.0 Beta 1 起，Windows 和 Android 都内置更新检查和更新公告。** 联网后打开「设置 → 软件更新」，点「检查更新」。出现「查看更新」后，打开即可对比当前版本和新版，并阅读更新公告。

- **下载更新（Windows）**：打开新版 Windows 安装程序的下载链接。下载完成后运行安装程序并按提示覆盖升级。便携版用户可点「软件更新」里的「发布页面」，下载 ZIP 并完整解压后再运行。
- **下载 APK（Android）**：下载完成后打开 APK，按系统提示确认更新。
- **稍后**：先关闭公告，需要时回到「软件更新」查看。
- **忽略此版本**：停止这个版本的弹窗提醒，仍可从「软件更新」查看公告。下一个版本会重新提醒。

较早的版本如果没有「软件更新」入口，可以从下面选自己的平台下载升级。只有发布到 GitHub Releases 的安装包才会出现在应用内更新中。

### 📱 Android 移动端（试运行）

普通用户不需要下载源码：直接点击下面的 APK，下载完成后打开文件并按手机提示安装即可。

- 📱 [下载 Android v0.4.1 Beta 2 APK](https://github.com/stellablack528/TinyBloom-Personal-Planner/releases/download/v0.4.1-beta.2/TinyBloom-Mobile-v0.4.1-beta.2-Android-arm64.apk)
- 🔐 [下载 SHA-256 校验文件](https://github.com/stellablack528/TinyBloom-Personal-Planner/releases/download/v0.4.1-beta.2/TinyBloom-v0.4.1-beta.2-SHA256SUMS.txt)

适用于 **Android 9 及以上的 ARM64 手机**，并针对 OriginOS 6 与 Android 16 KiB 内存页要求进行构建检查。系统可能提示“未知来源应用”，请只从本项目 GitHub Release 下载。v0.3.1 及以后的版本使用同一长期发布证书，可以直接覆盖升级；更早的 v0.3.0 测试包需要先备份数据并卸载。

### 🖥️ Windows 桌面端（试运行）

- 👉 [推荐：下载 v0.4.1 Beta 2 安装程序](https://github.com/stellablack528/TinyBloom-Personal-Planner/releases/download/v0.4.1-beta.2/TinyBloom-Desktop-v0.4.1-beta.2-Windows-x64-Setup.exe)
- 📦 [下载 v0.4.1 Beta 2 便携版 ZIP](https://github.com/stellablack528/TinyBloom-Personal-Planner/releases/download/v0.4.1-beta.2/TinyBloom-Desktop-v0.4.1-beta.2-windows-x64.zip)
- 🔐 [下载 SHA-256 校验文件](https://github.com/stellablack528/TinyBloom-Personal-Planner/releases/download/v0.4.1-beta.2/TinyBloom-v0.4.1-beta.2-SHA256SUMS.txt)
- 🇨🇳 [Gitee 历史版本](https://gitee.com/stella-green/TinyBloom/releases)

安装版可以创建开始菜单和桌面快捷方式，并支持从 Windows 设置中卸载。便携版必须完整解压后再运行 `TinyBloom.exe`，不能只单独复制 EXE。

需要更稳定版本的用户仍可下载 [TinyBloom Desktop v0.2.0](https://github.com/stellablack528/TinyBloom-Personal-Planner/releases/tag/v0.2.0-desktop)。

下面的构建说明主要提供给开发者。

📘 参与开发前请阅读：[TinyBloom Desktop 中文开发文档](docs/development-guide.zh-CN.md)。

## 📱 移动端第一版（试运行）

移动端与桌面端共享同一套 C++ 业务逻辑、SQLite 数据结构和 `schemaVersion: 3` JSON 备份格式。当前移动端版本为 `0.4.1-beta.2`。目前已经完成：

- Today、任务、大任务、花园自习室和设置五个手机端页面
- 适合触控和窄屏的底部导航、纵向目标地图与响应式弹窗
- 简体中文 / English、Mint Garden / Midnight 主题
- Android 系统文件选择器的 JSON 导入与导出兼容
- Android / iOS 构建元数据和桌面端手机尺寸预览模式
- 应用内检查 GitHub Release、更新公告与当前平台直接下载入口

最新 Android ARM64 测试 APK 在 [GitHub Releases](https://github.com/stellablack528/TinyBloom-Personal-Planner/releases/tag/v0.4.1-beta.2) 提供下载。在桌面开发环境中设置 `TINYBLOOM_MOBILE_PREVIEW=1`，还可以用 `390 × 844` 的窗口预览移动端界面。自行构建 Android 安装包需要 Qt Android kit、Android SDK/NDK 和 JDK；iOS 安装包仍需要在 macOS 与 Xcode 环境中构建。

## 📖 项目简介

TinyBloom 是一个基于 **C++20、Qt 6、QML、SQLite 和 CMake** 开发的桌面计划管理应用。

很多时候，真正困难的不是完成任务，而是开始任务。TinyBloom 希望通过任务管理、子任务拆分、平静的每日计划与本地数据存储，帮助用户把一个较大的目标拆分成多个更容易完成的小步骤，并持续看到自己的进步。

项目采用 **免费 + 开源 + Local-first** 的设计理念：

- 核心功能无需注册账号
- 无需订阅
- 不依赖网络服务
- 用户数据默认保存在本地 SQLite 数据库中
- 支持数据导入与导出

## ✨ 主要功能

### 📋 任务管理

TinyBloom 支持基础任务管理能力，包括：

- 创建任务
- 编辑任务
- 删除任务
- 完成 / 恢复任务
- 设置截止日期
- 使用日历或“今天 / 明天”快捷方式选择截止日期
- 设置优先级
- 设置预计时间
- 设置任务分类

### 🧩 子任务

用户可以将一个较大的目标拆分成多个更小的子任务，降低开始大型任务时的心理负担。

例如：

```text
学习计算机网络

✓ 阅读第一节
✓ 整理知识点
□ 完成两道练习题
□ 总结今天的内容
```

### 🌱 每日计划与快速开始

- Today 首页和当日完成进度
- Today / Tomorrow / Later 自动分类
- 快速添加任务与键盘快捷键
- All / Active / Completed 状态筛选
- 根据标题、描述和分类搜索任务

### 🗺️ 长期任务目标地图

- 创建独立的大任务，填写愿景和目标日期
- 使用“大任务 → 阶段 → 行动步骤”的树状结构拆解目标
- 阶段与步骤均可新增、改名、完成和删除
- 自动计算总体进度，完成所有最终步骤后自动完成大任务
- 长期任务进度会进入 XP 和花园成长系统

### 🎨 UI 主题

TinyBloom Desktop 支持：

- 🌿 Mint Garden
- 🌙 Midnight
- 🇨🇳 简体中文（默认）
- 🇬🇧 English

主题和语言选择都会保存在本地数据库中，并在下次启动时恢复。

### 🌿 XP 与花园

- 完成任务获得 20 XP，完成小步骤获得 5 XP
- XP 和等级永久保留，植物会随累计进度经历种子、嫩芽、花苞和盛放等阶段
- 花园活力每天会下降 15 点；长期没有行动时，植物会从精神变为疲惫并最终枯萎
- 完成任务或小步骤可恢复活力，枯萎的植物也始终可以重新养好
- 每个任务和小步骤只发放一次 XP，反复取消和勾选不会重复获得奖励
- 两个独立花位，可选择小粉花、向日葵、郁金香和玫瑰
- 花园自习室带轻动画和专注计时器，默认 25 分钟
- 可在自习室或设置中把专注时长调为 5–120 分钟。花园背景按设备本地时间切换昼夜。

### Windows 桌面新功能

以下功能可在 Windows v0.4.1 Beta 2 中使用。已安装的用户可以[从应用内检查更新](#已经安装了-tinybloom)。

- **专注结束提醒**。窗口在前台时显示应用内提示，切到别的应用、最小化或收进托盘时会发送 Windows 通知。开启「专注结束提示音」后，无论窗口是否在前台，倒计时结束都会播放一次选定的声音。可以单独关闭声音，继续接收视觉提醒。设置中可试听风铃和玻璃轻响，或导入本地 WAV / MP3 的前 5 秒作为提示音。 [内置声音来源](resources/sounds/CREDITS.txt)
- **关闭时收起到托盘**。在「设置 → 偏好设置」开启后，点右上角 `×` 会把窗口收进时钟旁的通知区域，专注计时继续。右键点击小叶子，可选「打开 TinyBloom」恢复窗口，或选「退出 TinyBloom」结束程序并保存已累计的专注时长。
- **全局快捷键唤回 TinyBloom**。TinyBloom 运行时，即使浏览器在前台，也可以用自己的快捷键唤回最小化或托盘中的原窗口。

#### 设置唤回快捷键

1. 打开「设置 → 偏好设置 → 唤回 TinyBloom」，点「录入」。首次使用时键位为空。
2. 按下或输入组合键，例如 `Ctrl+Shift+F8`，点「保存」。支持 `Ctrl+Shift` 加 `F1–F11`，以及 `Ctrl+Alt+Shift` 加字母、数字或 `F1–F11`。
3. 设置页会显示当前键位，点「更改」可重新录入，点「禁用」可解除绑定。若提示已占用，换一组再保存，原键位会继续可用。若启动时看到「未生效」，可以更改键位，或等原组合键释放后重开 TinyBloom。

### ⚙️ 稳定性与性能

- 使用增量模型更新，连续勾选或删除任务时不再跳回列表顶部
- 使用 `QThreadPool` 在后台完成 JSON 序列化和文件写入
- 提供兼容渲染模式，显卡驱动不稳定时可在重启后使用软件渲染

### 💾 本地数据

TinyBloom 使用 SQLite 保存本地数据，包括：

- Tasks
- Subtasks
- Settings
- Growth profile（XP、等级与花园活力）

同时支持：

- Export JSON
- Import JSON
- 导入前自动创建安全备份，避免误覆盖现有数据

## 🛠️ 技术栈

| 技术 | 用途 |
| --- | --- |
| C++20 | 核心业务逻辑 |
| Qt 6 | 桌面应用框架 |
| Qt Quick / QML | UI 与动画 |
| SQLite | 本地数据持久化 |
| Qt SQL | SQLite 数据访问 |
| CMake | 项目构建 |
| Qt Test / CTest | 自动化测试 |

## 🏗️ 项目架构

TinyBloom 采用 C++ 与 QML 分离的结构。

```text
QML UI
  ↓
Application Controller
  ↓
Managers
  ↓
Database Manager
  ↓
SQLite
```

核心模块包括：

- TaskManager
- GrowthManager
- SettingsManager
- DatabaseManager
- DataService
- TaskListModel

C++ 主要负责：

- 数据管理
- 业务逻辑
- 任务系统
- 数据库操作
- JSON 导入与导出
- 输入校验与分类筛选

QML 主要负责：

- 页面布局
- UI 组件
- 动画
- 主题
- 用户交互

## 📂 项目结构

```text
tinybloom/
├── CMakeLists.txt
├── README.md
├── LICENSE
├── docs/
│   ├── architecture.md
│   ├── development-guide.zh-CN.md
│   └── development-log.md
│
├── src/
│   ├── main.cpp
│   ├── models/
│   ├── managers/
│   ├── database/
│   └── services/
│
├── qml/
│   ├── Main.qml
│   ├── pages/
│   ├── components/
│   └── themes/
│
├── resources/icons/
├── packaging/windows/
├── translations/
└── tests/
```

## 🚀 运行方式

### 环境要求

运行和构建 TinyBloom 需要：

- C++20
- Qt 6.x
- CMake 3.20+
- 支持 C++20 的编译器
- Qt SQLite Driver

### Clone

```bash
git clone https://github.com/stellablack528/TinyBloom-Personal-Planner.git
cd TinyBloom-Personal-Planner
```

### Configure

```bash
cmake -S . -B build
```

### Build

```bash
cmake --build build --config Release
```

构建完成后，运行生成的 TinyBloom 可执行文件。

## 🧪 测试

项目重点测试以下内容：

- 任务创建与编辑
- 任务完成
- 子任务
- SQLite 数据保存与读取
- 数据导入与导出
- 主题切换
- 中英文语言设置
- 设置持久化

测试命令：

```bash
ctest --test-dir build --output-on-failure
```

## 🔐 隐私

TinyBloom 默认采用本地优先设计。

用户的任务、设置和个人数据默认保存在本地设备中。项目不要求：

- 注册账号
- 登录
- 云端数据库
- 网络连接

核心功能可以在离线环境下使用。

## 🎯 项目目标

TinyBloom 希望成为一个：

- 真正免费的个人计划工具
- 简单易用的任务管理工具
- 注重用户体验的桌面软件
- C++ / Qt 学习项目
- 开源社区项目

项目的重点不是堆叠尽可能多的功能，而是让用户真正愿意使用它。

当功能数量与使用体验发生冲突时，优先保证：

> 简单、流畅、清晰和实用。

## 🗺️ Roadmap

### v0.1

- 基础桌面框架
- 任务管理
- 子任务、搜索与筛选
- SQLite 持久化
- Today 页面
- 双主题与中英文界面
- JSON 导入与导出

### v0.1.1

- Windows 应用与可执行文件图标
- 导入确认与自动安全备份
- 日期选择器和快捷日期
- 紧凑的任务弹窗与完整的筛选按钮文字
- 深色主题可读性和键盘无障碍改进

### v0.2

- Windows 桌面版发布
- XP、等级与完成反馈
- 会成长也会枯萎的个人花园
- 活力恢复与每日衰减机制

### v0.3

- 长期任务目标地图
- 花园自习室与 25 分钟 Focus Timer
- 两个花位与四种花朵
- 任务列表交互和筛选修复
- 线程池后台导出
- 软件渲染兼容模式

### v0.4

- 更多植物与花园装饰
- 更丰富的成长阶段

### v0.5

- 更多主题
- 更多数据备份与恢复选项
- 个性化设置

### v1.0

- 稳定版本
- 完整测试
- 完整文档
- 跨平台支持

### Future：移动端与同步

- 独立的 TinyBloom Mobile 客户端
- 桌面端与移动端共享稳定的数据结构版本
- 在充分验证隐私与冲突处理后，再引入可选的跨端同步

## 🤖 AI-assisted Development

TinyBloom 也用于实践 AI 辅助软件开发。

开发流程：

```text
Product Idea
  ↓
Requirement Design
  ↓
Architecture Design
  ↓
C++ Implementation
  ↓
QML UI
  ↓
SQLite Integration
  ↓
Testing
  ↓
Bug Fixing
  ↓
Performance Optimization
  ↓
Documentation
```

AI 生成的代码需要经过实际编译、运行、测试和修改后，才能进入项目。

## 👤 Author

**CS Student · Backend & Systems Enthusiast**

Currently learning and experimenting with:

- Modern C++ / C++20
- Linux Network Programming
- Concurrency & Server Architecture
- Database Fundamentals
- Qt Desktop Development

Mostly learning by building small projects and experimenting with ideas I find interesting.

## 📄 License

MIT License.

See [LICENSE](LICENSE) for details.

---

🌱 **Small Steps, Real Progress.**
