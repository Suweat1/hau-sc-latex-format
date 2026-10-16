# test/ — 环境与字体自检

首次使用、换机器或换系统后，先跑这两个测试再编译主模板。测试产物输出在 `test/out/`。

```bash
cd test
latexmk test.tex          # 1. TeX 环境 + 宏包 + biber 链路
latexmk font_test.tex     # 2. 字体可用性（宋/黑/楷/仿/西文/等宽 + 推荐开源字体）
```

两项都无报错、PDF 正常输出，即可编译 `src/main.tex`。

> **想装推荐的开源字体**（梦源宋体、朱雀仿宋）请看**根目录 [`README.md`](../README.md) 的「推荐的开源中文字体」一节**——那里有下载地址、字重选择和各平台安装步骤。本文件只解释「不装任何额外字体时，模板在各平台靠什么字体兜底」。

## font_test.tex 的输出怎么读

### 「模板实际选用」表

`font_test.tex` 加载的正是主模板的字体逻辑（`../src/hau-thesis.sty`，portable 模式），所以这张表的「模板实际选用」列是**级联短路后的真实结果，唯一权威**——不是猜测，与编译 `main.pdf` 时选用的字体完全一致。

- 若「模板实际选用」=「首选（TeX Live 自带）」→ 没有任何回退，跨平台结果可复现。
- 若两者不同 → 发生了系统字体回退，编译日志里会有对应的 `PackageWarning`，**这一版不建议用于送审终稿**（送审请切到 official 模式，见下）。

> ⚠ `font_test.tex` 自身以 portable 模式加载，且**没有**启用 `dreamhanserif` / `zhuquefangsong` 选项。所以如果你在 `main.tex` 里开了这两个选项，这里显示的仍是 TeX Live 的 Fandol——**以 `main.log` 的字体汇总行为准**，或临时把同样的选项加到 `font_test.tex` 的 `\usepackage` 行再看。

### 「official 候选检测」表

official（送审）模式的判定规则是**每族任一候选 OK 即合规**，全部 MISSING 才拒绝编译（fail-fast）。官方规范只规定宋体/黑体/楷体三类字形家族，从未点名任何微软专有字体，因此 TeX Live 的 Fandol、系统的 SimSun / Songti SC 等同属合规。official 模式下发生 Fandol → 系统字体回退时日志留 `PackageInfo`（仍为真宋/黑/楷，格式合规，仅字形有细微差异）。

### 「推荐开源字体检测」表

只报告梦源宋体、朱雀仿宋是否已安装，**不参与任何字体选择**。这两款字体不装也不影响编译。

## 字体级联：优先用什么，没有了回退到什么

模板共 **6 条互相独立的字体链**（宋 / 黑 / 楷 / 仿 / 西文 / 等宽），每族按**固定优先级短路**选择：**从上往下第一个装了就采用，不再看后面**。

> ⚠ **下面的表是 `src/hau-thesis.sty`「中文字体」小节的镜像，不是真源。** 真源永远是 `.sty`。
> 本节价值在于：不必读 LaTeX 源码就能查到「优先用什么、没有回退到什么」。
> 代价是**改级联时必须同步改本节**（增删候选、调优先级都要），否则两处会漂移、误导读者按过期的表去装字体。

两条贯穿全部六条链的规则：

1. **第一优先永远是 TeX Live 自带的字体**。TeX Live 装全时（`scheme-full`，或至少含 `fandol`、`tex-gyre`、`inconsolata`、`arphic-ttf`）**第 ① 级必然命中**——三个平台开箱即用，**根本走不到系统字体那一层**。所谓「兜底」只对精简安装的 TeX Live 才有意义。
2. **`official`（送审）比 `portable`（日常）少 1–2 级**。official 宁缺毋滥：走到「真宋 / 黑 / 楷 / 仿」候选的尽头就停手，**不静默降级**；portable 多留一级风格近似的候选（Noto / Liberation / DejaVu），跨机器结果可能不同，回退时会留 `PackageWarning`。

### 六条链（① 最优先 → 末位）

| 家族（用途） | 优先级链 | 全缺时 |
|---|---|---|
| **宋体**（正文、封面、目录、表格内容） | ① `FandolSong` → ② `SimSun` → ③ `Songti SC` → ④ `STSong` → ⑤ `Noto Serif CJK SC`〔**仅 portable**〕 | official 到 ④ 止；**全缺 → 编译报错** |
| **黑体**（各级标题、关键词） | ① `FandolHei` → ② `SimHei` → ③ `Heiti SC` → ④ `STHeiti` → ⑤ `Noto Sans CJK SC`〔**仅 portable**〕 | 同宋体 |
| **楷体**（图注、表注） | ① `FandolKai` → ② `KaiTi` → ③ `Kaiti SC` → ④ `STKaiti` → ⑤ `AR PL KaitiM GB` → ⑥ `AR PL UKai CN` | **两模式共用整条链**；全缺 → 编译报错 |
| **仿宋**（声明/授权书正文、CJK 等宽） | ① `FandolFang` → ② `仿宋_GB2312` → ③ `FangSong` → ④ `STFangsong` | **两模式共用整条链**；全缺 → 编译报错 |
| **西文、数字**（正文里的数字/字母） | ① `TeX Gyre Termes` → ② `Times New Roman` → ③ `Liberation Serif`〔**仅 portable**〕 → ④ `DejaVu Serif`〔**仅 portable**〕 | official 到 ② 止；**全缺 → 编译报错** |
| **代码块等宽** | ① `Inconsolatazi4` → ② `FiraMono` → ③ `Menlo` → ④ `Consolas` → ⑤ `Latin Modern Mono` | **永不失败**：末位 LM Mono 是 TeX Live 自带，只留 `PackageWarning` |

「**全缺 → 编译报错**」= `\PackageError` 硬失败，并**点名缺的是哪一族**，绝不静默替换成别的字形（代码块除外，见上表末行）。

### 各级字体的来源

| 字体 | 来自 |
|---|---|
| `FandolSong` `FandolHei` `FandolKai` `FandolFang` | **TeX Live 自带**（`fandol` 字体集） |
| `TeX Gyre Termes` | **TeX Live 自带**（`tex-gyre`）——Times New Roman 的 metric 兼容克隆 |
| `Inconsolatazi4`、`FiraMono`、`Latin Modern Mono` | **TeX Live 自带** |
| `AR PL KaitiM GB` | **TeX Live 自带**（`arphic-ttf` 字体集） |
| `SimSun`（宋体）、`SimHei`（黑体）、`KaiTi`（楷体）、`FangSong`（仿宋） | Windows 自带 |
| `Songti SC`（宋体-简）、`STSong`、`Heiti SC`（黑体-简） | macOS 自带 |
| `STHeiti`、`STKaiti` | macOS 的**旧名**：字体文件仍在，但新版系统里家族名已改为 `Heiti SC` / `Kaiti SC`，**本机实测这两个旧名均查不到**（它们排在链里那两个新名之后，不影响实际选择） |
| `Kaiti SC`（楷体-简）、`STFangsong`（华文仿宋） | macOS **有，但 LaTeX 查不到**（在 `AssetsV2` 资产库，见下节）——故本机实测 MISSING |
| `仿宋_GB2312` | Windows 常见，但**并非各版本都预装**，请自行核实 |
| `Noto Serif CJK SC` / `Noto Sans CJK SC` | Linux 常见安装；**仅 portable 候选** |
| `Liberation Serif` / `DejaVu Serif` | Linux 常见安装；**仅 portable 候选** |
| `Menlo` | macOS 自带 |
| `Consolas` | Windows 自带 |
| `AR PL UKai CN` | Linux 发行版包 `fonts-arphic-ukai`（**不在 TeX Live 内**） |

- 上表的系统自带情况**随发行版/系统版本变化**（Windows 各版本预装字体集不完全一致，macOS 见下节）。**以 `font_test.tex` 在你机器上的实测结果为准**——本表的作用是判断「某族 MISSING 时该去哪儿补」。
- **注意一个易混点**：Windows 自带的 `FangSong`（仿宋，`simfang.ttf`）与官方样例要求的 `仿宋_GB2312` **不是同一款文件**；链里 `仿宋_GB2312` 排在 `FangSong` 前面，装了它就优先用它。
- 推荐开源字体（梦源宋体、朱雀仿宋）**不在上述六条链里**。它们是**可选的链首覆盖**：在 `main.tex` 加上宏包选项 `dreamhanserif` / `zhuquefangsong` 后，命中时插到「宋体」「仿宋」两条链的**最前面**（原有级联原样保留作兜底）；字体没装则只留 `PackageWarning` 并退回原链，不产生新的编译失败点。详见 [`../README.md`](../README.md#推荐的开源中文字体)。

### macOS：字体「在」但 LaTeX 查不到（AssetsV2 资产库）

macOS 上有一类**看得见文件、却 `\IfFontExistsTF` 报 MISSING** 的字体，最典型的就是楷体和仿宋。实测（macOS 27.2 / Darwin 27.2.0，TeX Live 2026）：

| 字体 | 磁盘上确实存在 | 家族名 | 实际位置 |
|---|---|---|---|
| 楷体-简 | ✅ `Kaiti.ttc` | `Kaiti SC` | `AssetsV2/PreinstalledAssetsV2/InstallWithOs/…`（随 OS 预装），另有 `AssetsV2/com_apple_MobileAsset_Font8/…` 按需下载池一份 |
| 仿宋-简 | ✅ `STFANGSO.ttf` | `STFangsong` | 同上 |

原因是**位置而非缺失**：

- **系统层面它们是可用的**：`system_profiler SPFontsDataType` 把 `STFangsong`（华文仿宋）列为已激活字体（Location 同样指向 `AssetsV2`），Font Book、Word、Pages 等 App 都能正常选用「楷体-简」「仿宋-简」。**只有 LaTeX 看不到**——因为 luaotfload 不查询 CoreText，只扫自己的固定目录。
- luaotfload **只扫描** `/System/Library/Fonts`（含 `Supplemental/`）、`/Library/Fonts`、`~/Library/Fonts`。实测证据：`Songti SC` 解析到 `/System/Library/Fonts/Supplemental/Songti.ttc`、`Heiti SC` 解析到 `/System/Library/Fonts/STHeiti Medium.ttc`、`Menlo` 解析到 `/System/Library/Fonts/Menlo.ttc`（放在 `~/Library/Fonts` 的梦源宋体也同样被找到）。
- 而 `Kaiti.ttc` / `STFANGSO.ttf` 只躺在 **`AssetsV2`** 里——**luaotfload 不扫描该目录**，所以按名查不到。
- 两者都能用 `Path=` **显式加载**，说明文件本身完全可用（实测渲染出的 span 分别为 `STKaitiSC-Regular` 和 `STFangsong`）：

```latex
\newfontfamily\kaitibyfile[Path=/System/Library/AssetsV2/PreinstalledAssetsV2/InstallWithOs/com_apple_MobileAsset_Font7/<哈希>.asset/AssetData/]{Kaiti.ttc}
```

> **本项目不需要这样做。** 楷体/仿宋这两个家族**平时根本不会回退**——级联第一级的 `FandolKai` / `FandolFang` 在 TeX Live 装全时必然命中，全平台可用，这正是模板的既定方案。下面只是解释「为什么明明有字体却报 MISSING」，供你理解现象，**不要**为了消掉那两个 MISSING 去动系统字体。

如果你出于别的原因确实想让 LaTeX 用上 macOS 自带的楷体/仿宋，把文件放进 luaotfload 会扫描的目录即可（`~/Library/Fonts/`，用户级、可逆）：

```bash
cp "/System/Library/AssetsV2/PreinstalledAssetsV2/InstallWithOs/com_apple_MobileAsset_Font7/"*/AssetData/{Kaiti.ttc,STFANGSO.ttf} ~/Library/Fonts/
luaotfload-tool --update
```

（不建议把 `Path=` 写进模板：`AssetsV2` 路径里的哈希串会随系统更新变化，很脆弱。）

注意 `Kai.ttf`（家族名 `Kai`，PS 名 `SIL-Kai-Reg-Jian`）是**另一款**字体，不是级联里的 `Kaiti SC`。

### 覆盖率提醒（比「像不像」更实际的问题）

字体家族对了不代表字齐全。实测各款字体的汉字覆盖（URO = 基本汉字区，容量 20992）：

| 字体 | URO 覆盖 | Ext-A 扩展区 |
|---|---|---|
| Fandol 系列（TeX Live） | 7943 | 0 |
| 朱雀仿宋 | 11009 | 79 |
| 梦源宋体 W6 | **20992（URO 全区）** | 6592 |

Fandol 与朱雀仿宋都只覆盖 GB2312 量级的常用字。论文里若出现冷僻字（人名、地名、动植物名、方言用字），可能渲染为空白或方框——此时改用梦源宋体是唯一接近全覆盖的开源选择（详见根 README）。

## 某族全缺怎么办

某一家族所有候选都 MISSING 时，模板**硬失败并报错点名缺的是哪一族**，绝不静默替换成别的字形。两种修法：

1. **装全 TeX Live**（推荐）：`scheme-full` 自带 Fandol + TeX Gyre，一次解决宋/黑/楷/仿/西文/等宽。
2. **装系统字体**：按上表把该族对应平台的字体装上即可。

## 装了新字体之后

新装的字体不会立刻出现在 luaotfload 的索引里，需要刷新一次字体库缓存：

```bash
luaotfload-tool --update
```

多数情况下首次编译会自动重建索引（日志里会看到 `luaotfload | db : Reload initiated`）；只有在编译报「找不到字体」时才需要手动执行。刷新后重跑 `latexmk font_test.tex` 确认状态变为 OK。

> ⚠ 只装梦源宋体的**单档**字重、又不在源码里指定 `BoldFont` 时，`\bfseries` 会**静默失效**（不报错、不用伪粗，直接沿用常规字重）——封面子标题、声明页标题这些「宋体加粗」的地方会显得偏细、版式失真。替换方法（含 `BoldFont` 写法）见根 README。
