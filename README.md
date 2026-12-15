# chem2e-notes

General chemistry notes via the OpenStax Chemistry 2e textbook, written in Typst and compiled to PDF.

## Layout

- `template.typ`: shared look for every chapter (page setup, margin labels, worked examples, chemical formulas with `ce()`, struck-out units with `x()`)
- `chapters/chNN/`: one folder per chapter with the Typst source, its figures and the compiled PDF

## Build

Needs [Typst](https://typst.app) 0.14 or newer. From the repo root:

```sh
typst compile --root . chapters/ch04/ch04.typ
```

Figures are drawn with matplotlib (`python3 chapters/ch04/figures/make_figures.py`) and saved as SVG.

## Source

Content follows [OpenStax Chemistry 2e](https://openstax.org/details/books/chemistry-2e) (CC BY 4.0). Figures are original.
