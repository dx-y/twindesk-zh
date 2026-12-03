# TwinDesk 简体中文增强版

[TwinDesk](https://github.com/InukaAsith/TwinDesk) 上游自 3.x 起自带官方简体中文词表，但界面中仍有一批文案绕过 i18n 以英文写死在代码里；切到简体中文后依然能看到英文。本仓库通过补丁与补充词表把这些漏网文案补齐，标准版与专业版（TwinDesk Professional / 上游 full-kvm 版）都做到整页零英文残留。

非官方版本，与 InukaAsith 及 TwinDesk 项目无隶属关系，未获其背书。原项目版权归 InukaAsith 所有，遵循 GPL-3.0。

## 当前版本

| 项目 | 内容 |
| --- | --- |
| 基准 | 上游 InukaAsith/TwinDesk v3.3.1（b0c41da） |
| 补丁 | `patches/v3.3.1-zh-CN.patch`：46 个文件，写死英文改为中文 + 词表回退链 |
| 补充词表 | `i18n/zh-extra.js`：1341 键 |
| 标准版安装包 | `TwinDesk-Setup-3.3.1-zh-CN.exe`：122,899,594 字节（约 117.21 MB） |
| 标准版 SHA-256 | `9CF4C25B9F435A70613AD7A33F1F54AFC5D923B0D980F2975068BF74D2E89D1D` |
| 专业版安装包 | `TwinDesk-FullKVM-Setup-3.3.1-zh-CN.exe`：123,146,216 字节（约 117.44 MB） |
| 专业版 SHA-256 | `F350148BECFAF12A584778CAB816C2CE65215EA6CFBAC07DAE245F4E09DE3024` |
| 构建 | Electron 44.10.1，NSIS perMachine，未签名 |

## 改动范围

| 位置 | 内容 |
| --- | --- |
| `shared/lang/` | 不修改上游自带词表（3.3.1 共 2803 条） |
| `patches/` | 42 个源码文件里写死的英文字面量改为中文，并接入补充词表回退链；专业版需要 `windows/fullkvm/build.cmd` 的 MSVC `/utf-8` 修正 |
| `i18n/zh-extra.js` | `tr()` 用过但官方词表没收录的键，逐条译出 1341 条 |

补充词表按「中文补充表（仅 zh-CN）→ 当前语言词表 → 英文词表 → 原键」取值。补充表排在官方词表之前，是为了盖住官方 `zh-CN.js` 里少数仍是英文或只改标点的占位译文（如 `Drop`、`TCP (tdv1)`）。其他语言不加载补充表，不受影响。产品名、协议名、键位、单位、版本号与路径按约定保留原文。

## 两个版本的差别

两个版本同属上游同一仓库，构建开关是环境变量 `TWINDESK_EDITION=full-kvm`，界面与配对数据通用，可覆盖安装、设置保留。

| 能力 | 标准版 | 专业版 |
| --- | --- | --- |
| 屏幕 / 键鼠共享、文件、剪贴板、手机、通话短信、通知、自动更新 | 有 | 有 |
| 登录与 UAC（锁屏、管理员提权与登录界面用鼠标键盘） | 无 | 有 |
| 生物识别解锁（手机指纹 / 人脸解锁电脑） | 无 | 有 |
| 网格管理器（Mesh 设备管理） | 无 | 有 |
| 额外系统服务（`twindesk-fullkvm.exe` + `TwinDeskUnlock.dll`） | 不安装 | 随包安装 |

两版都免费开源、无账号、无付费墙；Windows 另有便携版与 Microsoft Store 版，均为标准版。

## 3.3.1 版说明

- 官方词表由 2279 条增至 2803 条，覆盖面扩大；补充词表相应从 1088 键扩到 1341 键。
- 本轮新增 253 条译文，重点补齐此前显示英文的位置：Mesh 与网格管理器、Deck 页面（音量混音器、OBS、GitHub Actions、壁纸预览等）、终端网格、iOS 签名页、桌面预览、Linux 输入组与 Wayland 修复提示，以及专业版两页（升级引导、登录与 UAC、手机解锁、系统服务说明）。
- 3.2.1 补丁涉及的 45 个文件中有 34 个被 3.3.1 改动过，旧补丁无法直接套用，本补丁按 3.3.1 源码逐处重做。
- 词表单独成文件、由 `scripts/apply-zh.ps1` 复制到三处，补丁里不再内嵌整份词表，补丁体积从约 364 KB 降到 73 KB，也避免了「先复制词表再打补丁」的文件冲突。
- Android 端本轮未构建（本机无 Android SDK），需要时走 `docs/workflows/` 的云端构建。iOS 签名 helper（Rust）在本机构建机因拉不到 cargo 依赖跳过，属上游可选项，安装包仍完整生成。

## 下载

见 [Releases](https://github.com/dx-y/twindesk-zh/releases)。

| 产物 | 说明 |
| --- | --- |
| `TwinDesk-Setup-3.3.1-zh-CN.exe` | Windows x64 标准版（NSIS，perMachine，需管理员权限） |
| `TwinDesk-FullKVM-Setup-3.3.1-zh-CN.exe` | Windows x64 专业版，含登录与 UAC、生物识别解锁、网格管理器 |

## 目录结构

```
i18n/zh-extra.js              中文补充词表（单一源，构建时复制成三份）
patches/v3.3.1-zh-CN.patch    当前版本补丁（写死文案 + 词表回退链 + 专业版编译修正）
patches/v3.2.1-zh-CN.patch    上一版补丁，留档可查
scripts/fetch-upstream.ps1    下载上游指定 tag 源码
scripts/apply-zh.ps1          布置词表 + 应用补丁 + 校验
scripts/build-windows.ps1     安装依赖并构建 NSIS 安装包（-Edition standard|professional）
scripts/verify-zh.js          词表回归：键是否都落到中文、其他语言是否受影响
docs/                         汉化说明、校验报告与可选的云端构建工作流
```

## 跟随上游新版本

```powershell
# 1. 拉源码
.\scripts\fetch-upstream.ps1 -Tag v3.3.1
# 2. 布词表并打补丁（上游改动了同一处代码会在此报冲突，需要重新出补丁）
.\scripts\apply-zh.ps1 -Tag v3.3.1
# 3. 构建标准版（本机无 Windows SDK 时加 -SkipHelper，复用上游预编译 helper）
.\scripts\build-windows.ps1 -SkipHelper
# 4. 构建专业版（需要 Windows SDK 与 MSVC C++ 工具链，不能加 -SkipHelper）
.\scripts\build-windows.ps1 -Edition professional
# 5. 词表回归，退出码非 0 说明有键掉回英文
node scripts/verify-zh.js build/src/TwinDesk-3.3.1
```

当前回归结果：1341 键中 1315 条输出中文，26 条按约定保留拉丁（`60 fps`、`AirPlay`、`AirPlay · {name}`、`App IDs`、`Command`、`Esc`、`OBS Studio`、`Option`、`PlayStation (DualShock 4)`、`Shift`、`Tailscale`、`TwinDesk`、`TwinDesk Drive`、`TwinDesk Extend`、`TwinDesk Helper`、`TwinDesk Web`、`TwinDesk {version}`、`Wi-Fi`、`Windows`、`Windows Hello`、`esc`、`macOS`、`{error} {hint}`、`{folder} · {description}`、`{level}%{charging}`、`{value} Mb/s`），漏译 0 条，英文环境输出不变。

## 许可

补丁与词表同样以 GPL-3.0 发布。对应源码 = 上游 InukaAsith/TwinDesk 对应 tag 的源码 + patches/ 中的补丁。本项目不重签、不修改上游二进制组件。仅供个人学习与自用，请支持原项目：<https://github.com/InukaAsith/TwinDesk>
