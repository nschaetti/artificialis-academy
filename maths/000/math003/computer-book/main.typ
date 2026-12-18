#import "../../../../template/unit.typ": *
#import "../../../../template/cover.typ": unit-cover
#import "../../../../template/front-page.typ": unit-front-page
#import "../../../../template/license.typ": license-page
#import "../../../../template/contents.typ": contents-page
#import "../theme.typ": palette

#let book = (
  course: "MATH003",
  course-title: "Mathematical Thinking",
  title: "First Steps with Lean 4",
)

#show: unit.with(..book, palette: palette)
#unit-cover(..book, unit-label: "Computer Book", ..palette.cover, unit-size: 22pt)
#unit-front-page(..book, unit-label: "Computer Book")
#license-page()
#contents-page(palette: palette, first-page: 3, depth: 2)

#include "sections/introduction.typ"
#include "sections/section01.typ"
#include "sections/section02.typ"
#include "sections/section03.typ"
#include "sections/section04.typ"
#include "sections/section05.typ"
#include "sections/section06.typ"
#include "sections/section07.typ"
#include "sections/section08.typ"
#include "sections/section09.typ"
#include "sections/solutions.typ"
