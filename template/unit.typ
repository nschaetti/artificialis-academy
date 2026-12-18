#import "theme.typ"
#import "headings.typ": heading-style, h1, h2, h3

// =========================================================
// THE ARTIFICIALIS ACADEMY
// Main unit template
// =========================================================


// =========================================================
// DOCUMENT STATE
// =========================================================

#let current-palette = state(
  "academy-palette",
  theme.default-palette,
)

#let current-unit = state("academy-unit-number", 1)


// =========================================================
// COMPATIBILITY ALIASES
// =========================================================

#let ink = theme.ink
#let muted = theme.muted
#let accent = theme.accent
#let soft = theme.soft

#let heading-font = theme.font-family
#let body-font = theme.font-family


// =========================================================
// PAGE NUMBER
// =========================================================

#let page-number-box(palette) = context {

  align(right,
    block(
      width: theme.page-number-width,
      height: theme.page-number-height,

      fill: palette.at(
        "page-number-color",
        default: palette.accent-light,
      ),

      inset: 0pt,
      spacing: 0pt,
      breakable: false,

      align(center + horizon,
        text(
          font: theme.font-family,
          size: theme.page-number-size,

          fill: palette.at(
            "page-number-text-color",
            default: theme.ink,
          ),

          counter(page).display("1"),
        )
      )
    )
  )
}


// =========================================================
// MAIN DOCUMENT TEMPLATE
// =========================================================

#let unit(
  course: "",
  title: "",
  unit-number: 1,
  course-title: "",

  palette: theme.default-palette,

  // Enable or disable the annotation margin by default
  margin-notes: false,

  body,
) = {

  // Document metadata
  set document(
    title: title,
    author: theme.academy-name,
    keywords: (course, title),
  )

  // Typography
  set text(
    font: theme.font-family,
    size: theme.size-body,
    weight: theme.weight-body,
    fill: theme.ink,
    lang: "en",
    region: "GB",
  )

  // Page layout
  set page(
    paper: "a4",
    fill: theme.paper,

    margin: theme.page-margins(notes: margin-notes),

    header: none,
    numbering: "1",

    footer: page-number-box(palette),
  )

  // Paragraphs
  set par(
    leading: theme.paragraph-leading,
    spacing: theme.paragraph-spacing,
    justify: false,
  )

  // Lists
  set list(spacing: 0.58em, indent: 1em)
  set enum(spacing: 0.58em, indent: 1em)

  // Blocks
  set block(above: 0.95em, below: 0.95em)

  // Heading design
  show: heading-style.with(palette: palette)

  // Mathematical equations
  show math.equation: set text(
    font: theme.font-math,
  )
  
  // Displayed equation spacing
  show math.equation.where(block: true): set block(
    above: theme.equation-spacing-before,
    below: theme.equation-spacing-after,
  )

  // Computer code
  show raw: set text(
    font: theme.font-code,
    size: theme.size-code,
  )

  // Figure captions
  show figure.caption: set text(
    font: theme.font-family,
    size: theme.size-caption,
    fill: theme.muted,
  )

  // Links
  show link: set text(
    fill: palette.accent,
  )

  // Document state
  current-palette.update(palette)
  current-unit.update(unit-number)

  body
}


// =========================================================
// OPTIONAL ANNOTATION MARGIN
//
// Applies to one or several pages.
// =========================================================

#let with-margin-notes(
  body,
  enabled: true,
) = page(
  margin: theme.page-margins(notes: enabled),
  body,
)


// =========================================================
// MARGIN NOTE
// =========================================================

#let margin-note(
  body,
  title: none,
  offset: 0mm,
) = context {

  let palette = current-palette.get()

  place(
    left,

    dx: -(theme.margin-note-width + theme.margin-note-gap),
    dy: offset,

    block(
      width: theme.margin-note-width,
      breakable: false,

      inset: (
        left: 3mm,
        right: 0mm,
        top: 1mm,
        bottom: 1mm,
      ),

      stroke: (
        left: 0.75pt + palette.accent,
      ),

      [

        #set text(
          font: theme.font-family,
          size: theme.size-margin-note,
          fill: theme.muted,
        )

        #set par(
          leading: 0.5em,
          spacing: 0.5em,
          justify: false,
        )

        #if title != none {
          text(
            weight: "bold",
            fill: palette.accent,
            title,
          )

          v(2mm)
        }

        #body

      ]
    )
  )
}


// =========================================================
// KICKER
// =========================================================

#let kicker(body) = context {

  let palette = current-palette.get()

  text(
    font: theme.font-family,
    fill: palette.accent,
    size: theme.size-small,
    weight: theme.weight-heading,
    tracking: 0.7pt,
    body,
  )
}


// =========================================================
// LEAF — Compatibility with existing units
// =========================================================

#let leaf(section, title, body) = {

  pagebreak(weak: true)

  kicker(section)

  heading(
    level: 2,
    numbering: none,
    outlined: false,
    title,
  )

  body
}


// =========================================================
// START — Compatibility with existing units
// =========================================================

#let start(title, body, number: none) = {

  h1(
    title,
    numbered: number != none,
  )

  body
}


// =========================================================
// PEDAGOGICAL PANEL
// =========================================================

#let panel(label, body, tinted: true) = context {

  let palette = current-palette.get()

  block(
    width: 100%,
    breakable: false,

    inset: (
      x: theme.panel-padding-x,
      y: theme.panel-padding-y,
    ),

    fill: if tinted {
      palette.soft
    } else {
      theme.paper
    },

    stroke: (
      left: 1.25pt + palette.accent,
    ),

    [

      #text(
        font: theme.font-family,
        size: theme.size-panel-title,
        fill: palette.accent,
        weight: theme.weight-heading,
      )[#label]

      #parbreak()

      #body

    ],
  )
}


// Numbered code listings. Use a unique id within the unit.
// #code-listing("5.1", title: "A first proof", ```lean
// example (P : Prop) : P → P := by
//   intro h
//   exact h
// ```)
// In the explanation, use #code-line("5.1", 2) or #code-line("5.1", 2, body: [line 2]).
#let listing-anchor(id, n) = label("code-" + str(id) + "-line-" + str(n))

#let code-line(id, n, body: none) = link(
  listing-anchor(id, n),
  if body == none { [Line #n] } else { body },
)

#let code-listing(id, source, title: none, start: 1, breakable: false) = context {
  let palette = current-palette.get()
  let accent = palette.at("code-color", default: palette.accent)
  let lines = if type(source) == str { source } else { source.text }
  let rows = lines.replace("\r\n", "\n").split("\n")
  let cells = ()
  for (i, row) in rows.enumerate() {
    let n = start + i
    let number = text(font: theme.font-code, size: theme.listing-number-size,
                      fill: theme.muted, str(n))
    cells.push(grid.cell(align: right + horizon)[#number#listing-anchor(id, n)])
    cells.push(grid.cell(align: left + horizon, raw(row)))
  }

  block(
    width: 100%,
    breakable: breakable,
    above: theme.listing-spacing-before,
    below: theme.listing-spacing-after,
  )[
    #set par(justify: false, first-line-indent: 0pt)
    #block(sticky: true, below: theme.listing-title-gap)[
      #text(size: theme.listing-title-size, weight: "bold", fill: accent)[Code #id#if title != none [:#h(0.4em)#title]]
    ]
    #grid(
      columns: (auto, 1fr),
      inset: (x: theme.listing-gutter, y: theme.listing-line-padding),
      grid.vline(x: 1, stroke: theme.listing-rule-width + accent),
      ..cells,
    )
  ]
}

// =========================================================
// WORKED EXAMPLE
//
// Current call form:
//
//   #example(
//     12,
//     title: "A short title",
//     solution: [ ... ],
//   )[ Problem statement ]
//
// Legacy call form, still used by some sections:
//
//   #example([A short title])[ Worked solution ]
//
// The legacy form is detected below and rewritten in terms
// of the current one. It should be migrated when a section
// is revised.
// =========================================================

#let example(
  id,
  body,

  title: none,
  solution: none,

  color: auto,
  title-color: auto,
  rule-color: auto,

) = {

  // A solution is mandatory
  assert(
    solution != none,
    message: "An example must contain a solution.",
  )

  context {

    let palette = current-palette.get()

    // Background colour
    let background = if color == auto {
      palette.at(
        "example-color",
        default: palette.soft,
      )
    } else {
      color
    }

    // Header and solution title colour
    let foreground = if title-color == auto {
      palette.at(
        "example-text-color",
        default: palette.accent,
      )
    } else {
      title-color
    }

    // Horizontal rule colour
    let rule = if rule-color == auto {
      palette.at(
        "example-rule-color",
        default: palette.accent,
      )
    } else {
      rule-color
    }

    set text(
      font: theme.font-family,
      size: theme.size-example,
      fill: theme.ink,
    )

    block(
      width: 100%,
      fill: background,
      radius: 0pt,
      stroke: none,
      breakable: true,

      above: theme.example-spacing-before,
      below: theme.example-spacing-after,

      inset: (
        x: theme.example-padding-x,
        y: theme.example-padding-y,
      ),

      [

        // TOP HORIZONTAL RULE

        #line(
          length: 100%,
          stroke: theme.example-rule-width + rule,
        )

        #v(theme.example-rule-spacing)

        // EXAMPLE NUMBER AND TITLE

        #text(
          size: theme.example-header-size,
          fill: foreground,
          [
            #strong[Example #id]#if title != none {
              h(theme.example-title-gap)
              emph(title)
            }
          ],
        )

        #v(theme.example-header-spacing)

        // PROBLEM STATEMENT

        #if body != none [
          #body

          #v(theme.example-solution-spacing-before)
        ]

        // SOLUTION TITLE

        #text(
          size: theme.example-solution-size,
          weight: "bold",
          fill: foreground,
        )[Solution]

        #v(theme.example-solution-spacing-after)

        // SOLUTION CONTENT

        #solution

        #v(theme.example-rule-spacing)

        // BOTTOM HORIZONTAL RULE

        #line(
          length: 100%,
          stroke: theme.example-rule-width + rule,
        )

      ]
    )
  }
}


// =========================================================
// ACTIVITY
// =========================================================

#let activity(
  id,
  body,

  title: none,
  color: auto,
  title-color: auto,

) = context {

  let palette = current-palette.get()

  // Resolve background colour
  let background = if color == auto {
    palette.at(
      "activity-color",
      default: palette.accent-light,
    )
  } else {
    color
  }

  // Resolve header text colour
  let foreground = if title-color == auto {
    palette.at(
      "activity-text-color",
      default: palette.accent,
    )
  } else {
    title-color
  }

  set text(
    font: theme.font-family,
    size: theme.size-activity,
    fill: theme.ink,
  )

  // Sub-exercise list style
  set enum(
    numbering: "(a)",
    indent: theme.activity-list-indent,
    body-indent: theme.activity-list-body-indent,
    spacing: theme.activity-list-spacing,
    number-align: left + horizon,
  )

  block(
    width: 100%,
    breakable: false,

    above: theme.activity-spacing-before,
    below: theme.activity-spacing-after,

    stack(
      dir: ttb,
      spacing: 0pt,

      // ===============================================
      // HEADER
      // ===============================================

      block(
        width: 100%,
        fill: background,
        radius: 0pt,
        stroke: none,

        inset: (
          x: theme.activity-header-padding-x,
          y: theme.activity-header-padding-y,
        ),

        text(
          size: theme.activity-header-size,
          fill: foreground,
          [
            #strong[Activity #id]

            #if title != none {
              h(theme.activity-title-gap)
              emph(title)
            }
          ],
        )
      ),

      // ===============================================
      // BODY
      // ===============================================

      block(
        width: 100%,

        inset: (
          x: theme.activity-body-padding-x,
          y: theme.activity-body-padding-y,
        ),

        body,
      ),

      // ===============================================
      // FOOTER
      // ===============================================

      rect(
        width: 100%,
        height: theme.activity-footer-height,
        fill: background,
        stroke: none,
        radius: 0pt,
      ),
    )
  )
}


// =========================================================
// EXERCISE PROMPT
// =========================================================

#let prompt(id, body) = [

  #heading(
    level: 3,
    numbering: none,
    outlined: false,
  )[
    Exercise #id
  ]

  // Sub-exercise list style
  #set enum(
    numbering: "(a)",
    indent: theme.activity-list-indent,
    body-indent: theme.activity-list-body-indent,
    spacing: theme.activity-list-spacing,
    number-align: left + horizon,
  )

  #body
]



// =========================================================
// SOLUTION PROMPT
// =========================================================

#let solution(id, body) = [

  #heading(
    level: 3,
    numbering: none,
    outlined: false,
  )[
    Solution #id
  ]

  // Sub-exercise list style
  #set enum(
    numbering: "(a)",
    indent: theme.activity-list-indent,
    body-indent: theme.activity-list-body-indent,
    spacing: theme.activity-list-spacing,
    number-align: left + horizon,
  )

  #body
]


// =========================================================
// DIAGRAM
// =========================================================

#let diagram(graphic, caption) = figure(
  graphic,
  caption: caption,
  supplement: [Figure],
)


// =========================================================
// DATA TABLE
// =========================================================

#let data-table(..args) = context {

  let palette = current-palette.get()

  set text(
    font: theme.font-family,
    size: theme.size-table,
    fill: theme.ink,
  )

  table(
    stroke: (x, y) => (
      bottom: theme.rule-width + palette.border,
    ),

    fill: (x, y) => if y == 0 {
      palette.soft
    },

    inset: (
      x: 7pt,
      y: 6pt,
    ),

    ..args,
  )
}

// =========================================================
// DEFINITION
// =========================================================

#let definition(
  title,
  body,

  label: none,
  color: auto,
  border-color: auto,
  title-color: auto,
) = context {

  let palette = current-palette.get()

  let background = if color == auto {
    palette.at(
      "definition-color",
      default: white,
    )
  } else {
    color
  }

  let border = if border-color == auto {
    palette.at(
      "definition-border-color",
      default: palette.border,
    )
  } else {
    border-color
  }

  let heading = if title-color == auto {
    palette.at(
      "definition-title-color",
      default: theme.ink,
    )
  } else {
    title-color
  }

  set text(
    font: theme.font-family,
    size: theme.size-body,
    fill: theme.ink,
  )

  block(
    width: 100%,
    breakable: true,

    above: theme.definition-spacing-before,
    below: theme.definition-spacing-after,

    fill: background,
    stroke: theme.definition-border-width + border,

    inset: (
      x: theme.definition-padding-x,
      y: theme.definition-padding-y,
    ),

    [
      #text(
        size: theme.definition-title-size,
        weight: "bold",
        fill: heading,
      )[
        #if label != none {
          label
          h(4mm)
        }
        #title
      ]

      #v(theme.definition-title-spacing)

      #body
    ]
  )
}
