#import "../../../../template/unit.typ": *
#import "layout.typ": *
#show: computer
#v(16mm)
#kicker[THE ARTIFICIALIS ACADEMY]
#v(14mm)
#line(length: 100%, stroke: 1.2pt + accent)
#v(7mm)
#kicker[MATH310 / DIFFERENTIAL GEOMETRY]
#v(8mm)
#text(font: heading-font, size: 36pt, weight: "bold")[Computer Book]
#v(5mm)
#text(size: 19pt, fill: muted)[Getting started with Geomstats]
#v(6mm)
#image("../unit-01/figures/cover.svg", width: 100%, alt: "A sphere grid and a plane grid represent the relationship between stored points and local coordinates.")
#v(5mm)
#text(size: 9.2pt)[First instalment · Foundations and Unit 1 practice]
#v(1fr)
#text(size: 12pt, style: "italic")[A lifetime of learning, from foundations to frontiers.]

#leaf([COMPUTER BOOK], [Learn by predicting, running and explaining])[
  This book is the computational companion to MATH310. The Course Text develops the concepts, the Exercise Book offers paper practice, and the Computer Book makes those concepts into experiments. Each experiment asks you to predict a result, execute the Python and explain what changed.

  The first instalment teaches the package’s basic workflow and supports Unit 1. We use circles and spheres as working examples, then introduce matrix representations and one statistical estimator. Later units can add further chapters to this same book.

  The examples use *Geomstats 2.8.0*, the published version checked for this edition, with the NumPy backend. They were executed with Python 3.12, NumPy 2.3.5 and SciPy 1.17.0. The accompanying requirements fix the Geomstats version. The online documentation also describes development APIs, so check your installed version when comparing signatures.

  Four executed notebooks are supplied in #raw("computer-book/labs/", lang: none). Each has a matching Python script. The Python scripts are the source for the notebooks and the code excerpts printed here. Run each notebook from its first cell. Its working directory is its own #raw("labs/") folder, so it can import the supplied chart functions.

  #sub[Contents]
  #outline(title: none, depth: 1)
]

#leaf([COMPUTER BOOK], [Install and open the labs])[
  From the repository root, create an environment and install the dependencies:
  #raw("python -m venv .venv-math310\nsource .venv-math310/bin/activate\npython -m pip install -r maths/300/math310/computer-book/requirements.txt\npython -m ipykernel install --user --name academy-geometry \\\n  --display-name 'Python (Academy Geometry)'\npython -m jupyterlab", lang: "sh", block: true)

  Open a notebook under #raw("maths/300/math310/computer-book/labs/") and choose the *Python (Academy Geometry)* kernel. On Windows use the environment’s activation script. If you prefer Conda, create a Python 3.12 environment, activate it, then run the same pip installation and kernel registration commands.

  Select the backend before importing Geomstats in a fresh process or restarted kernel:
  #code("01_first_steps.py", "setup", size: 9.2pt)

  The backend import supplies operations through #raw("gs"). We use NumPy throughout these labs. Change backends by restarting the kernel with a new backend choice. The reproducible build command is
  #raw("python maths/300/math310/computer-book/build_notebooks.py \\\n  --kernel academy-geometry", lang: "sh", block: true)

  The builder regenerates the notebooks from the scripts and executes them. It also supports #raw("--in-process") for IPython execution in environments where starting a kernel is restricted.
]

#include "sections/01.typ"
#include "sections/02.typ"
#include "sections/03.typ"
#include "sections/04.typ"

#start([Unit 1 computational project])[
  Build a small report about a point moving across two sphere charts. Use Lab 2 for chart formulas and Lab 3 for local measurement. Choose
  $ u(t)=2+t, quad v(t)=t/2, quad 0<=t<=1, $
  in the north stereographic chart.

  + Generate 21 coordinate pairs and reconstruct their sphere points. Report the two batch shapes and the largest squared-radius residual.
  + Transfer the coordinate pairs to the south chart. Reconstruct the same sphere points from the north coordinates, and check the transition’s involution.
  + At $t=0$, calculate the surface velocity from the Jacobian and the coordinate velocity $(1,1/2)$. Compare its norm with the chart-metric formula.
  + Estimate the route length by summing sphere distances between adjacent samples. Repeat with 81 samples. Compare both with the endpoint distance.
  + Draw the coordinate route and its sphere image. Add a sentence explaining why their appearances and measured lengths differ.

  #panel([WHAT TO HAND IN])[
    Submit the code, the two plots, a table of numerical checks and a paragraph identifying which operations belong to Geomstats and which are course-written chart formulas. Explain why a small residual tests this computation without proving that an arbitrary collection of charts is a smooth atlas.
  ]

  The project draws together locations, representations, transitions and metrics. The next page gives check values and a route for reproducing them.
  #check("project-answer")
]

#leaf([PROJECT / FEEDBACK], [Check the geometry behind your output])[
  #answer("project-answer")
  The coordinate batch has shape $(21,2)$ and the point batch has shape $(21,3)$. Values of $u(t)$ stay positive, so no coordinate pair is the origin. The stereographic transition is defined throughout this route.

  At zero, the coordinate is $(2,0)$ and the sphere point is $(4/5,0,3/5)$. The Jacobian columns are $(-6/25,0,8/25)$ and $(0,2/5,0)$. Multiplying by $(1,1/2)$ gives surface velocity
  $ (-6/25,1/5,8/25). $
  The squared speed is $36/625+1/25+64/625=1/5$, so the speed is $1/sqrt(5)$. The chart-metric factor is $4/(1+4)^2=4/25$. Multiplying by coordinate squared speed $1+1/4=5/4$ again gives $1/5$.

  The route’s speed at general $t$ is
  $ sqrt(5)/(5+4t+(5/4)t^2). $
  Integrating numerically gives a length close to $0.31468$. The endpoint distance is slightly smaller, about $0.31363$. The sampled segment sums approach the route length as sampling is refined. Lab 3’s distance call measures each shortest connecting segment.

  #sub[Suggested implementation]
  Set #raw("times = gs.linspace(0., 1., 21)") and construct the coordinate batch with #raw("gs.stack(..., axis=-1)"). Apply #raw("north_inverse") to the batch. Sum #raw("sphere.metric.dist(points[:-1], points[1:])"). Use the same code with 81 times. Keep both endpoint distance and route estimate in the report, labelled separately.

  Additional solutions and runtime checks are supplied in #raw("labs/project_unit01.py").
]

#leaf([COMPUTER BOOK], [Documentation and the next instalments])[
  #data-table(columns: (1fr, 1.8fr),
    table.header([Task], [Entry point]),
    [Choose and inspect a space], [#raw("Hypersphere"), #raw("dim"), #raw("shape")],
    [Check stored points], [#raw("belongs"), with an explicit tolerance when needed],
    [Return a non-zero vector to the sphere], [#raw("projection")],
    [Convert sphere coordinates], [#raw("spherical_to_extrinsic"), #raw("extrinsic_to_spherical")],
    [Use a tangent vector], [#raw("to_tangent"), #raw("is_tangent"), #raw("metric.norm")],
    [Measure a distance], [#raw("metric.dist"), #raw("metric.squared_dist")],
    [Explore a geodesic], [#raw("metric.log"), #raw("metric.exp"), #raw("metric.geodesic")],
    [Estimate a geometric mean], [#raw("FrechetMean(space=...).fit(data).estimate_")],
  )

  #sub[Sources checked for this edition]
  - Miolane, Mathe, Donnat, Jorda and Pennec, *geomstats: a Python Package for Riemannian Geometry in Machine Learning* (2018), #link("https://arxiv.org/abs/1805.08308")[arXiv:1805.08308]. The paper motivates manifold-valued data and separates spaces from metrics. Its early API and backend examples reflect their publication date.
  - #link("https://geomstats.github.io/getting_started/first-steps.html")[Geomstats First steps], for installation and backend selection.
  - #link("https://geomstats.github.io/api/index.html")[Geomstats API reference] and #link("https://geomstats.github.io/_modules/geomstats/geometry/hypersphere.html")[hypersphere source documentation]. The live site can describe development code.
  - #link("https://pypi.org/project/geomstats/2.8.0/")[Geomstats 2.8.0 on PyPI]. Every printed API example was also checked against the installed 2.8.0 implementation. Documentation checked on 7 December 2026.

  Unit 2 will extend the tangent-vector experiments. Later instalments will develop flows, connections, geodesics, curvature, Lie groups and statistics as the corresponding theory becomes available.
]
