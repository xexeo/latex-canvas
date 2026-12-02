@echo off
rem Build the canvas package on Windows (MiKTeX or TeX Live).
rem Usage: build.bat [pdflatex|lualatex]
setlocal
set ENGINE=%1
if "%ENGINE%"=="" set ENGINE=pdflatex
set FLAGS=-interaction=nonstopmode -halt-on-error -file-line-error

tex -interaction=nonstopmode canvas.ins || goto :error
%ENGINE% %FLAGS% canvas.dtx || goto :error
makeindex -s gind.ist -o canvas.ind canvas.idx
makeindex -s gglo.ist -o canvas.gls canvas.glo
%ENGINE% %FLAGS% canvas.dtx || goto :error
%ENGINE% %FLAGS% canvas.dtx || goto :error
%ENGINE% %FLAGS% canvas-quickref-en.tex || goto :error
%ENGINE% %FLAGS% canvas-quickref-pt.tex || goto :error
%ENGINE% %FLAGS% canvas-examples.tex || goto :error
echo Built canvas.pdf, canvas-quickref-en.pdf, canvas-quickref-pt.pdf and canvas-examples.pdf with %ENGINE%.
exit /b 0

:error
echo Build failed; see the .log files.
exit /b 1
