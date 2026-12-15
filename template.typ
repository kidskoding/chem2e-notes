// Shared look for every chapter of the recreated chem notes.

#let ink = rgb("#1f2430")
#let muted = rgb("#5b6170")
#let accent = rgb("#2f5d8a")
#let accent-soft = rgb("#eaf1f8")
#let accent-dark = rgb("#1f4466")
#let note-soft = rgb("#f4f5f7")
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
#let rxn(s) = align(center, block(above: 1.2em, below: 1.2em, text(size: 1.08em, ce(s))))

// "Term: definition" line.
#let term(name, body) = block(above: 1.8em, below: 1.8em)[#text(weight: "bold", fill: accent-dark)[#name:] #body]

// Starred warning, the "* Make sure to ... *" lines.
#let warn(body) = block(
  width: 100%, fill: warn-soft, stroke: (left: 3pt + warn-line),
  inset: (x: 14pt, y: 11pt), radius: (right: 4pt), above: 1.8em, below: 1.8em,
)[#text(fill: warn-line, weight: "bold")[✱] #body #text(fill: warn-line, weight: "bold")[✱]]

// Small legend box sitting next to a block of text, like the notebook's side legends.
#let side(main, note, width: 34%) = block(above: 1.4em, below: 1.6em, grid(
  columns: (1fr, width), column-gutter: 20pt, align: (left + top, left + top),
  { set par(justify: false); main },
  block(
    width: 100%, fill: note-soft, stroke: (left: 3pt + muted.lighten(30%)),
    inset: (x: 12pt, y: 10pt), radius: (right: 4pt),
    {
      set par(justify: false, leading: 0.75em, spacing: 0.9em)
      text(size: 0.88em, note)
    },
  ),
))

// Boxed final answer.
#let ans(body) = box(
  stroke: 1.2pt + answer-line, inset: (x: 7pt, y: 5pt), radius: 2pt,
  body,
)

// Worked example: Ex. statement, then Solution with numbered steps.
#let example(title: none, problem, solution) = block(
  width: 100%, breakable: false, above: 2.2em, below: 2.2em,
  fill: accent-soft.lighten(55%), stroke: (left: 3pt + accent),
  inset: (left: 16pt, right: 14pt, y: 14pt), radius: (right: 4pt),
)[
  #block(sticky: true, above: 0pt, below: 1.1em)[
    #text(font: "Inter", size: 7.5pt, weight: "bold", fill: accent, tracking: 1pt)[WORKED EXAMPLE]
    #v(-0.3em)
    #text(fill: accent-dark, weight: "bold")[Ex.#if title != none [ #title]] #problem
  ]
  #block(above: 0pt, below: 0.9em, sticky: true, text(font: "Inter", size: 9.5pt, weight: "bold", fill: accent)[Solution])
  #set par(justify: false)
  #set enum(numbering: "1)", indent: 2pt, body-indent: 8pt, spacing: 1.3em)
  #show math.equation.where(block: true): set text(size: 0.9em)
  #show math.equation.where(block: true): set align(left)
  #show math.equation.where(block: true): it => pad(left: 1.2em, it)
  #solution
]

// Summary box for formulas and must-know facts.
#let summary(title, body) = block(
  width: 100%, breakable: false, above: 2.2em, below: 2.2em,
  stroke: 1pt + accent, radius: 4pt, clip: true,
)[
  #stack(
    block(width: 100%, fill: accent, inset: (x: 14pt, y: 8pt), text(fill: white, weight: "bold", font: "Inter", size: 10pt, title)),
    block(width: 100%, inset: (x: 14pt, y: 12pt), fill: accent-soft.lighten(40%), { set par(justify: false); body }),
  )
]

#let shout(body) = text(weight: "black", fill: rgb("#b23a3a"), body)

// Section heading, e.g. "4.1 Writing and Balancing Chemical Equations".
#let section(num, title) = heading(level: 2, outlined: true, bookmarked: true)[#num#h(0.75em)#title]

// Subsection heading inside a section.
#let subhead(body) = block(above: 2em, below: 1em, sticky: true, text(font: "Inter", weight: "semibold", size: 11.5pt, fill: accent-dark, body))

// True while building the master book (chem2e.typ), false when a chapter compiles on its own.
#let in-book = state("in-book", false)

#let page-margin = (x: 1.15in, top: 1.1in, bottom: 1in)

// Text, lists, headings, figures and refs. Shared by a standalone chapter and the book.
#let base-style(body) = {
  set text(font: "New Computer Modern", size: 11pt, fill: ink, lang: "en")
  set par(justify: true, leading: 0.9em, spacing: 1.7em)
  set list(marker: text(fill: accent)[--], indent: 6pt, body-indent: 8pt, spacing: 1.1em)
  set enum(indent: 6pt, body-indent: 8pt, spacing: 1.1em)
  show math.equation: set text(font: "New Computer Modern Math")
  // The visible chapter title is drawn by chapter-opener; the heading only feeds the contents and bookmarks.
  show heading.where(level: 1): it => block(above: 0pt, below: 0pt, height: 0pt)[]
  show heading.where(level: 2): it => block(above: 2.6em, below: 1.3em, sticky: true, width: 100%)[
    #show regex("^\d+\.\d+"): set text(fill: accent)
    #text(font: "Inter", weight: "bold", size: 15pt, fill: ink, it.body)
    #v(-0.6em)
    #line(length: 100%, stroke: 0.6pt + accent.lighten(40%))
  ]
  show figure.caption: it => {
    set text(size: 9pt, fill: muted)
    set par(justify: false, leading: 0.7em)
    block(width: 86%)[#text(font: "Inter", weight: "bold", size: 8.5pt, fill: ink)[#it.supplement #context it.counter.display(it.numbering):] #it.body]
  }
  show figure: set block(above: 2.6em, below: 2.6em, breakable: false)
  show ref: it => {
    if it.element != none and it.element.func() == figure {
      link(it.target, text(fill: accent)[#it.element.supplement #numbering(it.element.numbering, ..counter(figure.where(kind: it.element.kind)).at(it.target))])
    } else { it }
  }
  set table(stroke: 0.5pt + muted.lighten(30%), inset: 7pt)
  show table: set par(justify: false)
  show table: set text(hyphenate: false)
  show table.cell: it => if it.y == 0 or it.colspan > 1 { strong(it) } else { it }
  body
}

// Chapter opener: kicker, big title, rule, then a list of the chapter's sections.
#let chapter-opener(chapter, title) = {
  heading(level: 1, outlined: true, bookmarked: true)[Chapter #chapter -- #title]
  v(0.4in)
  stack(
    spacing: 10pt,
    text(font: "Inter", size: 9pt, weight: "bold", fill: accent, tracking: 2pt)[CHAPTER #chapter],
    par(justify: false, leading: 0.5em, text(font: "Inter", weight: "bold", size: 28pt, fill: ink, hyphenate: false, title)),
    v(8pt),
    line(length: 100%, stroke: 2pt + accent),
  )
  context {
    let me = query(heading.where(level: 1).before(here())).last().location()
    let later = query(heading.where(level: 1).after(here()))
    let sel = heading.where(level: 2).after(me)
    if later.len() > 0 { sel = sel.before(later.first().location()) }
    let secs = query(sel)
    if secs.len() > 0 {
      block(width: 100%, inset: (x: 16pt, y: 14pt), above: 1.6em, below: 2.4em, fill: accent-soft.lighten(30%), radius: 4pt)[
        #text(font: "Inter", size: 7.5pt, weight: "bold", fill: accent, tracking: 1pt)[IN THIS CHAPTER]
        #v(-0.2em)
        #set text(font: "Inter", size: 9.5pt)
        #set par(justify: false, leading: 0.6em, spacing: 0.75em)
        #for h in secs {
          link(h.location(), grid(columns: (1fr, auto), h.body, text(fill: muted, counter(page).display("1", at: h.location()))))
        }
      ]
    }
  }
}

// One chapter: its own running header, figures numbered N.1, N.2, ... and the title as a level-1 heading.
#let chapter-body(chapter, title, body) = {
  set page(
    paper: "us-letter",
    margin: page-margin,
    header: context {
      let pg = here().page()
      let opener = query(heading.where(level: 1)).any(h => h.location().page() == pg)
      if not opener {
        let chs = query(heading.where(level: 1).before(here()))
        let secs = if chs.len() > 0 {
          query(heading.where(level: 2).after(chs.last().location())).filter(h => h.location().page() <= pg)
        } else { () }
        set text(size: 8pt, fill: muted, font: "Inter")
        grid(
          columns: (1fr, auto),
          [#text(weight: "bold", fill: accent)[Chapter #chapter] #h(0.4em) #title],
          if secs.len() > 0 { secs.last().body } else { [] },
        )
        v(-0.5em)
        line(length: 100%, stroke: 0.4pt + muted.lighten(50%))
      }
    },
    footer: context {
      set text(size: 8.5pt, fill: muted, font: "Inter")
      align(center, counter(page).display("1"))
    },
  )
  for k in (image, table, raw) { counter(figure.where(kind: k)).update(0) }
  set figure(numbering: n => str(chapter) + "." + str(n), gap: 12pt)
  chapter-opener(chapter, title)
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
  page(margin: (x: 1.1in, y: 1.2in))[
    #v(2.2in)
    #stack(
      spacing: 14pt,
      text(font: "Inter", weight: "bold", size: 40pt)[Chemistry 2e Notes],
      line(length: 100%, stroke: 2pt + accent),
      text(size: 14pt, fill: muted)[General chemistry notes via the OpenStax Chemistry 2e textbook],
    )
    #v(1fr)
    #stack(
      spacing: 8pt,
      text(font: "Inter", weight: "semibold", size: 12pt)[Anirudh Konidala],
      text(size: 9pt, fill: muted)[Content follows OpenStax Chemistry 2e (CC BY 4.0). Figures are original.],
    )
  ]

  set page(
    footer: context {
      set text(size: 8.5pt, fill: muted, font: "Inter")
      align(center, counter(page).display("i"))
    },
  )
  counter(page).update(1)
  v(0.4in)
  stack(
    spacing: 12pt,
    text(font: "Inter", weight: "bold", size: 28pt)[Contents],
    line(length: 100%, stroke: 2pt + accent),
  )
  v(1.4em)
  {
    set text(font: "Inter", size: 10pt)
    set par(leading: 0.65em, spacing: 0.9em)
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
