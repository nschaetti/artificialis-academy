#import "../../../../template/unit.typ": *
#import "layout.typ": *
#show: book
#cover()

#leaf([UNIT 1], [How to use this unit])[
  How could someone living on a curved world describe its shape using measurements made on that world? A globe gives an outside picture. A map gives coordinates. A ruler tells you how to convert a displacement on the map into a distance on the ground. These three pieces of information do different jobs.

  This unit builds the language that keeps them connected. We start with familiar curves and surfaces, calculate actual coordinate changes, and then introduce the definitions of a topological and a smooth manifold. By the end, you should be able to:
  - Specify a chart, its domain, its coordinate image and its inverse.
  - Distinguish a point from its coordinates and a chart from a parametrisation.
  - Compute a transition map on the correct overlap.
  - Explain the roles of topology, smooth structure and a metric.
  - Check small explicit atlases on a circle, sphere and projective line.
  - Calculate how a simple parametrisation changes lengths.

  The course text contains short activities and section exercises with feedback. Try them before following the answer links. The separate *Exercise Book* adds practice, hints and worked solutions, using identifiers W1.1, W1.2 and so on. Keep a drawing beside the algebra throughout.

  #sub[Contents]
  #outline(title: none, depth: 1)
]

#leaf([UNIT 1], [Readiness check and notation])[
  You need differentiation of functions of several variables, dot products, the chain rule and comfort reading sets and functions. The topology needed for the unit is introduced in Section 4.

  #task([P1], [Recover a parametrisation])[
    If $x=2u$ and $y=v+u$, express $(u,v)$ in terms of $(x,y)$.
  ]
  #task([P2], [Differentiate along a path])[
    If $r(u,v)=(u,v,u^2+v^2)$ and $u=t$, $v=2t$, compute the derivative of $r(u(t),v(t))$.
  ]
  #task([P3], [Check the speed])[
    Find the speed of $gamma(t)=(cos t,sin t,2t)$.
  ]
  #panel([FEEDBACK])[
    *P1* $u=x/2$, $v=y-x/2$. *P2* The path is $(t,2t,5t^2)$, with derivative $(1,2,10t)$. *P3* The squared speed is $sin^2 t+cos^2 t+4=5$, so the speed is $sqrt(5)$.
  ]

  We write $RR^n$ for Euclidean space and $S^1$, $S^2$ for the unit circle and unit sphere. A bold-free symbol such as $p$ can denote a point or a vector, according to its declared domain. The notation $phi:U arrow V$ names the domain, target and direction of a map. Composition is read from right to left.

  Our manifolds have no boundary unless stated otherwise. We use the common convention that a topological manifold is Hausdorff and second countable, as well as locally Euclidean. Section 4 explains these requirements. This makes explicit two conditions that the source’s opening definition treats differently.
]

#leaf([UNIT 1 / COMPUTING], [Use the Computer Book alongside this unit])[
  The Computer Book supplies installation instructions, executable notebooks, Python scripts and computational exercises. Read the theory here, then run the corresponding lab. Its first instalment uses Geomstats 2.8.0 with the NumPy backend.

  The “Computer practice” panels in this unit use the following common setup in a fresh Python process or restarted kernel:
  #block[
    #set text(font: "DejaVu Sans Mono", size: 9pt)
    #raw("import os\nos.environ[\"GEOMSTATS_BACKEND\"] = \"numpy\"\nimport geomstats.backend as gs\nfrom geomstats.geometry.hypersphere import Hypersphere\nsphere = Hypersphere(dim=2)", lang: "python", block: true)
  ]

  The supplied module #raw("charts.py") implements the chart formulas derived in this unit. It is available from the notebooks in the Computer Book’s #raw("labs/") directory. The book identifies every course-written function and every call to the package.

  #data-table(columns: (1fr, 1.7fr),
    table.header([Course section], [Computational experiment]),
    [1 · Measurements], [Lab 1 · Sphere distance and ambient chord length],
    [2 · Charts], [Lab 2 · Principal angles and seams],
    [3 · Surfaces], [Lab 2 · Parametrisation and reconstruction],
    [4 · Topology], [Lab 1 · Membership tests and their scope],
    [5 · Sphere atlas], [Lab 2 · Stereographic overlap checks],
    [6 · Smoothness], [Lab 3 · Jacobians and numerical derivatives],
    [7 · Intrinsic geometry], [Labs 3–4 · Metrics and subspace representations],
  )

  Geomstats’ spherical angle pair is polar angle followed by azimuth. The polar angle is $pi/2$ minus this unit’s latitude. Compare reconstructed ambient points when checking round trips, because angular labels can change by full turns.

  The Computer Book ends with a Unit 1 project combining chart transitions, local velocities and numerical path lengths.
]

#include "sections/01.typ"
#include "sections/02.typ"
#include "sections/03.typ"
#include "sections/04.typ"
#include "sections/05.typ"
#include "sections/06.typ"
#include "sections/07.typ"

#start([Unit review])[
  #task([R1], [Build and compare two sphere charts])[
    On the upper hemisphere, use $phi(x,y,z)=(x,y)$. On the sphere without its north pole, use $sigma(x,y,z)=(x/(1-z),y/(1-z))$.

    + Write the inverse of each map and its coordinate domain.
    + Derive $sigma compose phi^(-1)$ on their common surface domain.
    + Explain why the origin of the disk coordinates must be excluded from that overlap.
    + Compute the coordinates of $p=(3/5,0,4/5)$ in both systems and check your transition formula.
  ]

  #task([R2], [Which structure answers which question?])[
    Consider a sphere and an ellipsoid. Explain which of the following tasks needs only topology, which needs a smooth structure and which also needs a metric.

    + Decide whether a neighbourhood can be described using two coordinates.
    + Decide whether a map between the surfaces is differentiable.
    + Compute the length of a path on one of the surfaces.
    + Decide whether a particular smooth map preserves all path lengths.
  ]

  #task([R3], [Explain the cylinder to a sceptic])[
    A friend says every curved surface must distort lengths when unrolled. Give a parametrisation of a radius-$a$ cylinder using arc length and height. Compute the speed of an arbitrary path in these coordinates and identify the global restriction that remains.
  ]
  #endlink("review-solutions")
]

#leaf([UNIT REVIEW], [Worked solutions])[
  #response("review-solutions")
  #task([R1], [The overlap decides the formula])[
    The disk inverse is $r(u,v)=(u,v,sqrt(1-u^2-v^2))$, with $u^2+v^2<1$. The stereographic inverse is
    $ s(a,b)=1/(1+a^2+b^2) (2a,2b,a^2+b^2-1), $
    with $(a,b) in RR^2$. On the upper hemisphere excluding the north pole, disk coordinates obey $0<u^2+v^2<1$. Therefore
    $ sigma compose r(u,v)=1/(1-sqrt(1-u^2-v^2)) (u,v). $
    The origin represents the north pole, where $sigma$ is undefined. Its exclusion is geometric, and also removes the zero denominator. At the chosen point, disk coordinates are $(3/5,0)$ and stereographic coordinates are $(3,0)$. The transition gives $(3/5)/(1-4/5)=3$. The stereographic image of the overlap is the exterior $a^2+b^2>1$.
  ]
  #task([R2], [Three layers of information])[
    A locally Euclidean neighbourhood is a topological question. Differentiability uses smooth structures. Path length and length preservation require metrics. The linear scaling from a sphere to an ellipsoid gives a diffeomorphism, but generally changes lengths for the metrics induced from their Euclidean embeddings.
  ]
  #task([R3], [Local measurement and global wrapping])[
    Use $r(u,v)=(a cos(u/a),a sin(u/a),v)$. The coordinate derivatives are $(-sin(u/a),cos(u/a),0)$ and $(0,0,1)$. They are orthonormal, so speed is $sqrt((u')^2+(v')^2)$. For an injective parametrisation, restrict $u$ to an open interval of length at most $2pi a$. A single such strip omits a seam. Extending $u$ indefinitely wraps the cylinder repeatedly.
  ]
]

#leaf([UNIT 1], [Keep the objects and maps in view])[
  #data-table(columns: (1fr, 1.6fr),
    table.header([Object], [Job]),
    [Point $p in M$], [A location on the manifold.],
    [Chart $phi:U arrow V$], [Assign coordinates to points in an open region.],
    [Parametrisation $r=phi^(-1)$], [Recover a surface point from coordinates.],
    [Transition $psi compose phi^(-1)$], [Express the same point in a different chart.],
    [Smooth map $F:M arrow N$], [A map whose local coordinate expressions are smooth.],
    [Metric coefficients $g_(i j)$], [Convert coordinate velocities into squared speed.],
  )

  Before computing, write down the input and output of every map. Before using a formula, state its domain. Before making a geometric claim, decide which structure supplies the information you need.

  #sub[Source and further study]
  This is an original self-study treatment following the topics of Chapter 1 of Joel W. Robbin and Dietmar A. Salamon, *Introduction to Differential Geometry*, version dated 27 October 2024, supplied with this course project. The sequence, examples, activities, diagrams and exercise book have been developed for The Artificialis Academy. Selected computations anticipate later chapters to make the opening ideas concrete.

  Source correspondence: cartography and measurements (§1.1), charts and examples (§1.2), topological manifolds (§1.3), smooth structures (§1.4), and the extrinsic/intrinsic programme (§1.5). The opening chapter’s general projective and Grassmannian examples are introduced through the real projective line and graphs of linear maps here.

  Next, Unit 2 develops submanifolds, tangent spaces and differentials. Keep the sphere charts and cylinder parametrisation from this unit; they will become working examples for those constructions.
]
