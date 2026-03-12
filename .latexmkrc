#!/usr/bin/env perl
$pdf_mode = 4;  # lualatex
$lualatex = 'lualatex -interaction=nonstopmode -halt-on-error -synctex=1 %O %S';
$biber = 'biber %O %B';
$bibtex_use = 2;  # 1=bibtex, 2=biber
$pdf_previewer = 'emacsclient -n %S';
