#import "theme.typ"

// =========================================================
// THE ARTIFICIALIS ACADEMY
// Copyright and licence page
// =========================================================

#let license-page(
  year: 2026,
  copyright-holder: theme.academy-name,
) = {

  set text(
    font: theme.font-family,
    size: theme.size-small,
    fill: theme.ink,
    lang: "en",
    region: "GB",
  )

  set par(
    leading: theme.paragraph-leading,
    spacing: theme.paragraph-spacing,
    justify: false,
  )

  page(
    paper: "a4",
    fill: theme.paper,

    margin: (
      left: theme.margin-left,
      right: theme.margin-right,
      top: theme.margin-top,
      bottom: theme.margin-bottom,
    ),

    header: none,
    footer: none,
    numbering: none,
    background: none,
    foreground: none,

    [

      #v(1fr)

      #text(weight: "bold")[
        #theme.academy-name
      ]

      Copyright © #year #copyright-holder.

      #v(5mm)

      #text(
        size: 12pt,
        weight: "bold",
      )[CC BY-NC 4.0]

      This work is licensed under the Creative Commons
      Attribution-NonCommercial 4.0 International License.

      You may share and adapt this material for
      non-commercial purposes, provided that appropriate
      credit is given, a link to the licence is provided,
      and any modifications are indicated.

      To view a copy of this licence, visit:

      #link("https://creativecommons.org/licenses/by-nc/4.0/")[
        https://creativecommons.org/licenses/by-nc/4.0/
      ]

      Unless otherwise indicated, this licence applies to
      the original educational content of this publication.

    ]
  )
}