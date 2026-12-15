# MATH001 — Essential Mathematics

The Artificialis Academy · Mathematics · **Level 000 — Preparatory Mathematics**

**Prerequisites:** none.
**Length:** determined by the teaching needs of each concept.
**Structure:** 4 units, 26 learning sections, complete solutions.

---

## Course structure

| Unit | Title | Sections |
| ---- | ----- | -------- |
| 1 | Numbers and Arithmetic | 6 |
| 2 | Fractions, Ratios and Powers | 7 |
| 3 | Elementary Algebra | 6 |
| 4 | Equations and Inequalities | 7 |

The authoritative plan for every unit and section — learning outcomes, section titles and
detailed topic lists — is `course_syllabus`. Section files must follow it; deviations should be
recorded in the syllabus rather than silently applied.

---

## Repository layout

```
maths/000/math001/
├── course_syllabus          # authoritative course and unit plan
├── theme.typ                # MATH001 palette (green, level 000)
├── README.md                # this file
├── unit-01/
│   ├── main.typ             # unit metadata, cover, front matter, includes
│   ├── figures/             # cover artwork and section figures
│   └── sections/
│       ├── introduction.typ # unnumbered: motivation, outcomes, unit map
│       ├── section01/ … section06/  # each has a main.typ entry point
│       ├── solutions_activities.typ # all activity solutions
│       └── solutions_exercises.typ  # all end-of-section solutions
└── unit-02 … unit-04/       # outlines awaiting development
```

`main.typ` follows the shared templates in `template/`. It must not contain content: it declares
unit metadata, builds the cover and front matter, and includes the section files.

---

## Design system

All formatting comes from `template/`. A course only supplies a palette, built with
`make-palette` from `template/theme.typ`:

```typst
#import "../../../../template/unit.typ": *
#import "../theme.typ": palette
```

**Academic level colour identity** — the primary colour identifies the level at a glance:

| Level | Colour | Course |
| ----- | ------ | ------ |
| 000 | green | MATH001 |
| 100 | blue | — |
| 200 | purple | MATH210 |
| 300 | orange | MATH310 |
| 400 | red | — |
| 500 | black | — |

MATH001 accent `#2D6A4F`, cover header `#0E2318`, cover artwork background `#0A1810`.
Cover artwork is a 432 × 169.2 pt SVG placed in a 210 × 132 mm region with `fit: "cover"`;
the same file is reused as the header thumbnail. Keep it text-free and use the defined palette.

---

## Editorial conventions

- **One directory per section.** Use `sectionNN/main.typ` and keep any included parts beside it. A section is the pedagogical unit: introduction, worked examples,
  activities, summary, exercises.
- **Always motivate before formalising.** Each concept is introduced through a concrete
  situation or problem, then given a precise definition, then applied.
- **Derive, do not decree.** Rules (place value, sign rules, fraction division, exponent laws,
  the quadratic formula) are obtained from earlier results or from a geometric argument.
- **Announce prerequisites.** Level 000 may assume nothing beyond the current unit.
- **Every teaching subsection includes at least one activity.** Before moving to another
  concept, give a worked example and an activity in which the learner applies that concept
  independently. Add more pairs when a subsection introduces several concepts.
- **Keep two solution files per unit.** Use `solutions_activities.typ` and
  `solutions_exercises.typ` in `sections/`. Match each solution to its task by identifier.
- **Every section ends with a summary and exercises**, and every exercise has a written solution.
- **Verify claims.** Numerical illustrations must be computed, not guessed; no fabricated
  references or historical attributions.

---

## Length

Give each concept enough space for motivation, explanation, worked examples and practice.
Clarity and completeness take priority over page count.

---

## Building

Compile a unit from `main.typ`:

```
typst compile --root . maths/000/math001/unit-01/main.typ
```

A unit compiles independently; there is no course-level master file.
Verify compilation after every content change.
