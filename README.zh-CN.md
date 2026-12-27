<div align="center">
  <img src="apps/macos/Resources/AppIcon/InkLocus.icon/Assets/locus-mark.svg" width="100" alt="InkLocus 图标">
  <h1>InkLocus · 墨域</h1>
  <p>面向科研和写作的 macOS 原生、本地优先 Markdown 工作台。</p>
  <p><a href="README.md">English</a> · <a href="https://github.com/Zukoch/InkLocus/releases">下载</a> · <a href="https://github.com/Zukoch/InkLocus/issues">反馈</a> · AGPL-3.0-only</p>
</div>

InkLocus 基于开源项目 [Hortus](https://github.com/groundgrounder/Hortus) 独立开发，保留 SwiftUI/AppKit 原生界面与 Rust 核心，并增加科研和专注写作工具。

## 功能
- 原生 Markdown 阅读与编辑、实时预览、LaTeX 公式、Mermaid 图表、双链、反向链接、全文搜索、大纲。
- 本地 Markdown 文件夹及单文件编辑。
- 科研工作区：快速建立研究计划、文献和实验笔记。
- 五种模板：研究计划、文献综述、实验日志、会议纪要、日记。
- 实时统计：非汉字词数、汉字数和源文字符数。
- 写作专注模式（Option-Command-J）：隐藏侧栏及格式工具栏，退出后恢复界面。
- 独立应用身份和本地配置，不自动迁移 Hortus 的数据。

## 下载与安装
**v0.4.0 为早期测试版，面向 Apple Silicon（M 系列）且运行 macOS 26 Tahoe 或更新系统的 Mac。** 暂未验证 Intel Mac 或其他平台的 InkLocus 版本。

1. 从 [GitHub Releases](https://github.com/Zukoch/InkLocus/releases) 下载 ZIP。
2. 解压，将 InkLocus.app 拖至「应用程序」。
3. 初版采用临时签名，尚无 Apple Developer ID 签名及公证。先核对 SHA-256 并确认来源；若 macOS 拦截，可在系统设置的「隐私与安全性」中按系统提示单独授权此应用（如果提供该选项）。不要全局关闭 Gatekeeper。

测试版不提供任何担保，请备份重要笔记。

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
需要 Apple Silicon Mac、macOS 26+、带 macOS SDK 的 Xcode，以及通过 rustup 安装的稳定版 Rust。已验证 Xcode 26.6（Swift 6.3.3）及 Rust 1.101.0。

```sh
git clone https://github.com/Zukoch/InkLocus.git
cd InkLocus
CARGO_BUILD_JOBS=2 ./tools/build-macos.sh --inklocus
open build/InkLocus.app
```

打包会包含项目许可证和第三方许可证声明；默认上游构建命令仍生成 Hortus。

## 隐私与共建
笔记以普通本地 Markdown 文件保存。InkLocus 未新增云同步或遥测。可选的 AI 接口及外部 CLI 智能体可能向配置的服务发送上下文，使用前请检查权限和隐私政策。不使用 AI 也能正常编辑。

欢迎提交 Issue、功能建议和 Pull Request。反馈请使用虚构示例，不要上传个人笔记、API 密钥或隐私数据。

## 许可证与致谢
本项目是 Hortus 的非官方衍生版本，基于 v1.6.0 时期的提交 `34513f8`。保留原作者版权声明、Git 历史和第三方授权；InkLocus 改动遵循 **GNU AGPL-3.0-only**（见 [LICENSE](LICENSE)）。贡献同样采用此许可证，示例笔记、字体及第三方资源各自保留原有授权。此测试版的完整对应源码见本仓库发行标签。感谢 Hortus 原作者与社区。
