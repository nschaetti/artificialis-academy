# MATH001 — Essential Mathematics

The Artificialis Academy · Mathematics · **Level 000 — Preparatory Mathematics**

**Prerequisites:** none.
**Target extent:** approximately 280–300 pages.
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
│       ├── 01.typ … 06.typ  # numbered sections
│       └── solutions.typ    # unnumbered: complete solutions (later)
└── unit-02 … unit-04/       # same layout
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

- **One section per file.** A section is the pedagogical unit: introduction, worked examples,
  activities, summary, exercises.
- **Always motivate before formalising.** Each concept is introduced through a concrete
  situation or problem, then given a precise definition, then applied.
- **Derive, do not decree.** Rules (place value, sign rules, fraction division, exponent laws,
  the quadratic formula) are obtained from earlier results or from a geometric argument.
- **Announce prerequisites.** Level 000 may assume nothing beyond the current unit.
- **Every worked example is followed by an activity** that changes the situation slightly;
  activities are where the learner, not the author, does the reasoning.
- **Every section ends with a summary and exercises**, and every exercise has a written solution.
- **Verify claims.** Numerical illustrations must be computed, not guessed; no fabricated
  references or historical attributions.

---

## Page budget

| Part | Pages |
| ---- | ----- |
| Front matter per unit (cover, title, licence, contents) | 4 |
| Unit introduction | 2 |
| Each learning section (average) | ≈ 10 |
| Solutions | 6–10 |

Targets to remain within 280–300 pages: Unit 1 ≈ 78, Unit 2 ≈ 92, Unit 3 ≈ 78, Unit 4 ≈ 92.

---

## Building

Compile a unit from `main.typ`:

```
typst compile maths/000/math001/unit-01/main.typ
```

A unit compiles independently; there is no course-level master file.
Verify compilation after every content change.
