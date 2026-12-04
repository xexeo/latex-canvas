@echo off
rem Build the canvaskit package on Windows (MiKTeX or TeX Live).
rem Usage: build.bat [pdflatex|lualatex|xelatex]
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
%ENGINE% %FLAGS% canvaskit-manual-pt.tex || goto :error
%ENGINE% %FLAGS% canvaskit-manual-pt.tex || goto :error
%ENGINE% %FLAGS% canvaskit-examples-a4.tex || goto :error
%ENGINE% %FLAGS% canvaskit-examples-letter.tex || goto :error
echo Built canvaskit.pdf, canvaskit-quickref-en.pdf, canvaskit-quickref-pt.pdf, canvaskit-manual-pt.pdf and the A4 and Letter examples with %ENGINE%.
exit /b 0

:error
echo Build failed; see the .log files.
exit /b 1
