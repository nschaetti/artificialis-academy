# Artificial Intelligence

The Academy's initial AI programme contains seven courses across levels 000–400, with level 500 reserved for future additions. Course directories use lowercase codes under `ia/<level>/aiNNN/`.

The course structure and initial programme were established on 2026-12-19. Each course has a populated `syllabus` and four unit slots. Teaching text and practical solutions remain to be written; the Typst files are empty authoring placeholders.

## Levels

| Numbers | Level | Directory |
| --- | --- | --- |
| AI0XX | Preparatory | [000/](000/) |
| AI1XX | Introductory | [100/](100/) |
| AI2XX | Intermediate | [200/](200/) |
| AI3XX | Advanced | [300/](300/) |
| AI4XX | Graduate | [400/](400/) |
| AI5XX | Advanced Graduate | [500/](500/) |

## Course catalogue

| Code | Title | Level | Syllabus |
| --- | --- | --- | --- |
| [AI001](000/ai001/) | Introduction to Artificial Intelligence | 000 | [Initial syllabus](000/ai001/syllabus) |
| [AI110](100/ai110/) | Foundations of Neural Networks | 100 | [Initial syllabus](100/ai110/syllabus) |
| [AI210](200/ai210/) | Differentiable Programming I — Foundations and Automatic Differentiation | 200 | [Initial syllabus](200/ai210/syllabus) |
| [AI220](200/ai220/) | Neural Dynamics and Associative Memory | 200 | [Initial syllabus](200/ai220/syllabus) |
| [AI230](200/ai230/) | Unsupervised Learning and Self-Organization | 200 | [Initial syllabus](200/ai230/syllabus) |
| [AI310](300/ai310/) | Differentiable Programming II — Differentiable Models and Systems | 300 | [Initial syllabus](300/ai310/syllabus) |
| [AI420](400/ai420/) | Statistical Mechanics of Learning | 400 | [Initial syllabus](400/ai420/syllabus) |

## Programme by course

Unit titles below record the current programme. The syllabuses add initial section outlines, learning outcomes, prerequisites, practical activities and source coverage.

### AI001 — Introduction to Artificial Intelligence

An accessible first encounter with artificial intelligence. The currently mapped material introduces neural information processing as one family of approaches to AI. It provides examples of inputs, outputs, adjustable parameters and learning, and distinguishes a simplified mathematical model from the biological system that inspired it. Coolen alone does not establish the full scope of this introductory course.

**Current source coverage:** Introductory neural-network block only; wider programme pending.

The four unit directories are reserved. Their titles and sequence will be established from broader introductory references. The currently mapped block covers inputs and outputs, a first model neuron, parameters and learning, and the limits of biological analogies.

| Unit | Title |
| --- | --- |
| [1](000/ai001/unit-01/main.typ) | To be defined |
| [2](000/ai001/unit-02/main.typ) | To be defined |
| [3](000/ai001/unit-03/main.typ) | To be defined |
| [4](000/ai001/unit-04/main.typ) | To be defined |

[Read the AI001 syllabus](000/ai001/syllabus).

### AI110 — Foundations of Neural Networks

Develop neural networks from explicit small models to trainable multilayer functions. Learners connect arithmetic, geometry, simple proofs and experiments. The course distinguishes what an architecture can represent, what a learning rule can find, and how a fitted model performs on new examples.

**Current source coverage:** Core mapped to Coolen, with a simple convex-optimisation comparison from Vishnoi; evaluation and generalisation need further sources.

| Unit | Title |
| --- | --- |
| [1](100/ai110/unit-01/main.typ) | Neurons and Network Models |
| [2](100/ai110/unit-02/main.typ) | Perceptrons and Linear Classification |
| [3](100/ai110/unit-03/main.typ) | Multilayer Networks and Expressivity |
| [4](100/ai110/unit-04/main.typ) | Learning, Evaluation and Generalization |

[Read the AI110 syllabus](100/ai110/syllabus).

### AI210 — Differentiable Programming I — Foundations and Automatic Differentiation

Learn to express a model as a composition of differentiable computations, compute its derivatives and use them to adjust parameters. The course moves from hand calculations to a small autodiff engine and then to established libraries. Neural networks are one application alongside simpler parametric models.

**Current source coverage:** Gradient-learning motivation from Coolen and convex-optimisation/SGD support from Vishnoi; autodiff source mapping pending.

| Unit | Title |
| --- | --- |
| [1](200/ai210/unit-01/main.typ) | Differentiable Models and Computation Graphs |
| [2](200/ai210/unit-02/main.typ) | Automatic Differentiation |
| [3](200/ai210/unit-03/main.typ) | Learning with Gradients |
| [4](200/ai210/unit-04/main.typ) | Building Differentiable Programs |

[Read the AI210 syllabus](200/ai210/syllabus).

### AI220 — Neural Dynamics and Associative Memory

Study computation as the evolution of a network state. Build associative memories from explicit learning rules, investigate retrieval through attractors, and relate selected symmetric models to an energy function. Small simulations accompany every new dynamical idea.

**Current source coverage:** Core mapped to Coolen; advanced analysis continues in AI420.

| Unit | Title |
| --- | --- |
| [1](200/ai220/unit-01/main.typ) | States, Dynamics and Attractors |
| [2](200/ai220/unit-02/main.typ) | Hebbian Learning and Associative Memory |
| [3](200/ai220/unit-03/main.typ) | Energy, Stability and Retrieval |
| [4](200/ai220/unit-04/main.typ) | Sequences, Noise and Memory Limits |

[Read the AI220 syllabus](200/ai220/syllabus).

### AI230 — Unsupervised Learning and Self-Organization

Explore how models organise unlabelled observations into prototypes and neighbourhood-preserving representations. Begin with simple data geometry and explicit local update rules, then build and evaluate self-organising maps. The present source contribution is one part of a wider course.

**Current source coverage:** Competitive learning and maps from Coolen; broader scope pending.

| Unit | Title |
| --- | --- |
| [1](200/ai230/unit-01/main.typ) | Learning from Unlabelled Data |
| [2](200/ai230/unit-02/main.typ) | Competitive Learning and Prototypes |
| [3](200/ai230/unit-03/main.typ) | Self-Organizing Maps |
| [4](200/ai230/unit-04/main.typ) | Representations, Geometry and Evaluation |

[Read the AI230 syllabus](200/ai230/syllabus).

### AI310 — Differentiable Programming II — Differentiable Models and Systems

Extend differentiable programming to computations whose outputs are produced by iteration, equilibrium equations or numerical simulation. Learners compare alternative differentiation strategies and assemble small end-to-end systems with explicit assumptions and numerical checks.

**Current source coverage:** Solver and optimality background from Vishnoi; differentiation-through-solutions and simulation references still to assign.

| Unit | Title |
| --- | --- |
| [1](300/ai310/unit-01/main.typ) | Differentiating Iterative Computations |
| [2](300/ai310/unit-02/main.typ) | Implicit Differentiation |
| [3](300/ai310/unit-03/main.typ) | Differentiable Dynamics and Simulation |
| [4](300/ai310/unit-04/main.typ) | End-to-End Differentiable Systems |

[Read the AI310 syllabus](300/ai310/syllabus).

### AI420 — Statistical Mechanics of Learning

Study neural models through macroscopic observables, probabilistic dynamics and statistical-mechanical descriptions. The course develops the passage from microscopic rules to selected large-system predictions, then examines capacity, disorder and replica methods with explicit model assumptions.

**Current source coverage:** Main themes mapped to Coolen, with finite-domain maximum entropy from Vishnoi; detailed replica references still needed.

| Unit | Title |
| --- | --- |
| [1](400/ai420/unit-01/main.typ) | Microscopic and Macroscopic Descriptions |
| [2](400/ai420/unit-02/main.typ) | Mean-Field Dynamics and Learning |
| [3](400/ai420/unit-03/main.typ) | Capacity, Disorder and Frustration |
| [4](400/ai420/unit-04/main.typ) | Replica Methods and Their Assumptions |

[Read the AI420 syllabus](400/ai420/syllabus).

## The two Differentiable Programming courses

AI210 develops the derivative machinery and its use in learning. AI310 builds on that foundation to differentiate iterative computations, implicit solution maps and numerical systems.

| Course | Main progression | Preparation |
| --- | --- | --- |
| [AI210](200/ai210/syllabus) | Computation graphs; forward and reverse autodiff; gradient-based learning; complete differentiable programs. | MATH120, MATH110 and the multivariable differentiation material of MATH211; basic Python. |
| [AI310](300/ai310/syllabus) | Unrolled computations; implicit differentiation; differentiable dynamics and simulation; end-to-end systems. | AI210, MATH210 and numerical methods; MATH260 is recommended. |

The forthcoming Alice source will be mapped across this sequence and any architecture courses established later. Convolution, attention, graph and recurrent architecture material will be allocated according to its learning goals. Differentiable simulation and advanced system-level methods require additional sources.

## Source register

### C01 — Coolen

A. C. C. Coolen, *A Beginner's Guide to the Mathematics of Neural Networks* (1998), a chapter in *Concepts for Neural Networks: A Survey*. [Publication record](https://link.springer.com/book/10.1007/978-1-4471-3427-5).

The working source is the user-supplied `10.1.1.161.3556.pdf`, 61 PDF pages. All page ranges below and in the syllabuses refer to that PDF; they are not the page numbers of the published volume.

| PDF material | PDF pages | Main destination | Teaching use |
| --- | --- | --- | --- |
| §1 and selected introductory parts of §2 | 2–13 | AI001 | A limited introductory block on neural information processing and model neurons. |
| §2; §5.1–5.2 | 6–13; 35–43 | AI110 | Neurons, Boolean constructions, perceptrons, XOR, multilayer models and the motivation for learning. |
| §5.2 | 39–43 | AI210 | Smooth parameterised models and gradient learning; a starting motivation for the autodiff course. |
| §3.1–3.2, with selected §3.3 examples | 14–25 | AI220 | Associative memories, sequences, energy, noise and finite-network experiments. |
| §4.1 and its introduction | 26–29 | AI230 | Competitive learning and the formation of organised maps. |
| §3.3; §5.3–5.4; §6 | 20–25; 43–58 | AI420 | Macroscopic dynamics, capacity, disorder, frustration and an introduction to replicas. |
| §4.2 | 29–34 | AI420, optional study | Analytical map formation and the continuum/physical analogy. |

The same source passage can support different learning outcomes at different levels. For example, AI220 introduces retrieval and overlap measurements through simulations; AI420 develops the corresponding analytical description.

### VISHNOI2020 — Vishnoi

Nisheeth K. Vishnoi, *Algorithms for Convex Optimization*, supplied pre-publication draft, preface dated 28 August 2020. The working file is `ACO-v1.pdf`, 328 PDF pages. The [shared source register](../maths/sources/vishnoi-2020-algorithms-for-convex-optimization.md) records all chapters, printed/PDF page locations and exercise-based material.

The main mathematical programmes are [MATH360 — Mathematical Optimization](../maths/300/math360/syllabus) and [MATH461 — Advanced Optimization](../maths/400/math461/syllabus). [MATH560](../maths/500/math560/syllabus) receives the stochastic/online-learning theory strand; numerical and discrete applications also feed MATH260 and MATH380.

| AI course | Placement | Contribution |
| --- | --- | --- |
| [AI110](100/ai110/syllabus) | Unit 4 | A simple loss and gradient-step comparison; distinguish fitting from global optimality and generalisation. |
| [AI210](200/ai210/syllabus) | Unit 3; Unit 4 regression examples | Step sizes, curvature, stochastic gradients and optional comparisons with acceleration or mirror geometry. |
| [AI310](300/ai310/syllabus) | Units 1–2 | Gradient/Newton solver examples and optimality conditions before differentiating a solution map. |
| [AI420](400/ai420/syllabus) | Unit 1 | Finite-domain maximum entropy, convex duality and the partition function. |

SGD is developed in Exercise 7.11 (PDF pp. 142–143); it needs a complete set of stochastic hypotheses in the Academy treatment. This source supplies optimisation material, while autodiff, implicit differentiation and differentiable simulation retain their separate source needs. Existing unit titles remain unchanged.

### A01 — Alice, forthcoming

Simone Scardapane, *Alice's Adventures in a Differentiable Wonderland*. [Author's book page](https://www.sscardapane.it/alice-book/).

The user has announced this as a subsequent source. Its exact supplied version has not yet been analysed. The author's overview identifies automatic differentiation and neural-architecture material, with advanced companion material also available. Chapter and page assignments will be added after the actual PDF is examined. The present AI210 and AI310 programmes are planned learning goals, not a claim that this single book covers every topic.

### Further references

Additional references are needed for the wider AI001 introduction, evaluation and generalisation in AI110, the wider unsupervised-learning scope of AI230, advanced differentiation and simulation in AI310, and the detailed mathematical treatment in AI420. Each course's syllabus records its outstanding source needs.

## Pedagogical approach

- Explain notation, dimensions and assumptions before presenting formal derivations.
- Pair every new concept with a worked example and an activity; include at least one activity per subsection.
- Progress from traceable hand calculations to visualisations, simulations and implementation.
- End sections with summaries and exercises, and keep activity and exercise solutions in separate end-of-unit files.
- Distinguish network-state evolution from parameter learning, expressivity from optimisation, and fitting from evaluation on new examples.
- State update conventions, symmetry assumptions and finite-size or large-system regimes explicitly.
- Identify exact results, approximations, heuristic steps and simulation observations.
- Give explanation quality priority over a fixed page target.

## Course structure

| Path relative to a course | Purpose | Current status |
| --- | --- | --- |
| `README.md` | Course overview and links | Populated |
| `syllabus` | Programme, prerequisites, outcomes and source mapping | Populated initial syllabus |
| `theme.typ` | Course palette | Empty |
| `exercise-book.typ` | Exercise Book entry point | Empty |
| `computer-book/main.typ` | Computer Book entry point | Empty |
| `computer-book/sections/introduction.typ` | Practical introduction | Empty |
| `computer-book/sections/solutions.typ` | Practical solutions | Empty |
| `computer-book/figures/` | Practical figures | Empty `.gitkeep` |
| `unit-01/` through `unit-04/` | Four unit slots | Created |
| `unit-NN/main.typ` | Unit entry point | Empty |
| `unit-NN/sections/introduction.typ` | Unit introduction | Empty |
| `unit-NN/sections/sectionXX/main.typ` | Numbered sections listed in the syllabus | Empty; created where an outline exists |
| `unit-NN/sections/solutions_activities.typ` | Activity solutions | Empty |
| `unit-NN/sections/solutions_exercises.typ` | Section-exercise solutions | Empty |
| `unit-NN/sections/exercises-book.typ` | Additional exercise-book problems | Empty |
| `unit-NN/sections/solutions-book.typ` | Exercise-book solutions | Empty |
| `unit-NN/figures/` | Unit figures | Empty `.gitkeep` |

AI001 currently has four unit placeholders but no numbered section allocation. Shared layouts remain in [`template/`](../template/). The same layout conventions are documented in the [mathematics catalogue](../maths/README.md#course-structure).

## Continuing the programme

For each new supplied source, identify its topics and prerequisites, propose their course allocation, and integrate the agreed material into the affected syllabuses. Preserve the source identifiers and page mappings so that the programme can grow without losing its provenance.
