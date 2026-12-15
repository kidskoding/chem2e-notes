# chem2e-notes

General chemistry notes via the OpenStax Chemistry 2e textbook, written in Typst and compiled to PDF.

See [OUTLINE.md](OUTLINE.md) for the chapter plan: every chapter and section, what's done, and which AP Chem notebook pages feed each one.

## Layout

- `template.typ`: the book's look, the same plain setup as my CS 225 notes (US letter, 1 inch margins, New Computer Modern 11pt, numbered headings, bold "Figure 4.1:" captions, tables numbered on their own as "Table 4.1:" with the caption on top, bold blue references to both). It keeps the figures' colors in the text too: green boxed answers, red strike-through on cancelled units and soft blue table headers. It also has the chemistry helpers: `ce()` for formulas, `x()` for struck-out units, `rxn()` for a centered equation and `ans()` for a boxed answer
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
just place     # choose where every figure goes (build does this first)
```

Or without `just`:

```sh
typst compile --root . chem2e.typ
typst compile --root . chapters/ch04/ch04.typ
```

Each figure sits right after the paragraph that mentions it. If it doesn't fit in what's left of the page, it moves to the top of the next page and the text keeps filling this one, the way printed books do it. `tools/place_figures.py` works this out by building and measuring, and saves the choices in `figure-placement.json`. `just build` runs it first. `just watch` and plain `typst compile` reuse the saved choices, so after a big edit run `just place` once to fit the figures again.

Figures are drawn with matplotlib (`python3 chapters/ch04/figures/make_figures.py`, or `just figures 4`) and saved as SVG. Text in them is set in the book's serif font, and they keep color (CPK-style atoms, colored ions and arrows) so the parts are easy to tell apart.

## Source

Content follows [OpenStax Chemistry 2e](https://openstax.org/details/books/chemistry-2e) (CC BY 4.0). Figures are original.
