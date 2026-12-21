
# canvaskit

<!-- Generated from canvaskit.dtx; edit the DTX source. -->

Planning canvases drawn with TikZ: the Business Model Canvas, the Value
Proposition Canvas, the Lean Canvas, the Empathy Map, the Customer Journey
Map, SWOT/TOWS, the Project Model Canvas, the Software Project Canvas and
the BEAM Canvas, others, filled from cards written in the LaTeX source. A canvas fills a
landscape page of its own, tuned for A4 or US Letter, or sits inline in a
minipage, a figure or a table cell.

```latex
\documentclass{article}
\usepackage{canvaskit}
\begin{document}
\begin{bmc}[title=City bike sharing,author=Team A,date=2026-12-02]
  \card{segments}{Commuters without a car}
  \card{value}{A bike within five minutes of home}
\end{bmc}
\end{document}
```

## Features

- Fourteen canvases, each with its own environment and variants, each in a
  file of its own (`canvaskit-<name>.def`) read when first used.
- Page mode: the canvas gets a landscape page with 10 mm margins; in a
  portrait document the page is turned (`/Rotate 90`), as with pdflscape.
- Inline mode: the canvas fits `\linewidth` in a minipage, a figure, a
  table cell or a two-column document, keeps its proportions and never
  breaks across pages. Chosen automatically inside boxes.
- Two tuned geometries per canvas, for A4 and for US Letter
  (`paper=auto|a4|letter`).
- Labels, guide questions, hints and credits in English and Portuguese
  (`canvaskit-en.ldf`, `canvaskit-pt.ldf`); `lang=auto` follows babel or
  polyglossia; other languages can be added.
- Text that does not fit its region shrinks, region by region.
- Empty regions show their guide question in grey.
- Card styles `list`, `plain` and `notes` (sticky notes).
- Palettes from the original posters, themes (`bw`, `gray`, your own), or
  any xcolor tint.
- A public declaration API, based on a small theory of canvases: new
  canvases are files written with the same commands as the built-in ones
  (the manual defines a Team Canvas as a worked example).
- Works with pdfLaTeX, LuaLaTeX and XeLaTeX.

## Canvases and credits

| Environment   | Canvas                         | Authors                                  | Licence of the canvas |
|---------------|--------------------------------|------------------------------------------|-----------------------|
| `bmc`         | Business Model Canvas          | A. Osterwalder, Y. Pigneur; Strategyzer AG | CC BY-SA 3.0        |
| `vpc`         | Value Proposition Canvas       | A. Osterwalder, Y. Pigneur, G. Bernarda, A. Smith; Strategyzer AG | CC BY-SA 3.0 |
| `leancanvas`  | Lean Canvas                    | Ash Maurya; LeanStack                    | CC BY-SA 3.0          |
| `empathymap`  | Empathy Map (classic; 2017 canvas) | Dave Gray, XPLANE                    | classic: no licence stated; 2017 canvas: ^^c2^^a9 Dave Gray, licence unclear; drawn with credit |
| `journeymap`  | Customer Journey Map           | common service-design format             | generic format        |
| `swot`        | SWOT / FOFA, TOWS              | 1960s practice; TOWS by H. Weihrich (1982) | public-domain technique |
| `pmcanvas`    | Project Model Canvas           | Jos^^c3^^a9 Finocchio J^^c3^^banior                    | "a Creative Commons licence", version not stated; drawn with credit |
| `beamcanvas`  | BEAM Canvas                    | Lawrence Corr (modelstorming.com)        | CC BY-SA 4.0          |
| `spc`         | Software Project Canvas        | Geraldo Xex^^c3^^a9o; design by Yasmin Lima     | CC BY-SA 4.0          |
| `dwcanvas`    | Data Warehouse Project Canvas  | Geraldo Xex^^c3^^a9o; design by Yasmin Lima     | CC BY-SA 4.0          |
| `dscanvas`    | Data Science Canvas            | Geraldo Xex^^c3^^a9o; design by Yasmin Lima     | CC BY-SA 4.0          |
| `hopecanvas`  | HoPE Canvas                    | Claudio Dipolitto                        | none stated; drawn with credit |
| `sematcanvas` | SEMAT Canvas                   | Geraldo Xex^^c3^^a9o; OMG Essence alphas        | ^^c2^^a9 2016 Geraldo Xex^^c3^^a9o  |
| `endogdc`     | ENDO-GDC                       | B. B. Taucei, G. Xex^^c3^^a9o; LUDES/COPPE/UFRJ | MIT                   |
| `teamcanvas`  | Team Canvas (example, simplified) | A. Ivanov, D. Voloshchuk              | CC BY-SA 4.0          |

The package redraws these canvases and prints their attribution in the
footer of every canvas; it claims no ownership of them. Keep the footer
(`credit=true`, the default) when you publish a canvas. Where the licence
of a canvas is unclear, check its terms with the author before publishing.

## About the name

The package was first called `canvas`; it is `canvaskit` because "canvas"
is a central term of PGF/TikZ (the canvas coordinate system, the canvas
transformation), and a package of that name would be confusing on CTAN.
`canvaskit` may still be questioned for the same reason; the name is open
to change before a CTAN release.

## Installation

The package is distributed as `canvaskit.dtx` and `canvaskit.ins`:

```sh
tex canvaskit.ins   # writes canvaskit.sty, canvaskit-*.def, canvaskit-*.ldf, ...
```

Copy `canvaskit.sty`, the `canvaskit-*.def` files and the
`canvaskit-*.ldf` files to a directory searched by TeX, for example
`TEXMFHOME/tex/latex/canvaskit/`.

## Documentation

- `canvaskit.pdf`: user manual, canvas theory and documented implementation.
- `canvaskit-manual-pt.pdf`: the theory and the user guide in Portuguese.
- `canvaskit-quickref-en.pdf`, `canvaskit-quickref-pt.pdf`: quick references.
- `canvaskit-examples-a4.pdf`, `canvaskit-examples-letter.pdf`: every
  canvas and variant on A4 and on US Letter, page and inline modes.

To build them: `make all` (Unix) or `build.bat` (Windows), or

```sh
tex canvaskit.ins
pdflatex canvaskit.dtx
makeindex -s gind.ist -o canvaskit.ind canvaskit.idx
makeindex -s gglo.ist -o canvaskit.gls canvaskit.glo
pdflatex canvaskit.dtx
pdflatex canvaskit-quickref-en.tex
pdflatex canvaskit-quickref-pt.tex
pdflatex canvaskit-manual-pt.tex
pdflatex canvaskit-manual-pt.tex
pdflatex canvaskit-examples-a4.tex
pdflatex canvaskit-examples-letter.tex
```

## Files

| File | Role |
|------|------|
| `canvaskit.dtx` | Single source: code, manual and the extracted files |
| `canvaskit.ins` | Installer; regenerated from `canvaskit.dtx` |
| `canvaskit.sty` | The package (extracted) |
| `canvaskit-<name>.def` | One canvas each (extracted) |
| `canvaskit-en.ldf`, `canvaskit-pt.ldf` | Texts in English and Portuguese (extracted) |
| `README.md`, `canvaskit-quickref-*.tex`, `canvaskit-manual-pt.tex`, `canvaskit-examples-*.tex` | Extracted from `canvaskit.dtx` |

## Licence

The code and documentation of the package are distributed under the MIT
licence (see `LICENSE`). The canvases keep the licences listed above.

Copyright (C) 2026 Geraldo Xex^^c3^^a9o.
