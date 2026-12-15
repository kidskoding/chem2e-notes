# chem2e-notes

General chemistry notes via the OpenStax Chemistry 2e textbook, written in Typst and compiled to PDF.

## Layout

- `template.typ`: the book's look, the same plain setup as my CS 225 notes (US letter, 1 inch margins, New Computer Modern 11pt, numbered headings, bold "Figure 4.1:" captions, bold figure references). It also has the chemistry helpers: `ce()` for formulas, `x()` for struck-out units, `rxn()` for a centered equation and `ans()` for a boxed answer
- `chem2e.typ`: the master book. It builds `chem2e.pdf` with a title page, a table of contents and every chapter in order
- `chapters/chNN/`: one folder per chapter with the Typst source, its figures and the compiled PDF

To add a chapter to the book, add one line to `chem2e.typ`:

```typ
#include "chapters/ch05/ch05.typ"
```

Every chapter still compiles on its own too. Figure numbers restart in each chapter (Figure 4.1, 4.2, ...). Labels have to be unique across the whole book, so start each new chapter's figure labels with its number (for example `<fig5-calorimeter>`).

## Build

Needs [Typst](https://typst.app) 0.14 or newer. From the repo root:

```sh
just build     # every chapter PDF, then chem2e.pdf
just build 4   # only Chapter 4
just watch     # rebuild chem2e.pdf on every save (any chapter)
just watch 4   # rebuild only Chapter 4 on every save
just open      # open chem2e.pdf
just open 4    # open Chapter 4's PDF
just all 4     # redraw Chapter 4's figures, then rebuild it and chem2e.pdf
```

Or without `just`:

```sh
typst compile --root . chem2e.typ
typst compile --root . chapters/ch04/ch04.typ
```

Figures are drawn with matplotlib (`python3 chapters/ch04/figures/make_figures.py`, or `just figures 4`) and saved as SVG. They use black lines, the book's serif font and yellow to highlight the part that matters, so they match the rest of the page.

## Source

Content follows [OpenStax Chemistry 2e](https://openstax.org/details/books/chemistry-2e) (CC BY 4.0). Figures are original.
