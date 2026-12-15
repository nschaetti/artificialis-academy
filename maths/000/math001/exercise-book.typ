#import "../../../template/exercise-cover.typ": exercise-book-cover
#import "../../../template/exercise-book.typ": *

#exercise-book-cover(
  course: "MATH001",
  course-title: "Essential Mathematics",
  title: "Exercise Book 1",
)

#show: exercise-book

#pagebreak(weak: true)
#include "unit-01/sections/exercises-book.typ"

#pagebreak(weak: true)
#include "unit-02/sections/exercises-book.typ"

#pagebreak(weak: true)
#include "unit-03/sections/exercises-book.typ"

#pagebreak(weak: true)
#include "unit-04/sections/exercises-book.typ"

#pagebreak(weak: true)
#include "unit-01/sections/solutions-book.typ"

#pagebreak(weak: true)
#include "unit-02/sections/solutions-book.typ"

#pagebreak(weak: true)
#include "unit-03/sections/solutions-book.typ"

#pagebreak(weak: true)
#include "unit-04/sections/solutions-book.typ"
