# HAU-SC-LaTeX-Format

河南农业大学软件学院本科毕业论文 LaTeX 模板，严格遵循学校官方格式要求。

**模板格式参考来源**：[本科论文撰写要求.pdf](https://rjxy.henau.edu.cn/zlxz.htm)（河南农业大学软件学院 资料下载）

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

### 环境测试（建议首次使用前运行）

```bash
cd test
# 1. 测试 TeX 环境（LuaLaTeX + biber + 宏包）
latexmk test.tex

# 2. 测试字体是否齐全（宋体、黑体、楷体、Times New Roman）
latexmk font_test.tex
```

两项测试均无报错、PDF 正常输出即可编译本模板。测试产物输出在 `test/out/`。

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
├── test/                       # 环境与字体测试
│   ├── test.tex                # TeX 环境测试（LuaLaTeX + biber + 宏包）
│   ├── test.bib                # 测试用参考文献
│   ├── font_test.tex           # 字体可用性测试（宋体/黑体/楷体/Times New Roman）
│   └── .latexmkrc              # 测试专用 latexmk 配置（产物输出到 test/out/）
└── build/                      # 编译输出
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
