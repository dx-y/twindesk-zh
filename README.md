# TwinDesk 简体中文增强版

[TwinDesk](https://github.com/InukaAsith/TwinDesk) 上游自 3.x 起自带官方简体中文词表，但界面中仍有一批文案绕过 i18n 以英文写死在代码里；切到简体中文后依然能看到英文。本仓库通过补丁与补充词表把这些漏网文案补齐，标准版与专业版（TwinDesk Professional / 上游 full-kvm 版）都做到整页零英文残留。

非官方版本，与 InukaAsith 及 TwinDesk 项目无隶属关系，未获其背书。原项目版权归 InukaAsith 所有，遵循 GPL-3.0。

## 当前版本

| 项目 | 内容 |
| --- | --- |
| 基准 | 上游 InukaAsith/TwinDesk v3.3.4（d3843549） |
| 补丁 | `patches/v3.3.4-zh-CN.patch`：49 个文件，+225 / -173（写死英文改为中文 + 词表回退链 + 专业版编译修正） |
| 补充词表 | `i18n/zh-extra.js`：1350 键 |
| 标准版安装包 | `TwinDesk-Setup-3.3.4-zh-CN.exe`：126,182,040 字节（约 120.34 MB） |
| 标准版 SHA-256 | `0DD7A83B63B66C40F068B410E84EAEEA53AB635358312C8D5973AE690ACF1852` |
| 专业版安装包 | `TwinDesk-FullKVM-Setup-3.3.4-zh-CN.exe`：126,434,571 字节（约 120.58 MB） |
| 专业版 SHA-256 | `F645E3C6491E392418F6D1FE3ADB68E329704EFFD9BF62E826478D034D0F365D` |
| 构建 | Electron 44.10.1，NSIS perMachine，未签名 |

## 改动范围

| 位置 | 内容 |
| --- | --- |
| `shared/lang/` | 不修改上游自带词表（3.3.4 共 2823 条） |
| `patches/` | 49 个源码文件里写死的英文字面量改为中文，并接入补充词表回退链；专业版需要 `windows/fullkvm/build.cmd` 的 MSVC `/utf-8` 修正 |
| `i18n/zh-extra.js` | `tr()` 用过但官方词表没收录的键，逐条译出 1350 条 |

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

## 3.3.4 版说明

- 上游 v3.3.3 → v3.3.4 共 53 个提交、184 个文件变动，主要内容为 Mesh 模式重做、重做的 File Shelf、TwinDesk TV，以及各平台配套修复。
- 上游新增希伯来语（he）词表与 RTL 支持：`shared/i18n.js` 增加 `RTL` / `isRtl` / `resolveLanguage('he')`，`shared/lang/pick.js`、`web/lang/pick.js`、`web/app.js` 与各平台 i18n 适配层都追加了 he。旧补丁中有 7 个文件正因这层改动与版本号变更而无法直接套用（`android/.../web/remote.js`、`android/.../web/viewer.js`、`shared/i18n.js`、`shared/lang/pick.js`、`web/app.js`、`web/lang/pick.js`、`windows/package.json`），本轮按 3.3.4 源码逐处重做，并保留上游新增的 RTL 与 he 分支。
- 官方 `zh-CN.js` 由 2808 条增至 2823 条，新增 15 条译文覆盖 Mesh 模式、File Shelf、TwinDesk Professional 等新功能；这部分由上游维护，补丁不重复处理。
- 全量扫描 3.3.3 与 3.3.4 源码中绕过词表写死的英文字面量，两边未覆盖集合一致，本轮没有新增需要补译的写死文案，补充词表仍为 1350 键。
- `windows/package.json` 上游已改为单行 JSON，本轮只替换描述文字，版本号跟随上游 3.3.4。

## 3.3.3 版说明

- 上游 3.3.1 → 3.3.3 共 16 个提交、73 个文件变动（+1535 / -347），主要内容为新版 Mesh 模式、重做的 File Shelf、TwinDesk TV，以及 Windows 手机盘符静默挂载、照片查看器与 Photos 复制、桌面复制快捷键等修复。
- 3.3.3 把各平台内置的完整 Android 包改为运行时下载并按 SHA-256 校验（新增 `shared/androidfull.js`）。本轮把这些新出现的下载 / 安装 / 失败提示改为可翻译键，并在手机页 `windows/ui-phone.js` 中支持 `{key, vars}` 结构的安装状态，避免中文界面弹出英文报错。
- 补充词表由 1341 键增至 1350 键，新增 9 条译文：Android 应用下载与安装进度、版本未知 / 未发布 / GitHub 无响应 / 发行版缺少对应包 / 下载失败 / 校验不一致等错误提示。
- 旧补丁涉及 46 个文件，与上游本次改动重叠 5 个（`viewer.js`、`windows/main.js`、`windows/mesh/main.js`、`windows/installer/build.js`、`windows/package.json`），本补丁按 3.3.3 源码逐处重做，覆盖 49 个文件。
- 顺带修掉几处中英混杂与漏译：开始菜单固定失败的提示（`windows/apps.js`）、历史记录打不开的提示（`shared/histkeeper.js`）、取消管理员授权的提示（`windows/main.js`、`windows/mesh/main.js`）。
- 词表单独成文件、由 `scripts/apply-zh.ps1` 复制到三处，补丁里不内嵌整份词表，补丁体积约 80 KB。
- Android 端本轮未构建（本机无 Android SDK），需要时走 `docs/workflows/` 的云端构建。iOS 签名 helper（Rust）本次已在本机构建成功，安装包与上游行为一致。

## 下载

见 [Releases](https://github.com/dx-y/twindesk-zh/releases)。

| 产物 | 说明 |
| --- | --- |
| `TwinDesk-Setup-3.3.4-zh-CN.exe` | Windows x64 标准版（NSIS，perMachine，需管理员权限） |
| `TwinDesk-FullKVM-Setup-3.3.4-zh-CN.exe` | Windows x64 专业版，含登录与 UAC、生物识别解锁、网格管理器 |

## 目录结构

```
i18n/zh-extra.js              中文补充词表（单一源，构建时复制成三份）
patches/v3.3.4-zh-CN.patch    当前版本补丁（写死文案 + 词表回退链 + 专业版编译修正）
patches/v3.3.3-zh-CN.patch    上一版补丁，留档可查
patches/v3.3.1-zh-CN.patch    上一版补丁，留档可查
scripts/fetch-upstream.ps1    下载上游指定 tag 源码
scripts/apply-zh.ps1          布置词表 + 应用补丁 + 校验
scripts/build-windows.ps1     安装依赖并构建 NSIS 安装包（-Edition standard|professional）
scripts/verify-zh.js          词表回归：键是否都落到中文、其他语言是否受影响
docs/                         汉化说明、校验报告与可选的云端构建工作流
```

## 跟随上游新版本

```powershell
# 1. 拉源码
.\scripts\fetch-upstream.ps1 -Tag v3.3.4
# 2. 布词表并打补丁（上游改动了同一处代码会在此报冲突，需要重新出补丁）
.\scripts\apply-zh.ps1 -Tag v3.3.4
# 3. 构建标准版（本机无 Windows SDK 时加 -SkipHelper，复用上游预编译 helper）
.\scripts\build-windows.ps1 -SkipHelper
# 4. 构建专业版（需要 Windows SDK 与 MSVC C++ 工具链，不能加 -SkipHelper）
.\scripts\build-windows.ps1 -Edition professional
# 5. 词表回归，退出码非 0 说明有键掉回英文
node scripts/verify-zh.js build/src/TwinDesk-3.3.4
```

当前回归结果：1350 键中 1324 条输出中文，26 条按约定保留拉丁（`60 fps`、`AirPlay`、`AirPlay · {name}`、`App IDs`、`Command`、`Esc`、`OBS Studio`、`Option`、`PlayStation (DualShock 4)`、`Shift`、`Tailscale`、`TwinDesk`、`TwinDesk Drive`、`TwinDesk Extend`、`TwinDesk Helper`、`TwinDesk Web`、`TwinDesk {version}`、`Wi-Fi`、`Windows`、`Windows Hello`、`esc`、`macOS`、`{error} {hint}`、`{folder} · {description}`、`{level}%{charging}`、`{value} Mb/s`），漏译 0 条，英文环境输出不变。

## 许可

补丁与词表同样以 GPL-3.0 发布。对应源码 = 上游 InukaAsith/TwinDesk 对应 tag 的源码 + patches/ 中的补丁。本项目不重签、不修改上游二进制组件。仅供个人学习与自用，请支持原项目：<https://github.com/InukaAsith/TwinDesk>
