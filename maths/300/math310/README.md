# MATH310 · Differential Geometry

**Subject** Maths  
**Tier** Advanced · 3XX

A self-study course progressing from coordinate maps to Riemannian geometry. The topic sequence follows *Introduction to Differential Geometry* by Joel W. Robbin and Dietmar A. Salamon, version dated 27 October 2024. The course text, exercises and diagrams are original Academy material.

## Prerequisites

You should be comfortable with linear algebra, dot products, Jacobian matrices, the multivariable chain rule, integration along curves, ordinary differential equations and mathematical proofs. Unit 1 includes a readiness check and introduces the basic topology it uses. Later units require the full multivariable calculus and ODE background.

## Available material

### Unit 1 · Maps, Coordinates and Curved Spaces

- [Course text](unit-01/MATH310-Unit-01.pdf), 63 pages.
- [Exercise book](unit-01/MATH310-Unit-01-Exercise-Book.pdf), 25 pages, with 32 further problems, hints and worked solutions.
- Editable Typst [course source](unit-01/main.typ) and [exercise-book source](unit-01/workbook.typ).

The seven sections cover maps and measurements, charts, parametrised surfaces, local topology, a stereographic sphere atlas, smooth structures and maps, and intrinsic versus extrinsic geometry. The final section introduces projective and Grassmannian charts through small explicit examples.

We use Hausdorff, second-countable manifolds without boundary. The text states this convention and distinguishes it from the source's opening definitions. Curvature obstructions are identified as results to be proved later in the course.

## Computer Book

The [Computer Book](computer-book/MATH310-Computer-Book.pdf), 38 pages, introduces Geomstats 2.8.0 through four executed labs, 12 computational exercises with solutions, and a Unit 1 project. Each later course unit can extend this companion.

- [Installation, lab guide and source documentation](computer-book/)
- [Executed notebooks and paired Python scripts](computer-book/labs/)
- [Editable Typst source](computer-book/main.typ)

Unit 1 includes a computing guide and one computational practice panel per section. The Computer Book distinguishes the package API from the course-written chart formulas.

## Build

From the repository root, using Typst 0.14 or later:

```sh
typst compile --root . maths/300/math310/unit-01/main.typ MATH310-Unit-01.pdf
typst compile --root . maths/300/math310/unit-01/workbook.typ MATH310-Unit-01-Exercise-Book.pdf
typst compile --root . maths/300/math310/computer-book/main.typ MATH310-Computer-Book.pdf
```

The layout reuses the shared Academy template. Committed SVG diagrams build without Python or external Typst packages. Regenerating the figures requires NumPy and Matplotlib:

```sh
python maths/300/math310/unit-01/figures/generate.py
```

## Planned progression

Units 2–20 are planned.

| Unit | Title | Source sections |
| --- | --- | --- |
| 1 | Maps, Coordinates and Curved Spaces | Chapter 1 |
| 2 | Manifolds, Tangent Spaces and Smooth Maps | 2.1–2.3 |
| 3 | Vector Fields, Flows and Lie Brackets | 2.4 |
| 4 | Lie Groups and Their Lie Algebras | 2.5 |
| 5 | Vector Bundles, Distributions and Integrability | 2.6–2.7 |
| 6 | Building Geometry from Local Data | 2.8–2.9 |
| 7 | Differentiation on Curved Spaces | 3.1–3.3 |
| 8 | Frames, Rolling and Riemannian Metrics | 3.4–3.7 |
| 9 | Geodesics, Length and Energy | 4.1–4.3 |
| 10 | Shortest Paths and Completeness | 4.4–4.7 |
| 11 | Isometries and the Curvature Tensor | 5.1–5.2 |
| 12 | Intrinsic Curvature and Coordinate Calculations | 5.3–5.4 |
| 13 | When Do Two Spaces Have the Same Geometry? | 6.1–6.2 |
| 14 | Symmetric Spaces and Constant Curvature | 6.3–6.4 |
| 15 | Nonpositive Curvature and Positive Definite Matrices | 6.5 |
| 16 | Ricci Curvature, Scalar Curvature and the Weyl Tensor | 6.6–6.8 |
| 17 | Conjugate Points and the Limits of Minimisation | 7.1–7.2 |
| 18 | Continuous Symmetries and Killing Fields | 7.3–7.4 |
| 19 | Convexity on Hadamard Manifolds | 7.5 |
| 20 | Geometry and Semisimple Lie Algebras | 7.6 |

Units 1–16 form the main progression. Units 17–20 deepen it with the final chapter's advanced topics.
