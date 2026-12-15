// Shared look for every chapter of the recreated chem notes.

#let ink = rgb("#1f2430")
#let muted = rgb("#5b6170")
#let margin-red = rgb("#e7a6a6")
#let accent = rgb("#2f5d8a")
#let accent-soft = rgb("#eaf1f8")
#let warn-soft = rgb("#fff4df")
#let warn-line = rgb("#d99a2b")
#let answer-line = rgb("#2e7d4f")
#let strike-red = rgb("#c0392b")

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
      if p.starts-with("(") and p.len() > 2 and p.ends-with(")") and p in ("(aq)", "(s)", "(l)", "(g)") {
        out.push(sub(typographic: false, text(size: 0.95em, p)))
        after-atom = false
      } else if p.starts-with("^") {
        let c = p.slice(1).replace("-", "−")
        out.push(super(typographic: false, c))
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
  let parts = s.split(" ").filter(x => x != "")
  let res = ()
  for t in parts {
    if t == "->" { res.push(box(inset: (x: 0.35em), sym.arrow.r.long)) }
    else if t == "<=>" { res.push(box(inset: (x: 0.35em), sym.harpoons.rtlb)) }
    else if t == "+" { res.push(box(inset: (x: 0.15em), "+")) }
        else { res.push(species(t)) }
  }
  box(res.join(" "))
}

// A unit that cancels in a dimensional-analysis chain (struck through like the notebook).
#let x(s) = text(fill: ink, strike(stroke: 0.75pt + strike-red, offset: -0.32em, ce(s)))

// Centered display line for a chemical equation.
#let rxn(s) = align(center, block(above: 0.9em, below: 0.9em, text(size: 1.08em, ce(s))))

// "Term: definition" line.
#let term(name, body) = block(above: 0.85em, below: 0.85em)[*#name:* #body]

// Starred warning, the "* Make sure to ... *" lines.
#let warn(body) = block(
  width: 100%, fill: warn-soft, stroke: (left: 2.5pt + warn-line),
  inset: (x: 10pt, y: 8pt), radius: (right: 3pt), above: 1em, below: 1em,
)[#text(fill: warn-line, weight: "bold")[✱] #body #text(fill: warn-line, weight: "bold")[✱]]

// Small side box sitting next to a block of text, like the notebook's side legends.
#let side(main, note, width: 34%) = grid(
  columns: (1fr, width), column-gutter: 14pt, align: (left + top, left + top),
  main,
  block(
    width: 100%, stroke: 0.6pt + muted, inset: 8pt, radius: 3pt,
    text(size: 0.88em, note),
  ),
)

// Boxed final answer.
#let ans(body) = box(
  stroke: 1.2pt + answer-line, inset: (x: 7pt, y: 5pt), radius: 2pt, baseline: 30%,
  body,
)

// Worked example: Ex. statement, then Solution with numbered steps.
#let example(title: none, problem, solution) = block(
  width: 100%, breakable: true, above: 1.3em, below: 1.3em,
  stroke: (left: 2.5pt + accent), inset: (left: 12pt, y: 4pt),
)[
  #block(sticky: true, above: 0pt, below: 0.65em)[#text(fill: accent, weight: "bold")[Ex.#if title != none [ #title]] #problem]

  #text(weight: "bold")[Solution:]
  #set enum(numbering: "1)", indent: 4pt, body-indent: 6pt, spacing: 1.05em)
  #show math.equation.where(block: true): set text(size: 0.9em)
  #show math.equation.where(block: true): set align(left)
  #show math.equation.where(block: true): it => pad(left: 1.2em, it)
  #solution
]

// Summary box for formulas and must-know facts.
#let summary(title, body) = block(
  width: 100%, breakable: false, above: 1.3em, below: 1.3em,
  stroke: 1pt + accent, radius: 4pt, clip: true,
)[
  #stack(
    block(width: 100%, fill: accent, inset: (x: 10pt, y: 6pt), text(fill: white, weight: "bold", font: "Inter", size: 9.5pt, title)),
    block(width: 100%, inset: 10pt, fill: accent-soft.lighten(40%), body),
  )
]

#let shout(body) = text(weight: "black", fill: rgb("#b23a3a"), body)

// Boxed margin label that starts each section: "Chem 4.1 - Writing and ...".
#let section(num, title) = {
  v(1.1em)
  block(above: 0pt, below: 0.9em, sticky: true)[
    #place(left + top, dx: -1.42in, dy: -2pt, block(
      width: 1.25in, stroke: 1pt + ink, inset: 6pt, radius: 1pt,
      text(size: 8.6pt, weight: "semibold", font: "Inter", fill: ink, hyphenate: false)[Chem #num -- #title],
    ))
    #heading(level: 2, outlined: true, bookmarked: true)[#num #title]
  ]
}

#let subhead(body) = block(above: 1.2em, below: 0.7em, sticky: true, text(weight: "bold", font: "Inter", size: 10.5pt, underline(offset: 2.5pt, body)))

// True while building the master book (chem2e.typ), false when a chapter compiles on its own.
#let in-book = state("in-book", false)

#let page-margin = (left: 1.75in, right: 0.9in, top: 0.95in, bottom: 0.9in)
#let margin-line = place(left + top, dx: 1.6in, line(start: (0pt, 0pt), end: (0pt, 11in), stroke: 0.8pt + margin-red))

// Text, lists, headings, figures and refs. Shared by a standalone chapter and the book.
#let base-style(body) = {
  set text(font: "New Computer Modern", size: 11pt, fill: ink, lang: "en")
  set par(justify: false, leading: 0.72em, spacing: 1.05em)
  set list(marker: [--], indent: 6pt, body-indent: 6pt, spacing: 0.75em)
  set enum(indent: 6pt, spacing: 0.85em)
  show math.equation: set text(font: "New Computer Modern Math")
  show heading.where(level: 1): it => block(below: 1.6em)[
    #text(font: "Inter", size: 9pt, fill: muted, tracking: 1pt)[OPENSTAX CHEMISTRY 2E]
    #v(-6pt)
    #text(font: "Inter", weight: "bold", size: 25pt, it.body)
    #v(-4pt)
    #line(length: 100%, stroke: 1.2pt + ink)
  ]
  show heading.where(level: 2): it => text(font: "Inter", weight: "bold", size: 14pt, fill: ink, it.body)
  show figure.caption: it => {
    set text(size: 9pt, fill: muted)
    set par(justify: false)
    block(width: 92%)[*#it.supplement #context it.counter.display(it.numbering).* #it.body]
  }
  show figure: set block(above: 1.4em, below: 1.4em, breakable: false)
  show ref: it => {
    if it.element != none and it.element.func() == figure {
      link(it.target, text(fill: accent)[#it.element.supplement #numbering(it.element.numbering, ..counter(figure.where(kind: it.element.kind)).at(it.target))])
    } else { it }
  }
  set table(stroke: 0.5pt + muted.lighten(30%), inset: 6pt)
  show table.cell.where(y: 0): set text(weight: "bold")
  body
}

// One chapter: its own running header, figures numbered N.1, N.2, ... and the title as a level-1 heading.
#let chapter-body(chapter, title, body) = {
  set page(
    paper: "us-letter",
    margin: page-margin,
    background: margin-line,
    header: context {
      let opener = query(heading.where(level: 1)).any(h => h.location().page() == here().page())
      if not opener {
        set text(size: 8.5pt, fill: muted, font: "Inter")
        grid(columns: (1fr, auto), [Chapter #chapter -- #title], [Chem 2e notes])
        v(-4pt)
        line(length: 100%, stroke: 0.4pt + muted.lighten(50%))
      }
    },
    footer: context {
      set text(size: 8.5pt, fill: muted, font: "Inter")
      align(center, counter(page).display("1"))
    },
  )
  for k in (image, table, raw) { counter(figure.where(kind: k)).update(0) }
  set figure(numbering: n => str(chapter) + "." + str(n), gap: 8pt)
  heading(level: 1, outlined: true, bookmarked: true)[Chapter #chapter -- #title]
  body
}

#let notes(chapter: 0, title: "", body) = context {
  if in-book.get() {
    chapter-body(chapter, title, body)
  } else {
    set document(title: "Chapter " + str(chapter) + " - " + title, author: "Anirudh")
    show: base-style
    chapter-body(chapter, title, body)
  }
}

// The master book: title page, table of contents, then every chapter in order.
#let book(body) = {
  set document(title: "Chemistry 2e Notes", author: "Anirudh")
  show: base-style
  in-book.update(true)

  set page(paper: "us-letter", margin: page-margin, header: none, footer: none)
  page(margin: (x: 1.1in, y: 1.2in), background: none)[
    #v(2.2in)
    #text(font: "Inter", size: 10pt, fill: muted, tracking: 1.5pt)[OPENSTAX CHEMISTRY 2E]
    #v(-2pt)
    #text(font: "Inter", weight: "bold", size: 40pt)[Chemistry 2e Notes]
    #v(-10pt)
    #line(length: 100%, stroke: 1.6pt + ink)
    #v(4pt)
    #text(size: 14pt, fill: muted)[General chemistry notes via the OpenStax Chemistry 2e textbook]
    #v(1fr)
    #text(font: "Inter", weight: "semibold", size: 12pt)[Anirudh Konidala]
    #v(2pt)
    #text(size: 9pt, fill: muted)[Content follows OpenStax Chemistry 2e (CC BY 4.0). Figures are original.]
  ]

  set page(
    background: margin-line,
    footer: context {
      set text(size: 8.5pt, fill: muted, font: "Inter")
      align(center, counter(page).display("i"))
    },
  )
  counter(page).update(1)
  block(below: 1.6em)[
    #text(font: "Inter", weight: "bold", size: 25pt)[Contents]
    #v(-4pt)
    #line(length: 100%, stroke: 1.2pt + ink)
  ]
  {
    set text(font: "Inter", size: 10pt)
    show outline.entry.where(level: 1): it => {
      v(1.1em, weak: true)
      text(weight: "bold", size: 11pt, it)
    }
    show outline.entry.where(level: 2): it => text(fill: ink.lighten(15%), it)
    outline(title: none, depth: 2, indent: 1.4em)
  }

  pagebreak()
  counter(page).update(1)
  body
}

// Fig helper. Chapters redefine it locally because image() paths resolve from the calling file.
#let fig(path, caption, width: 85%) = figure(image(path, width: width), caption: caption)
