// =========================================================
// THE ARTIFICIALIS ACADEMY
// Global design system
// =========================================================


// =========================================================
// ACADEMY IDENTITY
// =========================================================

#let academy-name = "The Artificialis Academy"
#let academy-motto = "A lifetime of learning, from foundations to frontiers."


// =========================================================
// LOGO ASSETS
// =========================================================

#let logo-light() = read("assets/logo.png", encoding: none)
#let logo-dark() = read("assets/logo-dark.png", encoding: none)


// =========================================================
// COVER PAGE — LOGO
// =========================================================

// These parameters affect ONLY the cover page.

#let logo-width = 100mm
#let logo-height = 100mm

#let logo-x = 7mm
#let academy-x = 12mm


// =========================================================
// FRONT PAGE — LOGO
// =========================================================

// CHANGE THIS VALUE TO RESIZE THE FRONT PAGE LOGO.
#let front-logo-size = 28mm

// Logo position
#let front-logo-x = 7mm
#let front-logo-y = 30mm

// Vertical academy name position
#let front-academy-x = 8mm
#let front-academy-y = 77mm


// =========================================================
// FONT FAMILIES
// =========================================================

#let font-family = "Libertinus Serif"
#let font-math = "New Computer Modern Math"
#let font-code = "DejaVu Sans Mono"


// =========================================================
// FONT SIZES — BODY
// =========================================================

#let size-body = 11pt
#let size-small = 9pt


// =========================================================
// FONT SIZES — COVER AND FRONT PAGE
// =========================================================

#let size-academy = 17pt
#let size-course = 24pt
#let size-course-title = 20pt
#let size-unit = 38pt

#let size-cover-title = 30pt
#let size-front-title = 30pt
#let size-subtitle = 15pt


// =========================================================
// FONT SIZES — HEADINGS
// =========================================================

#let size-h1 = 24pt
#let size-h2 = 18pt
#let size-h3 = 14pt
#let size-h4 = 12pt


// =========================================================
// FONT SIZES — PEDAGOGICAL COMPONENTS
// =========================================================

#let size-activity = 11pt
#let size-example = 11pt
#let size-panel-title = 12pt


// =========================================================
// FONT SIZES — SECONDARY ELEMENTS
// =========================================================

#let size-caption = 9.5pt
#let size-header = 9pt
#let size-footer = 9pt
#let size-table = 10pt
#let size-code = 10pt

// Numbered listings use font-code and size-code for the source.
#let listing-spacing-before = 6mm
#let listing-spacing-after = 6mm
#let listing-title-size = 12pt
#let listing-title-gap = 2mm
#let listing-number-size = 9pt
#let listing-gutter = 3mm
#let listing-line-padding = 3pt
#let listing-rule-width = 1.2pt


// =========================================================
// FONT WEIGHTS
// =========================================================

#let weight-body = "regular"
#let weight-title = "regular"
#let weight-heading = "bold"
#let weight-label = "medium"


// =========================================================
// INSTITUTIONAL COLOURS
// =========================================================

#let ink = rgb("#222222")
#let muted = rgb("#60646C")
#let paper = white
#let rule = rgb("#B7B7B7")


// =========================================================
// PAGE DIMENSIONS
// =========================================================

// A4 paper
#let page-width = 210mm
#let page-height = 297mm

// Physical page margins
#let margin-outer = 6mm
#let margin-right = 10mm
#let margin-top = 9mm
#let margin-bottom = 20mm

// Left margin WITHOUT annotations
// Contents, introduction, study guide, summary...
#let margin-reading-left = 30mm

// Optional annotation column
#let margin-note-width = 32mm
#let margin-note-gap = 5mm

// Left margin WITH annotations
#let margin-left = margin-outer + margin-note-width + margin-note-gap

// Compatibility
#let margin-x = margin-outer

// Annotation typography
#let size-margin-note = 9pt

// Page margin configuration
#let page-margins(notes: false) = (
  left: if notes {
    margin-left
  } else {
    margin-reading-left
  },
  right: margin-right,
  top: margin-top,
  bottom: margin-bottom,
)

// =========================================================
// SPACING — PARAGRAPHS
// =========================================================

#let paragraph-leading = 0.58em
#let paragraph-spacing = 1.3em


// =========================================================
// SPACING — HEADINGS
// =========================================================

#let heading-spacing-before = 1.4em
#let heading-spacing-after = 0.7em


// =========================================================
// SPACING — PEDAGOGICAL COMPONENTS
// =========================================================

#let panel-padding-x = 4.5mm
#let panel-padding-y = 3mm


// =========================================================
// BORDERS AND RULES
// =========================================================

#let rule-width = 0.5pt


// =========================================================
// COURSE PALETTE FACTORY
// =========================================================

#let make-palette(

  // Primary course colours
  accent: rgb("#444444"),
  secondary: rgb("#888888"),
  accent-light: rgb("#DDDDDD"),

  // Interior components
  soft: rgb("#F5F5F5"),
  border: rgb("#CCCCCC"),

  // Cover backgrounds
  header: rgb("#222222"),
  image-background: rgb("#222222"),

  // Cover typography
  cover-ink: white,
  cover-muted: rgb("#DDDDDD"),
  cover-rule: rgb("#BBBBBB"),

) = (

  // Interior pages
  accent: accent,
  secondary: secondary,
  accent-light: accent-light,
  soft: soft,
  border: border,

  // Cover page
  cover: (

    top-color: secondary,
    header-color: header,
    separator-color: accent-light,
    title-color: accent,
    image-color: image-background,

    header-text-color: cover-ink,
    title-text-color: cover-ink,
    subtitle-text-color: cover-muted,

    line-color: cover-rule,

  ),
)


// =========================================================
// DEFAULT NEUTRAL PALETTE
// =========================================================

#let default-palette = make-palette()


// =========================================================
// COMPATIBILITY ALIASES — INTERIOR PAGES
// =========================================================

#let accent = default-palette.accent
#let secondary = default-palette.secondary
#let accent-light = default-palette.accent-light
#let soft = default-palette.soft
#let border = default-palette.border


// =========================================================
// COMPATIBILITY ALIASES — COVER PAGE
// =========================================================

#let cover-top = default-palette.cover.top-color
#let cover-header = default-palette.cover.header-color
#let cover-separator = default-palette.cover.separator-color
#let cover-title = default-palette.cover.title-color
#let cover-image = default-palette.cover.image-color

#let cover-ink = default-palette.cover.header-text-color
#let cover-muted = default-palette.cover.subtitle-text-color
#let cover-rule = default-palette.cover.line-color

// =========================================================
// TABLE OF CONTENTS
// =========================================================

// Title banner
#let contents-title-size = 24pt
#let contents-banner-height = 18mm
#let contents-banner-padding = 5mm

// Space between banner and entries
#let contents-spacing = 8mm

// Entries
#let contents-entry-size = 12pt
#let contents-entry-spacing = 12pt
#let contents-indent = 6mm


// =========================================================
// PAGE NUMBER
// =========================================================

// Coloured rectangle dimensions
#let page-number-width = 14mm
#let page-number-height = 8mm

// Typography
#let page-number-size = 11pt

// =========================================================
// HEADING DESIGN
// =========================================================

// H1 banner
#let h1-banner-height = 18mm
#let h1-banner-padding = 5mm
#let h1-banner-spacing = 8mm
#let h1-number-gap = 5mm

// H1 typography
#let h1-weight = "bold"
#let h1-style = "italic"

// H2 typography and spacing
#let h2-weight = "bold"
#let h2-spacing-before = 10mm
#let h2-spacing-after = 5mm

// H3 typography and spacing
#let h3-weight = "bold"
#let h3-spacing-before = 6mm
#let h3-spacing-after = 4mm

// =========================================================
// SPACING — MATHEMATICAL EQUATIONS
// =========================================================

// Space above displayed equations
#let equation-spacing-before = 6mm

// Space below displayed equations
#let equation-spacing-after = 6mm

// =========================================================
// ACTIVITY DESIGN
// =========================================================

// Header
#let activity-header-size = 12pt
#let activity-header-padding-x = 3mm
#let activity-header-padding-y = 2.5mm
#let activity-title-gap = 5mm

// Body
#let activity-body-padding-x = 0mm
#let activity-body-padding-y = 3mm

// Bottom coloured bar
#let activity-footer-height = 4mm

// External spacing
#let activity-spacing-before = 5mm
#let activity-spacing-after = 5mm

// Activity sub-exercises
#let activity-list-indent = 0mm
#let activity-list-body-indent = 4mm
#let activity-list-spacing = 4mm

// =========================================================
// EXAMPLE DESIGN
// =========================================================

// External spacing
#let example-spacing-before = 5mm
#let example-spacing-after = 5mm

// Internal padding
#let example-padding-x = 5mm
#let example-padding-y = 5mm

// Header
#let example-header-size = 13pt
#let example-title-gap = 5mm
#let example-header-spacing = 3mm

// Solution
#let example-solution-size = 13pt
#let example-solution-spacing-before = 4mm
#let example-solution-spacing-after = 2mm

// Horizontal rules
#let example-rule-width = 0.5pt
#let example-rule-spacing = 3mm

// =========================================================
// SOLUTIONS LAYOUT
// =========================================================

#let solutions-columns = 2
#let solutions-column-gap = 8mm

// Activity sub-exercises
#let solutions-list-indent = 0mm
#let solutions-list-body-indent = 4mm
#let solutions-list-spacing = 4mm

// =========================================================
// DEFINITION DESIGN
// =========================================================

// External spacing
#let definition-spacing-before = 5mm
#let definition-spacing-after = 5mm

// Internal padding
#let definition-padding-x = 5mm
#let definition-padding-y = 5mm

// Border
#let definition-border-width = 0.8pt

// Title
#let definition-title-size = 15pt
#let definition-title-spacing = 0mm

// =========================================================
// EXERCISE BOOK LAYOUT
// =========================================================

// Page margins
#let exercise-margin-x = 16mm
#let exercise-margin-top = 12mm
#let exercise-margin-bottom = 14mm

// Columns
#let exercise-columns = 2
#let exercise-column-gap = 10mm

// Heading sizes
#let exercise-h1-size = 22pt
#let exercise-h2-size = 16pt
#let exercise-h3-size = 12pt

// H1 — Exercises for Unit
#let exercise-h1-spacing-before = 12mm
#let exercise-h1-spacing-after = 8mm

// H2 — Section
#let exercise-h2-spacing-before = 6mm
#let exercise-h2-spacing-after = 4mm

// H3 — Exercise
#let exercise-h3-spacing-before = 4mm
#let exercise-h3-spacing-after = 2mm



