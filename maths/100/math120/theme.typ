#import "../../../template/theme.typ": make-palette

// =========================================================

#let palette = make-palette(

  // Primary course colours
  accent: rgb("#225B94"),
  secondary: rgb("#C08A3E"),
  accent-light: rgb("#C6DEF5"),

  // Interior pages
  soft: rgb("#EEF5FB"),
  border: rgb("#C6DCEC"),

  // Cover backgrounds
  header: rgb("#102D50"),
  image-background: rgb("#091C33"),

  // Cover typography
  cover-ink: rgb("#F5F5F5"),
  cover-muted: rgb("#D8ECFF"),
  cover-rule: rgb("#A7C8E9"),

)

#let palette = palette + (
  definition-color: rgb("#FFF"),
  definition-border-color: rgb("#000"),
  definition-title-color: rgb("#222222"),
)

