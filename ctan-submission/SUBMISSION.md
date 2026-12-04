# CTAN submission metadata: canvaskit 2.1.0

This file is **not** part of the upload archive. It records the fields of
the CTAN upload form for a first submission. Nothing has been submitted.

## Package

- **Name:** `canvaskit`. Free on CTAN as of 2026-12-02. The first name,
  `canvas`, was dropped because "canvas" is a central term of PGF/TikZ
  (canvas coordinates, canvas transformations). CTAN may question
  `canvaskit` for the same reason; be ready to explain it, or rename it
  before upload.
- **Version:** `2.1.0` (1.0.0 and 2.0.0 were never released).
- **Release date:** `2026-12-04`
- **Author / maintainer:** Geraldo Xexéo
- **Licence:** MIT (code and documentation). The upload form takes the
  licence of the package. The canvases it draws keep their own licences
  (see below), as the README and the manual state.
- **Suggested CTAN directory:** `/macros/latex/contrib/canvaskit`
- **Repository:** https://github.com/xexeo/latex-canvas
- **Bug tracker:** https://github.com/xexeo/latex-canvas/issues
- **Topics:** diagrams, graphics, business, presentation

## Summary

Planning canvases (Business Model Canvas, Value Proposition Canvas, Lean
Canvas, SWOT and others) drawn with TikZ.

## Description

`canvaskit` draws planning canvases with TikZ from cards written in the
LaTeX source. It covers the following canvases:

- Business Model Canvas, Value Proposition Canvas and Lean Canvas;
- Empathy Map (classic, and the 2017 canvas);
- Customer Journey Map, with configurable stages and an emotion curve;
- SWOT/TOWS and the Project Model Canvas;
- Software Project Canvas, Data Warehouse Project Canvas and Data Science
  Canvas;
- HoPE Canvas, SEMAT Canvas and ENDO-GDC.

A canvas fills a landscape page of its own, with geometries tuned for A4
and US Letter; in portrait documents the page is turned with `/Rotate`. A
canvas can also sit inline in a minipage, a figure or a table cell.

Labels and guide questions exist in English and Portuguese, and the user
manual exists in both languages. Text that does not fit its region shrinks.
Palettes, themes, variants and languages are options. The package builds
with pdfLaTeX, LuaLaTeX and XeLaTeX.

Each canvas is a file written with a public declaration API. That API
rests on a small theory of canvases, so users can define new canvases the
same way.

## Licences of the canvases

| Canvas | Authors | Licence |
|--------|---------|---------|
| Business Model Canvas | Strategyzer AG | CC BY-SA 3.0 |
| Value Proposition Canvas | Strategyzer AG | CC BY-SA 3.0 |
| Lean Canvas | Ash Maurya, LeanStack | CC BY-SA 3.0 |
| Empathy Map (classic) | Dave Gray, XPLANE | widely published format; no licence stated |
| Empathy Map Canvas (2017) | Dave Gray | © Dave Gray; **no explicit licence found** |
| Customer Journey Map | generic service-design format | none needed |
| SWOT / TOWS | 1960s practice; TOWS: H. Weihrich (1982) | technique, public domain |
| Project Model Canvas | José Finocchio Júnior | "a Creative Commons licence", **version not stated** |
| Software, Data Warehouse and Data Science canvases | Geraldo Xexéo | CC BY-SA 4.0 |
| HoPE Canvas | Claudio Dipolitto | **none stated** |
| SEMAT Canvas | Geraldo Xexéo | © 2016 (**author to choose a licence**) |
| ENDO-GDC | B. B. Taucei, G. Xexéo | MIT |
| Team Canvas (example) | A. Ivanov, D. Voloshchuk | CC BY-SA 4.0 |

## Administrative note to CTAN maintainers

The upload contains `canvaskit.dtx` and `canvaskit.ins`, but none of the
files that docstrip generates from them: `canvaskit.sty`, the
`canvaskit-*.def` canvas files and the `canvaskit-*.ldf` language files.
It does contain:

- the PDF documentation: the English manual with the documented
  implementation, and the Portuguese user manual (`canvaskit-manual-pt`,
  with its source);
- the two quick references;
- the A4 and Letter example files.

The archive is built by `tools/build-ctan.sh` and has a single top-level
directory, `canvaskit/`.

## Upload file

`ctan-submission/canvaskit-2.1.0.zip`, built by `make ctan`.
