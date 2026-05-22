# HAU-SC-LaTeX-Format

河南农业大学本科毕业论文 LaTeX 模板，严格遵循学校官方格式要求。

## 功能

- **模块化结构**：封面、目录、摘要、正文各章、参考文献、致谢独立为单独 .tex 文件
- **格式规范**：严格按学校要求配置字体、字号、行距、页边距、页码
- **自动目录**：`\tableofcontents` 自动生成三级目录
- **参考文献**：biblatex + biber，方括号上标引用 `[1]`
- **三线表**：booktabs 配置 1.5pt/0.5pt 线宽
- **图表格式**：小5号黑体图名/表名，自动编号
- **代码块**（试验性）：tcolorbox + listings，支持语法高亮、底部阴影、外部文件读取
- **字体兼容**：自动检测系统字体，支持 Fandol/Songti SC/Source Han 等多种 fallback

## 快速开始

### 环境要求

- TeX Live 2024+（含 LuaLaTeX）
- 字体：Fandol（TeX Live 自带）或 macOS 系统宋体/黑体/楷体 + Times New Roman

### 编译

```bash
cd src
latexmk main.tex
```

输出 PDF 在 `build/main.pdf`。

### 清理

```bash
cd src
latexmk -c
```

### 使用模板

1. 编辑 `src/main.tex` 中的元数据命令：
   ```latex
   \newcommand{\thesistitle}{你的论文题目}
   \newcommand{\thesistitleEN}{Your English Title}
   \newcommand{\studentname}{你的姓名}
   \newcommand{\stuid}{你的学号}
   ...
   ```

2. 编写各章节内容：
   - `src/intro.tex` — 引言
   - `src/chap01.tex`、`src/chap02.tex` — 各章节（可新增 `chap03.tex` 等）
   - `ref/references.bib` — 参考文献

3. 在正文中引用文献：`\autocite{citekey}` → 上标 `[1]`

4. 插入图片：`\includegraphics{../res/your-image.jpg}`

5. 代码块：
   ```latex
   % 内联代码
   \begin{codeblock}{python}
   print("Hello")
   \end{codeblock}

   % 从文件读取
   \inputcode{python}{../code/example.py}
   ```

## 项目结构

```
├── src/                        # LaTeX 源文件
│   ├── main.tex                # 主文件（元数据、模块组装）
│   ├── hau-thesis.sty          # 格式宏包（字体、标题、页码、代码块等）
│   ├── cover.tex               # 封面
│   ├── toc.tex                 # 目录
│   ├── abstract.tex            # 中英文摘要
│   ├── intro.tex               # 引言
│   ├── chap01.tex              # 第1章
│   ├── chap02.tex              # 第2章
│   ├── references.tex          # 参考文献
│   ├── acknowledgements.tex    # 致谢
│   └── .latexmkrc              # latexmk 编译配置
├── ref/
│   └── references.bib          # 参考文献数据库
├── res/                        # 图片资源
├── code/                       # 示例代码文件
├── build/                      # 编译输出
└── MinerU_latex_hau.tex        # 格式规范参考（原始 PDF 转换）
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

## 开源协议

本项目采用 [Apache License 2.0](LICENSE) 开源协议。
