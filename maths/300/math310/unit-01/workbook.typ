#import "../../../../template/unit.typ": *
#import "layout.typ": *
#show: book.with(workbook: true)
#cover(workbook: true)

#leaf([EXERCISE BOOK], [A way to practise])[
  This book accompanies *MATH310 Unit 1: Maps, Coordinates and Curved Spaces*. It adds problems to those in the Course Text. Each practice set follows the corresponding course section. The questions occupy a page, followed by worked solutions. Links take you to the matching solutions.

  For each problem, draw the relevant space, name each map’s input and output, and state every excluded point. For a derivative, keep the intermediate step that explains how the rule was used. For a proof, identify the property that is preserved by the map.

  Work with three passes. First try a problem without the hint. If you stall, use the hint to choose your next step. Finally compare your reasoning with the worked solution. Write down which step you could not justify, then redo that step with the solution covered.

  #data-table(columns: (.6fr, 1.8fr),
    table.header([Set], [Practice]),
    [W1], [Lengths, scales and reparametrisation],
    [W2], [Charts, inverses and transitions],
    [W3], [Surface derivatives and measurement],
    [W4], [Open patches and local topology],
    [W5], [Stereographic projection],
    [W6], [Smooth compatibility and maps],
    [W7], [Metrics and spaces of subspaces],
    [Capstone], [A sphere atlas checked from start to finish],
  )

  The problems use the unit’s convention of manifolds without boundary. All sphere examples have radius one unless a different radius is specified. A star marks a problem requiring a longer chain of reasoning, within the tools developed in the unit.
]

#start([W1 · Lengths and coordinate scales], number: "W1")[
  #task([W1.1], [One route, two clocks])[
    Let $gamma(t)=(2cos t,2sin t,3t)$ for $0<=t<=pi$. Find its length. Then use $t=pi s^2$ on $0<=s<=1$ and show that the reparametrised route has the same length, despite having zero initial speed.
  ]
  #task([W1.2], [Two directions on a map])[
    For $F(x,y)=(3x,y)$, compute the angle between the images of $a=(1,1)$ and $b=(1,-1)$. Find the length multiplier for a general unit direction $(cos theta,sin theta)$. At which directions are its extrema attained?
  ]
  #task([W1.3], [A changing latitude])[
    On a radius-$R$ sphere, follow a meridian from latitude $-pi/6$ to $pi/3$, then follow that final latitude for a longitude change of $pi/2$. Find the total length. State the assumptions about monotone traversal.
  ]
  #task([W1.4 ★], [The speed formula survives reparametrisation])[
    Let $gamma:[a,b] arrow RR^n$ be a regular $C^1$ curve and let $h:[c,d] arrow[a,b]$ be a $C^1$ increasing bijection with positive derivative. Prove $L(gamma compose h)=L(gamma)$. Which change handles a decreasing bijection?
  ]

  #sub[Hints]
  W1.1 uses the squared norm before integration. W1.2 uses a dot product and a quadratic in $cos theta$. W1.3 uses the radius of a latitude circle. W1.4 combines the chain rule with substitution in an integral.
  #endlink("w1-solutions")
]

#leaf([W1 / SOLUTIONS], [Paths and their speeds])[
  #response("w1-solutions")
  #task([W1.1], [Keep the entire velocity vector])[
    Differentiate each component:
    $ gamma'(t)=(-2sin t,2cos t,3). $
    Squaring and adding gives $4sin^2 t+4cos^2 t+9=13$. The constant speed is $sqrt(13)$, hence the length is $pi sqrt(13)$.

    With $t=pi s^2$, write $eta(s)=gamma(pi s^2)$. By the chain rule,
    $ eta'(s)=gamma'(pi s^2)2pi s. $
    On $0<=s<=1$, the multiplier is non-negative, so $norm(eta')=2pi s sqrt(13)$. Integrating gives
    $ L(eta)=sqrt(13)integral_0^1 2pi s dif s=pi sqrt(13). $
    The zero speed at the initial endpoint does not affect this integral. This example uses the formula directly rather than invoking the stricter positive-derivative hypothesis of W1.4 at that endpoint.
  ]
  #task([W1.2], [Direction-dependent enlargement])[
    The images are $(3,1)$ and $(3,-1)$. Their dot product is $8$ and each norm is $sqrt(10)$, giving angle $arccos(4/5)$. The original vectors were perpendicular.

    A unit input direction has image $(3cos theta,sin theta)$ and image length
    $ sqrt(9cos^2 theta+sin^2 theta)=sqrt(1+8cos^2 theta). $
    Its minimum is $1$ in vertical directions and its maximum is $3$ in horizontal directions. The map therefore has no single length scale that works for all directions.
  ]
]

#leaf([W1 / SOLUTIONS], [Routes and changes of parameter])[
  #task([W1.3], [Add the two path segments])[
    Along a meridian the length per unit latitude angle is $R$. The change is $pi/3-(-pi/6)=pi/2$, so the first segment has length $R pi/2$.

    At latitude $pi/3$, the parallel circle has radius $R cos(pi/3)=R/2$. A longitude change $pi/2$ along it has length $(R/2)(pi/2)=R pi/4$. The total is
    $ L=3R pi/4. $
    These formulas assume each angular interval is traversed monotonically once. Backtracking would add travelled distance even if the final coordinate difference stayed the same.
  ]
  #task([W1.4], [Prove the invariance])[
    The chain rule gives $(gamma compose h)'(s)=gamma'(h(s))h'(s)$. A vector multiplied by a scalar has its norm multiplied by that scalar’s absolute value. Since $h'>0$,
    $ L(gamma compose h)=integral_c^d norm(gamma'(h(s)))h'(s) dif s. $
    Substitute $t=h(s)$ and use $h(c)=a$, $h(d)=b$. The integral becomes $integral_a^b norm(gamma'(t)) dif t=L(gamma)$.

    For a decreasing bijection, $h'<0$ and the norm contributes $-h'$. Also $h(c)=b$ and $h(d)=a$. The minus sign reverses the integral’s limits, producing the same length. Orientation changes; total distance travelled is preserved.
  ]

  #panel([REVIEW YOUR METHOD])[
    Which problems measured a path using ambient coordinates, and which used angular coordinates plus a conversion factor? Both approaches must compute the same physical length.
  ]
]

#start([W2 · Charts and overlaps], number: "W2")[
  #task([W2.1], [A graph with two valid coordinates])[
    On the graph $M=\{(x,e^(2x)):x in RR\}$, use first $u=x$ and then $v=y$. Give both chart images, inverse maps and transitions. Compute both coordinates of $(ln 2,4)$.
  ]
  #task([W2.2], [Cross an angle seam])[
    The circle charts use angles $theta in(-pi,pi)$ and $alpha in(0,2pi)$. A moving point has $alpha(t)=pi+t$ for $abs(t)<1/4$. Express its first-chart angle for negative and positive $t$. State what happens at $t=0$.
  ]
  #task([W2.3], [A covering that is insufficient])[
    Let $U_+=\{(x,y) in S^1:y>0\}$ and $U_-=\{(x,y) in S^1:y<0\}$, each with coordinate $x$. List the missing points. Add graph charts that cover them and write the required inverses.
  ]
  #task([W2.4 ★], [A compact obstruction])[
    Suppose a non-empty compact $n$-manifold with $n>=1$ has a global chart. Derive a contradiction using its image in $RR^n$. Explain why the argument permits an open parabola to have a global chart.
  ]

  #sub[Hints]
  W2.1 starts by solving $v=e^(2u)$. W2.2 requires adding or subtracting a full turn. W2.3 can project right and left semicircles to $y$. W2.4 uses continuous images of compact sets and the fact that a non-empty open Euclidean set cannot be compact.
  #endlink("w2-solutions")
]

#leaf([W2 / SOLUTIONS], [Inverses and a seam crossing])[
  #response("w2-solutions")
  #task([W2.1], [State the two coordinate images])[
    The first chart maps $M$ to $RR$ by $phi(x,e^(2x))=x$. Its inverse is $r(u)=(u,e^(2u))$. The second chart maps $M$ to $(0,infinity)$ by $psi(x,e^(2x))=e^(2x)$. Its inverse is
    $ s(v)=((ln v)/2,v). $
    Thus the transition from the first coordinates to the second is $v=e^(2u)$, and the inverse transition is $u=(ln v)/2$. Both are smooth on their declared domains. At the chosen point the coordinates are $u=ln 2$ and $v=4$.
  ]
  #task([W2.2], [The object keeps moving continuously])[
    For $t<0$ near zero, $alpha=pi+t$ lies in $(0,pi)$, so $theta=pi+t$. For $t>0$, it lies in $(pi,2pi)$, so $theta=alpha-2pi=-pi+t$.

    At $t=0$, the circle point is $(-1,0)$, which the first chart omits. The first angle tends to $pi$ on one side and $-pi$ on the other. The second-chart formula stays smooth throughout. The failure belongs to the first chart’s coverage, not to the path’s continuity.
  ]

  #panel([A TYPE CHECK])[
    The chart inverse first takes an angle to a circle point. The next chart takes that same point to another angle. A coordinate transition never moves the point along the circle.
  ]
]

#leaf([W2 / SOLUTIONS], [Covering the whole space])[
  #task([W2.3], [Repair the omitted points])[
    The upper and lower semicircles miss $(1,0)$ and $(-1,0)$. Add $U_R=\{x>0\}$ and $U_L=\{x<0\}$ as circle subsets, using coordinate $y$ on each. Their inverses are
    $ r_R (v)=(sqrt(1-v^2),v), quad r_L (v)=(-sqrt(1-v^2),v), $
    for $-1<v<1$. The right chart covers $(1,0)$ and the left chart covers $(-1,0)$. Along with the upper and lower charts, they cover the circle. The square-root signs distinguish the two branches.
  ]
  #task([W2.4], [Compactness and an open image])[
    A global chart $phi:M arrow V$ is continuous and bijective onto a non-empty open set $V subset RR^n$. Since $M$ is compact, so is $V$. Euclidean compact sets are closed and bounded.

    No non-empty open subset of $RR^n$, $n>=1$, is compact. One justification is that such a set would be both open and closed; connectedness of $RR^n$ forces it to be all of $RR^n$, which is unbounded and not compact. This contradicts the required properties of $V$.

    The open parabola is noncompact. Its projection $(x,x^2) mapsto x$ gives a homeomorphism to $RR$, so there is no compactness contradiction.
  ]

  #panel([CHECK THE HYPOTHESIS])[
    Compactness obstructs one chart for the whole manifold. It does not obstruct the smaller charts used in an atlas, since those open patches need not be compact.
  ]
]

#start([W3 · Surface calculations], number: "W3")[
  #task([W3.1], [A tilted plane])[
    For $r(u,v)=(u,v,2u-v)$, find its metric coefficients. Compute the lengths of the coordinate paths $(t,0)$ and $(t,t)$ for $0<=t<=1$. Verify the second by its ambient endpoint displacement.
  ]
  #task([W3.2], [A general graph])[
    For $r(u,v)=(u,v,h(u,v))$, derive $E,F,G$ in terms of $h_u,h_v$. Prove $E G-F^2>0$. Explain why no non-zero coordinate velocity can produce zero surface velocity.
  ]
  #task([W3.3], [Change hemisphere coordinates])[
    On the upper sphere hemisphere with $x>0$, express $(a,b)=(y,z)$ as a function of $(u,v)=(x,y)$. Derive its inverse and both overlap domains. Test the point $(3/5,0,4/5)$.
  ]
  #task([W3.4 ★], [A path on a bowl])[
    Let $r(u,v)=(u,v,u^2+v^2)$ and $(u,v)=(a cos t,a sin t)$ with $a>0$. Compute the speed in two ways and find the length for $0<=t<=2pi$. Explain why the height derivative vanishes even though the graph slopes.
  ]

  #sub[Hints]
  W3.1 uses dot products of constant derivative vectors. W3.2 expands a determinant. W3.3 must enforce both positive signs. W3.4 is a horizontal level curve of the bowl.
  #endlink("w3-solutions")
]

#leaf([W3 / SOLUTIONS], [Local measurement from derivatives])[
  #response("w3-solutions")
  #task([W3.1], [The full metric includes a cross term])[
    The derivatives are $r_u=(1,0,2)$ and $r_v=(0,1,-1)$. Their dot products give $E=5$, $F=-2$, $G=2$.

    The first path has coordinate velocity $(1,0)$, speed $sqrt(5)$ and length $sqrt(5)$. The second has coordinate velocity $(1,1)$ and squared speed $5+2(-2)+2=3$. Its length is $sqrt(3)$.

    Direct substitution in the second case gives $r(t,t)=(t,t,t)$. Its displacement from time zero to time one is $(1,1,1)$, and the straight ambient segment has length $sqrt(3)$, matching the integral.
  ]
  #task([W3.2], [Positive definiteness from the graph])[
    Here $r_u=(1,0,h_u)$ and $r_v=(0,1,h_v)$, so
    $ E=1+h_u^2, quad F=h_u h_v, quad G=1+h_v^2. $
    Expanding gives $E G-F^2=1+h_u^2+h_v^2>0$. More directly, a coordinate velocity $(a,b)$ produces $(a,b,h_u a+h_v b)$. Its squared norm is
    $ a^2+b^2+(h_u a+h_v b)^2. $
    If $(a,b)!=(0,0)$, the first two terms already have positive sum. The surface map cannot collapse this non-zero coordinate direction.
  ]
]

#leaf([W3 / SOLUTIONS], [Overlaps and level curves])[
  #task([W3.3], [Both sides of the transition])[
    Upper graph coordinates give $(x,y,z)=(u,v,sqrt(1-u^2-v^2))$. Therefore
    $ (a,b)=(v,sqrt(1-u^2-v^2)) $
    on $u>0$, $u^2+v^2<1$. In the other chart, the point is $(sqrt(1-a^2-b^2),a,b)$. Its inverse transition is
    $ (u,v)=(sqrt(1-a^2-b^2),a) $
    on $b>0$, $a^2+b^2<1$.

    At the test point, $(u,v)=(3/5,0)$ maps to $(a,b)=(0,4/5)$. Substituting in the inverse recovers $(3/5,0)$. The strict inequalities describe open overlaps in each coordinate plane.
  ]
  #task([W3.4], [A horizontal circle on a sloped surface])[
    Substituting the path gives $gamma(t)=(a cos t,a sin t,a^2)$. Its derivative is $(-a sin t,a cos t,0)$, so the speed is $a$ and the length is $2pi a$.

    The coordinate formula gives surface velocity $(u',v',2u u'+2v v')$. Since
    $ u u'+v v'=a cos t(-a sin t)+a sin t(a cos t)=0, $
    its third component vanishes. Its first two components again give speed $a$.

    The surface rises when moving away from the origin, but the chosen route keeps $u^2+v^2$ constant. Its tangent is along a height contour.
  ]
]

#start([W4 · Topological tests], number: "W4")[
  #task([W4.1], [What is open, and in which space?])[
    Let $U=\{(x,y,z) in S^2:z>1/2\}$. Show that it is open in the sphere and not open in $RR^3$. Give its upper-graph coordinate image.
  ]
  #task([W4.2], [A chart from a continuous graph])[
    Let $h:V arrow RR$ be continuous, where $V subset RR^2$ is open. Prove the graph projection is a homeomorphism to $V$. Must the graph be a smooth embedded surface if $h$ is only continuous?
  ]
  #task([W4.3], [Cut a crossing apart])[
    In the union of the coordinate axes, explain why a sufficiently small neighbourhood of the origin, with the origin removed, has four branches. Compare it with an interval with its middle point removed. Explain the local chart obstruction.
  ]
  #task([W4.4 ★], [A torus as a product of circles])[
    Consider $T=S^1 times S^1 subset RR^4$. Construct a local two-coordinate chart by choosing an angle chart in each factor. What is its coordinate image? Explain how pairs from a two-chart circle atlas produce a finite covering atlas for $T$.
  ]

  #sub[Hints]
  W4.1 intersects a half-space with the sphere and translates the height condition into a radius bound. W4.2 separates continuity from smoothness. W4.3 uses connected components. W4.4 uses a product of open intervals.
  #endlink("w4-solutions")
]

#leaf([W4 / SOLUTIONS], [Relative topology and graphs])[
  #response("w4-solutions")
  #task([W4.1], [Translate a surface inequality])[
    The half-space $O=\{z>1/2\}$ is open in $RR^3$ and $U=S^2 inter O$, so $U$ is relatively open in the sphere.

    It is not open in $RR^3$. Every ambient ball centred at a sphere point contains points away from the sphere. For instance, a sufficiently small non-zero radial displacement changes its norm from one.

    In upper graph coordinates, $z=sqrt(1-u^2-v^2)>1/2$. Both sides are positive, so squaring is equivalent to $1-u^2-v^2>1/4$. The image is the open disk $u^2+v^2<3/4$.
  ]
  #task([W4.2], [A topological graph chart])[
    The projection restricted to the graph is continuous and bijective onto $V$. Its inverse $r(u,v)=(u,v,h(u,v))$ is continuous componentwise, so the projection is a homeomorphism.

    Continuous $h$ alone does not guarantee a smooth embedded graph. A ridge graph such as $z=abs(u)$ is locally topological but has a crease in its Euclidean embedding. The two sides have different tangent planes along the ridge, so no single smooth embedded tangent plane fits that crease. Topological charts do not control those derivative directions.
  ]
]

#leaf([W4 / SOLUTIONS], [Local obstructions and a product atlas])[
  #task([W4.3], [Count local branches carefully])[
    Every small relative neighbourhood of the origin includes portions of all four axis rays. Removing the origin disconnects those rays. If a chart to an open interval existed, take a smaller interval around the origin’s coordinate and pull it back. Its preimage is a connected neighbourhood of the origin.

    Connectedness forces that preimage to include, on each axis ray, the segment between the origin and every point of the preimage on that ray. Removing the origin therefore leaves four components. The corresponding interval minus its middle point has two components. A homeomorphism preserves this number, giving a contradiction.
  ]
  #task([W4.4], [Two independent local angles])[
    Let $phi:U arrow I$ and $psi:V arrow J$ be circle charts with open interval images. Define
    $ Phi:U times V arrow I times J, quad Phi(p,q)=(phi(p),psi(q)). $
    Its inverse is $(u,v) mapsto(phi^(-1)(u),psi^(-1)(v))$. Both directions are continuous. The coordinate image $I times J$ is an open rectangle in $RR^2$.

    Take the two angle charts of Section 2 on each circle. Their four pairings cover $S^1 times S^1$, because each factor point lies in at least one selected chart. Transitions act separately in the two coordinates, adding or subtracting full turns as appropriate. They are smooth on each overlap component. This constructs the usual two-dimensional torus manifold as a subset of $RR^4$.
  ]
]

#start([W5 · Stereographic calculations], number: "W5")[
  #task([W5.1], [Three ways to locate a point])[
    For $p=(2/3,-1/3,2/3)$, verify it lies on the unit sphere. Give its upper graph coordinates and both stereographic coordinate pairs. Transfer between the stereographic pairs using inversion.
  ]
  #task([W5.2], [An inverse map and a meridian])[
    Starting with $s_N (u,0)$, show that the image lies in the plane $y=0$. Calculate its speed as a function of $u$. Find the length of the route from $u=0$ to $u=1$.
  ]
  #task([W5.3], [Which hemisphere is on the map?])[
    In the north chart, classify the images of the northern hemisphere, southern hemisphere, equator, south pole and omitted north pole. Express each using $rho^2=u^2+v^2$.
  ]
  #task([W5.4 ★], [Complete the conformality calculation])[
    With $d=1+u^2+v^2$, use the derivative vectors in Course Text Section 5 to prove $(s_N)_u dot (s_N)_u=4/d^2$ and $(s_N)_u dot (s_N)_v=0$. Explain why these two identities, together with symmetry between $u$ and $v$, establish angle preservation.
  ]

  #sub[Hints]
  W5.1 uses squared coordinates to check the sphere. W5.2 integrates $2/(1+u^2)$. W5.3 reads the sign of $z$. W5.4 expands the numerators before cancelling a factor $d^2$.
  #endlink("w5-solutions")
]

#leaf([W5 / SOLUTIONS], [Projection, speed and coverage])[
  #response("w5-solutions")
  #task([W5.1], [Keep all chart conventions fixed])[
    The squared norm is $4/9+1/9+4/9=1$. Upper graph coordinates are $(2/3,-1/3)$. North-chart coordinates divide by $1-z=1/3$, giving $(2,-1)$. South-chart coordinates divide by $1+z=5/3$, giving $(2/5,-1/5)$. The squared radius of $(2,-1)$ is $5$, so inversion indeed gives $(2/5,-1/5)$.
  ]
  #task([W5.2], [Measure a meridian arc from the plane])[
    Substitution gives
    $ s_N (u,0)=(2u/(1+u^2),0,(u^2-1)/(1+u^2)). $
    The path lies in $y=0$. Differentiating its first and third components gives $2(1-u^2)/(1+u^2)^2$ and $4u/(1+u^2)^2$. Their squared sum is $4/(1+u^2)^2$, so the speed is $2/(1+u^2)$.

    Thus $L=integral_0^1 2/(1+u^2) dif u=2 arctan(1)=pi/2$. The route begins at the south pole and ends at $(1,0,0)$, a quarter great-circle arc.
  ]
  #task([W5.3], [Read height from radius])[
    Since $z=(rho^2-1)/(rho^2+1)$, the northern hemisphere excluding $N$ maps to $rho>1$. The southern hemisphere maps to $rho<1$, including its centre, which represents $S$. The equator maps to $rho=1$. The north pole has no finite coordinate in this chart.
  ]
]

#leaf([W5 / SOLUTIONS], [Why the metric is a scalar matrix])[
  #task([W5.4], [Expand the squared norm])[
    The numerator of $(s_N)_u$ is $A=(2d-4u^2,-4u v,4u)$. Thus
    $ norm(A)^2=4(d-2u^2)^2+16u^2 v^2+16u^2. $
    Expand and group the last terms:
    $ norm(A)^2=4d^2-16d u^2+16u^2(u^2+v^2+1)=4d^2. $
    Dividing by the derivative denominator $d^4$ gives $4/d^2$. Interchanging $u$ and $v$ gives the same result for $(s_N)_v$.

    For the dot product of the two numerator vectors, expand directly:
    $ (2d-4u^2)(-4u v)+(-4u v)(2d-4v^2)+16u v $
    $ =-16d u v+16u v(u^2+v^2+1)=0. $
    Therefore $(s_N)_u dot (s_N)_v=0$.

    If $a,b$ are coordinate vectors, their surface images have dot product $(4/d^2)(a dot b)$. Their norms are multiplied by $2/d$. In the angle formula the numerator’s factor $4/d^2$ cancels the product of the two norm factors, giving the original cosine. This applies to any non-zero pair of directions at the same point.
  ]

  #panel([WHAT THIS PROVES])[
    The calculation establishes conformality of this chart through its metric. The position-dependent factor remains in length calculations. It disappears from local angles because each angle compares two directions at the same point.
  ]
]

#start([W6 · Smooth structures and maps], number: "W6")[
  #task([W6.1], [A triangular coordinate change])[
    Let $T(u,v)=(u,v+u^2)$. Find its global inverse, both Jacobian matrices and their product at corresponding points. Show that it is a diffeomorphism of $RR^2$.
  ]
  #task([W6.2], [Smoothness depends on the declared structure])[
    On the real line with the cubic coordinate $u=x^3$, express $f(x)=x^3$ and $g(x)=x$ as functions of $u$. Which is smooth? Compare with the ordinary smooth structure.
  ]
  #task([W6.3], [Rotation of the sphere])[
    Let $F(x,y,z)=(-y,x,z)$. Compute its coordinate expression using the north stereographic chart on source and target. Use the result and the south chart to show $F$ is a diffeomorphism of the sphere.
  ]
  #task([W6.4 ★], [Invertibility follows from the chain rule])[
    Suppose $T:V subset RR^n arrow W subset RR^m$ has a smooth inverse. Write the two differentiated identity compositions. Use their ranks to prove $n=m$ and then prove that each Jacobian is invertible.
  ]

  #sub[Hints]
  W6.1 solves first for $u$, then $v$. W6.2 substitutes $x=u^(1/3)$. W6.3 preserves height and rotates horizontal components. W6.4 uses that the rank of a product is at most the rank of either factor.
  #endlink("w6-solutions")
]

#leaf([W6 / SOLUTIONS], [Coordinate changes and a changed structure])[
  #response("w6-solutions")
  #task([W6.1], [Evaluate the inverse Jacobian at the right point])[
    If $(a,b)=T(u,v)$, then $u=a$ and $v=b-a^2$. Thus $T^(-1)(a,b)=(a,b-a^2)$. Both maps are polynomial and hence smooth.

    Their Jacobians are
    $ D T(u,v)=mat(1,0;2u,1), quad D T^(-1)(a,b)=mat(1,0;-2a,1). $
    At $(a,b)=T(u,v)$, we have $a=u$, so multiplication gives
    $ mat(1,0;-2u,1) mat(1,0;2u,1)=mat(1,0;0,1). $
    The reverse product is also the identity. This checks the derivative form of the inverse equations.
  ]
  #task([W6.2], [Change the input coordinates explicitly])[
    A scalar function has coordinate expression $f compose phi^(-1)$, with the ordinary output coordinate. Since $phi^(-1)(u)=u^(1/3)$, the first function becomes
    $ f(phi^(-1)(u))=(u^(1/3))^3=u, $
    which is smooth. The second becomes $g(phi^(-1)(u))=u^(1/3)$, whose derivative fails at zero.

    In the ordinary structure, both $x^3$ and $x$ are smooth. Specifying the structure is necessary before asking whether the underlying scalar function is smooth.
  ]
]

#leaf([W6 / SOLUTIONS], [Rotations and dimension])[
  #task([W6.3], [A rotation in chart coordinates])[
    Since $F$ leaves $z$ unchanged,
    $ sigma_N (F(x,y,z))=(-y/(1-z),x/(1-z)). $
    A point with source coordinates $(u,v)$ therefore gets target coordinates $(-v,u)$. The same formula holds in the south chart because its denominator $1+z$ is also unchanged.

    These chart formulas are smooth on the whole plane. Together the two charts cover the sphere, including both poles through the appropriate chart. The inverse rotation $(x,y,z) mapsto(y,-x,z)$ has coordinate formula $(u,v) mapsto(v,-u)$, also smooth. Thus $F$ is a diffeomorphism.
  ]
  #task([W6.4], [Dimensions from two identity maps])[
    Write $S=T^(-1)$. The identities $S compose T=id_V$ and $T compose S=id_W$ give
    $ D S(T(q))D T(q)=I_n, $
    $ D T(S(z))D S(z)=I_m. $
    In the first equation, the product has rank $n$, but $D T$ maps $RR^n$ into $RR^m$, so its rank is at most $m$. Hence $n<=m$. The second equation gives $m<=n$. Therefore $m=n$.

    At corresponding points both derivative matrices are now square, and the displayed products show that they are mutual inverses. This proves the dimension equality using smoothness in both directions. The analogous result for homeomorphisms requires deeper topology.
  ]
]

#start([W7 · Intrinsic measurement and new spaces], number: "W7")[
  #task([W7.1], [A metric after a coordinate shear])[
    In the Euclidean plane use coordinates $a=x+y$, $b=y$. Derive the squared-speed formula in $(a,b)$ and its metric matrix. Use it to find the length of $(a(t),b(t))=(t,2t)$ for $0<=t<=1$.
  ]
  #task([W7.2], [A winding route on a cylinder])[
    For a radius-$a$ cylinder, trace one full turn while rising a height $H$. Use the path $gamma(theta)=(a cos theta,a sin theta,H theta/(2pi))$, $0<=theta<=2pi$. Find its length by unrolling. Can this entire closed angular interval lie within one injective open strip chart?
  ]
  #task([W7.3], [The projective line across infinity])[
    A family of lines is represented by $[t:1]$ for $t$ near zero. Give its second-chart coordinate $s=x/y$, then its first-chart coordinate $u=y/x$ wherever possible. Explain which coordinate remains useful through the vertical line.
  ]
  #task([W7.4 ★], [Change a Grassmannian graph chart])[
    A plane has equation $z=a x+b y$ with $a!=0$. Rewrite it as a graph $x=c y+d z$. Find $(c,d)$ as a function of $(a,b)$ and derive the inverse transition. State both overlap conditions and explain the coordinate dimension.
  ]

  #sub[Hints]
  W7.1 solves for $x$ and $y$ first. W7.2 becomes a diagonal of an unrolled rectangle. W7.3 distinguishes a line from the vector chosen to represent it. W7.4 solves the same plane equation for a different variable.
  #endlink("w7-solutions")
]

#leaf([W7 / SOLUTIONS], [Coordinate rulers and a helix])[
  #response("w7-solutions")
  #task([W7.1], [The metric changes while the length stays fixed])[
    The inverse is $x=a-b$, $y=b$. Differentiation gives $x'=a'-b'$ and $y'=b'$. Thus
    $ (x')^2+(y')^2=(a')^2-2a'b'+2(b')^2, $
    corresponding to $g=mat(1,-1;-1,2)$. It is positive definite because the original sum of squares is positive for every non-zero transformed velocity. Its determinant is also $1$.

    For the given path, $(a',b')=(1,2)$ gives squared speed $1-4+8=5$. Length is $sqrt(5)$. In the original plane the path is $(x,y)=(-t,2t)$, confirming the result directly.
  ]
  #task([W7.2], [Measure one full winding])[
    The arc-length coordinate is $u=a theta$ and height is $v=H theta/(2pi)$. Unrolling produces a straight path from $(0,0)$ to $(2pi a,H)$, of length
    $ sqrt((2pi a)^2+H^2). $
    Differentiating the ambient formula gives constant speed $sqrt(a^2+(H/(2pi))^2)$; multiplication by $2pi$ gives the same answer.

    The full angular interval includes two representatives on the same seam meridian. It does not fit in one injective open strip chart of the form used here. You can cover the route with successive overlapping charts. A parametrised route itself need not be a chart.
  ]
]

#leaf([W7 / SOLUTIONS], [Lines and planes as points])[
  #task([W7.3], [The infinite coordinate is a chart limitation])[
    For the line $[t:1]$, the second chart gives $s=t$ for every $t$ near zero, including zero. The first chart gives $u=1/t$ for $t!=0$. At zero the line is vertical and lies outside that chart.

    As $t$ crosses zero, the line moves continuously through the vertical line in the projective space. The finite coordinate $s$ records this continuously. The divergent value $u$ signals that a different chart is needed.
  ]
  #task([W7.4], [A transition between spaces-of-planes charts])[
    Starting from $z=a x+b y$, solve for $x$:
    $ x=-(b/a)y+(1/a)z. $
    Therefore $c=-b/a$ and $d=1/a$, with source overlap $a!=0$. Conversely $x=c y+d z$ can be solved for $z$ when $d!=0$:
    $ z=(1/d)x-(c/d)y. $
    Thus $a=1/d$ and $b=-c/d$. The two rational transitions are smooth on their respective non-zero denominator domains.

    Each plane needs two coefficients in either chart. This Grassmannian is two-dimensional locally, although each of its points represents a two-dimensional plane in a three-dimensional ambient space. The numerical coincidence of those two dimensions is specific to this example: generally the Grassmannian chart dimension is $k(n-k)$.
  ]

  #panel([THE LAST DOMAIN CHECK])[
    The transition does not need to represent every plane in either full chart. It represents precisely those planes that admit both graph descriptions.
  ]
]

#start([Capstone · Certify a sphere atlas])[
  Consider a radius-$R$ sphere, with $R>0$. Project from $N_R=(0,0,R)$ onto $z=0$, using
  $ sigma(x,y,z)=(R x/(R-z),R y/(R-z)). $
  Denote the plane coordinates by $(u,v)$ and set $rho^2=u^2+v^2$.

  #task([C1], [Construct and check the inverse])[
    Derive the inverse using collinearity and the sphere equation. State its complete domain and the excluded surface point. Prove that substituting the inverse returns a sphere point.
  ]
  #task([C2], [Find a partner and its transition])[
    Project from the south pole to the same plane. Derive the transition from north-chart coordinates to south-chart coordinates, and state its domain.
  ]
  #task([C3], [Recover a scale and a length])[
    Show that the local length factor from the map plane to the sphere is $2R^2/(R^2+rho^2)$. Use it to find the length of the sphere curve corresponding to the plane circle $rho=R$. Identify that surface curve.
  ]
  #task([C4], [Explain what you have established])[
    State which calculation verifies coverage, which verifies smooth compatibility and which supplies the metric. Explain why none alone replaces the others.
  ]

  #sub[Hints]
  The inverse has horizontal numerator $2R^2(u,v)$ and vertical numerator $R(rho^2-R^2)$. You can obtain the scale by rescaling the unit-sphere inverse with coordinates $(u/R,v/R)$.
  #endlink("capstone-solutions")
]

#leaf([CAPSTONE / SOLUTIONS], [The entire chain of checks])[
  #response("capstone-solutions")
  #task([C1], [Recover the surface point])[
    From the projection, $x=u(R-z)/R$ and $y=v(R-z)/R$. Substitution into $x^2+y^2+z^2=R^2$ gives
    $ rho^2(R-z)^2/R^2=(R-z)(R+z). $
    Divide by $R-z!=0$ and solve to get
    $ z=R(rho^2-R^2)/(rho^2+R^2). $
    Therefore
    $ s(u,v)=1/(rho^2+R^2) (2R^2 u,2R^2 v,R(rho^2-R^2)). $
    The squared numerator norm is $4R^4 rho^2+R^2(rho^2-R^2)^2=R^2(rho^2+R^2)^2$, so $norm(s)=R$. The domain is $RR^2$, and the excluded point is $N_R$.
  ]
  #task([C2], [A scaled inversion])[
    The south chart uses $(R x/(R+z),R y/(R+z))$. Substituting $s$ gives $T(u,v)=R^2/rho^2 (u,v)$ on $RR^2 without\{0\}$. It is its own smooth inverse there. The charts cover because they omit different poles.
  ]
  #task([C3–C4], [Metric and smooth structure])[
    Write $s(u,v)=R s_N (u/R,v/R)$ using the unit-sphere inverse. Differentiation cancels the outer $R$ with the input scaling $1/R$. Its local length factor is therefore $2/(1+rho^2/R^2)=2R^2/(R^2+rho^2)$. At $rho=R$ it equals $1$. The plane circle has length $2pi R$ and maps to the equator, with the same length.

    Coverage checks every point has a chart. Smooth transitions check the charts fit into one smooth structure. The derivative dot products give a ruler. These are distinct checks on location, differentiation and measurement.
  ]
]
