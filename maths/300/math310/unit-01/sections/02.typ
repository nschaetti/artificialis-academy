#import "../../../../../template/unit.typ": *
#import "../layout.typ": *
#let s = [02 / COORDINATES AND CHARTS]
#start([Coordinates and charts], number: "2")[
  A street address locates a point using a local system. A chart does the same thing with real numbers. We begin with curves, where one coordinate is enough locally.

  Let $M$ be a topological space; the meaning of “open” will be reviewed in Section 4. A *chart* consists of an open region $U subset M$ and a homeomorphism
  $ phi:U arrow V, quad V subset RR^n " open". $
  A homeomorphism is a continuous bijection whose inverse is continuous. The pair $(U,phi)$ is often called simply “the chart $phi$”. Its coordinate functions are the components of $phi$.

  A point $p$ is an element of $M$. Its coordinate tuple $phi(p)$ belongs to $RR^n$. The inverse map $r=phi^(-1)$ recovers the point from that tuple and is called a local parametrisation. For embedded surfaces it takes coordinate numbers to a point in the surrounding space.

  #example([An open line segment])[
    Let $U=\{(x,2x): -1<x<1\}$. The chart is $phi(x,2x)=x$, with image $(-1,1)$. The inverse is $r(u)=(u,2u)$. The segment is one-dimensional because one independent coordinate locates its points.
  ]

  #activity([2A])[
    For the point $(1/2,1)$, write its chart coordinate. State separately the input and output spaces of $phi$ and $r$.
  ]
]

#leaf(s, [The circle has a coordinate seam])[
  On the unit circle $S^1$, try the angle formula $r(theta)=(cos theta,sin theta)$. It describes every point if $theta$ ranges over the real line. It also repeats each point whenever $theta$ changes by $2pi$, so the unrestricted map has no inverse.

  Restrict to $-pi<theta<pi$. The resulting map is one-to-one and its image is $U=S^1 without \{(-1,0)\}$. The inverse assigns the angle in that open interval. This is a legitimate chart on the circle with one point removed.

  #diagram(image("../figures/circle-chart.svg", width: 100%, alt: "A circle with a missing seam point corresponds to the open interval from minus pi to pi."), [The omitted point lets the angle vary continuously through every other point.])

  Including just one endpoint, for example using $[-pi,pi)$, makes the parametrisation bijective onto the entire circle. The inverse angle then jumps at the seam. Points approaching $(-1,0)$ from opposite sides have angles approaching opposite endpoints. Also, the interval is not open in $RR$.

  #activity([2B])[
    A second chart uses $0<theta<2pi$. Which point does it omit? Is $(0,1)$ present in both charts? Is $(1,0)$?
  ]
]

#leaf(s, [Changing charts on an overlap])[
  If $phi:U arrow V$ and $psi:W arrow Z$ both describe $p$, the coordinate change is
  $ T=psi compose phi^(-1):phi(U inter W) arrow psi(U inter W). $
  Start with old coordinates, reconstruct the point, and read its new coordinates. Only points in the overlap can undergo the complete journey.

  If the input is $q=phi(p)$, the first step gives $phi^(-1)(q)=p$. The second step gives $psi(p)$. Writing these two steps as a composition gives the displayed order. Starting with $psi$ would demand a surface point when we are holding coordinate numbers.

  For the two angle charts, call the first angle $theta in(-pi,pi)$ and the second $alpha in(0,2pi)$. The overlap excludes both $(1,0)$ and $(-1,0)$. In first-chart coordinates it is the disconnected open set $(-pi,0) union (0,pi)$.

  #example([The transition has two pieces])[
    If $0<theta<pi$, both charts report the same angle, so $alpha=theta$. If $-pi<theta<0$, add one turn: $alpha=theta+2pi$. The point with $theta=-pi/2$ therefore has $alpha=3pi/2$.

    There is no demand to join these two formulas at $theta=0$, since that point is outside the overlap. On each component the map is smooth with derivative $1$.
  ]

  #activity([2C])[
    Write the inverse transition as a formula on the intervals $(0,pi)$ and $(pi,2pi)$. For which old coordinates is it undefined, and why?
  ]
]

#leaf(s, [An atlas is a covering by charts])[
  An *atlas* is a family of charts whose domains cover the space. Every point must belong to at least one chart. In a smooth atlas, their transitions must also be smooth in both directions. Section 6 develops that additional condition.

  The two circle charts cover $S^1$ because their omitted points differ. At a point belonging to both, either coordinate can be used. At either seam, the other chart supplies a neighbourhood.

  #example([A calculation through a seam])[
    Let a particle move as $p(t)=(cos t,sin t)$ near $t=pi$. In the first angle chart, its coordinates approach $pi$ and then reappear near $-pi$. At $t=pi$ the chart is unavailable. In the second chart, the coordinate is simply $alpha(t)=t$ for $t$ near $pi$. There is a smooth path on the circle, represented by one continuous formula in a suitable chart.
  ]

  You can use different charts at different stages of a calculation. The transition map transfers the numbers on an overlap so that the physical object being followed stays the same.

  #activity([2D])[
    In the two-chart circle atlas, choose a chart valid near the particle positions at $t=0$ and $t=pi$. Does either chart alone work for the entire closed trip $0<=t<=2pi$?
  ]

  A failure at the coordinate seam describes the coordinate system. It does not by itself diagnose a break in the object or in the motion.
]

#leaf(s, [Why one global chart can fail])[
  A compact space is one whose every open cover has a finite subcover. For subsets of Euclidean space, closed and bounded sets are compact. A continuous image of a compact space is compact.

  The circle is compact. If it had one chart covering the whole circle, the image would be a non-empty open subset $V$ of $RR$ and would also be compact. No such subset exists. A non-empty open subset of $RR$ is not closed and bounded simultaneously. For example, a bounded open interval omits its endpoints.

  The same argument rules out a global chart for $S^2$: a non-empty open subset of $RR^2$ cannot be compact. A small closed disk contained in the sphere does not evade the issue by being a chart domain, because chart domains must be open in the manifold.

  #example([A chart can cover an entire graph])[
    The graph $M=\{(x,x^2):x in RR\}$ has a global chart $phi(x,x^2)=x$. Its inverse $r(u)=(u,u^2)$ is continuous. The graph is noncompact. Its curved appearance does not obstruct a global coordinate.
  ]

  #activity([2E])[
    Does the compactness argument rule out a global chart for the open upper semicircle? What chart coordinate can you use there?
  ]
]

#leaf(s, [End-of-section exercises])[
  #task([2.1], [Write a graph chart completely])[
    On $M=\{(x,y):y=e^x\}$, use $u=x$. Give the chart, inverse and coordinate image. Then use $v=y$ instead. Write the transition from $u$ to $v$ and its inverse.
  ]
  #task([2.2], [A projection with two branches])[
    Why does $phi(x,y)=x$ fail to be one-to-one on the full unit circle? Restrict it to the upper semicircle $y>0$. Give the inverse and its domain.
  ]
  #task([2.3], [Two circle angles])[
    In the angle atlas above, transfer the coordinates $-pi/3$ and $2pi/3$ from the first chart to the second. Explain why the first-chart coordinate $0$ cannot be transferred.
  ]
  #task([2.4], [A closed interval])[
    Explain why $[0,1]$ with its usual topology has no single chart onto an open interval that preserves its full compact space. What local difficulty also arises at an endpoint if charts must use open subsets of $RR$?
  ]

  #panel([COMMON CHECK])[
    List four things whenever you propose a chart: the part of the space, the coordinate image, the map, and its inverse.
  ]
  #endlink("s2-answers")
]

#leaf(s, [Feedback and worked answers])[
  #response("s2-answers")
  #task([2A–2C], [Directions and transitions])[
    *2A* The coordinate is $1/2$. The chart maps the segment to $(-1,1) subset RR$, and its inverse maps that interval into $RR^2$. *2B* The second chart omits $(1,0)$. The point $(0,1)$ belongs to both; $(1,0)$ belongs only to the first. *2C* For $0<alpha<pi$, $theta=alpha$; for $pi<alpha<2pi$, $theta=alpha-2pi$. The value $alpha=pi$ represents the first chart’s omitted point.
  ]
  #task([2D–2E], [Local and global coverage])[
    *2D* Use the first chart near $0$ and the second near $pi$. Each misses a point traversed during the closed trip. *2E* The open upper semicircle is not compact, so this obstruction does not apply. Its $x$-coordinate maps it to $(-1,1)$, with inverse $(u,sqrt(1-u^2))$.
  ]
  #task([2.1–2.2], [Two inverse calculations])[
    *2.1* $phi(x,e^x)=x$ maps to $RR$, with inverse $(u,e^u)$. The second chart maps to $(0,infinity)$ with inverse $(ln v,v)$. Transitions are $v=e^u$ and $u=ln v$. *2.2* The points $(0,1)$ and $(0,-1)$ share the same $x$. On $y>0$, the inverse is $(u,sqrt(1-u^2))$ for $-1<u<1$.
  ]
  #task([2.3–2.4], [Seams and boundaries])[
    *2.3* The new angles are $5pi/3$ and $2pi/3$. The point represented by $0$ lies outside the second chart. *2.4* A chart image would be compact and open, which is impossible. Locally an endpoint has one-sided neighbourhoods rather than open-interval neighbourhoods. Such points belong to the separate theory of manifolds with boundary.
  ]
]

#leaf(s, [What to retain])[
  #panel([FOLLOW THE ARROWS])[
    A chart goes from points to coordinates. Its inverse goes from coordinates to points. A transition first reconstructs the point and then assigns its new coordinates.
  ]

  Chart domains are open in the manifold. Coordinate images are open in Euclidean space. A chart is a homeomorphism, so continuity works in both directions. Later we impose smoothness on chart transitions to make differentiation consistent.

  An atlas solves a coverage problem. Overlaps solve a communication problem between coordinate systems. An overlap can have several connected pieces, each with its own formula.

  A bijective formula alone does not guarantee a chart. The half-open angle interval is a useful warning: it labels the whole circle, but the inverse jumps at the seam.

  #sub[A short explanation to practise]
  Describe a traveller crossing the seam of a world map. Explain how a jump in longitude values can coexist with continuous motion. Then describe how a second overlapping map gives a continuous local description of that same passage.

  #sub[Before the next section]
  On a surface we need two coordinates, and the inverse map takes two numbers into three-dimensional space. We will construct those maps explicitly. Their derivatives will also tell us how coordinate steps translate into distances.

  Further practice is available in Exercise Book Section W2.

  #panel([COMPUTER PRACTICE · LAB 2])[
    #text(size: 10.7pt)[Observe the circle's principal-angle seam, then reconstruct the same two points. Explain the jump using the overlapping charts from this section.]
    #block[
      #set text(font: "DejaVu Sans Mono", size: 9.2pt)
      #raw("circle = Hypersphere(dim=1)\nangles = gs.array([[3.1], [3.2]])\npoints = circle.angle_to_extrinsic(angles)\nprint(circle.extrinsic_to_angle(points))", lang: "python", block: true)
    ]
    #text(size: 10.7pt)[See the Computer Book and the corresponding executed notebook.]
  ]

]
