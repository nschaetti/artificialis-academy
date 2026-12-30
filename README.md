# The Artificialis Academy

*A lifetime of learning, from foundations to frontiers.*

An English-language library of self-study courses in mathematics, science, computer science and artificial intelligence. Courses are written in Typst and published as PDFs.

## Courses with all four units written

Open a course to browse its files or select a unit to read its Typst source. MATH001–003 are on `main`. The MATH110 links open its course branch.

| Course | Unit 1 | Unit 2 | Unit 3 | Unit 4 |
| --- | --- | --- | --- | --- |
| [MATH001 — Essential Mathematics](maths/000/math001/) | [Numbers and Arithmetic](maths/000/math001/unit-01/main.typ) | [Fractions, Ratios and Powers](maths/000/math001/unit-02/main.typ) | [Elementary Algebra](maths/000/math001/unit-03/main.typ) | [Equations and Inequalities](maths/000/math001/unit-04/main.typ) |
| [MATH002 — Functions and Geometry](maths/000/math002/) | [Functions and Graphs](maths/000/math002/unit-01/main.typ) | [Euclidean Geometry](maths/000/math002/unit-02/main.typ) | [Trigonometry](maths/000/math002/unit-03/main.typ) | [Exponential and Logarithmic Functions](maths/000/math002/unit-04/main.typ) |
| [MATH003 — Mathematical Thinking](maths/000/math003/) | [Sets and Logic](maths/000/math003/unit-01/main.typ) | [Mathematical Reasoning](maths/000/math003/unit-02/main.typ) | [Counting and Probability](maths/000/math003/unit-03/main.typ) | [Introduction to Proofs](maths/000/math003/unit-04/main.typ) |
| [MATH110 — Differential Calculus](https://github.com/nschaetti/artificialis-academy/tree/math110-unit01-section01/maths/100/math110/) | [Limits and Continuity](https://github.com/nschaetti/artificialis-academy/blob/math110-unit01-section01/maths/100/math110/unit-01/main.typ) | [Derivatives](https://github.com/nschaetti/artificialis-academy/blob/math110-unit01-section01/maths/100/math110/unit-02/main.typ) | [Applications of Differentiation](https://github.com/nschaetti/artificialis-academy/blob/math110-unit01-section01/maths/100/math110/unit-03/main.typ) | [Taylor Expansions and Approximation](https://github.com/nschaetti/artificialis-academy/blob/math110-unit01-section01/maths/100/math110/unit-04/main.typ) |

MATH003 also includes [Exercise Book 1](maths/000/math003/exercise-book.typ) and [First Steps with Lean 4](maths/000/math003/computer-book/main.typ).

## Courses in progress

| Course | Available material |
| --- | --- |
| [MATH111 — Integral Calculus](https://github.com/nschaetti/artificialis-academy/tree/math111-unit01-section01/maths/100/math111/) | [Unit 1 — Integration](https://github.com/nschaetti/artificialis-academy/blob/math111-unit01-section01/maths/100/math111/unit-01/main.typ), complete (7 sections). [Unit 2 — Integration Techniques](https://github.com/nschaetti/artificialis-academy/blob/math111-unit01-section01/maths/100/math111/unit-02/main.typ), complete (7 sections), through [Selecting and Combining Integration Methods](https://github.com/nschaetti/artificialis-academy/blob/math111-unit01-section01/maths/100/math111/unit-02/sections/section07/main.typ). [Unit 3 — Sequences and Series](https://github.com/nschaetti/artificialis-academy/blob/math111-unit01-section01/maths/100/math111/unit-03/main.typ), complete (7 sections), through [Applications of Sequences and Series](https://github.com/nschaetti/artificialis-academy/blob/math111-unit01-section01/maths/100/math111/unit-03/sections/section07/main.typ). [Unit 4 — Applications of Integration](https://github.com/nschaetti/artificialis-academy/blob/math111-unit01-section01/maths/100/math111/unit-04/main.typ), complete (7 sections), through [From Integral Calculus to Differential Equations](https://github.com/nschaetti/artificialis-academy/blob/math111-unit01-section01/maths/100/math111/unit-04/sections/section07/main.typ) |
| [MATH210 — Differential Equations](https://github.com/nschaetti/artificialis-academy/tree/math210-unit-01/maths/200/math210/) | [Unit 1 — First- and second-order differential equations](https://github.com/nschaetti/artificialis-academy/blob/math210-unit-01/maths/200/math210/unit-01/main.typ), all seven sections |
| [MATH310 — Differential Geometry](https://github.com/nschaetti/artificialis-academy/tree/math310-computer-book/maths/300/math310/) | [Unit 1 — Maps, Coordinates and Curved Spaces](https://github.com/nschaetti/artificialis-academy/blob/math310-computer-book/maths/300/math310/unit-01/main.typ), [Exercise Book](https://github.com/nschaetti/artificialis-academy/blob/math310-computer-book/maths/300/math310/unit-01/workbook.typ) and [Geomstats Computer Book](https://github.com/nschaetti/artificialis-academy/blob/math310-computer-book/maths/300/math310/computer-book/main.typ) |

To compile a unit, check out the branch shown in its link and run Typst from the repository root.

## Course catalogue

| Subject | Levels | Catalogue |
| --- | --- | --- |
| [Maths](maths/) | 000–500 | [60 courses](maths/README.md) |
| [Sciences](sciences/) | | |
| [Computer Science](computer-science/) | | |
| [Artificial Intelligence](ia/) | 000–500 | [7 courses with initial syllabuses](ia/README.md) |

Courses live under `maths/`, `sciences/`, `computer-science/` or `ia/`, then under their level directory and course code. The first digit in a course number identifies the level.

| Numbers | Level | Directory |
| --- | --- | --- |
| 0XX | Preparatory | `000/` |
| 1XX | Introductory | `100/` |
| 2XX | Intermediate | `200/` |
| 3XX | Advanced | `300/` |
| 4XX | Graduate | `400/` |
| 5XX | Advanced Graduate | `500/` |

A course contains numbered units. Each authored unit is a self-contained PDF with concept sections, worked examples, in-text activities, end-of-section exercises, and summaries. Mathematics syllabuses are assembled progressively from source books, while unwritten Typst files remain available for authoring; see the [programme development](maths/README.md#source-based-programme-development) and [course structure](maths/README.md#course-structure).

The [convex optimisation source allocation](maths/sources/vishnoi-2020-algorithms-for-convex-optimization.md) connects the mathematics programme with selected neural-learning, differentiable-programming and maximum-entropy topics in AI.

The Feller probability programme combines [Volume I: discrete foundations](maths/sources/feller-1968-probability-volume-1.md) with [Volume II: continuous probability, limits and process analysis](maths/sources/feller-1971-probability-volume-2.md). It develops the MATH140–MATH240–MATH340–MATH450 sequence and supporting statistics, measure, harmonic-analysis, operator and stochastic-analysis strands.

## Build MATH210 Unit 1

Use the `math210-unit-01` branch for all seven sections. From the repository root, with Typst 0.14 or later:

```sh
typst compile --root . maths/200/math210/unit-01/main.typ MATH210-Unit-01.pdf
```

The shared layout lives in [template/unit.typ](template/unit.typ). The figures are included as vector SVGs.

## Build MATH310 Unit 1

On the `math310-computer-book` branch, [MATH310 Unit 1](https://github.com/nschaetti/artificialis-academy/tree/math310-computer-book/maths/300/math310/unit-01/) includes a course text and a separate exercise book. Build both from the repository root:

```sh
typst compile --root . maths/300/math310/unit-01/main.typ MATH310-Unit-01.pdf
typst compile --root . maths/300/math310/unit-01/workbook.typ MATH310-Unit-01-Exercise-Book.pdf
```
