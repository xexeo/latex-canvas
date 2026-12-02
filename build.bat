@echo off
rem Build the canvaskit package on Windows (MiKTeX or TeX Live).
rem Usage: build.bat [pdflatex|lualatex]
setlocal
set ENGINE=%1
if "%ENGINE%"=="" set ENGINE=pdflatex
set FLAGS=-interaction=nonstopmode -halt-on-error -file-line-error

tex -interaction=nonstopmode canvaskit.ins || goto :error
%ENGINE% %FLAGS% canvaskit.dtx || goto :error
makeindex -s gind.ist -o canvaskit.ind canvaskit.idx
makeindex -s gglo.ist -o canvaskit.gls canvaskit.glo
%ENGINE% %FLAGS% canvaskit.dtx || goto :error
%ENGINE% %FLAGS% canvaskit.dtx || goto :error
%ENGINE% %FLAGS% canvaskit-quickref-en.tex || goto :error
%ENGINE% %FLAGS% canvaskit-quickref-pt.tex || goto :error
%ENGINE% %FLAGS% canvaskit-examples.tex || goto :error
echo Built canvaskit.pdf, canvaskit-quickref-en.pdf, canvaskit-quickref-pt.pdf and canvaskit-examples.pdf with %ENGINE%.
exit /b 0

:error
echo Build failed; see the .log files.
exit /b 1
