#import "../../../../../template/unit.typ": *
#import "../layout.typ": *
#let s = [07 / INTRINSIC AND EXTRINSIC GEOMETRY]
#start([Intrinsic and extrinsic geometry], number: "7")[
  An external observer can see a cylinder bending in space. A small creature restricted to its surface can measure lengths and angles. Which measurements reveal the bending, and which can be reproduced on a plane?

  Use arc length $u$ around a radius-$a$ cylinder and height $v$:
  $ r(u,v)=(a cos(u/a),a sin(u/a),v), quad a>0. $
  The coordinate derivatives are
  $ r_u=(-sin(u/a),cos(u/a),0), quad r_v=(0,0,1). $
  They are perpendicular and both have length one. For any coordinate path, the squared surface speed is $(u')^2+(v')^2$, exactly the plane formula.

  #diagram(image("../figures/cylinder.svg", width: 86%, alt: "A cylinder grid and an unrolled rectangle show a helix corresponding to a straight line."), [Unrolling a cylinder preserves the lengths of paths inside a chosen strip.])

  Restrict $u$ to an open interval of length at most $2pi a$ to keep the parametrisation injective. A strip of full circumference omits a seam. The cylinder is locally isometric to the plane, but the unrestricted formula wraps it repeatedly.

  #activity([7A])[
    On a radius-$2$ cylinder, use $u=t$ and $v=t$ for $0<=t<=1$. Compute the surface path length. Compare its length with the straight segment in the parameter plane.
  ]
]

#leaf(s, [Three layers of structure])[
  We can now state the three layers explicitly.

  #data-table(columns: (1fr, 1.8fr),
    table.header([Layer], [Information it adds]),
    [Topology], [Neighbourhoods, continuity and connectedness.],
    [Smooth structure], [Compatible differentiation in charts.],
    [Riemannian metric], [A smoothly varying inner product on tangent directions, giving lengths and angles.],
  )

  For an embedded surface, the Euclidean dot product supplies the induced metric. Abstractly, a chart can instead carry a smooth positive-definite matrix $g(q)$. For coordinate velocity $w$, the squared speed is $w^T g(q)w$. Positive definiteness makes this positive for every non-zero direction.

  #example([Two rulers on the same plane])[
    With $g=I$, a unit horizontal segment has length $1$. With $g=4I$, it has length $2$. The same plane points, topology and smooth charts support both metrics. The underlying identity map is a diffeomorphism, but it does not preserve lengths between these two metric spaces.
  ]

  In new coordinates $z=T(q)$ with Jacobian $J$, velocities obey $z'=J q'$. Consequently the same metric is represented by matrices satisfying $g_q=J^T g_z J$. This is the requirement that both coordinate calculations give the same squared speed.

  #activity([7B])[
    Use new plane coordinates $a=2x$, $b=y$. What metric matrix in $(a,b)$ describes the ordinary Euclidean ruler in $(x,y)$?
  ]
]

#leaf(s, [Why the sphere differs from the cylinder])[
  In the cylinder chart, $E=G=1$ and $F=0$ throughout the strip. Its local measurements reproduce a Euclidean plane exactly. In a sphere’s stereographic chart, the scale $2/(1+u^2+v^2)$ varies. This particular chart preserves angles while changing lengths.

  A failure of one chart to preserve lengths does not prove all charts fail. A deeper result, developed later in the course through Gaussian curvature, rules out a local isometry from any non-empty open patch of a round sphere to a Euclidean plane. The round radius-$R$ sphere has Gaussian curvature $1/R^2$, whereas a plane and a circular cylinder have Gaussian curvature zero. Local isometries preserve this curvature.

  #example([A spherical triangle as a clue])[
    On the unit sphere, start at the north pole, follow a meridian to the equator, follow a quarter of the equator, then return north along another meridian. The three angles are right angles, so their sum is $3pi/2$. The corresponding boundary arcs are great-circle arcs. Their geometric behaviour hints at a difference from plane triangles.
  ]

  The triangle offers intuition. The curvature theorem supplies the local obstruction, including arbitrarily small patches. We will prove the necessary results after developing connections and curvature.

  #activity([7C])[
    Does the nonconstant scale in one distorted chart prove a surface is intrinsically curved? Give a plane coordinate change that tests the proposed inference.
  ]
]

#leaf(s, [A space whose points are lines])[
  The real projective line $RR P^1$ consists of the one-dimensional linear subspaces of $RR^2$. Write a point as $[x:y]$, where $(x,y)!=(0,0)$ and
  $ [x:y]=[c x:c y] quad "for every non-zero " c. $
  This identifies vectors spanning the same line. It introduces a kind of point with no preferred length or sign.

  Where $x!=0$, use $t=y/x$. This chart’s inverse is $t mapsto [1:t]$. Where $y!=0$, use $s=x/y$, with inverse $s mapsto[s:1]$. Every line lies in at least one chart because its spanning vector has a non-zero component.

  #example([Coordinates without a preferred vector])[
    The vectors $(2,6)$ and $(-1,-3)$ define the same projective point. Both give $t=3$. On the overlap, $t!=0$ and the transition is $s=1/t$. It is smooth with smooth inverse on $RR without \{0\}$.
  ]

  Give this set the quotient topology inherited from non-zero vectors under scalar identification. The slope charts have the corresponding topology: for example, an open set of slopes has an open inverse image under the continuous function $y/x$ on $x!=0$. These charts give the usual smooth projective line, topologically a circle. An angle describes a line modulo $pi$.

  #activity([7D])[
    Which projective point does the $t$ chart omit? Explain why an infinite slope can be replaced by the finite coordinate $s=0$.
  ]
]

#leaf(s, [From lines to subspaces: the course ahead])[
  The same idea extends to the *Grassmannian*, whose points are $k$-dimensional subspaces of $RR^n$. A local coordinate system comes from representing a subspace as the graph of a linear map.

  Split $RR^n=RR^k times RR^(n-k)$. Suppose the projection of a subspace onto the first factor is invertible. Then the subspace can be written uniquely as
  $ \{(v,A v):v in RR^k\}, $
  where $A$ is an $(n-k) times k$ matrix. Its $k(n-k)$ entries provide local coordinates. Changing the coordinate split supplies additional charts.

  #example([Planes in three-dimensional space])[
    A plane transverse to the vertical axis has an equation $z=a x+b y$. The pair $(a,b)$ locates it in a Grassmannian chart. A vertical plane falls outside this particular chart, but a different choice of graph direction can describe it.
  ]

  #sub[The route through the course]
  Tangent spaces will formalise the velocities used in this unit. Vector fields will prescribe velocities across the manifold. Connections will let us differentiate moving tangent vectors. Geodesics will describe freely continuing motion and locally shortest routes. Curvature will measure an obstruction to reproducing Euclidean geometry. Global results will then connect these local calculations to the shape and topology of the whole space.

  #activity([7E])[
    In the plane-graph example, which two coefficients specify the plane spanned by $(1,0,2)$ and $(0,1,-1)$? Is this parameter pair a point on the plane or a point in the space of planes?
  ]
]

#leaf(s, [End-of-section exercises])[
  #task([7.1], [Roll a rectangular path onto a cylinder])[
    On a radius-$3$ cylinder in arc-length coordinates, a path follows the rectangle with corners $(0,0)$, $(2,0)$, $(2,1)$, $(0,1)$. Find its perimeter on the surface and explain why the chosen strip is injective.
  ]
  #task([7.2], [A metric versus a coordinate change])[
    Give the squared-speed formula for $g=mat(1,0;0,9)$. Find the length of $q(t)=(t,t)$ for $0<=t<=2$. Then explain how the coordinate change $z=(q_1,3q_2)$ gives the ordinary Euclidean formula in $z$.
  ]
  #task([7.3], [Projective coordinates])[
    Find both coordinates for $[2:-5]$. In which chart does $[0:1]$ appear? Explain why $[0:0]$ is excluded.
  ]
  #task([7.4], [Track the object being described])[
    In the graph chart $z=a x+b y$, identify the Grassmannian point corresponding to the horizontal plane. Give one vertical plane that is missing from this chart, then represent it as a graph using a different dependent coordinate.
  ]

  #endlink("s7-answers")
]

#leaf(s, [Feedback and worked answers])[
  #response("s7-answers")
  #task([7A–7C], [Measurement and curvature])[
    *7A* Speed is $sqrt(2)$, so length is $sqrt(2)$, the same as the plane segment. *7B* Since $x'=a'/2$ and $y'=b'$, squared speed is $(a')^2/4+(b')^2$, so $g=mat(1/4,0;0,1)$. *7C* No. Using $(u,v)=(e^x,y)$ on the Euclidean plane gives the metric $g=mat(1/u^2,0;0,1)$, whose coefficients vary even though the geometry remains flat.
  ]
  #task([7D–7E], [Points representing linear spaces])[
    *7D* The missing point is the vertical line $[0:1]$, which the second chart locates at $s=0$. *7E* The plane has $z=2x-y$, so its chart pair is $(2,-1)$. It is a point in the space of planes.
  ]
  #task([7.1–7.2], [A surface ruler and a matrix ruler])[
    *7.1* The perimeter is $6$. The $u$ range is shorter than the circumference $6pi$, and fits inside an open strip avoiding a seam. *7.2* Squared speed is $(q_1')^2+9(q_2')^2$. The path speed is $sqrt(10)$ and length $2sqrt(10)$. In the $z$ coordinates the velocity is $(1,3)$, so its ordinary Euclidean speed is also $sqrt(10)$.
  ]
  #task([7.3–7.4], [Graph and projective charts])[
    *7.3* $t=-5/2$ and $s=-2/5$. Only the $s$ chart contains $[0:1]$. The zero vector spans no one-dimensional subspace. *7.4* The horizontal plane has pair $(0,0)$. The vertical plane $x=0$ is missing, since it contains the vertical axis. It is the graph $x=0y+0z$ when $(y,z)$ are taken as the independent coordinates.
  ]
]

#leaf(s, [What to retain])[
  #panel([WHAT AN INHABITANT CAN MEASURE])[
    Intrinsic geometry uses the metric and the manifold’s own structure. Extrinsic geometry also uses how the manifold sits in a surrounding space.
  ]

  A cylinder can bend visibly and still have plane-like local measurements. A sphere has an intrinsic curvature obstruction to an exact length-preserving flattening. Distorted coordinates alone cannot establish that obstruction.

  The metric is additional information on top of the smooth structure. In coordinates it is a positive-definite matrix applied to coordinate velocities. Its matrix changes when coordinates change, but the computed speed of a given path must agree.

  The points of a manifold can be ordinary surface locations, lines, or higher-dimensional subspaces. Charts organise all these examples by their independent local parameters.

  #sub[Explain the whole unit in one example]
  Take the sphere. Specify one chart and its inverse. Name an omitted point and choose another chart that covers it. Write their transition. Explain why it is smooth on the overlap. Then give the metric formula in one of those charts and explain what additional information it supplies.

  The unit review that follows asks you to complete this chain of ideas. Exercise Book Section W7 adds practice with metric matrices and spaces of subspaces.

  #panel([COMPUTER PRACTICE · LAB 4])[
    #text(size: 10.7pt)[Represent the projective line as a space of rank-one orthogonal projectors. Opposite spanning vectors give the same stored projector. Lab 4 also converts a graph of a plane into a Grassmannian point.]
    #block[
      #set text(font: "DejaVu Sans Mono", size: 9.2pt)
      #raw("from geomstats.geometry.grassmannian import Grassmannian\nlines = Grassmannian(n=2, p=1)\nz = gs.array([1., 2.]) / gs.sqrt(5.)\nprint(lines.belongs(gs.outer(z, z)))  # True", lang: "python", block: true)
    ]
    #text(size: 10.7pt)[See the Computer Book and the corresponding executed notebook.]
  ]

]
