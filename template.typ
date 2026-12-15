// Book setup copied from the CS 225 notes, plus a few chemistry helpers.

// Chemical formulas from plain strings: "2 H2O(l)", "SO4^2-", "->", "<=>".
#let ce(s) = {
  let species(t) = {
    let m = t.match(regex("^(\d+(?:\.\d+)?(?:/\d+)?)(.*)$"))
    let coef = none
    let rest = t
    if m != none and m.captures.at(1) != "" and not m.captures.at(1).starts-with("^") {
      coef = m.captures.at(0)
      rest = m.captures.at(1)
    } else if m != none and m.captures.at(1) == "" {
      return t
    }
    let out = ()
    if coef != none { out.push(coef) }
    let after-atom = false
    for piece in rest.matches(regex("\((?:aq|s|l|g)\)|\^\d*[+\-]|\^\d+|\d+|.")) {
      let p = piece.text
      if p in ("(aq)", "(s)", "(l)", "(g)") {
        out.push(sub(typographic: false, text(size: 0.95em, p)))
        after-atom = false
      } else if p.starts-with("^") {
        out.push(super(typographic: false, p.slice(1).replace("-", "−")))
        after-atom = false
      } else if p.match(regex("^\d+$")) != none and after-atom {
        out.push(sub(typographic: false, p))
      } else {
        out.push(p)
        after-atom = p.match(regex("^[A-Za-z\)\]]$")) != none
      }
    }
    out.join()
  }
  let res = ()
  for t in s.split(" ").filter(x => x != "") {
    if t == "->" { res.push(box(inset: (x: 0.35em), sym.arrow.r.long)) }
    else if t == "<=>" { res.push(box(inset: (x: 0.35em), sym.harpoons.rtlb)) }
    else if t == "+" { res.push(box(inset: (x: 0.15em), "+")) }
    else { res.push(species(t)) }
  }
  box(res.join(" "))
}

// Colors shared with the figures (make_figures.py uses the same palette).
#let accent = rgb("#257de0")
#let accent-soft = rgb("#eaf1f8")
#let warn-soft = rgb("#fdeee5")
#let warn-line = rgb("#f47230")
#let answer-line = rgb("#008a17")
#let strike-red = rgb("#ec4647")

// A unit that cancels in a dimensional-analysis chain, struck through like in my notebook.
#let x(s) = strike(stroke: 0.75pt + strike-red, offset: -0.32em, ce(s))

// Centered display line for a chemical equation.
#let rxn(s) = align(center, block(above: 1.2em, below: 1.2em, ce(s)))

// Boxed final answer.
// Most of the padding is outset so a boxed answer in running text doesn't push its line away from the ones around it.
#let ans(body) = box(stroke: 1.2pt + answer-line, inset: (x: 5pt, y: 1.5pt), outset: (y: 3pt), radius: 2pt, body)

#let in-book = state("in-book", false)
#let figure-placement = json("/figure-placement.json")

#let base(doc, body) = {
  let placement = figure-placement.at(doc, default: (:))
  set page(paper: "us-letter", margin: 1in, numbering: "1")
  set text(font: "New Computer Modern", size: 11pt)
  set par(justify: true)
  // Level 4 is for our own finer topics inside an OpenStax subsection, so it stays unnumbered and out of the TOC.
  set heading(numbering: (..n) => if n.pos().len() < 4 { numbering("1.1", ..n) })
  set table(inset: 6pt, stroke: 0.5pt + luma(170), fill: (_, y) => if y == 0 { accent-soft })

  show heading: set block(above: 2em, below: 1em)
  show heading: set text(hyphenate: false)
  show heading.where(level: 4): set block(above: 1.6em, below: 0.8em)
  show heading.where(level: 4): set text(size: 11pt, style: "italic")
  show figure: set block(above: 2.5em, below: 2.5em)
  show outline.entry: set block(above: 0.55em)
  show outline.entry.where(level: 1): set block(above: 1.4em)
  show outline.entry.where(level: 1): strong
  set figure(gap: 1em, numbering: n => numbering("1.1", counter(heading).get().first(), n))
  // Tables get their own "Table 4.1" counter, with the caption above the table like a textbook.
  show figure.where(kind: table): set figure.caption(position: top)
  set place(clearance: 2em)
  // A figure sits where it's talked about, unless it won't fit in what's left of the page.
  // Then it floats to the top of the next page and the text keeps filling this one, like LaTeX's "here if it fits".
  // tools/place_figures.py measures each figure and writes the choice to figure-placement.json.
  show figure: it => {
    if it.placement != none or not it.has("label") { return it }
    let key = str(it.label)
    // The anchor sits just before the figure, so it stays on this page even when the figure doesn't fit.
    place(context [#metadata((
      key: key,
      page: here().page(),
      y: here().position().y.pt(),
      need: measure(block(width: page.width - 2in, it)).height.pt(),
    )) <fig-anchor>])
    let where = placement.at(key, default: "here")
    if where == "here" { it } else {
      place(if where == "next" { top } else { bottom }, float: true, [#it#place(context [#metadata((key: key, page: here().page())) <fig-float>])])
    }
  }

  show heading.where(level: 1): it => {
    counter(figure.where(kind: image)).update(0)
    counter(figure.where(kind: table)).update(0)
    // Figures still waiting to be placed go out with their own chapter, never above the next chapter's title.
    // A chapter built on its own has nothing before it, and flushing there would start it with a blank page.
    if it.outlined and doc == "book" { place.flush() }
    pagebreak(weak: true)
    v(2em)
    text(size: 1.6em, it)
    v(1em)
  }
  show quote.where(block: true): block.with(
    width: 100%,
    inset: (left: 12pt, y: 6pt),
    stroke: (left: 2pt + accent),
  )
  show link: set text(fill: accent.darken(20%))
  show figure.caption: it => context [
    *#it.supplement #it.counter.display(it.numbering)#it.separator*#it.body
  ]
  show ref: it => if it.element != none and it.element.func() == figure { text(fill: accent.darken(15%), strong(it)) } else { it }

  // A worked step stays on one page, so a float or page break can't land between its words and its equation.
  show enum.item: it => if it.body.func() == block { it } else { enum.item(it.number, block(breakable: false, it.body)) }
  // "Solution" stays on the same page as the first step under it.
  show strong.where(body: [Solution]): it => block(sticky: true, it)
  // So does an "Ex." prompt, so the question never sits alone at the bottom of a page.
  // Strong text inside a paragraph is already styled text by the time this runs, so look at the plain text.
  show par: it => {
    let kids = if it.body.has("children") { it.body.children } else { (it.body,) }
    let first = kids.filter(k => repr(k.func()) != "tag").at(0, default: none)
    let starts-ex = first != none and repr(first.func()) == "styled" and first.child.has("text") and first.child.text == "Ex."
    if starts-ex { block(sticky: true, it) } else { it }
  }

  // A figure that ends a list item loses its `below` spacing to the list's tight item spacing.
  show list.item: it => {
    let kids = if it.body.has("children") { it.body.children } else { (it.body,) }
    let last = kids.filter(c => c != [ ] and c.func() != parbreak).at(-1, default: none)
    it
    if last != none and last.func() == figure { v(2.5em, weak: true) }
  }
  body
}

// Each chapter file starts with `#show: chapter.with(N)` so it numbers right and builds on its own too.
#let chapter(n, body) = context {
  if in-book.get() {
    counter(heading).update(n - 1)
    body
  } else {
    show: base.with(str(n))
    counter(heading).update(n - 1)
    body
  }
}

#let book(body) = {
  set document(title: "Chemistry 2e Notes", author: "Anirudh Konidala")
  show: base.with("book")

  align(center + horizon)[
    #link("https://openstax.org/details/books/chemistry-2e", text(size: 2.4em, weight: "bold", fill: black)[Chemistry 2e])
    #v(0.5em)
    #text(size: 1.4em)[General Chemistry Notes]
    #v(0.5em)
    #text(size: 1.2em)[from the OpenStax Chemistry 2e textbook]
    #v(2em)
    Anirudh Konidala
    #v(0.3em)
    #text(size: 0.9em, fill: luma(90))[Fall & Spring 2023]
  ]
  pagebreak()
  outline(title: [Table of Contents], indent: 1.5em, depth: 3)

  in-book.update(true)
  body
}
