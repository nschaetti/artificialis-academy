  #import "theme.typ"
#import "unit.typ": page-number-box

// =========================================================
// THE ARTIFICIALIS ACADEMY
// Exercise book page template
// =========================================================


// =========================================================
// MAIN TEMPLATE
// =========================================================

#let exercise-book(
  palette: theme.default-palette,
  body,
) = {

  set text(
    font: theme.font-family,
    size: theme.size-body,
    fill: theme.ink,
    lang: "en",
    region: "GB",
  )

  set par(
    leading: theme.paragraph-leading,
    spacing: theme.paragraph-spacing,
    justify: false,
  )

  set page(
    paper: "a4",
    margin: (
      left: theme.exercise-margin-x,
      right: theme.exercise-margin-x,
      top: theme.exercise-margin-top,
      bottom: theme.exercise-margin-bottom,
    ),
    columns: theme.exercise-columns,
    header: none,
    numbering: "1",
    footer: page-number-box(palette),
  )

  // -------------------------------------------------------
  // H1 — inside columns
  // -------------------------------------------------------

  show heading.where(level: 1): set text(
    font: theme.font-family,
    size: theme.exercise-h1-size,
    weight: "bold",
    style: "italic",
    fill: theme.ink,
  )

  show heading.where(level: 1): set block(
    above: theme.exercise-h1-spacing-before,
    below: theme.exercise-h1-spacing-after,
  )

  // -------------------------------------------------------
  // H2 — inside columns
  // -------------------------------------------------------

  show heading.where(level: 2): set text(
    font: theme.font-family,
    size: theme.exercise-h2-size,
    weight: "bold",
    style: "italic",
    fill: theme.ink,
  )

  show heading.where(level: 2): set block(
    above: theme.exercise-h2-spacing-before,
    below: theme.exercise-h2-spacing-after,
  )

  // -------------------------------------------------------
  // H3 — exercise titles
  // -------------------------------------------------------

  show heading.where(level: 3): set text(
    font: theme.font-family,
    size: theme.exercise-h3-size,
    weight: "bold",
    style: "italic",
    fill: theme.ink,
  )

  show heading.where(level: 3): set block(
    above: theme.exercise-h3-spacing-before,
    below: theme.exercise-h3-spacing-after,
  )

  body
}


// =========================================================
// SIMPLE HELPERS
// =========================================================

#let ex-h1(title) = heading(
  level: 1,
  numbering: none,
  outlined: false,
  title,
)

#let ex-h2(title) = heading(
  level: 2,
  numbering: none,
  outlined: false,
  title,
)

#let ex-h3(title) = heading(
  level: 3,
  numbering: none,
  outlined: false,
  title,
)

#let exercise(id, body) = [
  #ex-h3[Exercise #id]
  #body
]

#let solution(id, body) = [
  #ex-h3[Solution #id]
  #body
]