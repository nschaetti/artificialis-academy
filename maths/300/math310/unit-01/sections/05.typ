#import "../../../../../template/unit.typ": *
#import "../layout.typ": *
#let s = [05 / AN ATLAS FOR THE SPHERE]
#start([An atlas for the sphere], number: "5")[
  Six graph charts cover the unit sphere. A different construction uses only two charts, each covering the sphere except for one point. It also gives an explicit transition map we can inspect completely.

  Let $N=(0,0,1)$ be the north pole. Given $p=(x,y,z)!=N$, draw the line through $N$ and $p$. Its intersection with the plane $z=0$ gives the *stereographic coordinates* of $p$.

  #diagram(image("../figures/stereographic.svg", width: 100%, alt: "A meridian cross-section showing rays from the north pole through three sphere points to the equatorial plane."), [A cross-section of stereographic projection. A point approaching the north pole can project arbitrarily far away.])

  The line is $N+t(p-N)=(t x,t y,1+t(z-1))$. Set its third component to zero. Because $z!=1$, we get $t=1/(1-z)$. Therefore
  $ sigma_N (x,y,z)=(x/(1-z),y/(1-z)). $

  #activity([5A])[
    Find the projected coordinates of the south pole, $(1,0,0)$ and $(0,3/5,4/5)$. Identify which denominator can vanish on the sphere.
  ]
]

#leaf(s, [Derive the inverse one step at a time])[
  Suppose the projected coordinates are $(u,v)$ and write $rho^2=u^2+v^2$. From the projection equations, $x=u(1-z)$ and $y=v(1-z)$. Insert these into the sphere equation:
  $ rho^2(1-z)^2+z^2=1. $
  Rearrange using $1-z^2=(1-z)(1+z)$:
  $ rho^2(1-z)^2=(1-z)(1+z). $
  Since the north pole was removed, divide by $1-z$:
  $ rho^2(1-z)=1+z. $
  Collect the $z$ terms to obtain
  $ z=(rho^2-1)/(rho^2+1). $
  Then $1-z=2/(rho^2+1)$, so the inverse is
  $ s_N (u,v)=1/(1+rho^2) (2u,2v,rho^2-1). $

  #example([Reconstruct a point])[
    At $(u,v)=(2,0)$, $rho^2=4$, so $s_N (2,0)=(4/5,0,3/5)$. Its squared norm is $16/25+9/25=1$. Reprojecting gives $(4/5)/(1-3/5)=2$.
  ]

  Every finite $(u,v)$ produces a sphere point different from $N$, because $1-z=2/(1+rho^2)>0$. The denominator is positive on the whole plane. Thus the chart image is all of $RR^2$.

  #activity([5B])[
    What happens to $s_N (u,0)$ as $u$ tends to positive infinity? Does any finite $u$ give the missing pole?
  ]
]

#leaf(s, [Add the chart from the south pole])[
  Project instead from $S=(0,0,-1)$ onto $z=0$. A point $p$ now gives coordinates
  $ sigma_S (x,y,z)=(x/(1+z),y/(1+z)), $
  with inverse
  $ s_S (a,b)=1/(1+a^2+b^2) (2a,2b,1-a^2-b^2). $
  Its domain is the sphere without $S$, and its image is the whole coordinate plane.

  The first chart contains $S$ and omits $N$. The second contains $N$ and omits $S$. Together their domains cover every sphere point. Both charts are homeomorphisms because the displayed formulas and their inverses are continuous on their domains.

  #example([Same point, different map radii])[
    For $p=(4/5,0,3/5)$, the north chart gives $(2,0)$. The south chart gives $(1/2,0)$. The point lies in both domains. The origin of the north chart represents $S$, and the origin of the south chart represents $N$.
  ]

  #activity([5C])[
    Which chart is convenient near $N$? Compute its coordinates for $N$. Why would trying the other chart cause large numerical coordinates nearby?
  ]

  As before, chart coverage and numerical convenience are distinct questions. A formula may be valid at a point but awkward for accurate numerical computation near the edge of its useful scale.
]

#leaf(s, [Compute the transition and its domain])[
  The common surface domain excludes both poles. In the north chart, this overlap has coordinates $RR^2 without \{(0,0)\}$ because the origin represented $S$.

  Substitute the north inverse into the south chart. Since
  $ 1+z=1+(rho^2-1)/(rho^2+1)=2rho^2/(1+rho^2), $
  we get
  $ T(u,v)=sigma_S compose s_N (u,v)=1/(u^2+v^2) (u,v). $
  This is inversion in the unit circle. Its input norm is $rho$, its output norm is $1/rho$, and applying it twice gives the original tuple. It is its own inverse on the punctured plane.

  #example([An overlap calculation])[
    At $(u,v)=(1,2)$, $T(1,2)=(1/5,2/5)$. The new squared norm is $1/5$. Applying $T$ again divides by $1/5$ and returns $(1,2)$. Points on the unit circle stay fixed, corresponding to equatorial sphere points.
  ]

  The formulas are rational functions with a non-zero denominator on the overlap. Both directions are infinitely differentiable there. Thus the two charts form a smooth atlas.

  #activity([5D])[
    Where does $T$ send the region $u^2+v^2<1$, excluding zero? Which hemisphere did that region represent in the north chart?
  ]
]

#leaf(s, [Angles survive while scale changes])[
  We can learn how stereographic coordinates measure the sphere by differentiating the inverse. Set $d=1+u^2+v^2$. Quotient differentiation gives
  $ (s_N)_u=1/d^2 (2(d-2u^2),-4u v,4u), $
  $ (s_N)_v=1/d^2 (-4u v,2(d-2v^2),4v). $
  Their dot products simplify to
  $ E=G=4/d^2, quad F=0. $
  Therefore a coordinate path has sphere speed
  $ norm(gamma')=2/(1+u^2+v^2) sqrt((u')^2+(v')^2). $

  #diagram(image("../figures/scale.svg", width: 100%, alt: "The local sphere length per map length is two at radius zero, one at radius one, and decreases thereafter."), [The local scale varies with map radius. The sphere has radius one.])

  At a fixed point, every coordinate direction is multiplied by the same positive factor $2/d$. The dot-product formula for an angle cancels this factor, so angles are preserved. Lengths change with location.

  #activity([5E])[
    Compare the sphere speeds of map velocities $(1,0)$ at map points $(0,0)$ and $(1,0)$. Why does their difference remain compatible with angle preservation?
  ]
]

#leaf(s, [End-of-section exercises])[
  #task([5.1], [Project and reconstruct])[
    Find both stereographic coordinate pairs for $p=(0,4/5,-3/5)$. Use one inverse formula to recover the point and check the transition between the pairs.
  ]
  #task([5.2], [Trace a circle])[
    In the north chart, determine the surface curve represented by $u^2+v^2=4$. Find its height and its radius as a Euclidean circle in $RR^3$.
  ]
  #task([5.3], [Check inversion algebraically])[
    Prove $T(T(u,v))=(u,v)$ for every non-zero pair. Then explain why neither $T$ nor its inverse needs to extend to the origin to be a valid transition.
  ]
  #task([5.4], [Measure one equatorial turn])[
    Set $(u(t),v(t))=(cos t,sin t)$ for $0<=t<=2pi$. Use the stereographic speed formula to compute the corresponding sphere length. Check directly with the inverse formula.
  ]

  #panel([WRITE THE EXCLUDED POINT])[
    “Stereographic coordinates on the sphere” is incomplete until the pole of projection and its omitted point have been specified.
  ]
  #endlink("s5-answers")
]

#leaf(s, [Feedback and worked answers])[
  #response("s5-answers")
  #task([5A–5C], [Poles and inverse coordinates])[
    *5A* The coordinates are $(0,0)$, $(1,0)$ and $(0,3)$. Only $z=1$, the north pole, makes the first denominator zero. *5B* The point approaches $(0,0,1)$ but never reaches it for finite $u$. *5C* Use $sigma_S$, which gives $(0,0)$ at $N$. In the other chart $1-z$ becomes small while the projected radius diverges.
  ]
  #task([5D–5E], [Inversion and scale])[
    *5D* The punctured unit disk goes to the exterior of the unit circle. It represented the southern hemisphere excluding $S$, since $z=(rho^2-1)/(rho^2+1)<0$. *5E* The sphere speeds are $2$ and $1$. At each fixed point every direction gets the same multiplier, so local angles survive.
  ]
  #task([5.1–5.2], [Coordinates and latitude])[
    *5.1* North-chart coordinates are $(0,1/2)$ and south-chart coordinates $(0,2)$. Inverting the first gives $(4/5)(0,1,-3/4)=(0,4/5,-3/5)$. Inversion divides $1/2$ by $1/4$, giving $2$. *5.2* Height is $3/5$. The horizontal radius is $2(2)/5=4/5$.
  ]
  #task([5.3–5.4], [Overlap and a path length])[
    *5.3* The output squared norm is $1/(u^2+v^2)$. Dividing the output vector by this restores $(u,v)$. Zero is outside the coordinate overlap, so no extension there is required. *5.4* Map speed is $1$ and the local scale at radius $1$ is $1$. Length is $2pi$. The inverse sends the path to $(cos t,sin t,0)$, whose speed is $1$.
  ]
]

#leaf(s, [What to retain])[
  #panel([ONE COMPLETE ATLAS])[
    Two punctured-sphere charts cover $S^2$. Their coordinate images are whole planes. On the common domain the transition is inversion in a circle, defined on the punctured plane.
  ]

  The construction gives every part of a chart explicitly: its geometric domain, coordinate image, forward formula, inverse formula and transition to a partner chart.

  The missing pole explains the unbounded coordinates. As you move towards it, you travel towards infinity in that chart. In the other chart the pole has finite, ordinary coordinates.

  #sub[An angle statement with a calculation behind it]
  In stereographic coordinates the metric matrix is a positive scalar times the identity. This means equal scale in every direction at a fixed point. The scalar changes between points, which is why conformality does not give length preservation.

  #sub[Reconstruct the derivation]
  Begin with a line from $N$ to a surface point. Find where it meets $z=0$. Then solve the two projection equations together with the sphere equation. The factor $1-z$ must be non-zero, exactly matching the excluded pole. The geometry tells you when the algebraic division is justified.

  Further practice is available in Exercise Book Section W5.

  #panel([COMPUTER PRACTICE · LAB 2])[
    #text(size: 10.7pt)[Apply the chart formulas in charts.py to the same point. The transition must match the coordinates obtained directly from the south chart.]
    #block[
      #set text(font: "DejaVu Sans Mono", size: 9.2pt)
      #raw("from charts import north_chart, south_chart, transition\npoint = gs.array([0.6, 0.0, 0.8])\nuv = north_chart(point)\nprint(gs.allclose(transition(uv), south_chart(point)))", lang: "python", block: true)
    ]
    #text(size: 10.7pt)[See the Computer Book and the corresponding executed notebook.]
  ]

]
