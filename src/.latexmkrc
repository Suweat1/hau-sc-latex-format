# 强制使用 LuaLaTeX 编译（专门支持中文）
$pdf_mode = 4;
$postscript_mode = 0;

# 编译器指定为 lualatex
$latex = 'lualatex -synctex=1 -interaction=nonstopmode -file-line-error %O %S';
$bibtex = 'biber --output-directory=build %O %B';

# ==================== 输出到 build 文件夹（自动创建） ====================
$out_dir = 'build';      # 输出目录：build/
$aux_dir = 'build';      # 临时文件也放这里
