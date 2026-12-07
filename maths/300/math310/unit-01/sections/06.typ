#import "../../../../../template/unit.typ": *
#import "../layout.typ": *
#let s = [06 / SMOOTHNESS WITHOUT A PREFERRED CHART]
#start([Smoothness without a preferred chart], number: "6")[
  A topological chart preserves neighbourhoods. Differentiation needs more. If two charts are both allowed, changing between them should not turn a differentiable expression into one with an undefined derivative.

  For open Euclidean domains, a map is *smooth* when all partial derivatives of every order exist and are continuous. This is also denoted $C^infinity$. A smooth bijection with a smooth inverse is a *diffeomorphism*.

  Two topological charts are *smoothly compatible* when both transition directions on their overlap are smooth. A *smooth atlas* covers the manifold with mutually compatible charts. The two stereographic charts meet this requirement because their transition and inverse are rational functions with non-zero denominators on the punctured plane.

  #example([A smooth coordinate relabelling])[
    Let $u=x$ and $v=2x+1$ be coordinates on the real line. The transition $v=2u+1$ and inverse $u=(v-1)/2$ are smooth. A function differentiable in one system remains differentiable in the other by the chain rule.
  ]

  #activity([6A])[
    Test $v=e^u$ as a coordinate change from $RR$ to $(0,infinity)$. Which inverse do you need, and on what set is it smooth?
  ]

  Smoothness is a local condition. Check it on the actual overlap rather than on points where the coordinate map was never defined.
]

#leaf(s, [A smooth bijection can have a rough inverse])[
  On the underlying real line, consider the coordinate rule $u=x^3$. It is a continuous bijection $RR arrow RR$ with continuous inverse $x=u^(1/3)$, so it is a topological chart. The forward rule is also smooth.

  At zero, the inverse derivative would require
  $ lim_(h arrow 0) (h^(1/3)-0)/h=lim_(h arrow 0)1/(abs(h)^(2/3)), $
  which has no finite value. Thus $x^3$ is not a diffeomorphism of the standard smooth real line.

  #diagram(image("../figures/cube.svg", width: 100%, alt: "The cubic map has a horizontal tangent at the origin; its cube-root inverse has an unbounded slope."), [Both maps are continuous. Their differentiability properties differ at zero.])

  The ordinary chart $x$ and the cubic chart $u$ cannot belong to one smooth atlas: one transition fails to be smooth. Each chart by itself generates a smooth structure. These two structures on the same set share a topology, but their compatibility is a separate question.

  #activity([6B])[
    The function $f(x)=x$ is smooth in the ordinary coordinate. Write its expression in the cubic coordinate $u$. Is that expression differentiable at zero?
  ]
]

#leaf(s, [Why the Jacobian must be invertible])[
  Let $T:V arrow W$ be a diffeomorphism between open subsets of $RR^n$. Its inverse satisfies $T^(-1) compose T=id_V$. Differentiating this identity by the chain rule gives
  $ D(T^(-1))(T(q)) D T(q)=I_n. $
  Differentiating the other composition gives the identity in the opposite order. Thus the Jacobian $D T(q)$ is invertible everywhere.

  #example([A two-coordinate change])[
    Let $T(u,v)=(u+v,u-v)$. Its Jacobian is
    $ J=mat(1,1;1,-1), quad det J=-2. $
    The inverse is $(a,b) mapsto ((a+b)/2,(a-b)/2)$. Its Jacobian multiplied by $J$ gives the identity. A negative determinant does not prevent a smooth inverse; its non-zero value is what matters here.
  ]

  The inverse function theorem gives a local converse: a smooth map with an invertible Jacobian at a point has a smooth local inverse near that point. It does not guarantee global injectivity. For example, the polar map $(r,theta) mapsto(r cos theta,r sin theta)$ has non-zero determinant for $r>0$, yet repeats points if the angle range is unrestricted.

  #activity([6C])[
    Find the Jacobian determinant of $T(u,v)=(u,v^3)$. Where does the necessary condition for a smooth inverse fail?
  ]
]

#leaf(s, [Define a smooth map between manifolds])[
  Let $F:M arrow N$ be a map. Choose a source chart $phi$ near $p$ and a target chart $psi$ near $F(p)$, restricting the source neighbourhood so that its image lies in the target chart. The coordinate expression is
  $ F_"coord"=psi compose F compose phi^(-1). $
  This expression takes Euclidean coordinates in and returns Euclidean coordinates. We call $F$ smooth if these expressions are smooth locally.

  #example([A height function on the sphere])[
    Let $H:S^2 arrow RR$, $H(x,y,z)=z$, with the ordinary coordinate on $RR$. In upper-hemisphere coordinates, its expression is $sqrt(1-u^2-v^2)$. This is smooth on the open unit disk. It does not describe equatorial neighbourhoods, but other sphere charts handle them.

    In north stereographic coordinates it is
    $ H compose s_N (u,v)=(u^2+v^2-1)/(1+u^2+v^2), $
    smooth on the whole plane. Near the north pole use the south chart instead. Together these calculations establish smoothness everywhere.
  ]

  #activity([6D])[
    Write the first coordinate function $X(x,y,z)=x$ in the upper-hemisphere chart and in the north stereographic chart. Compare the two formulas at the point $(3/5,0,4/5)$.
  ]

  The function on the sphere is the same in both calculations. Its formula depends on the chart.
]

#leaf(s, [Prove that the definition survives a chart change])[
  Suppose $f=psi compose F compose phi^(-1)$ is smooth in one chart pair. Change source coordinates to $hat(phi)$ and target coordinates to $hat(psi)$. Insert the identity maps expressed through the old charts:
  $ hat(psi) compose F compose hat(phi)^(-1)
    =(hat(psi) compose psi^(-1)) compose f compose
    (phi compose hat(phi)^(-1)). $
  On an appropriate overlap, the outer factors are smooth transitions, so the whole composition is smooth. This calculation is the reason compatibility makes differentiability a property of $F$ rather than a choice of coordinates.

  #sub[From an atlas to a smooth structure]
  Starting with a smooth atlas, add every chart smoothly compatible with all its charts. The result is a *maximal smooth atlas*, called its smooth structure. To see why two newly added charts are compatible, compare each to an old chart around any common point and compose the transitions. Smoothness is local, so these local comparisons suffice.

  #example([A different smooth bijection between the cubic structures])[
    The identity from the ordinary line to the cubic-coordinate line has coordinate expression $x^3$, but its inverse has expression $u^(1/3)$, which is not smooth at zero. The underlying map $F(x)=x^(1/3)$ from the ordinary structure to the cubic structure has coordinate expression $(F(x))^3=x$. It is a diffeomorphism between these two structures.
  ]

  #activity([6E])[
    For smooth maps $F:M arrow N$ and $G:N arrow P$, express $G compose F$ using compatible source, middle and target charts. Why is it smooth?
  ]
]

#leaf(s, [End-of-section exercises])[
  #task([6.1], [Both directions count])[
    On $RR$, compare the coordinate changes $u=x+x^3$ and $v=x^3$. Show the first is a diffeomorphism using monotonicity, its derivative and the inverse function theorem. Locate the failure in the second.
  ]
  #task([6.2], [A rational transition])[
    For $T(u,v)=1/(u^2+v^2) (u,v)$, explain why it is smooth at every non-zero pair and why its inverse is smooth. Does the undefined origin contradict this claim?
  ]
  #task([6.3], [A function at the coordinate seam])[
    The circle function $f(x,y)=y$ has angle expression $sin theta$. Show its expressions in the two angle charts agree under the transition. Is the function singular at the first chart’s seam?
  ]
  #task([6.4], [Local invertibility and repetition])[
    For $T(r,theta)=(r cos theta,r sin theta)$, calculate its Jacobian determinant. Restrict to $r>0$ and $-pi<theta<pi$. Identify the missing set in its image and explain why the unrestricted angle formula is not globally invertible.
  ]

  #endlink("s6-answers")
]

#leaf(s, [Feedback and worked answers])[
  #response("s6-answers")
  #task([6A–6C], [Inverses and Jacobians])[
    *6A* Use $u=ln v$, smooth on the positive reals. *6B* The coordinate expression is $u^(1/3)$, not differentiable at zero. *6C* The determinant is $3v^2$, which vanishes along $v=0$.
  ]
  #task([6D–6E], [Functions and compositions])[
    *6D* The expressions are $u$ and $2a/(1+a^2+b^2)$. The point has graph coordinates $(3/5,0)$ and stereographic coordinates $(3,0)$, so both give $3/5$. *6E* If $phi,psi,chi$ are the chart maps, the expression is $(chi compose G compose psi^(-1)) compose (psi compose F compose phi^(-1))$. A composition of smooth Euclidean maps is smooth.
  ]
  #task([6.1–6.2], [Smooth coordinate changes])[
    *6.1* The derivative $1+3x^2$ is positive, the map is strictly increasing and its limits are $plus.minus infinity$, so it is bijective onto $RR$. The local inverse theorem supplies smooth inverses everywhere; uniqueness makes them pieces of the global inverse. The cubic has derivative zero at the origin and its cube-root inverse fails there. *6.2* Its denominator never vanishes on the punctured plane, and its inverse is itself. The origin lies outside its domain.
  ]
  #task([6.3–6.4], [Chart seams and polar repetition])[
    *6.3* Adding $2pi$ leaves sine unchanged. Another chart covers the seam, and its sine expression is smooth there. *6.4* The Jacobian columns are $(cos theta,sin theta)$ and $(-r sin theta,r cos theta)$, so the determinant is $r$. The restricted image omits the non-positive horizontal ray $\{(x,0):x<=0\}$. Allowing all angles repeats every point after a full turn.
  ]
]

#leaf(s, [What to retain])[
  #panel([A COORDINATE-INDEPENDENT DEFINITION])[
    Smooth transitions ensure that differentiability persists when coordinates change. A map between manifolds is smooth when its local Euclidean expressions are smooth.
  ]

  A smooth bijection need not have a smooth inverse. The cubic example shows exactly how failure of the inverse derivative enters. For a diffeomorphism, differentiating the identity compositions forces invertible Jacobians.

  A maximal atlas packages all the permitted compatible charts. You do not have to list them all to work with a smooth structure. A convenient covering atlas generates it, and transition checks certify new charts.

  #sub[The proof pattern to remember]
  To show a local coordinate definition is independent of coordinates, place a transition before and after its old expression. Prove that the resulting composition retains the property. Here the chain rule and smooth compatibility provide the result.

  #sub[Check your understanding]
  Write the expression $psi compose F compose phi^(-1)$ and label the space between each pair of arrows. Explain why swapping $phi$ and $phi^(-1)$ would make the formula ill-typed.

  The next section combines topology, smoothness and measurement. It also shows why spaces whose points are lines or subspaces can enter differential geometry, even when a surface drawing is unavailable.

  Further practice is available in Exercise Book Section W6.

  #panel([COMPUTER PRACTICE · LAB 3])[
    #text(size: 10.7pt)[Evaluate the chart inverse's derivative, then compare it with central differences in Lab 3. A numerical match tests selected inputs; the smoothness proof uses the formula on its domain.]
    #block[
      #set text(font: "DejaVu Sans Mono", size: 9.2pt)
      #raw("from charts import north_inverse, north_jacobian\nuv = gs.array([0.5, 0.25])\nJ = north_jacobian(uv)\nprint(J.shape)  # (3, 2)", lang: "python", block: true)
    ]
    #text(size: 10.7pt)[See the Computer Book and the corresponding executed notebook.]
  ]

]
