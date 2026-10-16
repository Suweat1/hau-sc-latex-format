# HAU-SC-LaTeX-Format

河南农业大学软件学院本科毕业论文 LaTeX 模板，严格遵循学校官方格式要求。

[![Engine: LuaLaTeX](https://img.shields.io/badge/engine-LuaLaTeX-3178C6.svg)](https://www.luatex.org/)
[![TeX Live 2024+](https://img.shields.io/badge/TeX%20Live-2024%2B-1F6FEB.svg)](https://tug.org/texlive/)
[![biblatex + biber](https://img.shields.io/badge/references-biblatex%20%2B%20biber-8A2BE2.svg)](https://github.com/plk/biblatex)
[![Font modes](https://img.shields.io/badge/fonts-portable%20%7C%20official-DA8A08.svg)](#字体模式)
[![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20macOS%20%7C%20Linux-444444.svg)](#环境要求)
[![License: Apache 2.0](https://img.shields.io/badge/license-Apache--2.0-2EA44F.svg)](LICENSE)

**模板格式参考来源**：[本科论文撰写要求.pdf](https://rjxy.henau.edu.cn/zlxz.htm)（河南农业大学软件学院 资料下载）

## 功能

- **模块化结构**：封面、原创性声明、版权授权书、目录、摘要、正文各章、参考文献、致谢、评语页独立为单独 .tex 文件，改元数据只需编辑 `main.tex`
- **行政表格（可选）**：任务书、封底、开题报告、中期检查表、指导记录表、4 张评分表共 9 张，默认不编译；递送终版时在 `main.tex` 把 `\showformsfalse` 改为 `\showformstrue` 即附在论文最后
- **格式规范**：严格按学校要求配置字体、字号、行距、页边距、页码（正文 5 号宋体、固定 20 磅行距、三线表、方括号上标引用等）
- **双字体模式**：`portable`（默认，TeX Live 字体优先，回退系统字体留警告）/ `official`（送审终稿，只接受真宋/黑/楷体与 Times New Roman/TeX Gyre Termes，候选全缺才失败——纯 TeX Live 环境即可满足，无需 Windows 字体）
- **参考文献**：biblatex + biber，方括号上标引用 `[1]`，按出现顺序编号
- **图表格式**：小 5 号黑体图名/表名、楷体图注/表注宏（`\tuzhu` / `\biaozhu`）、booktabs 三线表
- **代码块**（试验性）：tcolorbox + listings，语法高亮、底部阴影、外部文件读取，等宽编程字体 + 直引号 + 紧凑行距
- **零商业字体依赖**：只靠 TeX Live 自带字体即可编译；想更贴近官方样例字形，可选接入[推荐的开源中文字体](#推荐的开源中文字体)（`dreamhanserif`：**默认启用**；`zhuquefangsong`：默认关闭，仿宋保持 TeX Live 自带的 FandolFang）

## 快速开始

### 环境要求

- **TeX Live 2024+**（含 LuaLaTeX、biber、latexmk；编译链 `lualatex → biber → lualatex → lualatex` 由 latexmk 自动完成）
- **字体**：两种模式均可只用 TeX Live 自带字体（Fandol、TeX Gyre、Inconsolata），无需额外安装

### 字体模式

官方规范只规定宋体/黑体/楷体三类通用字形家族（从未点名任何微软专有字体），唯一点名的西文字体是 Times New Roman（TeX Live 以 metric 兼容的 TeX Gyre Termes 提供之）。两模式均以 TeX Live（跨平台）为默认环境：

| 模式 | 用途 | 字体边界 | 缺字体行为 |
|------|------|----------|-----------|
| `portable`（默认） | 日常编写 | TeX Live 自带（Fandol / TeX Gyre / Inconsolata）优先，末级放宽到 Noto 等风格近似替代 | 所有回退留 `PackageWarning`；候选全缺才失败 |
| `official` | 送审终稿 | 只接受真宋体/真黑体/真楷体（Fandol 优先，SimSun / Songti SC 等系统宋体同属合规）+ TeX Gyre Termes 或真 TNR | Fandol→系统字体回退留 `PackageInfo`（仍合规，仅字形有细微差异）；某家族候选全缺即失败（fail-fast） |

- 切换方式：编辑 `src/main.tex` 的 `\usepackage[portable]{hau-thesis}` → `\usepackage[official]{hau-thesis}`
- 梦源宋体**默认启用**（`dreamhanserif`）：装了自动生效，没装只留一条警告并退回原有级联，**不影响任何人编译**；仿宋默认**不**换用朱雀仿宋（`zhuquefangsong` 默认关闭）——详见[推荐的开源中文字体](#推荐的开源中文字体)
- 编译前先跑 `test/font_test.tex`：报告 portable 模式实际选用的字体，并逐族检测 official 候选是否就绪（每族任一 OK 即可送审）
- 各平台分别靠哪些系统字体兜底、某族 MISSING 时怎么补，见 [`test/README.md`](test/README.md)；想换用更贴近官方样例的开源字体，见[推荐的开源中文字体](#推荐的开源中文字体)

### 环境测试（建议首次使用前运行）

```bash
cd test
latexmk test.tex          # 1. TeX 环境 + biber 链路测试
latexmk font_test.tex     # 2. 字体可用性测试（宋/黑/楷/Times New Roman/等宽）
```

两项测试均无报错、PDF 正常输出即可编译主模板。测试产物输出在 `test/out/`。

### 编译与清理

```bash
cd src
latexmk main.tex     # 编译（产物：src/build/main.pdf）
latexmk -c           # 清理中间文件（保留 PDF）
```

## 推荐的开源中文字体

> 本节全部为**可选**内容：不安装任何字体也能正常编译。本节面向想获得**更接近官方样例字形**的用户。

### 为什么不直接用官方点名的那两款字体

学校格式要求中点名了两款具体字体，它们都不是可以自由分发的字体：

- **方正小标宋简体**：商业字体（方正字库）。即便只在论文 PDF 里内嵌子集，文件内仍保留字体元信息，向公众分发这样的成品 PDF 涉及授权问题。
- **仿宋\_GB2312**：常见于中文 Windows 环境（但**并非所有版本都预装**，请自行核实本机是否已有），macOS / Linux 通常不自带，也无从合法获取。

本项目作为开源项目，**不内置、不分发**上述字体，也不要求使用者安装它们。格式规范约束的是**字形家族**（宋体 / 黑体 / 楷体 / 仿宋），而不是某一款具体的商业字体——官方唯一点名的西文字体 Times New Roman 亦以 metric 兼容的 TeX Gyre Termes 满足，同理替换成同族的开源字体不构成格式违规。本模板默认即按此原则工作：TeX Live 自带的 Fandol 系列已能满足格式要求。

改用下面两款开源字体的收益是**字形更贴近官方样例**（封面「本科生毕业论文（设计）」的小标宋气质、声明页的仿宋），外加顺带解决**冷僻字缺字**的问题。

### 两款推荐字体

| 用途 | 推荐字体 | 上游 / 开发者 | 许可证 | 状态 |
|------|---------|--------------|--------|------|
| **方正小标宋简体的替代**（「宋体加粗」处的粗档；正文宋体**不换**） | **梦源宋体** Dream Han Serif | Adobe 思源宋体（Source Han Serif）的二次开发；维护者 Pal3love | SIL OFL | 已发布，27 档字重 |
| 仿宋（声明/授权书正文）；**仿宋\_GB2312 的替代** | **朱雀仿宋** Zhuque Fangsong | 璇玑造字（TrionesType，智瑢科技的字库品牌）；复刻 1932 年「南宋」金属活字 | SIL OFL 1.1 | 技术预览版，仅 Regular |

- 梦源字体：<https://github.com/Pal3love/dream-han-cjk>（发布页 <https://github.com/Pal3love/dream-han-cjk/releases>）
- 朱雀仿宋：<https://atomgit.com/TrionesType/zhuque>（AtomGit 为主仓，GitHub 有镜像）

两者都是 **SIL OFL** 许可，可免费商用、可修改、可随文档分发，正适合本项目。

#### 顺带一提：覆盖率

字体家族对了不代表字齐全。实测汉字覆盖（URO = 基本汉字区，容量 20992）：

| 字体 | URO 覆盖 | Ext-A 扩展区 |
|---|---|---|
| Fandol 系列（TeX Live 自带，模板默认） | 7943 | 0 |
| 朱雀仿宋 | 11009 | 79 |
| 梦源宋体 | **20992（URO 全区）** | 6592 |

Fandol 与朱雀仿宋都只覆盖一万字上下（约 GB2312 量级的常用字），远达不到 URO 全区。论文里若出现冷僻字（人名、地名、动植物名、方言用字），可能渲染成空白或方框——**梦源宋体是唯一接近全覆盖的开源选择**。

### 梦源宋体：字重怎么选（重要）

梦源字体的字重号 W1–W27 线性对应字重值 **Wn = 250 + 25×(n−1)**，所以：

| 字重号 | 对应值 | 用途 |
|--------|--------|------|
| W6 | 375 | 比常规宋体还细，本模板不用 |
| W7 | 400 | = Regular。**本模板不需要**（正文宋体不换，仍用 FandolSong 等真宋体） |
| **W12** | 525 | 模拟小标宋的较粗笔形，**推荐装这一档** |
| **W16** | 625 | 同上（小标宋属「标题宋」，横竖比常规宋粗） |
| W20 | 725 | ≈ Bold，作为 `BoldFont` 亦可 |

字重是**按文件**提供的（一个文件一档），所以「下载哪个字重」就是「装了几档」。**本模板只需要一档：W12（或 W16）**——它只被用作「宋体加粗」处的粗档，正文宋体不动。

### 在 LuaLaTeX 里叫什么名字（重要）

luaotfload 只按字体的**拉丁名**建索引，**中文名一律查不到**；并且**名字里带括号会导致按名检索失败**：

| 字体 | 可用的字体名 | 说明 |
|------|-------------|------|
| 梦源宋体 | `Dream Han Serif CN`（家族）、`Dream Han Serif CN W6` / `W7` / `W12`（具体字重） | 中文名「梦源宋体 CN」**查不到**，必须用拉丁名 |
| 朱雀仿宋 | `ZhuqueFangsong-Regular` | 家族名实为 `Zhuque Fangsong (technical preview)`，**括号使按名检索失败**，只能用去掉扩展名的文件名 |

不确定时先查一下：

```bash
luaotfload-tool --find="Dream Han Serif CN"
luaotfload-tool --find="ZhuqueFangsong-Regular"
```

或直接编译 `test/font_test.tex`，其中的「推荐开源字体检测」会逐一报告是否已就绪。

### 安装到系统

从发布页下载后，按平台安装（**用户级安装即可，不需要管理员权限**）：

| 平台 | 用户级安装（推荐） | 系统级安装 |
|------|------------------|-----------|
| **macOS** | 双击 `.ttf` → 字体册 →「安装字体」；或 `cp *.ttf ~/Library/Fonts/` | `sudo cp *.ttf /Library/Fonts/` |
| **Windows** | 选中 `.ttf` → 右键 →「安装」 | 右键 →「为所有用户安装」；或复制到 `C:\Windows\Fonts` |
| **Linux** | `mkdir -p ~/.local/share/fonts && cp *.ttf ~/.local/share/fonts/ && fc-cache -fv` | `sudo cp *.ttf /usr/share/fonts/` |

装完**刷新一次字体库缓存**（否则 LaTeX 可能仍报找不到字体）：

```bash
luaotfload-tool --update
```

多数情况下首次编译会自动重建索引（日志出现 `luaotfload | db : Reload initiated`）；只有报「找不到字体」时才需要手动执行。装完请重跑 `cd test && latexmk font_test.tex` 确认状态变为 OK——**这是验证你是否装对了的唯一依据**。

### 接入推荐字体

**方式一：宏包选项（推荐，一行）** —— `src/main.tex` 里已经写好了：

```latex
\usepackage[portable,dreamhanserif]{hau-thesis}
```

| 选项 | 作用 | 模板默认 |
|------|------|------|
| `dreamhanserif` | **只把宋体的粗档**换成梦源宋体 W12/W16（方正小标宋简体的替代；正文宋体不动） | **启用** |
| `zhuquefangsong` | 仿宋改用朱雀仿宋 | 关闭（观感不如 TeX Live 自带的 FandolFang） |

两个选项可单独使用；**没装字体的用户不必做任何事**（见下），不想用就删掉对应选项。

语义是「**优先使用（若已安装）**」：命中才生效，原有级联**原样保留**作兜底；字体没装就只留一条 `PackageWarning` 并退回原链，**不产生新的编译失败点**。

**`dreamhanserif` 换的是哪一处**：正文宋体**不换**（仍是 TeX Live 的 FandolSong 等真宋体），只把**加粗档**指到梦源宋体——也就是封面子标题、声明/授权书标题、封面信息行的值这些「宋体加粗」的地方，取 `W12`（525）/ `W16`（625）/ `W20`（725）里第一个可用的，更贴近官方要求的方正小标宋简体。粗档候选**刻意排除 W8/W9/W10**——它们与常规档差距过小，等于没加粗。**只装单档字重不再有坑**：常规档始终是级联里的真宋体，找不到更粗的档就安静退回该家族自带粗档（只留一条警告，不影响编译）。

**方式二：手动改源码**（当你要用选项没覆盖的字体或字重时）—— 在 `src/hau-thesis.sty` 对应级联**之后追加一层覆盖**即可，原有兜底同样原样保留：

```latex
% 宋体级联（\IfFontExistsTF{FandolSong}...）之后追加；BoldFont 写你想用的档位
\IfFontExistsTF{Dream Han Serif CN}
  {\hau@decl@song{Dream Han Serif CN}{BoldFont=Dream Han Serif CN W12}}{}

% 仿宋级联（\IfFontExistsTF{FandolFang}...）之后追加
\IfFontExistsTF{ZhuqueFangsong-Regular}
  {\hau@decl@fang{ZhuqueFangsong-Regular}{BoldFont=ZhuqueFangsong-Regular}}{}
```

**方正小标宋简体的替代不必单独改**：封面子标题、声明页/授权书页标题、行政表格大标题统一走 `\zihaobiaosong` 这一个宏，而它定义为 `\songti\bfseries`——所以只要宋体家族的 `BoldFont` 指向梦源宋体 W12/W16，这些标题会**自动**取到较粗的标题宋字形，全模板一处生效。

无论用哪种方式，改完重编译，日志里的字体汇总行（`PackageInfo`）会列出实际选用的字体：

```bash
cd src && latexmk main.tex
```

### 若必须使用原版的 仿宋\_GB2312 / 方正小标宋简体

若院系或导师明确要求使用原版字体，请自行获取安装后，把上面 ①②③ 处的字体名改成 `仿宋_GB2312` 等对应名称即可（**该款字体的授权与分发风险请自行确认**）。

下面这份是网上公开的下载页，**本项目仅作转载，不提供、不托管任何字体文件**：

- 上海对外经贸大学信息化办公室、信息技术中心《常用字体（方正小标宋简体、仿宋GB2312、楷体GB2312）下载》
  <https://itc.suibe.edu.cn/2024/0319/c16967a168678/page.htm>
- 该页面内容及其解释权归**上海对外经贸大学信息化办公室、信息技术中心**所有。

### 信息来源与免责声明

本节所列字体的上游来源、开发者、许可证与字重信息，均**收集自网络与各项目官方发布页**，本文档仅作汇总与转载，不对其准确性、完整性与时效性作任何保证。相关字体及其名称的著作权、商标权与解释权归各自原作者/发布方所有：梦源字体归其维护者 **Pal3love**，朱雀仿宋归**璇玑造字（TrionesType / 智瑢科技）**，上游思源字体归 **Adobe**，方正小标宋简体归**方正字库**，仿宋\_GB2312 等其余第三方字体的权利归各自权利人。

本项目不对上述字体的获取、安装、使用及由此产生的任何后果承担责任；正式使用前请**自行阅读对应许可证原文**（SIL OFL 1.1），商业字体（含方正小标宋简体、仿宋\_GB2312 等）的使用与分发授权请自行向权利方确认。

## 使用方法

### 1. 填写论文元数据

编辑 `src/main.tex` 顶部的元数据块，无需改动其他文件：

```latex
\newcommand{\thesistitle}{不同质地潮土夏玉米推荐施肥效应研究}
\newcommand{\thesistitleEN}{Effects of Recommend Fertilization ...}
\newcommand{\schoolname}{河南农业大学}
\newcommand{\department}{农学院}
\newcommand{\studentname}{×××}
\newcommand{\stuid}{×××××××××}
\newcommand{\major}{农学}
\newcommand{\advisor}{×××\quad 教授}
\newcommand{\submitdate}{二〇二二年五月十日}   % 封面撰写日期（中文大写）
\newcommand{\signdate}{2025年\hspace{1.5em}月\hspace{1.5em}日}  % 声明/授权书/评语页签名日期
```

> 封面「专业」一行：官方样例给了 3 行备选（三个专业方向三选一），模板默认只留 1 行以保证封面恰好一页；需要多行时取消 `src/cover.tex` 中对应两行的注释。

### 2. 撰写章节

- 正文写在 `src/intro.tex`（引言）、`src/chap01.tex`、`src/chap02.tex`，标题直接用 `\section{}` / `\subsection{}` / `\subsubsection{}`（4 号 / 小 4 号 / 5 号黑体自动套用，序号与标题之间空一格由模板处理）
- 新增章节：新建 `src/chap03.tex`，并在 `main.tex` 中 `\input{chap03}`
- 中英文摘要：`src/abstract.tex`；致谢：`src/acknowledgements.tex`

### 3. 参考文献

- 文献条目写入 `ref/references.bib`
- 正文引用：`\autocite{citekey}` → 上标 `[1]`（五号 Times New Roman，按出现顺序编号；多条连排自动 `[1,2]`）
- 如需改为著者-出版年制（方式二），见 `src/hau-thesis.sty` 参考文献小节的切换说明

### 4. 图与表

```latex
% 图：图注用 \tuzhu（小5楷体，排在图下、图序上方）
\begin{figure}[htbp]
  \centering
  \includegraphics[width=0.8\textwidth]{../res/your-image.png}
  \tuzhu{注：图中不同小写字母表示处理间差异显著（P<0.05）}
  \caption{不同施肥处理对夏玉米产量的影响}
  \label{fig:yield}
\end{figure}

% 表：三线表 + 表注 \biaozhu（小5楷体，左起空二字，排在表下）
\begin{table}[htbp]
  \centering
  \caption{土壤基本理化性质}
  \begin{tabular}{llll}
    \toprule
    ...
    \bottomrule
  \end{tabular}
  \biaozhu{注：表中 pH 为 ASI 法测得。}
\end{table}
```

- 图序/图名、表序/表名由 `\caption{}` 自动生成（小 5 号黑体，序号与名称之间空一个字）
- **全文只有一个图（或表）时不加序号**：用 `\caption*{图名}`（caption 宏包自带形式）
- 图、表随文出现且不跨页拆分，`[htbp]` 浮动机制的默认行为已符合官方要求

### 5. 代码块（试验性）

```latex
% 内联代码块
\begin{codeblock}{python}
print("Hello")
\end{codeblock}

% 从外部文件读取（推荐，代码与论文源分离）
\inputcode{python}{../code/example.py}
```

- 等宽编程字体自动级联（规范未规定代码字体，两种模式共用）：Inconsolata → Fira Mono → Menlo → Consolas → Latin Modern Mono
- 代码内的 `'` `` ` `` `--` 保持直引号 / 双连字符（适合编程阅读），行距已收紧为编辑器直觉

### 6. 附加页面与行政表格

- **前置页面**（封面之后、目录之前，均不编页码）：`declaration.tex`（原创性声明）、`authorization.tex`（版权使用授权书）——标题与正文格式由 `hau-thesis.sty` 的 `\decltitle` / `declbody` / `\declsignline` 提供，签名日期取 `\signdate`
- **评语页**：`review.tex`（指导教师评语、答辩委员会评语），排在致谢之后、继续阿拉伯页码
- **行政表格（9 张）**：默认**不编译**。递送终版时把 `src/main.tex` 的 `\showformsfalse` 改为 `\showformstrue`，9 张表（任务书、封底、开题报告、中期检查表、指导记录表、指导教师/评阅人/答辩/综合成绩评分表）即附在论文最后，每张另起一页、不编页码；不启用时 `tabularray` 依赖完全不加载

## 项目结构

```
├── src/                        # LaTeX 源文件
│   ├── main.tex                # 主文件：元数据定义 + 模块组装（改字体模式也在这里）
│   ├── hau-thesis.sty          # 格式宏包（字体/标题/图表/参考文献/代码块），格式配置唯一真源
│   ├── cover.tex               # 封面（校徽/书法校名图片 + 题目 + 7 行信息 + 撰写日期）
│   ├── declaration.tex         # 原创性声明页
│   ├── authorization.tex       # 版权使用授权书页
│   ├── toc.tex                 # 目录（自动生成，不编页码）
│   ├── abstract.tex            # 中英文摘要（罗马页码 I、II 从此起算）
│   ├── intro.tex               # 引言
│   ├── chap01.tex              # 第 1 章（示例：材料与方法）
│   ├── chap02.tex              # 第 2 章（示例：结果与讨论）
│   ├── references.tex          # 参考文献（biblatex 自动输出）
│   ├── acknowledgements.tex    # 致谢
│   ├── review.tex              # 评语页（指导教师评语 / 答辩委员会评语）
│   ├── forms/                  # 行政表格区（可选，默认不编译）
│   │   ├── forms-all.tex       #   总入口
│   │   └── form-*.tex          #   任务书·封底·开题报告·中期检查表·指导记录表·4 张评分表
│   ├── .latexmkrc              # latexmk 配置（LuaLaTeX + biber，产物输出到 build/）
│   └── build/                  # 编译产物目录（main.pdf，仅 .gitkeep 入库）
├── ref/
│   └── references.bib          # 参考文献数据库
├── res/                        # 图片资源（校徽、校名、插图）
├── code/                       # 示例代码（供 \inputcode 引用）
│   └── example.py
├── test/                       # 环境与字体自检
│   ├── test.tex                # TeX 环境 + biber 链路测试
│   ├── font_test.tex           # 字体可用性测试（宋/黑/楷/Times New Roman/等宽 + 直引号验证）
│   ├── README.md               # 自检说明：输出怎么读 + 各平台字体兜底情况
│   ├── test.bib                # 测试用参考文献
│   ├── .latexmkrc              # 测试专用配置（产物输出到 out/）
│   └── out/                    # 测试编译产物目录（仅 .gitkeep 入库）
├── LICENSE                     # Apache License 2.0
└── README.md
```

## 格式速查

| 部分 | 字体 | 字号 |
|------|------|------|
| 封面·子标题 | 宋体加粗（官方要求方正小标宋简体，商业字体，以真宋体加粗替代；本项目默认取[梦源宋体](#推荐的开源中文字体) W12 作粗档，更贴近小标宋笔形） | 一号 (26pt) |
| 封面中文题目 | 黑体加粗 | 小2号 (18pt) |
| 封面英文题目 | Times New Roman 加粗 | 小2号 (18pt) |
| 封面信息行标签 / 值 | 黑体 / 宋体加粗带下划线 | 小三 (15pt) |
| 声明·授权书标题 | 宋体加粗（同上替代） | 22pt |
| 声明·授权书正文 | 仿宋（**全篇只有这两页用仿宋**；可换用[朱雀仿宋](#推荐的开源中文字体)） | 三号 (16pt) |
| 评语页正文 | 宋体 | 四号 (14pt) |
| 行政表格内文 | 宋体（数字 TNR） | 五号 (10.5pt) |
| 一级标题 | 黑体 | 四号 (14pt) |
| 二级标题 | 黑体 | 小四号 (12pt) |
| 三级标题 | 黑体 | 五号 (10.5pt) |
| 正文 | 宋体 | 五号 (10.5pt) |
| 正文行距 | 固定值 20 磅 | — |
| 页边距 | 上下 2.5cm，左右 3cm | — |

完整格式规范（页码、图表注、关键词、参考文献样式等）见 `src/hau-thesis.sty` 内注释，以官方 [本科论文撰写要求.pdf](https://rjxy.henau.edu.cn/zlxz.htm) 为准。

## 开源协议

本项目采用 [Apache License 2.0](LICENSE) 开源协议。
