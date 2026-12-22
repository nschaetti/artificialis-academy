#import "../../../../template/unit.typ": *
#import "../../../../template/cover.typ": unit-cover
#import "../../../../template/front-page.typ": unit-front-page
#import "../../../../template/license.typ": license-page
#import "../../../../template/contents.typ": contents-page

// Import the MATH110 colour palette (Level 100 — blue)
#import "../theme.typ": palette


// =========================================================
// UNIT METADATA
// =========================================================

#let unit-info = (
  course: "MATH110",
  course-title: "Differential Calculus",
  title: "Taylor Expansions and Approximation",
  unit-number: 4,
)


// =========================================================
// DOCUMENT TEMPLATE
// =========================================================

#show: unit.with(
  ..unit-info,
  palette: palette,
)


// =========================================================
// COVER
// =========================================================

// No artwork yet: the cover keeps the plain palette panel.
// When an illustration is ready, save it as figures/cover.svg
// and uncomment the artwork line below.
#unit-cover(
  ..unit-info,
  ..palette.cover,
  // artwork: read("figures/cover.svg", encoding: none),
)

// =========================================================
// INNER TITLE PAGE
// =========================================================

#unit-front-page(
  course: unit-info.course,
  course-title: unit-info.course-title,
  unit-label: "Unit " + str(unit-info.unit-number),
  title: unit-info.title,
)

#license-page()

#[
  // Separate the main sections in the two-page contents.
  #show outline.entry: entry => {
    entry
    if entry.level == 1 and entry.element.numbering != none { v(16pt) }
    if entry.level == 1 and entry.element.numbering == none { v(-6pt) }
  }
  #contents-page(
    palette: palette,
    first-page: 3,
    depth: 2,
  )
]


// =========================================================
// CONTENT
// =========================================================

// Unit introduction (unnumbered)
#include "sections/introduction.typ"

// Numbered sections
#include "sections/section01/main.typ"
#include "sections/section02/main.typ"
#include "sections/section03/main.typ"
#include "sections/section04/main.typ"
#include "sections/section05/main.typ"
#include "sections/section06/main.typ"
#include "sections/section07/main.typ"

#include "sections/solutions_activities.typ"
#include "sections/solutions_exercises.typ"
