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

- **模块化结构**：封面、目录、摘要、正文各章、参考文献、致谢独立为单独 .tex 文件，改元数据只需编辑 `main.tex`
- **格式规范**：严格按学校要求配置字体、字号、行距、页边距、页码（正文 5 号宋体、固定 20 磅行距、三线表、方括号上标引用等）
- **双字体模式**：`portable`（默认，TeX Live 字体优先，回退系统字体留警告）/ `official`（送审终稿，只接受真宋/黑/楷体与 Times New Roman/TeX Gyre Termes，候选全缺才失败——纯 TeX Live 环境即可满足，无需 Windows 字体）
- **参考文献**：biblatex + biber，方括号上标引用 `[1]`，按出现顺序编号
- **图表格式**：小 5 号黑体图名/表名、楷体图注/表注宏（`\tuzhu` / `\biaozhu`）、booktabs 三线表
- **代码块**（试验性）：tcolorbox + listings，语法高亮、底部阴影、外部文件读取，等宽编程字体 + 直引号 + 紧凑行距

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
- 编译前先跑 `test/font_test.tex`：报告 portable 模式实际选用的字体，并逐族检测 official 候选是否就绪（每族任一 OK 即可送审）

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
\newcommand{\submitdate}{二〇二二年五月十日}   % 中文大写日期
```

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

## 项目结构

```
├── src/                        # LaTeX 源文件
│   ├── main.tex                # 主文件：元数据定义 + 模块组装（改字体模式也在这里）
│   ├── hau-thesis.sty          # 格式宏包（字体/标题/图表/参考文献/代码块），格式配置唯一真源
│   ├── cover.tex               # 封面
│   ├── toc.tex                 # 目录（自动生成，不编页码）
│   ├── abstract.tex            # 中英文摘要（罗马页码 I、II 从此起算）
│   ├── intro.tex               # 引言
│   ├── chap01.tex              # 第 1 章（示例：材料与方法）
│   ├── chap02.tex              # 第 2 章（示例：结果与讨论）
│   ├── references.tex          # 参考文献（biblatex 自动输出）
│   ├── acknowledgements.tex    # 致谢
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
│   ├── test.bib                # 测试用参考文献
│   ├── .latexmkrc              # 测试专用配置（产物输出到 out/）
│   └── out/                    # 测试编译产物目录（仅 .gitkeep 入库）
├── LICENSE                     # Apache License 2.0
└── README.md
```

## 格式速查

| 部分 | 字体 | 字号 |
|------|------|------|
| 封面中文题目 | 黑体加粗 | 小2号 (18pt) |
| 封面英文题目 | Times New Roman 加粗 | 小2号 (18pt) |
| 一级标题 | 黑体 | 四号 (14pt) |
| 二级标题 | 黑体 | 小四号 (12pt) |
| 三级标题 | 黑体 | 五号 (10.5pt) |
| 正文 | 宋体 | 五号 (10.5pt) |
| 正文行距 | 固定值 20 磅 | — |
| 页边距 | 上下 2.5cm，左右 3cm | — |

完整格式规范（页码、图表注、关键词、参考文献样式等）见 `src/hau-thesis.sty` 内注释，以官方 [本科论文撰写要求.pdf](https://rjxy.henau.edu.cn/zlxz.htm) 为准。

## 开源协议

本项目采用 [Apache License 2.0](LICENSE) 开源协议。
