
#let exercise-counter = counter("exercise")
#let theorem-counter = counter("theorem")
#let lemma-counter = counter("lemma")
#let definition-counter = counter("definition")

// Exercise environment
#let exercise(body) = {
  exercise-counter.step()
  block(
    width: 100%,
    inset: 10pt,
    radius: 4pt,
    stroke: 0.7pt + rgb("#B8C4D1"),
  )[
    #strong[Exercise #context exercise-counter.display("1")]
    #v(5pt)
    #body
  ]
}

// Solution environment
#let solution(body) = block(
  width: 100%,
  inset: (left: 12pt, y: 8pt),
  stroke: (left: 2pt + rgb("#3975A5")),
)[
  #strong[Solution.]
  #v(4pt)
  #body
]

// Theorem environment
#let theorem(body) = {
  theorem-counter.step()
  block(inset: 8pt)[
    #strong[Theorem #context theorem-counter.display("1")]
    #v(3pt)
    #emph[#body]
  ]
}

// Lemma environment
#let lemma(body) = {
  lemma-counter.step()
  block(inset: 8pt)[
    #strong[Lemma #context lemma-counter.display("1")]
    #v(3pt)
    #body
  ]
}

// Definition environment
#let definition(body) = {
  definition-counter.step()
  block(inset: 8pt)[
    #strong[Definition #context definition-counter.display("1")]
    #v(3pt)
    #body
  ]
}

// Proof environment
#let proof(body) = block(inset: (top: 4pt, bottom: 8pt))[
  #emph[Proof.]
  #body
  #align(right)[$square$]
]

// Remark environment
#let remark(body) = block(inset: 8pt)[
  #strong[Remark.]
  #body
]
