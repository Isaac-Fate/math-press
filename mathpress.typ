// =============================================================================
// mathpress.typ — Document layout & typesetting rules.
//
// Applied via `#show: mathpress.with()` in the book's main.typ.
// =============================================================================

#import "env.typ": *

#let accent = rgb("#85144b")

#let current-chapter = state("current-chapter", none)
#let current-section = state("current-section", none)

#let mathpress(doc) = {
  show: thmrules
  show: show-theorion

  set page(
    paper: "us-letter",
    margin: (top: 2.5cm, bottom: 2.5cm, inside: 3cm, outside: 2.5cm),

    header: context {
      let pg-numbering = here().page-numbering()
      if pg-numbering == "1" {
        let current-pg = here().page()
        let chapter-headings = query(heading.where(level: 1))
        let is-chapter-page = chapter-headings.any(h => h.location().page() == current-pg)

        if not is-chapter-page {
          let page-num = counter(page).get().first()
          let ch = current-chapter.get()
          let sec = current-section.get()

          if ch != none {
            set text(size: 9pt, style: "italic")
            if calc.even(page-num) {
              [#ch #h(1fr) #page-num]
            } else {
              let display = if sec != none { sec } else { ch }
              [#page-num #h(1fr) #display]
            }
            v(-4pt)
            line(length: 100%, stroke: 0.4pt + luma(180))
          }
        }
      }
    },

    footer: context {
      let pg-numbering = here().page-numbering()
      if pg-numbering != none and pg-numbering != "1" {
        let page-num = counter(page).display()
        align(center, text(size: 9pt)[#page-num])
      }
    },
  )

  set text(lang: "en", font: "New Computer Modern", size: 11pt)
  set par(
    first-line-indent: 1em,
    spacing: 0.65em,
    justify: true,
  )

  set math.equation(
    numbering: n => {
      let h = counter(heading).get()
      let ch = h.at(0, default: 0)
      let sec = h.at(1, default: 0)
      numbering("(1.1.1)", ch, sec, n)
    },
    supplement: none,
  )

  set figure(numbering: n => {
    let h = counter(heading).get()
    let ch = h.at(0, default: 0)
    let sec = h.at(1, default: 0)
    numbering("1.1.1", ch, sec, n)
  })

  set-inherited-levels(2)
  set-zero-fill(true)
  set-leading-zero(true)
  set-theorion-numbering("1.1.1")

  show heading: it => {
    if it.level == 1 {
      counter(math.equation).update(0)
      counter(figure.where(kind: image)).update(0)
      counter(figure.where(kind: "thmenv")).update(0)
      (theorem-counter.update)((0,))
      current-section.update(none)

      pagebreak()

      if it.numbering != none {
        let chapter-num = counter(heading).get().at(0)
        current-chapter.update(it.body)

        v(2cm)

        align(center)[
          #text(
            size: 11pt,
            weight: "regular",
            tracking: 3pt,
            fill: luma(100),
          )[CHAPTER]

          #v(12pt)
          #text(size: 28pt)[$#math.bb(str(chapter-num))$]
          #v(14pt)
          #line(length: 40%, stroke: 1pt + accent)
          #v(14pt)
          #text(size: 20pt, weight: "bold")[#it.body]
        ]

        v(2cm)
      } else {
        current-chapter.update(it.body)

        v(2cm)

        align(center)[
          #line(length: 30%, stroke: 0.6pt + luma(160))
          #v(14pt)
          #text(size: 20pt, weight: "bold")[#it.body]
          #v(8pt)
          #line(length: 30%, stroke: 0.6pt + luma(160))
        ]

        v(1.5cm)
      }
    } else if it.level == 2 {
      counter(math.equation).update(0)
      counter(figure.where(kind: image)).update(0)
      counter(figure.where(kind: "thmenv")).update(0)
      (theorem-counter.update)((0,))
      current-section.update(it.body)

      v(20pt)

      block(width: 100%)[
        #text(size: 13pt, weight: "bold")[
          #if it.numbering != none {
            counter(heading).display()
            h(8pt)
          }
          #it.body
        ]
        #v(3pt)
        #line(length: 100%, stroke: 0.4pt + luma(200))
      ]

      v(10pt)
    } else if it.level == 3 {
      v(14pt)

      block(width: 100%)[
        #text(size: 11.5pt, weight: "bold", style: "italic")[
          #if it.numbering != none {
            counter(heading).display()
            h(6pt)
          }
          #it.body
        ]
      ]

      v(6pt)
    } else {
      it
    }
  }

  show heading.where(level: 1, numbering: "1.1"): set heading(supplement: [Chapter])

  show outline.entry: it => {
    if it.level == 1 {
      v(6pt)
      strong(it)
    } else {
      it
    }
  }

  set enum(numbering: "(a)")
  set image(width: 100%)

  doc
}
