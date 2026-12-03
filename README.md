# TwinDesk 简体中文增强版

[TwinDesk](https://github.com/InukaAsith/TwinDesk) 上游自 3.x 起自带官方简体中文词表，但界面中仍有一批文案绕过 i18n 以英文写死在代码里；切到简体中文后依然能看到英文。本仓库通过补丁与补充词表把这些漏网文案补齐，做到整页零英文残留。

非官方版本，与 InukaAsith 及 TwinDesk 项目无隶属关系，未获其背书。原项目版权归 InukaAsith 所有，遵循 GPL-3.0。

## 当前版本

| 项目 | 内容 |
| --- | --- |
| 基准 | 上游 InukaAsith/TwinDesk v3.3.1（b0c41da） |
| 补丁 | `patches/v3.3.1-zh-CN.patch`：48 个文件，142 处写死英文改为中文 |
| 补充词表 | `i18n/zh-extra.js`：1088 键 |
| Windows 安装包 | `TwinDesk-Setup-3.3.1-zh-CN.exe`：122,880,308 字节（约 117.2 MB） |
| SHA-256 | `9D0D18D937C4AB4C019F2248FDF7E4E6DC97700D50BAF5BED515C9DE50B57C89` |
| 构建 | Electron 44.10.1，NSIS perMachine，未签名 |

## 改动范围

| 位置 | 内容 |
| --- | --- |
| `shared/lang/` | 不修改上游自带词表（3.3.1 共 2803 条），只补代码写死的英文字面量 |
| `patches/` | 写死在 42 个源码文件里的英文字面量改为中文，并接入词表回退链与三份补充词表 |
| `i18n/zh-extra.js` | `tr()` 用过但官方词表没收录的键，逐条译出 1088 条 |

补充词表按「当前语言词表 → 中文补充表（仅 zh-CN）→ 英文词表 → 原键」回退，其他语言不加载补充表，不受影响。产品名、协议名、键位、版本号与路径按约定保留原文。

## 3.3.1 版说明

- 官方词表由 2279 条增至 2803 条，覆盖面扩大，补充词表相应收缩。
- 3.2.1 补充词表的 999 条里，956 条继续沿用，26 条已被官方收录，17 条代码不再引用；另外新增 132 条针对 3.3.1 新界面的译文。
- 3.2.1 补丁涉及的 45 个文件中有 34 个被 3.3.1 改动过，旧补丁无法直接套用，本补丁按 3.3.1 源码逐处重做。
- 汉化范围聚焦常用界面：共享主界面、Windows 客户端、浏览器端。3.3.1 新增的 Mesh / Pro、Deck、调试页、Mac 与 Linux 专有文案、iPhone 签名页、终端网格等未纳入本轮，这些位置仍显示英文。
- Android 端本轮未构建（本机无 Android SDK），需要时走 `docs/workflows/` 的云端构建。

## 下载

见 [Releases](https://github.com/dx-y/twindesk-zh/releases)。

| 产物 | 说明 |
| --- | --- |
| `TwinDesk-Setup-3.3.1-zh-CN.exe` | Windows x64 安装版（NSIS，perMachine，需管理员权限） |

## 目录结构

```
i18n/zh-extra.js              中文补充词表（单一源，构建时复制成三份）
patches/v3.3.1-zh-CN.patch    当前版本补丁（写死文案 + 词表回退链）
patches/v3.2.1-zh-CN.patch    上一版补丁，留档可查
scripts/fetch-upstream.ps1    下载上游指定 tag 源码
scripts/apply-zh.ps1          应用补丁 + 布置词表 + 校验
scripts/build-windows.ps1     安装依赖并构建 NSIS 安装包
scripts/verify-zh.js          词表回归：键是否都落到中文、其他语言是否受影响
docs/                         汉化说明、校验报告与可选的云端构建工作流
```

## 跟随上游新版本

```
# 1. 拉源码
.\scripts\fetch-upstream.ps1 -Tag v3.3.1
# 2. 打补丁（上游改动了同一处代码会在此报冲突，需要重新出补丁）
.\scripts\apply-zh.ps1 -Tag v3.3.1
# 3. 构建（本机无 Windows SDK 时加 -SkipHelper，复用上游预编译 helper）
.\scripts\build-windows.ps1 -SkipHelper
# 4. 词表回归，退出码非 0 说明有键掉回英文
node scripts/verify-zh.js build/src/TwinDesk-3.3.1
```

当前版本回归结果：1088 键中 1078 条输出中文，10 条按约定保留拉丁（AirPlay、AirPlay · {name}、App IDs、Esc、esc、TwinDesk、TwinDesk Web、TwinDesk {version}、Windows、the Mac），漏译 0 条，英文环境输出不变。

## 许可

补丁与词表同样以 GPL-3.0 发布。对应源码 = 上游 InukaAsith/TwinDesk 对应 tag 的源码 + patches/ 中的补丁。本项目不重签、不修改上游二进制组件。仅供个人学习与自用，请支持原项目：<https://github.com/InukaAsith/TwinDesk>
