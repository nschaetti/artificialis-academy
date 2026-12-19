# VISHNOI2020 — Algorithms for Convex Optimization

## Source identity

- **Author:** Nisheeth K. Vishnoi.
- **Title:** *Algorithms for Convex Optimization*.
- **Version:** supplied pre-publication draft; preface dated 28 August 2020, copyright 2020. The cover announces a forthcoming Cambridge University Press publication.
- **Supplied file:** `ACO-v1.pdf`, 328 PDF pages.
- **Identifier used in Maths and AI:** `VISHNOI2020`.

This register uses the supplied draft, without importing pagination or claims from a later published edition. Its main subject is convex optimisation algorithms and their discrete applications. It contributes mathematical foundations to AI courses but does not teach automatic differentiation or establish general nonconvex neural-network training guarantees.

The allocation records planned mathematical coverage. Academy explanations, exercises and implementations will be written independently. The source PDF is not redistributed in this repository.

## Chapter allocation

Printed pages below follow the actual page labels in the body. PDF pages are one-based positions. In this draft, the table of contents lists Chapters 12 and 13 one page earlier than their actual beginnings: they start at printed pages 244 and 274, respectively. The table uses the verified body locations. Whole-chapter ranges include exercises and end-of-chapter notes.

| Chapter | Topic | Printed pages | PDF pages | Destinations |
| --- | --- | --- | --- | --- |
| 1 | Bridging continuous and discrete optimization | 1–14 | 13–26 | [MATH360](../../maths/300/math360/syllabus), [MATH380](../../maths/300/math380/syllabus) |
| 2 | Preliminaries | 15–31 | 27–43 | [MATH360](../../maths/300/math360/syllabus), [MATH260](../../maths/200/math260/syllabus) |
| 3 | Convexity | 32–46 | 44–58 | [MATH360](../../maths/300/math360/syllabus), [AI110](../../ia/100/ai110/syllabus), [AI210](../../ia/200/ai210/syllabus) |
| 4 | Convex Optimization and Efficiency | 47–66 | 59–78 | [MATH360](../../maths/300/math360/syllabus), [MATH461](../../maths/400/math461/syllabus) |
| 5 | Duality and Optimality | 67–80 | 79–92 | [MATH360](../../maths/300/math360/syllabus), [AI310](../../ia/300/ai310/syllabus), [AI420](../../ia/400/ai420/syllabus) |
| 6 | Gradient Descent | 81–104 | 93–116 | [MATH360](../../maths/300/math360/syllabus), [MATH260](../../maths/200/math260/syllabus), [MATH380](../../maths/300/math380/syllabus), [AI110](../../ia/100/ai110/syllabus), [AI210](../../ia/200/ai210/syllabus), [AI310](../../ia/300/ai310/syllabus) |
| 7 | Mirror Descent and Multiplicative Weights Update | 105–136 | 117–148 | [MATH360](../../maths/300/math360/syllabus), [MATH461](../../maths/400/math461/syllabus), [MATH380](../../maths/300/math380/syllabus), [MATH560](../../maths/500/math560/syllabus), [AI210](../../ia/200/ai210/syllabus) |
| 8 | Accelerated Gradient Descent | 137–154 | 149–166 | [MATH461](../../maths/400/math461/syllabus), [MATH260](../../maths/200/math260/syllabus), [AI210](../../ia/200/ai210/syllabus) |
| 9 | Newton's Method | 155–179 | 167–191 | [MATH260](../../maths/200/math260/syllabus), [MATH360](../../maths/300/math360/syllabus), [MATH461](../../maths/400/math461/syllabus), [AI310](../../ia/300/ai310/syllabus) |
| 10 | An Interior Point Method for Linear Programming | 180–209 | 192–221 | [MATH360](../../maths/300/math360/syllabus), [MATH461](../../maths/400/math461/syllabus), [AI310](../../ia/300/ai310/syllabus) |
| 11 | Variants of the Interior Point Method and Self-Concordance | 210–243 | 222–255 | [MATH461](../../maths/400/math461/syllabus), [MATH380](../../maths/300/math380/syllabus) |
| 12 | Ellipsoid Method for Linear Programming | 244–273 | 256–285 | [MATH461](../../maths/400/math461/syllabus), [MATH380](../../maths/300/math380/syllabus) |
| 13 | Ellipsoid Method for Convex Optimization | 274–303 | 286–315 | [MATH461](../../maths/400/math461/syllabus), [MATH380](../../maths/300/math380/syllabus), [AI420](../../ia/400/ai420/syllabus) |

## Course roles

| Course | Contribution |
| --- | --- |
| [MATH260](../../maths/200/math260/syllabus) | Numerical strand: conditioning, iterative linear solves and Newton root finding. |
| [MATH360](../../maths/300/math360/syllabus) | Main foundations: convex models, duality, first-order methods and introductory Newton/barrier methods. |
| [MATH380](../../maths/300/math380/syllabus) | Discrete applications: flows, matchings, polytopes, submodularity, maximum entropy and matrix scaling. |
| [MATH461](../../maths/400/math461/syllabus) | Advanced algorithms: mirror descent, acceleration, self-concordance, SDP and ellipsoid methods. |
| [MATH560](../../maths/500/math560/syllabus) | Learning-theory strand: stochastic assumptions, Winnow and online regret. |
| [AI110](../../ia/100/ai110/syllabus) | Unit 4: a simple loss and gradient-step example with carefully limited convex guarantees. |
| [AI210](../../ia/200/ai210/syllabus) | Unit 3 and regression examples: practical gradient learning, stochastic updates and optional method comparisons. |
| [AI310](../../ia/300/ai310/syllabus) | Units 1–2: solver examples and optimality conditions before differentiation through solutions. |
| [AI420](../../ia/400/ai420/syllabus) | Unit 1: finite-domain maximum entropy, duality and partition functions. |

MATH360 and MATH461 receive initial four-unit plans. MATH260 and MATH560 receive partial strands. MATH380 retains Roman's umbral-calculus material and gains a discrete-optimisation strand. The four AI unit sequences stay in place; their existing sections receive selected additions. Foundational material in Chapter 2 is a readiness bridge, not a reason to duplicate entire calculus, linear-algebra or graph courses.

## Material developed in exercises

The preface explicitly identifies exercises as a source of additional methods. These items must be developed into taught material, with checked hypotheses and original guided examples; they should not be assigned as unexplained derivations.

| Source locator | Printed pages | PDF pages | Planned use |
| --- | --- | --- | --- |
| Exercise 6.6: subgradient viewpoint | 100 | 112 | MATH360: nonsmooth objectives |
| Exercise 6.7: coordinate descent | 100–101 | 112–113 | MATH360: guided first-order extension |
| Exercise 6.8: Frank-Wolfe | 101 | 113 | MATH360: constrained first-order extension |
| Exercise 7.11: stochastic gradients | 130–131 | 142–143 | AI210 and MATH560; MATH360 introduction |
| Exercise 7.13: zero-sum games | 132–133 | 144–145 | Optional MATH461 multiplicative-weights case study |
| Exercise 7.14: Winnow | 133–134 | 145–146 | MATH560: classification and update assumptions |
| Exercise 7.16: online convex optimisation | 135 | 147 | MATH560: regret and regularisation |
| Exercise 8.2: conjugate gradient | 151 | 163 | MATH260; comparison in MATH461 |
| Exercise 8.3: heavy ball | 151–152 | 163–164 | Optional MATH461 comparison; do not identify it with general accelerated descent |
| Exercise 10.6: primal-dual path following | 205–208 | 217–220 | MATH461: guided interior-point extension |
| Exercise 13.12: maximum-entropy duality | 300 | 312 | AI420; mathematical support from MATH461 |
| Exercise 13.16: matrix scaling | 301–302 | 313–314 | MATH461 and optional MATH380 application |

## Pedagogical separation between Maths and AI

The mathematics courses establish convexity, qualifications, convergence arguments and computational models. AI110 uses one small accessible loss example. AI210 uses derivatives in learning loops and compares update behaviour. AI310 uses solvers and optimality equations as the objects to be differentiated after suitable differentiation references are supplied. AI420 uses finite-state maximum entropy to connect probability laws with a partition function.

The same source passage can serve these different learning goals without duplicating its whole proof in each course. Convexity of an objective in its prediction variable does not establish convexity in the parameters of a neural network. A solver convergence theorem, a derivative formula, an optimisation bound and a statistical generalisation theorem are different results.

## Assumptions and draft checks for authoring

- Separate convexity, differentiability, Lipschitz gradients and strong convexity. Bregman divergences are not generally symmetric, and strict convexity requires an appropriate assumption on the generating function.
- The SGD exercise is a starting point, not a complete ready-to-copy theorem: conditional unbiasedness alone does not control stochastic-gradient magnitudes. Supply the conditional second-moment or variance assumptions and any bounded-domain conditions required by the chosen analysis.
- State KKT constraint qualifications. Strong duality does not imply a unique or differentiable optimiser; sensitivity calculations require separate regularity assumptions, including attention to active-set changes.
- In maximum-entropy models, redundant features and lower-dimensional moment polytopes require working in the appropriate affine hull and using relative interior. Account for the cost of a partition-function or gradient oracle; it is not automatically efficient for an arbitrary discrete family.
- Distinguish iteration counts, oracle calls, arithmetic cost and bit complexity. Track representation size, accuracy, radius or interiority bounds and numerical work.
- Treat singular graph Laplacians on a compatible subspace or with an appropriate gauge. Do not silently invert a singular matrix.
- Verify draft exercise numbering against the exercise pages: the maximum-entropy duality task is Exercise 13.12 on printed page 300, even though an earlier prose cross-reference points to 13.11.

## Remaining source needs

Automatic differentiation, implicit sensitivities, differentiable simulation, adaptive deep-learning optimisers, generalisation theory and a full nonconvex programme still require dedicated references. The announced Alice source remains pending. Numerical Analysis and Mathematical Learning Theory remain partial programmes; this book does not fill their entire four-unit scope.

Existing course codes, unit titles, Roman/Coolen/Alice provenance and authored Typst/PDF material are preserved. This integration changes syllabus and programme documentation.
