#import "../../../../template/unit.typ": *
#import "../../../../template/cover.typ": unit-cover
#import "../../../../template/front-page.typ": unit-front-page
#import "../../../../template/license.typ": license-page
#import "../../../../template/contents.typ": contents-page

// Import the MATH001 colour palette (Level 000 — green)
#import "../theme.typ": palette


// =========================================================
// UNIT METADATA
// =========================================================

#let unit-info = (
  course: "MATH001",
  course-title: "Essential Mathematics",
  title: "Numbers and Arithmetic",
  unit-number: 1,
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

#unit-cover(
  ..unit-info,
  ..palette.cover,
  artwork: read("figures/cover.svg", encoding: none),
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

#contents-page(
  palette: palette,
  first-page: 3,
)


// =========================================================
// CONTENT
//
// Sections 3 and 4 were rewritten while the text was being
// migrated to the current example and activity API, and the
// prose was written into adjacent part files. The parts are
// included here in reading order; merging each section back
// into a single file is pending.
// =========================================================

// Unit introduction (unnumbered)
#include "sections/introduction.typ"

// Numbered sections
#include "sections/section01/main.typ"
#include "sections/section02/main.typ"

// Section 3 — Multiplication and Division
#include "sections/section03/main.typ"    // 3.1–3.3

// Section 4 — Factors, Multiples and Divisibility
#include "sections/section04/main.typ"

#include "sections/05.typ"
#include "sections/06.typ"

// Solutions to the activities and exercises (unnumbered)
#include "sections/solutions_activities.typ"
#include "sections/solutions_exercises.typ"
