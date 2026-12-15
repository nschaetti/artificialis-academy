#import "theme.typ"
#import "unit.typ": page-number-box

// =========================================================
// THE ARTIFICIALIS ACADEMY
// Table of contents
// =========================================================

#let contents-page(
  palette: theme.default-palette,
  title: "Contents",
  depth: 3,
  first-page: none,
) = {

  set text(
    font: theme.font-family,
    size: theme.contents-entry-size,
    fill: theme.ink,
  )

  set par(
    justify: false,
    leading: 0.5em,
    spacing: 0pt,
  )

  set block(spacing: 0pt)

  show link: set text(fill: theme.ink)

  // No dotted leaders
  set outline.entry(fill: none)

  // Vertical spacing
  show outline.entry: it => block(
    width: 100%,
    above: 0pt,
    below: 0pt,

    inset: (
      bottom: theme.contents-entry-spacing,
    ),

    it,
  )

  page(
    paper: "a4",
    fill: theme.paper,

    // No annotation margin
    margin: theme.page-margins(notes: false),

    header: none,
    numbering: "1",
    footer: page-number-box(palette),

    [

      #if first-page != none {
        counter(page).update(first-page)
      }

      // Contents banner
      #block(
        width: 100%,
        height: theme.contents-banner-height,

        fill: palette.at(
          "contents-color",
          default: palette.accent-light,
        ),

        inset: (
          x: theme.contents-banner-padding,
          y: 0pt,
        ),

        align(left + horizon,
          text(
            font: theme.font-family,
            size: theme.contents-title-size,
            weight: "bold",
            style: "italic",
            fill: theme.ink,
            title,
          )
        )
      )

      #v(theme.contents-spacing)

      // Automatic table of contents
      #outline(
        title: none,
        depth: depth,
        indent: theme.contents-indent,
      )

    ]
  )
}