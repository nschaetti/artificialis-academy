#import "../../../../../template/unit.typ": *
#import "../layout.typ": *
#let s = [04 / THE TOPOLOGY OF LOCAL PATCHES]
#start([The topology of local patches], number: "4")[
  On a sphere, no tiny open ball in the surrounding three-dimensional space lies entirely on the surface. Nevertheless, a traveller has perfectly good local neighbourhoods on the sphere. We need a notion of openness that belongs to the space being studied.

  In Euclidean space, a set is open if every point has a sufficiently small ball contained in the set. For a subset $M subset RR^k$, a region $U subset M$ is *relatively open* if $U=M inter O$ for some ambient open set $O subset RR^k$.

  #example([An open hemisphere])[
    Take $O=\{(x,y,z):z>0\}$, an open half-space in $RR^3$. Then $U=S^2 inter O$ is the upper hemisphere. Every point of $U$ has some positive height, so a small enough ambient ball stays above the equator. Its intersection with the sphere is a surface neighbourhood contained in $U$.
  ]

  A topological space generalises this idea by specifying which subsets are open. These sets must include the empty set and the whole space, be closed under arbitrary unions, and be closed under finite intersections. These requirements formalise how local neighbourhood information can be combined.

  #activity([4A])[
    Is the equator open in the sphere? Is the set $\{p in S^2:z>=0\}$ open? Test the definition at points on their boundaries.
  ]
]

#leaf(s, [Continuity through inverse images])[
  A map $f:X arrow Y$ is continuous when the inverse image of every open subset of $Y$ is open in $X$. This definition captures the idea that nearby inputs cannot abruptly jump across a prescribed output neighbourhood.

  An *inverse image* is defined for every map, even one with no inverse function:
  $ f^(-1)(B)=\{x in X:f(x) in B\}. $
  In this expression, the superscript does not assert that $f$ is bijective.

  #example([The chart on a graph])[
    For a continuous function $h:RR^2 arrow RR$, let $M$ be its graph. The projection $phi(x,y,h(x,y))=(x,y)$ is continuous because it is the restriction of a continuous ambient projection. Its inverse $r(u,v)=(u,v,h(u,v))$ is continuous because each component is continuous. Therefore it is a homeomorphism.
  ]

  A continuous bijection need not be a homeomorphism. The half-open angle parametrisation from $[0,2pi)$ onto the circle is continuous and bijective, but its inverse jumps at the seam. Requiring continuity in both directions prevents a coordinate chart from concealing that jump.

  #activity([4B])[
    Let $f(x)=x^2$ on $RR$. Find the inverse image of $(1,4)$. Is it open? Does the inverse-image notation imply that $f$ has an inverse on the whole real line?
  ]
]

#leaf(s, [Local Euclidean structure])[
  A topological $n$-manifold is locally modelled on open subsets of $RR^n$. Under our convention it must also be Hausdorff and second countable, conditions discussed on the next page. Each point has a chart into $RR^n$.

  A small arc on a circle looks topologically like an open interval. A small patch on a sphere looks topologically like an open disk. These statements concern continuous neighbourhood structure. They impose no ruler, angle scale or derivative yet.

  #example([A branch point fails the local model])[
    Take the union of the two coordinate axes in $RR^2$, with its relative topology. Away from the origin, a small neighbourhood is an interval. Near the origin, there are four branches. If this neighbourhood were homeomorphic to an interval, choose an even smaller interval around the image of the origin and pull it back. Removing the origin from that neighbourhood would leave four arms; removing an interior point of an interval leaves two components. A homeomorphism preserves connected components, so no such local chart exists.
  ]

  The argument concerns the topology of the subset. A crossing on a drawing might alternatively represent two distinct points of an abstract curve that happen to share an image in the drawing. Always specify which space is being studied.

  #activity([4C])[
    A disconnected union of two circles is locally one-dimensional. Does the manifold condition require every point of the whole space to be reachable by a path from every other point?
  ]
]

#leaf(s, [Two global housekeeping conditions])[
  Local charts alone can permit spaces with awkward global behaviour. We impose two standard conditions from the outset.

  *Hausdorff* means that two distinct points have disjoint open neighbourhoods. All Euclidean subsets with the relative topology satisfy it. If points $p$ and $q$ are at distance $d>0$, balls with radii less than $d/2$ separate them.

  *Second countable* means there is a countable collection of open sets from which every open set can be formed as a union. Euclidean space has a basis of balls with rational centres and rational positive radii. There are countably many because rational numbers can be enumerated. Intersecting that basis with a subset gives a countable basis for the relative topology.

  #example([Why our sphere examples qualify])[
    Every sphere patch is taken from a Euclidean subset, so the sphere is Hausdorff and second countable. The graph charts from Section 3 establish its local Euclidean structure. Together these facts verify the topological manifold definition we use.
  ]

  These conditions do not assert that the manifold is compact or connected. The real line, a sphere, and a countable disjoint union of circles all pass them.

  #activity([4D])[
    Explain why two different points on the unit circle have disjoint small relative neighbourhoods. What happens to this argument if their ambient distance is very small but still positive?
  ]
]

#leaf(s, [How an atlas can define the topology])[
  Sometimes a space starts as a set with coordinate rules. Suppose the chart domains cover it, their overlap images are open, and each transition is a homeomorphism. Declare $A subset M$ open precisely when
  $ phi_alpha (A inter U_alpha) " is open for every chart ". $
  This rule makes the charts continuous in both directions.

  Check the topology axioms. The empty set and whole space have open coordinate images. Images under a bijection commute with unions. For subsets of one chart domain, they also commute with intersections. Thus arbitrary unions and finite intersections retain openness.

  To show a chart domain $U_beta$ is open, look through another chart $phi_alpha$. Its coordinate image is $phi_alpha (U_alpha inter U_beta)$, which is open by the overlap condition. To compare an arbitrary chart-open subset across domains, use the homeomorphic transition.

  #example([Reconstructing the circle topology])[
    The angle charts have open overlap intervals and continuous transitions. Their open-coordinate rule reproduces the usual relative topology on the circle. Near a seam, the other chart detects openness without forcing the angle to jump inside a coordinate neighbourhood.
  ]

  The resulting topology is locally Euclidean. Hausdorffness and second countability still need checking for a general atlas-built space. In this unit’s concrete examples they follow from their usual Euclidean or quotient descriptions.

  #activity([4E])[
    Why does the openness of each overlap image matter when proving that an entire chart domain is open?
  ]
]

#leaf(s, [End-of-section exercises])[
  #task([4.1], [Relative openness on the circle])[
    Decide whether $\{(x,y) in S^1:x>0\}$, $\{(x,y) in S^1:x>=0\}$ and a singleton are open in $S^1$. Explain the boundary cases.
  ]
  #task([4.2], [Check a homeomorphism])[
    Prove that $f:RR arrow (0,infinity)$, $f(t)=e^t$, is a homeomorphism. Write its inverse. Explain why changing the target to $RR$ changes the bijection claim.
  ]
  #task([4.3], [A covering that misses points])[
    Do the upper and lower open hemispheres form an atlas covering $S^2$? If not, propose a finite set of additional graph patches that makes a covering.
  ]
  #task([4.4], [A locally Euclidean union])[
    Let $M$ be two parallel disjoint lines in $RR^2$. Construct local charts at every point. State its dimension and explain why global connectedness is a separate issue.
  ]

  #panel([BE PRECISE ABOUT THE SPACE])[
    A disk can be open as a coordinate domain in $RR^2$, and its image can be open as a patch in a sphere, while that same image is not open in $RR^3$.
  ]
  #endlink("s4-answers")
]

#leaf(s, [Feedback and worked answers])[
  #response("s4-answers")
  #task([4A–4C], [Openness and local structure])[
    *4A* Neither is open in the sphere. Every sphere neighbourhood of an equatorial point contains points on both sides of the equator. *4B* The inverse image is $(-2,-1) union (1,2)$, which is open. The squaring map is not injective on $RR$. *4C* Connectedness is separate from the local manifold condition. Each circle has its own interval charts.
  ]
  #task([4D–4E], [Separation and overlaps])[
    *4D* If their distance is $d>0$, use ambient balls of radius $d/3$ and intersect them with the circle. No point can be in both, by the triangle inequality. The construction works for every positive $d$. *4E* To prove $U_beta$ open by the atlas rule, each image $phi_alpha (U_alpha inter U_beta)$ must be open. This is exactly the overlap-image requirement.
  ]
  #task([4.1–4.2], [Relative and coordinate openness])[
    *4.1* The strict half-circle is relatively open. The closed half-circle is not open at its two boundary points. A singleton contains no arc around its point and is not open. *4.2* The exponential is continuous and bijective onto the positive reals; its inverse logarithm is continuous there. Into all of $RR$, it is not surjective.
  ]
  #task([4.3–4.4], [Covering and connectedness])[
    *4.3* The equator is missing. Add the four signed-$x$ and signed-$y$ hemisphere charts. *4.4* Restrict to a neighbourhood meeting only one line, then use its horizontal coordinate, after a rigid change of axes if needed. The dimension is $1$. The two components remain disconnected although each point has an interval neighbourhood.
  ]
]

#leaf(s, [What to retain])[
  #panel([WHAT TOPOLOGY SUPPLIES])[
    Open sets specify neighbourhoods. Continuity respects that neighbourhood structure. A topological chart identifies a neighbourhood with an open Euclidean set in a way that is continuous in both directions.
  ]

  Our topological manifolds are Hausdorff, second countable and locally Euclidean of the declared dimension. Every concrete Euclidean-subset example in this unit inherits the first two properties. The chart construction establishes the third.

  #sub[Local information has limits]
  Every small sphere patch resembles an open disk topologically. This does not make a whole sphere a plane. Compactness already distinguishes them. Likewise, local interval charts cannot tell you whether a one-dimensional manifold has one component or several.

  Topology is the first layer of our geometric description. Smooth compatibility will permit derivatives. A metric will specify lengths. We can now add these layers without leaving their roles implicit.

  #sub[Checkpoint]
  Explain why $z>0$ cuts out an open sphere patch and why $z>=0$ does not. State the coordinate image of the first patch. Then explain why a continuous inverse is needed before its coordinates can describe surface motion reliably.

  Further practice is available in Exercise Book Section W4.

  #panel([COMPUTER PRACTICE · LAB 1])[
    #text(size: 10.7pt)[Compare a valid point with an invalid ambient vector. The Boolean test checks the implemented sphere constraint with a numerical tolerance. Atlas coverage and continuity still require the arguments in this section.]
    #block[
      #set text(font: "DejaVu Sans Mono", size: 9.2pt)
      #raw("points = gs.array([[1., 0., 0.], [2., 0., 0.]])\nprint(sphere.belongs(points))\n# [True, False]", lang: "python", block: true)
    ]
    #text(size: 10.7pt)[See the Computer Book and the corresponding executed notebook.]
  ]

]
