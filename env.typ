// =============================================================================
// env.typ — Import hub & custom environments (math-press package).
//
// Book chapters:
//   #import "@local/math-press:0.1.0": *
//
// Layout is applied separately via mathpress (see lib.typ entrypoint).
// =============================================================================

// --- Theorem environments (theorion) -----------------------------------------
#import "@preview/theorion:0.3.3": *
#import cosmos.fancy: *

// --- Theorem environments (ctheorems) ----------------------------------------
#import "@preview/ctheorems:1.1.3": *

// --- Index -------------------------------------------------------------------
#import "@preview/in-dexter:0.7.0": *

// --- Diagrams ----------------------------------------------------------------
#import "@preview/fletcher:0.5.7" as fletcher: diagram, edge, node
#import "@preview/cetz:0.5.0" as cetz

// --- Probability / statistics notation (axiom) -------------------------------
#import "@preview/axiom:0.1.0": *

// =============================================================================
// Custom environments (built on ctheorems)
// =============================================================================

#let proof = thmproof("proof", "Proof").with(
  inset: (top: 0em, left: 0em, right: 0em),
)

#let solution = thmproof("solution", "Solution").with(
  inset: (top: 0em, left: 0em, right: 0em),
)

#let proof-sketch = thmproof("proof-sketch", "Proof Sketch").with(
  inset: (top: 0em, left: 0em, right: 0em),
)

#let example = thmplain(
  "example",
  "Example",
  titlefmt: strong,
  separator: [.#h(0.4em)],
  bodyfmt: body => [#body #h(1fr) $diamond.stroked$],
).with(
  base_level: 2,
  inset: (top: 0em, left: 0em, right: 0em),
  numbering: "1.1.1",
)

#let exercise = thmbox(
  "exercise",
  "Exercise",
  stroke: (left: 1.5pt + luma(200)),
  fill: none,
  radius: 0pt,
  breakable: true,
  base_level: 2,
  inset: (top: 0.4em, left: 0.8em, right: 0em, bottom: 0.4em),
  padding: (top: 0.3em, bottom: 0.3em),
  separator: [.#h(0.4em)],
).with(numbering: "1.1.1")

#let exercises-section() = heading(level: 3, numbering: none)[Exercises]

#let defterm(body) = text(weight: "bold", body)
