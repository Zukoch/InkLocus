<div align="center">
  <img src="apps/macos/Resources/AppIcon/InkLocus.icon/Assets/locus-mark.svg" width="100" alt="InkLocus 图标">
  <h1>InkLocus · 墨域</h1>
  <p>面向科研和写作的 macOS 原生、本地优先 Markdown 工作台。</p>
  <p><a href="README.md">English</a> · <a href="https://github.com/Zukoch/InkLocus/releases">下载</a> · <a href="https://github.com/Zukoch/InkLocus/issues">反馈</a> · AGPL-3.0-only</p>
</div>

InkLocus（墨域）是一款面向科研、知识管理与专注写作的 macOS 原生 Markdown 工作台。以本地文件为中心，结合 SwiftUI/AppKit 原生界面与 Rust 核心，让阅读、思考和写作更轻盈。

## 版本状态

**默认分支现为 v0.5.0 实验性兼容与多语言界面源码预览。** 目前可直接下载安装的仍是 **v0.4.0**（Apple Silicon、macOS 26+），尚未发布 v0.5 安装包。

| 源码预览 | 验证状态 |
| --- | --- |
| macOS 26（Apple Silicon） | v0.5 本机完整构建、三种冷启动、中英俄语言资源检查均通过；已实际验证中文与俄语界面。 |
| macOS 15（Apple Silicon） | v0.5 最新代码已在 macOS 15.8.3 ARM64 的 [GitHub Actions](https://github.com/Zukoch/InkLocus/actions/runs/52131251153/attempts/3) 通过完整构建、经典图标、三语资源、三种后台冷启动和五项功能冒烟测试；完整交互回归尚待验证。 |
| macOS 14（Apple Silicon） | App 与 CLI 最低编译目标均为 14.0，尚未验证实际运行。 |
| macOS 12/13 与 Intel Mac | 尚未适配或验证，不属于本预览的支持范围。 |

详见 [兼容性预览说明](docs/macos14-preview.md)。

## 功能
- v0.5 源码预览提供英语、简体中文和俄语界面。
- 原生 Markdown 阅读与编辑、实时预览、LaTeX 公式、Mermaid 图表、双链、反向链接、全文搜索、大纲。
- 本地 Markdown 文件夹及单文件编辑。
- 科研工作区：快速建立研究计划、文献和实验笔记。
- 五种模板：研究计划、文献综述、实验日志、会议纪要、日记。
- 实时统计：非汉字词数、汉字数和源文字符数。
- 写作专注模式（Option-Command-J）：隐藏侧栏及格式工具栏，退出后恢复界面。
- 独立应用身份与本地配置，不自动迁移其他应用的数据。

## 下载与安装
**目前可下载的 v0.4.0 为早期测试版，面向 Apple Silicon（M 系列）且运行 macOS 26 Tahoe 或更新系统的 Mac。** 暂未验证 Intel Mac 或其他平台的 InkLocus 版本。

1. 从 [GitHub Releases](https://github.com/Zukoch/InkLocus/releases) 下载 ZIP。
2. 解压，将 InkLocus.app 拖至「应用程序」。
3. 初版采用临时签名，尚无 Apple Developer ID 签名及公证。先核对 SHA-256 并确认来源；若 macOS 拦截，可在系统设置的「隐私与安全性」中按系统提示单独授权此应用（如果提供该选项）。不要全局关闭 Gatekeeper。

测试版不提供任何担保，请备份重要笔记。

## 界面语言（v0.5 预览）

默认跟随 macOS 系统语言。若只希望切换 InkLocus 的界面，在「系统设置 → 通用 → 语言与地区 → 应用程序」添加 InkLocus，选择 English、简体中文或 Русский，重新打开应用即可，无需修改整台 Mac 的语言。不会翻译或改变笔记内容。详见[界面语言说明](docs/ui-languages.md)。

## 快速上手

### 1. 打开工作区
启动 InkLocus，选择「打开文件夹」（⌘O）打开已有 Markdown 笔记文件夹，或选择「打开文件」（⇧⌘O）单独编辑一份文档。笔记仍是磁盘上的普通文件；如希望仅保存在本机，请选择不参与 iCloud 同步的本地目录。

### 2. 新建科研工作区
在欢迎页点击「新建科研工作区」，选择保存位置并输入尚未存在的文件夹名称。程序会创建以下四份普通 Markdown 文件，不会覆盖既有文件：

| 文件 | 用途 |
| --- | --- |
| `00-Start.md` | 工作区索引、今日任务 |
| `01-Research Plan.md` | 研究问题、假设、方法与评价指标 |
| `02-Literature Review.md` | 论文来源、论点、证据与局限性 |
| `03-Experiment Log.md` | 数据集、方法、参数、实验结果与失败案例 |

### 3. 编写与管理笔记
在左侧文件树选择文档，双击阅读区或按 ⌘E 切换阅读/编辑，⌘/ 切换 Markdown 源码模式，⌘S 保存。底部统计栏显示非汉字词数、汉字数和源文字符数，统计包含 Markdown 语法及空白。在文件夹工作区，点击底部「专注写作」按钮或按 ⌥⌘J，可以隐藏或恢复侧栏与格式工具栏。

在「文件 → 从模板新建」菜单或文件树上方的模板选项中，选择研究计划、文献综述、实验日志、会议纪要或日记，输入新文件名。若文件已存在，程序会拒绝覆盖。

### 4. 体验 Markdown
在新建的测试笔记中输入以下内容，然后切换到阅读模式：

```markdown
# 研究日记

- [ ] 阅读一篇论文
- [x] 记录今日结果

**核心发现：** 有效的基线对比很重要。

公式：$E = mc^2$

[[01-Research Plan]]
```

双链可按文件名跳转到其他笔记，大纲用于定位标题，反向链接用于查找引用当前笔记的文档。Mermaid 图表使用 `mermaid` 围栏代码块。

### 常用 Mac 快捷键

| 快捷键 | 功能 |
| --- | --- |
| ⌘O / ⇧⌘O | 打开文件夹 / 文件 |
| ⌘N / ⇧⌘N | 新建笔记 / 文件夹 |
| ⌘S | 保存 |
| ⌘E / ⌘/ | 阅读与编辑切换 / 源码模式 |
| ⌘P / ⇧⌘F | 快速打开笔记 / 全文搜索（文件夹工作区） |
| ⌥⌘J | 专注写作（文件夹工作区） |
| ⇧⌘D | 聚焦选中的 Mermaid 图表（可用时） |

### 常见问题与反馈
- 若首次打开被 macOS 拦截，请先核对下载包的校验值，并按照安装章节单独授权；不要关闭系统安全机制。把 SHA256SUMS.txt 和 ZIP 放在同一目录，在该目录的终端执行 `shasum -c SHA256SUMS.txt`。
- 新建工作区时若名称已存在，请另取名称或直接打开已有文件夹。重要笔记请定期备份。
- 遇到问题可到 GitHub Issues 反馈，附上应用版本、macOS 版本、芯片型号、复现步骤及虚构示例；请勿上传私人笔记或密钥。

## 从源码构建
v0.5 源码预览使用 Apple Silicon Mac、Xcode 26.x（含 macOS SDK）和通过 rustup 安装的稳定版 Rust。当前修订已在 macOS 26、Xcode 26.6（Swift 6.3.3）、Rust 1.101.0 下构建成功；当前代码亦在 macOS 15.8.3、Xcode 26.3 下成功构建并通过自动化冒烟测试。最低编译目标不代表实际运行已验证。

```sh
git clone https://github.com/Zukoch/InkLocus.git
cd InkLocus
CARGO_BUILD_JOBS=2 SWIFT_BUILD_JOBS=2 ./tools/build-macos.sh --inklocus
open build/InkLocus-compat14.app
```

打包会包含项目许可证和第三方许可证声明，请使用 `--inklocus` 参数构建本应用。

## 隐私与共建
笔记以普通本地 Markdown 文件保存。InkLocus 未新增云同步或遥测。可选的 AI 接口及外部 CLI 智能体可能向配置的服务发送上下文，使用前请检查权限和隐私政策。不使用 AI 也能正常编辑。

欢迎提交 Issue、功能建议和 Pull Request。反馈请使用虚构示例，不要上传个人笔记、API 密钥或隐私数据。

## 许可证与致谢
InkLocus 遵循 **GNU AGPL-3.0-only** 开源许可证（[LICENSE](LICENSE)）。本项目为已有开源软件的修改版本，修改日期为 2026 年 12 月 27 日；保留原版权声明及第三方授权；原始 Git 历史保留在 `main` 分支和 v0.4.0 发行标签。贡献采用相同许可证，字体、示例笔记及其他资源保留各自授权。完整对应源码见发行标签；详细的[版权致谢与源码来源](NOTICE.md)另行列示。
