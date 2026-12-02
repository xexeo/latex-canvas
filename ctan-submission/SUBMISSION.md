# CTAN submission metadata: canvas 1.0.0

This file is **not** part of the upload archive. It records the fields of
the CTAN upload form for a first submission. Nothing has been submitted.

## Package

- **Name:** `canvas` (free on CTAN as of 2026-12-02; no `canvas.sty` exists
  on CTAN either)
- **Version:** `1.0.0`
- **Release date:** `2026-12-02`
- **Author / maintainer:** Geraldo Xexéo
- **Licence:** MIT (code and documentation). The upload form takes the
  licence of the package; the canvases it draws keep their own licences
  (see below), which the README and the manual state.
- **Suggested CTAN directory:** `/macros/latex/contrib/canvas`
- **Repository:** to be filled in once the GitHub repository exists
- **Bug tracker:** the repository's issues page
- **Topics:** diagrams, graphics, business, presentation

## Summary

Planning canvases (Business Model Canvas, Lean Canvas and others) drawn
with TikZ.

## Description

`canvas` draws planning canvases with TikZ, one canvas per page, from cards
written in the LaTeX source: the Business Model Canvas, the Lean Canvas,
the Software Project Canvas, the Data Warehouse Project Canvas, the Data
Science Canvas, the HoPE Canvas, the SEMAT Canvas and ENDO-GDC. Labels and
guide questions exist in English and Portuguese; text that does not fit a
region shrinks; palettes, variants and languages are options. The package
rests on a small theory of canvases whose concepts are its public
declaration API, so users can declare new canvases the same way.

## Licences of the canvases

| Canvas | Authors | Licence |
|--------|---------|---------|
| Business Model Canvas | Strategyzer AG | CC BY-SA 3.0 |
| Lean Canvas | Ash Maurya, LeanStack | CC BY-SA 3.0 |
| Software, Data Warehouse and Data Science canvases | Geraldo Xexéo | CC BY-SA 4.0 |
| HoPE Canvas | Claudio Dipolitto | none stated |
| SEMAT Canvas | Geraldo Xexéo | © 2016 |
| ENDO-GDC | B. B. Taucei, G. Xexéo | MIT |

## Administrative note to CTAN maintainers

The upload contains `canvas.dtx` and `canvas.ins` but not the generated
`canvas.sty`. The PDF documentation is included. The archive is built by
`tools/build-ctan.sh` and has a single top-level directory, `canvas/`.

## Upload file

`ctan-submission/canvas-1.0.0.zip`, built by `make ctan`.
