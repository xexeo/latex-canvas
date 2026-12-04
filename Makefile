# Makefile for the canvaskit package.
#   make unpack    extract canvaskit.sty, the .def and .ldf files, README.md,
#                  quickrefs, examples and canvaskit.ins
#   make doc       build the manual canvaskit.pdf
#   make manualpt  build the Portuguese manual canvaskit-manual-pt.pdf
#   make quickref  build canvaskit-quickref-en.pdf and canvaskit-quickref-pt.pdf
#   make examples  build canvaskit-examples-a4.pdf and canvaskit-examples-letter.pdf
#   make all       everything above
#   make check     build with pdflatex, lualatex and xelatex; fail on errors or overfull boxes
#   make png       render both example files as PNG pages in png/
#   make ctan      assemble ctan-submission/canvaskit-<version>.zip
#   make clean     remove auxiliary files

ENGINE ?= pdflatex
TEXFLAGS = -interaction=nonstopmode -halt-on-error -file-line-error
PKG = canvaskit
QUICKREFS = $(PKG)-quickref-en $(PKG)-quickref-pt
MANUALPT = $(PKG)-manual-pt
EXAMPLES = $(PKG)-examples-a4 $(PKG)-examples-letter

.PHONY: all unpack doc manualpt quickref examples check png ctan clean distclean

all: doc manualpt quickref examples

unpack: $(PKG).sty

$(PKG).sty: $(PKG).dtx
	tex -interaction=nonstopmode $(PKG).ins

doc: $(PKG).pdf

$(PKG).pdf: $(PKG).dtx $(PKG).sty
	$(ENGINE) $(TEXFLAGS) $(PKG).dtx
	makeindex -s gind.ist -o $(PKG).ind $(PKG).idx
	makeindex -s gglo.ist -o $(PKG).gls $(PKG).glo
	$(ENGINE) $(TEXFLAGS) $(PKG).dtx
	$(ENGINE) $(TEXFLAGS) $(PKG).dtx

manualpt: $(PKG).sty
	$(ENGINE) $(TEXFLAGS) $(MANUALPT).tex
	$(ENGINE) $(TEXFLAGS) $(MANUALPT).tex

quickref: $(PKG).sty
	for f in $(QUICKREFS); do $(ENGINE) $(TEXFLAGS) $$f.tex || exit 1; done

examples: $(PKG).sty
	for f in $(EXAMPLES); do $(ENGINE) $(TEXFLAGS) $$f.tex || exit 1; done

check:
	for e in pdflatex lualatex xelatex; do \
	  $(MAKE) clean >/dev/null; \
	  $(MAKE) all ENGINE=$$e || exit 1; \
	  for f in $(PKG) $(MANUALPT) $(QUICKREFS) $(EXAMPLES); do \
	    if grep -q '^!' $$f.log; then echo "$$e: errors in $$f"; exit 1; fi; \
	    if grep -q 'Overfull' $$f.log; then echo "$$e: overfull boxes in $$f"; exit 1; fi; \
	  done; \
	  grep -q 'Checksum passed' $(PKG).log || { echo "$$e: checksum not passed"; exit 1; }; \
	  echo "$$e: ok"; \
	done

png: examples
	mkdir -p png
	for f in $(EXAMPLES); do pdftoppm -png -scale-to 1600 $$f.pdf png/$$f; done

ctan: all
	bash tools/build-ctan.sh

clean:
	rm -f *.aux *.log *.out *.toc *.idx *.ind *.ilg *.glo *.gls *.hd \
	  *.fls *.fdb_latexmk *.synctex.gz

distclean: clean
	rm -f $(PKG).pdf $(MANUALPT).pdf $(PKG)-quickref-*.pdf $(PKG)-examples-*.pdf
	rm -rf png
