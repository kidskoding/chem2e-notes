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

// A unit that cancels in a dimensional-analysis chain, struck through like in my notebook.
#let x(s) = strike(stroke: 0.6pt, offset: -0.32em, ce(s))

// Centered display line for a chemical equation.
#let rxn(s) = align(center, block(above: 1.2em, below: 1.2em, ce(s)))

// Boxed final answer.
#let ans(body) = box(stroke: 0.8pt, inset: (x: 5pt, y: 4pt), outset: (y: 1pt), body)

// Same highlight as the CS 225 diagrams.
#let marked = yellow.lighten(60%)

#let in-book = state("in-book", false)

#let base(body) = {
  set page(paper: "us-letter", margin: 1in, numbering: "1")
  set text(font: "New Computer Modern", size: 11pt)
  set par(justify: true)
  set heading(numbering: "1.1")
  set table(inset: 6pt, stroke: 0.5pt + luma(170))

  show heading: set block(above: 2em, below: 1em)
  show heading: set text(hyphenate: false)
  show figure: set block(above: 2.5em, below: 2.5em)
  show outline.entry: set block(above: 1em)
  set figure(kind: image, gap: 1em, numbering: n => numbering("1.1", counter(heading).get().first(), n))
  // Floating figures go to the top or bottom of a page, so the text after them fills the space instead of a blank gap.
  set figure(placement: auto)
  set place(clearance: 2em)

  show heading.where(level: 1): it => {
    counter(figure.where(kind: image)).update(0)
    pagebreak(weak: true)
    v(2em)
    text(size: 1.6em, it)
    v(1em)
  }
  show quote.where(block: true): block.with(
    width: 100%,
    inset: (left: 12pt, y: 6pt),
    stroke: (left: 2pt + blue.lighten(40%)),
  )
  show link: set text(fill: blue.darken(20%))
  show figure.caption: it => context [
    *#it.supplement #it.counter.display(it.numbering)#it.separator*#it.body
  ]
  show ref: it => if it.element != none and it.element.func() == figure { strong(it) } else { it }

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
    show: base
    counter(heading).update(n - 1)
    body
  }
}

#let book(body) = {
  set document(title: "Chemistry 2e Notes", author: "Anirudh Konidala")
  show: base

  align(center + horizon)[
    #text(size: 2.4em, weight: "bold")[Chemistry 2e]
    #v(0.5em)
    #text(size: 1.4em)[General Chemistry Notes]
    #v(0.5em)
    #text(size: 1.2em)[from the OpenStax Chemistry 2e textbook]
    #v(2em)
    Anirudh Konidala
  ]
  pagebreak()
  outline(title: [Table of Contents], indent: 1.5em, target: heading.where(level: 1))

  in-book.update(true)
  body
}
