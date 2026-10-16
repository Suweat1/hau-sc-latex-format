# CLAUDE.md

Guidance for Claude Code when working in this repository.

> 本文件既给 Claude Code 用，也是本仓库的**规范真源**：格式数值、冲突裁决、踩坑记录都写在这里。
> **2026-10-16 起纳入版控**（此前仅本地）。文中引用的学校原件与渲染页实测材料在本机
> `~/Documents/科技论文写作/`，**不在仓库内**——复核时按文中路径取用。

## 协作约束

**Claude 禁止使用任何写操作的 git 命令**（commit / push / merge …）。提交一律由用户自行执行。

## 一、排版核对规则（动任何数值前先读）

**上一轮改错的三类根因（都是方法问题，不是能力问题）**：

1. **把渲染 PDF 的实测值当成了官方值** —— 封面信息行 32.4 → 49.08、日期间距 → 103.32，全是替换字体的假象。（讽刺的是，「渲染行距不可信」这条当时就写在笔记里，却没拿它检验手里的数。）
2. **间距靠「估」不靠「数」** —— 用 `\vspace{N\baselineskip}` 表达「N 个空段」，而那个 `\baselineskip` 是上一段遗留的值。没回 docx 数空段落。
3. **只核一个数，不核结构与整体** —— 横向没核（关键词该顶格却缩进）、整体没核（改完才发现封面溢页）、宏包默认行为当透明（`\tableofcontents` 的幽灵标题行、`\l@section` 的 `\addvspace`）。

下面 5 条规则就是针对这三类的。

### 1. 两个真源，各有可靠面

- **docx XML = 逐 run 真源**：行距、缩进、字号、**空段落数与位置**、边框粗细，一律取它。
  用户手工复制版 `~/Documents/科技论文写作/手动复制粘贴-*.docx` 可直接 `unzip` 读 `word/document.xml`。
  换算：`line="432" auto` → 倍数 = 432/240 = 1.8；`line="660" exact` → 固定 33 磅；`w:sz w:val="32"` → 16pt（半磅）；`w:firstLine="723"` → 36.15pt（twips ÷ 20）。
- **官方渲染页 PDF 只信四样**：x 坐标、字号、矢量线（下划线、表格框）、图片边界。位置见 `~/Documents/科技论文写作/gen_template/refs/_render_orig/`。页码映射：**p4/p5 封面、p6 声明页、p7 授权书页、p8 目录、p10 摘要、p11 Abstract、p12 起正文、p14 参考文献、p15 致谢、p16/p17 评语页**。
- ⚠️ **渲染页的「倍数行距」一定是假的**。Word 行距 = 倍数 × 渲染机实际解析到的字体单倍行高，而渲染机缺宋体/黑体/仿宋 → 落到 PingFang（1.818em）等替代字体。例：封面信息行 docx 写 1.8 倍，官方渲染量出 49.08pt（=1.8×1.818×15），**真值是我们算的 32.4pt**（=1.8×1.2×15）。**固定行距（`exact`）的渲染值则可信**（不受字体影响）。

### 2. 间距不要「估」，要数结构或量差值

- 优先**回 docx 数空段落**（Word 靠真实存在的空段落撑间距），按「空段 = 该段行高」换算成**显式 pt**。
- ⚠️ **绝不用 `\vspace{N\baselineskip}` 表示「N 个空段」**：那里的 `\baselineskip` 是**上一段遗留的状态**（实测 20.07pt），不是当前正文行高（如仿宋三号 1.5 倍 = 28.8pt）。
- 拿不准就量：pymupdf 取两基线之差；关系是线性的（`实测 = 常数 + \vspace 值`），一次探针即可解出常数。

### 3. 把 LaTeX/宏包的默认行为也当变量核

已知的「看不见的额外间距」：

- `\tableofcontents` 会额外排一个空的标题行（`\section*{\contentsname}`，置空 `\contentsname` 也没用）。要纯条目 → 改用 `\makeatletter\@starttoc{toc}\makeatother`。
- article.cls 的 `\l@section` 自带 `\addvspace{1.0em}`，**一级目录条目之间会多一截**（12pt 字号下 12pt）。`.toc` 组内 `\let\addvspace\@gobble` 屏蔽（`\@dottedtocline` 用的是 `\vskip`，不受影响）。
- `p{}` 列里 `\\[d]` 与行末负提升 `\rule[-h]{0pt}{h}` **都不影响行高**。要精确行高 → `l` 列 + `\parbox[t][H][t]`，并把 `\arraystretch` 归零（否则每行多 `\@arstrutbox` 的深度 ≈5.85pt）。
- `\vspace*` 在 `\parbox` 开头生效，普通 `\vspace` 会被吞。

### 4. 改完必须量回去（横向 + 纵向 + 整体）

- **横向也核**：顶格还是缩进（官方顶格的关键词行，我们曾继承 2 字缩进）。
- **纵向也核**：量目标基线差。
- **整体也核**：总高度 / 页数（曾改完才发现封面溢到第 2 页）。

### 5. PDF / 图片只能用 Python 解析

用现成环境 `/tmp/pdfinspect/.venv/bin/python`（已装 pymupdf）；需要新环境就在 `/tmp` 下 `uv venv` + `uv pip install`（不要 `pip --user`，不要 brew 装 poppler）。
**禁止用 Read 工具读任何 PDF 或图片**（PNG/JPG/SVG 都不行）。手段：`get_text()`（文本+坐标）、`get_drawings()`（矢量线）、`get_fonts()` + `extract_font()`（0 字节 = 未嵌入的幽灵字体）、`get_image_info()`（图片位置）。

## 二、Project Goal

构建河南农业大学软件学院本科学位论文 LaTeX 模板，产出版式与学校官方文档一致的 `.tex` 项目。

**现行唯一权威来源**：学校 `本科论文封皮及撰写格式20240520.doc`（含 128 条格式批注）。其逐元素解析工程在本机 `~/Documents/科技论文写作/gen_template/`（**不在仓库内**）：`refs/撰写格式要求.md`（条文）、`refs/封面解析.md`、`refs/声明与授权书解析.md`、`refs/表格要求.md`（9 张表）、`refs/前置页元数据对照.md`（手工汇总）、`refs/手动docx解析.md`（XML 逐段）。

冲突裁决：**格式数值以官方 .doc 为准；排版取舍以用户手工复制版 docx 为准**；原件节1-3 纸宽 21.5cm 属原件瑕疵，一律归一 A4。

`MinerU_latex_hau.tex`（旧 PDF 转换稿）仅作历史参考，本地保留、远端不追踪。

**编译主文件前先跑 `test/font_test.tex` 自检字体**，有 MISSING 按提示装好再编译。

## 三、编译与自检

```bash
cd src && latexmk main.tex     # 主文件（产物 src/build/main.pdf）
cd src && latexmk -c           # 清理

cd test && latexmk test.tex    # TeX 环境 + 宏包 + biber 链路
cd test && latexmk font_test.tex   # 宋/黑/楷/Times New Roman 字体可用性
```

LuaLaTeX（`src/.latexmkrc` 里 `$pdf_mode = 4`），输出到 `src/build/`，后端 biber，流程 `lualatex → biber → lualatex → lualatex`。

## 四、项目结构

```
src/     main.tex（元数据 + 模块组装）  hau-thesis.sty（格式真源）
         cover / toc / abstract / intro / chap01 / chap02 / references / acknowledgements
         declaration / authorization / review   ← 20240520 版新增的前置页与评语页
         forms/（9 张行政表格，默认不编译，见 \ifshowforms）
ref/references.bib    res/（校徽、校名、插图）    code/（示例代码）
test/                 README.md    CLAUDE.md（本文件）
```

模块化：改元数据只动 `main.tex` 顶部的 `\newcommand` 块；加章节新建 `src/chapXX.tex` 再 `\input{chapXX}`。
引用用 `\autocite{citekey}`（`autocite=superscript` → 上标方括号）；代码块用 `\inputcode{language}{path}` 或 `codeblock` 环境。

## 五、关键实现约定

- **字体链的唯一真源是 `src/hau-thesis.sty` 的「中文字体」小节**（宋/黑/楷/仿四族各一条 `\IfFontExistsTF` 级联，Fandol 为首选）。**不要在 CLAUDE.md 维护 fallback 链**；要调就只改 `.sty`，并同步 `test/font_test.tex` 的检测表。
- `\zihaobiaosong` = 方正小标宋简体的合规替代（= `\songti\bfseries`）。拿到正品字体时只改这一个宏。
- **行距是乘性的**：全局 `\linespread{1.5873}` 会把任何显式 `\fontsize{a}{b}` 里的 b 再乘一遍（撰写日期 33pt → 52pt）。凡显式给 baselineskip 处**先写 `\linespread{1}`**；表格区还要在入口 `\linespread{1}\selectfont`，否则 tabularray 行高按 20pt 起算、表格溢出页面。
- **页首留白不能用 `\baselineskip`**：那里是上一页遗留的字体状态。页首 `\vspace*` 有 `\topskip` 一次性效应（基线 ≈ 113.76 + v），声明页/授权书页的校准值是 `16.6pt` / `11.8pt`。
- `\tuzhu` / `\biaozhu`（图注/表注）**必须带 `\begingroup…\par\endgroup`**：宏内切字体会泄漏到环境外（曾致后半篇正文变楷体且零警告）。

## 六、格式规范要点

### 页面
A4，页边距上下 2.5cm、左右 3cm；单面打印、左边装订。

### 前置页与正文之外
| 部分 | 格式 |
|---|---|
| 封面·校徽 | 64.8×64.8pt = 2.286cm，左对齐，页顶无空行 |
| 封面·书法校名 | 宽 10.5cm，居中，段前 23.4pt |
| 封面·子标题 | 方正小标宋一号 26pt **加粗**（→ `\zihaobiaosong`），段前 15.6pt，单倍行距 |
| 封面·中/英文题目 | 小2号；中文黑体加粗、英文 Times New Roman 加粗，均居中、1.5 倍行距；**两者是相邻段落，中间无空段** |
| 封面·信息行（学院/学生姓名/学号/专业/指导教师） | 首行缩进 5 字、1.8 倍行距（15pt → **32.4pt**）；标签黑体小三（2 字标签撑成 4 字位 = 60pt），后接下划线字段：**定长 32 个半角位 = 16 字 = 240pt**（官方 docx 逐 run 数出来「值前后空格合计恒为 32 半角位」，官方渲染实测下划线 220.05→460.5pt 坐实），值宋体小三加粗**居中**于字段内（原件的空格数只是配平手调，视觉即「内容在下横线的中间」）。官方样例「专业」有 3 行备选，模板默认只留 1 行（其余注释在 `cover.tex`） |
| 封面·撰写日期 | 宋体小三居中，固定行距 33 磅，中文大写数字 |
| 声明页 / 授权书页 | 标题：方正小标宋 22pt、居中、固定行距 33 磅、**不加粗**（与封面的 26pt 加粗**不对称**，是官方原样）。正文：仿宋三号 16pt、1.5 倍行距（28.8pt）、段后 6pt、左缩进 17.95pt、首行缩进 **36.15pt**（docx `firstLine=723`）。签名/日期行同为仿宋三号（`\declsignline` 自带字体设置，不能在 `declbody` 外裸用），缩进取**渲染页实测 x**：声明 198/197/229pt、授权书 192/193/245pt（勿用 Word 缩进值当坐标，授权书作者签名含悬挂、日期含 LeftIndent 底数） |
| 声明/授权书页的空段 | 标题与正文之间 **1 个空段**；正文与签名之间 声明页 **2 个**、授权书页 **3 个**（均写成显式 pt，见 `declaration.tex` / `authorization.tex`） |
| 评语页 | **一页**、2 行 1 列表格：行高 360.5 / 326.0pt、边框 0.5pt、内边距 5.67pt、单元格宋体 12pt + 固定行距 20pt；表格比正文栏**左右各探出 5.67pt**（悬挂进页边距）。排在致谢之后、有页码 |
| 行政表格区（9 张） | 校名/表名二号居中（校名 `\zihaobiaosong`、表名黑体）；表内五号宋体、数字 TNR、网格线 0.75pt；**默认不编译**，`\ifshowforms` 置 true 才附在最后（每张另起一页、无页码） |

### 目录 / 摘要 / 致谢
| 部分 | 格式 |
|---|---|
| 目录标题 | 3号黑体居中（「目 录」中间空两格），段前 0、段后 1.5 行 = **23.4pt**（Word 的「1 行」= 文档网格 15.6pt）。**上方的「空一行」按页首标定值写 `\vspace*{12.18pt}`**（见下条注） |
| 目录内容 | 小4号宋体、1.5 倍行距（= **21.6pt**，**各级条目一致**）；只显三级，页码右端对齐 |
| 摘要/Abstract 标题 | 3号居中（「摘 要」中间空两格；英文 Times New Roman 加粗），1.5 倍行距，上方「空一行」同为 `\vspace*{12.18pt}` |
| ⚠ 页首标题的「上面空一行」| **不要用 `\vspace*{\baselineskip}`**（那是上一段遗留的字库状态，实测 20.07pt），也不要按语义去算「一个空段的行高」——页首有一块约 **23.5pt 的 `\topskip` 一次性效应**（引擎常数，XML 里查不到）。**四个标题（目录/摘要/Abstract/致谢）实际都落在官方渲染基线 123.41pt**，用标定法定值：`\vspace*{12.18pt}`（= 实测 20.07 → 131.30，20.07 − 7.89）。同声明页 16.6pt / 授权书页 11.8pt 的做法 |
| 摘要/Abstract 正文 | 5号宋体 / Times New Roman，行距**固定值 20 磅** |
| 关键词 / Key words | 标签 5 号黑体加粗（英文 Times New Roman 加粗），内容 5 号；**紧接正文末行的下一行（无空行）、顶格** |
| 参考文献 | 标题 4号黑体居中，另起一页，**标题上方无空行**（条文虽写「上面空一行」，但官方 docx 的分页符嵌在标题段**内部**、上方无空段；官方渲染标题基线 88.61pt ≈ 同级正文标题 86.93pt，即排在页首）；内容 5号宋体（数字字母 TNR），行距固定 20 磅，序号左顶格 |
| 致谢 | 标题 3号黑体居中（「致 谢」中间空两格），上方「空一行」= `\vspace*{12.18pt}`，另起一页；正文小4号宋体，行距固定 20 磅。（官方渲染页的致谢标题落在页中 309.53pt——原件自己没另起一页，不可当页首目标） |

### 正文层级
一级 `1 ××××` 4号黑体｜二级 `1.1 ××××` 小4号黑体｜三级 `1.1.1 ××××` 5号黑体｜四级 `1.1.1.1 ××××` 5号黑体｜四级以下用（1）、1）。**标题文字与序号之间空一格**；正文 5号宋体、行距固定 20 磅为宜、两端对齐；正文中的数字/字母用 Times New Roman（各级标题、图名、表名中的除外）。

### 图表 / 公式 / 页码 / 引文
- 表格统一三线表：顶底线 1.5 磅、中间线 0.5 磅。
- 图序图名/表序表名：小5号黑体、居中、与序号之间空一个字；图注小5号楷体在图序**上方**（`\tuzhu`），表注小5号楷体在表下、左起空二字、末尾加标点（`\biaozhu`）。表格内容小5号宋体。
- 图表随文出现、按序编号；**全文只有一个图（表）时不加序号**（用 `\caption*{}`）；图/表与其名称不得拆到两页。
- 公式另起一行居中，编号加括号靠右；较长公式在等号或运算符处转行、符号置于转行后行首（`multline`）。
- 页码：封面不编；目录官方未规定、模板取不编（`\thispagestyle{empty}`，且不占罗马页码基数）；摘要 I、II…；正文 1、2…。
- 引文默认**方式一**：方括号上标 `[3]`，5 号 Times New Roman，`style=numeric, sorting=none` 按出现次序。方式二（著者-出版年）需改 `style=authoryear, autocite=inline`，排序为**先英文（字母序）后中文（姓氏拼音序）**，biblatex 无现成方案，需给中文条目写 `sortkey={拼音}` + 自定义 `\DeclareSortingScheme`，同年多篇加 a/b/c。
