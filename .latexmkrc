$pdf_mode = 5;            # xelatex
$dvi_mode = 0;
$postscript_mode = 0;
$out_dir = 'build';
$bibtex_use = 2;          # run biber/bibtex when needed and clean .bbl on -C
$halt_on_error = 1;
$xelatex = 'xelatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
