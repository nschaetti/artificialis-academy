#import "../../../template/exercise-cover.typ": exercise-book-cover
#import "../../../template/exercise-book.typ": exercise-book
#import "theme.typ": palette

#exercise-book-cover(
  course: "MATH003",
  course-title: "Mathematical Thinking",
  title: "Exercise Book 1",
)

#page(
  paper: "a4", margin: (x: 18mm, y: 16mm), numbering: "1",
  footer: none, columns: 1,
)[
  #set text(size: 12pt)
  #set par(leading: 0.48em)
  #let ink = rgb("#18654e")
  #text(size: 23pt, weight: "bold", fill: ink)[Contents]
  #v(4mm)
  Choose a section and work through its five questions on paper. Use the two page columns to open the exercises or their solutions. Within the book, select a question number to move between the two.
  #v(2mm)
  #let row(t, a, b) = grid(
    columns: (1fr, 26mm, 26mm), align: (left, right, right), t, a, b,
  )
  #let folio(target) = context link(target, text(fill: ink, weight: "bold", str(counter(page).at(target).first())))
  #let unit(title, items) = {
    v(4mm)
    block(width: 100%, fill: rgb("#e5f4eb"), inset: 4pt,
      row(strong(title), [Exercises], [Solutions]))
    for (title, question, answer) in items {
      block(inset: (x: 4pt, y: 4.5pt), width: 100%, spacing: 0pt,
        row(link(question, title), folio(question), folio(answer)))
    }
  }
  #unit([Unit 1 — Sets and Logic], (
    ([1   Mathematical Objects and Sets], <e1.1.1>, <s1.1.1>),
    ([2   Subsets and Set Operations], <e1.2.1>, <s1.2.1>),
    ([3   Relations and Functions], <e1.3.1>, <s1.3.1>),
    ([4   Propositions and Truth], <e1.4.1>, <s1.4.1>),
    ([5   Implication and Logical Equivalence], <e1.5.1>, <s1.5.1>),
    ([6   Quantifiers and Mathematical Language], <e1.6.1>, <s1.6.1>),
  ))
  #unit([Unit 2 — Mathematical Reasoning], (
    ([1   The Nature of Mathematical Reasoning], <e2.1.1>, <s2.1.1>),
    ([2   Patterns, Structures and Conjectures], <e2.2.1>, <s2.2.1>),
    ([3   Abstraction and Generalisation], <e2.3.1>, <s2.3.1>),
    ([4   Examples and Counterexamples], <e2.4.1>, <s2.4.1>),
    ([5   Mathematical Problem-Solving Strategies], <e2.5.1>, <s2.5.1>),
    ([6   Mathematical Arguments and Common Errors], <e2.6.1>, <s2.6.1>),
    ([7   Mathematical Modelling and Investigation], <e2.7.1>, <s2.7.1>),
  ))
  #unit([Unit 3 — Counting and Probability], (
    ([1   Fundamental Counting Principles], <e3.1.1>, <s3.1.1>),
    ([2   Permutations and Combinations], <e3.2.1>, <s3.2.1>),
    ([3   Understanding Probability], <e3.3.1>, <s3.3.1>),
    ([4   Probability Rules], <e3.4.1>, <s3.4.1>),
    ([5   Conditional Probability and Independence], <e3.5.1>, <s3.5.1>),
    ([6   Random Variables and Expected Values], <e3.6.1>, <s3.6.1>),
    ([7   Descriptive Statistics and Data], <e3.7.1>, <s3.7.1>),
  ))
  #unit([Unit 4 — Introduction to Proofs], (
    ([1   Understanding Mathematical Proofs], <e4.1.1>, <s4.1.1>),
    ([2   Direct Proof], <e4.2.1>, <s4.2.1>),
    ([3   Proof by Cases and Exhaustion], <e4.3.1>, <s4.3.1>),
    ([4   Proof by Contrapositive and Contradiction], <e4.4.1>, <s4.4.1>),
    ([5   Existence, Uniqueness and Equivalence], <e4.5.1>, <s4.5.1>),
    ([6   Mathematical Induction], <e4.6.1>, <s4.6.1>),
    ([7   Constructing and Communicating Mathematical Proofs], <e4.7.1>, <s4.7.1>),
  ))
]

#show: exercise-book.with(palette: palette)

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
