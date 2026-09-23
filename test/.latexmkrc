# 强制使用 LuaLaTeX 编译（专门支持中文）
$pdf_mode = 4;
$postscript_mode = 0;

# 让 font_test.tex 能加载 ../src/hau-thesis.sty（与主模板同一份字体逻辑）
$ENV{'TEXINPUTS'} = '../src//:' . ($ENV{'TEXINPUTS'} || '');

# 编译器指定为 lualatex
$latex = 'lualatex -synctex=1 -interaction=nonstopmode -file-line-error %O %S';
$bibtex = 'biber --output-directory=out %O %B';

# ==================== 输出到 out 文件夹 ====================
$out_dir = 'out';        # 输出目录：out/
$aux_dir = 'out';        # 临时文件也放这里
