
#import "theme.typ"

// =========================================================
// THE ARTIFICIALIS ACADEMY
// Heading design
// =========================================================


// =========================================================
// H1 BANNER
// =========================================================

#let heading-banner(body, palette: theme.default-palette) = block(
  width: 100%,
  height: theme.h1-banner-height,

  fill: palette.at(
    "heading-color",
    default: palette.accent-light,
  ),

  inset: (
    x: theme.h1-banner-padding,
    y: 0pt,
  ),

  above: 0pt,
  below: theme.h1-banner-spacing,

  breakable: false,
  sticky: true,

  align(left + horizon,
    text(
      font: theme.font-family,
      size: theme.size-h1,
      weight: theme.h1-weight,
      style: theme.h1-style,
      fill: theme.ink,
      body,
    )
  )
)


// =========================================================
// HEADING STYLES
// =========================================================

#let heading-style(
  palette: theme.default-palette,
  body,
) = {

  // Hierarchical numbering: 1, 1.1, 1.1.1...
  set heading(numbering: "1.1")

  // -------------------------------------------------------
  // H1
  // -------------------------------------------------------

  show heading.where(level: 1): it => {

    heading-banner(
      [
        #if it.numbering != none {
          counter(heading).display(it.numbering)
          h(theme.h1-number-gap)
        }
        #it.body
      ],
      palette: palette,
    )
  }

  // -------------------------------------------------------
  // H2
  // -------------------------------------------------------

  show heading.where(level: 2): set text(
    font: theme.font-family,
    size: theme.size-h2,
    weight: theme.h2-weight,
    fill: theme.ink,
  )

  show heading.where(level: 2): set block(
    above: theme.h2-spacing-before,
    below: theme.h2-spacing-after,
  )

  // -------------------------------------------------------
  // H3
  // -------------------------------------------------------

  show heading.where(level: 3): set text(
    font: theme.font-family,
    size: theme.size-h3,
    weight: theme.h3-weight,
    fill: theme.ink,
  )

  show heading.where(level: 3): set block(
    above: theme.h3-spacing-before,
    below: theme.h3-spacing-after,
  )

  // -------------------------------------------------------
  // H4
  // -------------------------------------------------------

  show heading.where(level: 4): set text(
    font: theme.font-family,
    size: theme.size-h4,
    weight: theme.weight-heading,
    fill: theme.ink,
  )

  body
}


// =========================================================
// H1 — Major section
// Disable the break when a surrounding page already starts the section.
// =========================================================

#let h1(
  title,
  numbered: true,
  outlined: true,
  new-page: true,
) = {

  if new-page { pagebreak(weak: true) }

  heading(
    level: 1,
    numbering: if numbered { "1.1" } else { none },
    outlined: outlined,
    title,
  )
}


// =========================================================
// H2 — Subsection
// =========================================================

#let h2(
  title,
  numbered: true,
  outlined: true,
) = heading(
  level: 2,
  numbering: if numbered { "1.1" } else { none },
  outlined: outlined,
  title,
)


// =========================================================
// H3 — Sub-subsection
// =========================================================

#let h3(
  title,
  numbered: true,
  outlined: true,
) = heading(
  level: 3,
  numbering: if numbered { "1.1" } else { none },
  outlined: outlined,
  title,
)

