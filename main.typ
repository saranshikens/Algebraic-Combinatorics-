#import "templates/blocks.typ": exercise, solution, theorem, lemma, definition, proof, remark

#set document(
  title: "Solutions to Algebraic Combinatorics",
  author: "Independent Solution Manual",
)

#set page(
  paper: "a4",
  margin: (
    top: 25mm,
    bottom: 25mm,
    left: 30mm,
    right: 25mm,
  ),
  numbering: "1",
  footer: context [
    #align(center)[
      #counter(page).display()
    ]
  ],
)

#set text(
  size: 11pt,
)

#set par(
  justify: true,
  leading: 0.75em,
)

#set heading(numbering: "1.1")

// Title page
#align(center + horizon)[
  #block[
    #text(size: 24pt, weight: "bold")[
      Algebraic Combinatorics
    ]

    #v(12pt)

    #text(size: 17pt)[
      An Independent Solution Manual
    ]

    #v(20pt)

    #text(size: 12pt)[
      Companion to the textbook by Richard P. Stanley
    ]

    #v(35pt)

    #text(size: 11pt)[
      December 2026
    ]
  ]
]

#pagebreak()

// Table of contents
#outline(
  title: [Contents],
  depth: 2,
)

#pagebreak()

// Chapters
#include "chapters/chapter-01.typ"
