
# canvas

<!-- Generated from canvas.dtx; edit the DTX source. -->

Planning canvases drawn with TikZ: the Business Model Canvas, the Lean
Canvas, the Software Project Canvas and others, one canvas per page, filled
from cards written in the LaTeX source.

```latex
\documentclass{article}
\usepackage[a4paper,landscape,margin=10mm]{geometry}
\usepackage{canvas}
\pagestyle{empty}
\begin{document}
\begin{bmc}[title=City bike sharing,author=Team A,date=2026-12-02]
  \card{segments}{Commuters without a car}
  \card{value}{A bike within five minutes of home}
\end{bmc}
\end{document}
```

## Features

- Eight canvases, each with its own environment and variants.
- Labels, guide questions, hints and credits in English and Portuguese;
  `lang=auto` follows babel or polyglossia; other languages can be added.
- Text that does not fit its region shrinks, region by region.
- Empty regions show their guide question in grey, so a blank canvas
  teaches how to fill it.
- Card styles `list`, `plain` and `notes` (sticky notes).
- Palettes from the original posters, `color=bw`, or any xcolor tint.
- Fill-order badges, header fields (title, author, date, version).
- A public declaration API, based on a small theory of canvases, to
  declare new canvases the same way the built-in ones are declared.
- Works with pdfLaTeX, LuaLaTeX and XeLaTeX.

## Canvases and credits

| Environment   | Canvas                         | Authors                                  | Licence of the canvas |
|---------------|--------------------------------|------------------------------------------|-----------------------|
| `bmc`         | Business Model Canvas          | A. Osterwalder, Y. Pigneur; Strategyzer AG | CC BY-SA 3.0        |
| `leancanvas`  | Lean Canvas                    | Ash Maurya; LeanStack                    | CC BY-SA 3.0          |
| `spc`         | Software Project Canvas        | Geraldo Xex^^c3^^a9o; design by Yasmin Lima     | CC BY-SA 4.0          |
| `dwcanvas`    | Data Warehouse Project Canvas  | Geraldo Xex^^c3^^a9o; design by Yasmin Lima     | CC BY-SA 4.0          |
| `dscanvas`    | Data Science Canvas            | Geraldo Xex^^c3^^a9o; design by Yasmin Lima     | CC BY-SA 4.0          |
| `hopecanvas`  | HoPE Canvas                    | Claudio Dipolitto                        | none stated; drawn with credit |
| `sematcanvas` | SEMAT Canvas                   | Geraldo Xex^^c3^^a9o; OMG Essence alphas        | ^^c2^^a9 2016 Geraldo Xex^^c3^^a9o  |
| `endogdc`     | ENDO-GDC                       | B. B. Taucei, G. Xex^^c3^^a9o; LUDES/COPPE/UFRJ | MIT                   |

The package redraws these canvases and prints their attribution in the
footer of every canvas; it claims no ownership of them. Keep the footer
(`credit=true`, the default) when you publish a canvas.

## Installation

The package is distributed as `canvas.dtx` and `canvas.ins`:

```sh
tex canvas.ins          # writes canvas.sty and the other extracted files
```

Copy `canvas.sty` to a directory searched by TeX, for example
`TEXMFHOME/tex/latex/canvas/`.

## Documentation

- `canvas.pdf`: user manual, canvas theory and documented implementation.
- `canvas-quickref-en.pdf`, `canvas-quickref-pt.pdf`: quick references.
- `canvas-examples.pdf`: every canvas and variant, in colour.

To build them:

```sh
tex canvas.ins
pdflatex canvas.dtx
makeindex -s gind.ist -o canvas.ind canvas.idx
makeindex -s gglo.ist -o canvas.gls canvas.glo
pdflatex canvas.dtx
pdflatex canvas-quickref-en.tex
pdflatex canvas-quickref-pt.tex
pdflatex canvas-examples.tex
```

or `make all` (Unix) or `build.bat` (Windows).

## Files

| File | Role |
|------|------|
| `canvas.dtx` | Single source: code, manual and the extracted files |
| `canvas.ins` | Installer; regenerated from `canvas.dtx` |
| `README.md`, `canvas-quickref-*.tex`, `canvas-examples.tex` | Extracted from `canvas.dtx` |

## Licence

The code and documentation of the package are distributed under the MIT
licence (see `LICENSE`). The canvases keep the licences listed above.

Copyright (C) 2026 Geraldo Xex^^c3^^a9o.
