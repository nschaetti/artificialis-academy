#import "../../../template/theme.typ": make-palette

// =========================================================
// MATH002 — Functions and Geometry
// Academic level 000 — Preparatory Mathematics
//
// Level colour identity: GREEN
//   000 green · 100 blue · 200 purple
//   300 orange · 400 red  · 500 black
// =========================================================

#let palette = make-palette(

  // Primary course colours
  accent: rgb("#2D6A4F"),
  secondary: rgb("#C08A3E"),
  accent-light: rgb("#C7E7D5"),

  // Interior pages
  soft: rgb("#F0F7F3"),
  border: rgb("#CFE2D8"),

  // Cover backgrounds
  header: rgb("#0E2318"),
  image-background: rgb("#0A1810"),

  // Cover typography
  cover-ink: rgb("#F5F5F5"),
  cover-muted: rgb("#D8F3DC"),
  cover-rule: rgb("#A9C9B6"),

)

#let palette = palette + (
  definition-color: rgb("#FFF"),
  definition-border-color: rgb("#000"),
  definition-title-color: rgb("#222222"),
)
