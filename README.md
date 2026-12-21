# The Artificialis Academy

*A lifetime of learning, from foundations to frontiers.*

An English-language library of self-study courses in mathematics, science, computer science and artificial intelligence. Courses are written in Typst and published as PDFs.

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

## Build the first unit

MATH210 — Differential Equations:

From the repository root, with Typst 0.14 or later:

```sh
typst compile --root . maths/200/math210/unit-01/main.typ MATH210-Unit-01.pdf
```

The shared layout lives in [template/unit.typ](template/unit.typ). The figures are included as vector SVGs.

## Differential Geometry

[MATH310 Unit 1](maths/300/math310/) includes a course text and a separate exercise book. Build both from the repository root:

```sh
typst compile --root . maths/300/math310/unit-01/main.typ MATH310-Unit-01.pdf
typst compile --root . maths/300/math310/unit-01/workbook.typ MATH310-Unit-01-Exercise-Book.pdf
```
