#import "../../../../../template/unit.typ": *
#import "../layout.typ": *
#let s = [01 / MAPS AND MEASUREMENTS]
#start([Maps and measurements], number: "1")[
  Imagine laying a sheet of paper over a small region of a globe. To keep every distance unchanged you would need to avoid stretching, tearing and folding the sheet into overlapping layers. A small patch looks nearly flat, yet a finite patch carries geometric information that resists an exact flattening. What exactly would an “accurate map” have to preserve?

  Start with a sphere of radius $R$. A point on it can be represented by a vector $p=(x,y,z)$ satisfying $x^2+y^2+z^2=R^2$. A route is a curve $gamma(t)$ taking values on the sphere. A map takes each point in some region to a pair of numbers. Those numbers tell you where to mark the point on paper.

  #diagram(image("../figures/cover.svg", width: 100%, alt: "A latitude-longitude grid on a sphere and a rectangular plane grid."), [The grid records positions. Its spacing on the surface determines measurements.])

  You already know an everyday example of coordinates that require a scale. On a street map, one centimetre might represent one kilometre. On a curved world, the conversion can also depend on location and direction.

  #activity([1A])[
    Suppose equal changes of longitude are drawn as equal horizontal distances on paper. Should that spacing represent the same ground distance near the equator and near a pole? Explain using a latitude circle.
  ]
]

#leaf(s, [A position and its two descriptions])[
  Take a point $p$ on a surface $M$. Write $phi(p)=(u,v)$ for its coordinates in one map. Another map may give $psi(p)=(a,b)$. The surface point stays fixed while its numerical address changes.

  Think of temperature reported in Celsius and Fahrenheit. A number acquires meaning through a convention. Coordinates add a further complication because a convention may describe only part of the space.

  #example([Two plane maps])[
    On the plane, let $phi(x,y)=(x,y)$ and $psi(x,y)=(2x,y+x)$. A point with $phi$-coordinates $(1,3)$ has $psi$-coordinates $(2,4)$. Reconstructing the point from $(a,b)$ gives $x=a/2$ and $y=b-a/2$.

    A horizontal displacement $(Delta x,Delta y)=(1,0)$ becomes $(Delta a,Delta b)=(2,1)$. Its Euclidean length computed naively from the new numbers would be $sqrt(5)$, while its original physical length was $1$.
  ]

  The map is still perfectly useful for locating points. To measure with it, we also need the conversion rule. A smooth and invertible relabelling can stretch lengths or change angles.

  #activity([1B])[
    In these plane maps, which displacement in $(a,b)$ represents a unit vertical displacement in $(x,y)$? Does that direction happen to retain its ordinary numerical length?
  ]

  This example removes curvature from the picture. It shows that coordinate distortion can arise even on an ordinary flat plane.
]

#leaf(s, [Length comes from the velocity])[
  For a differentiable path in Euclidean space,
  $ gamma(t)=(x(t),y(t),z(t)), $
  its velocity is $gamma'(t)=(x'(t),y'(t),z'(t))$. Over a short time $h$, the displacement is approximately $h gamma'(t)$. Dividing its length by $abs(h)$ gives the speed $norm(gamma'(t))$. Add up the short distances by integration:
  $ L(gamma)=integral_a^b norm(gamma'(t)) dif t. $

  If the path stays on a sphere, the same formula measures the length of that surface route using the ambient Euclidean metric. We are adding lengths along the route, so this is different from taking the straight chord between its endpoints.

  #example([A quarter of the equator])[
    Put $gamma(t)=(R cos t,R sin t,0)$ for $0<=t<=pi/2$. Differentiate to obtain $gamma'=(-R sin t,R cos t,0)$. The squared speed is $R^2(sin^2 t+cos^2 t)=R^2$, so the speed is $R$. Hence $L=R pi/2$.

    The endpoint chord has length $R sqrt(2)$. For a unit sphere these numbers are approximately $1.571$ and $1.414$. The chord leaves the surface.
  ]

  #activity([1C])[
    Traverse the same quarter-equator by $eta(s)=(R cos(2s),R sin(2s),0)$ for $0<=s<=pi/4$. Compute its speed and length. Explain what changed.
  ]
]

#leaf(s, [Why longitude spacing changes])[
  Use latitude $lambda$ and longitude $theta$ on a sphere:
  $ r(theta,lambda)=R(cos lambda cos theta,cos lambda sin theta,sin lambda). $
  Hold $lambda$ fixed and vary $theta$. The derivative is
  $ r_theta=R(-cos lambda sin theta,cos lambda cos theta,0). $
  Its length is $R cos lambda$ when $-pi/2<lambda<pi/2$. A small longitude change $Delta theta$ therefore corresponds approximately to ground length $R cos lambda abs(Delta theta)$.

  #diagram(image("../figures/latitude.svg", width: 100%, alt: "Viewed from above, the equator has radius one and the 60-degree latitude circle has radius one half."), [At latitude $60$°, the latitude circle has half the equator’s radius.])

  A map that draws the same horizontal spacing at every latitude enlarges east-west distances near the poles relative to those near the equator. At latitude $60$°, one radian of longitude spans half the ground distance it spans at the equator.

  #example([Check a realistic scale])[
    Using $R=6371$ km, a one-degree change of longitude along the equator is $6371 pi/180 approx 111.2$ km. Along latitude $60$° it is about $55.6$ km. Angles in the derivative formulas are in radians.
  ]
]

#leaf(s, [Different promises a map can make])[
  A map can preserve different kinds of information. To say it preserves angles, compare angles between tangent directions meeting at one point. To say it preserves lengths of curves, compare each route’s length before and after applying the map. Preserving area is another separate requirement.

  #example([Uniform enlargement])[
    The plane map $F(u,v)=(3u,3v)$ multiplies every velocity by $3$. Path lengths are multiplied by $3$. For non-zero vectors $a,b$, the cosine of the angle after mapping is
    $ ((3a) dot (3b))/(norm(3a)norm(3b))=(a dot b)/(norm(a)norm(b)). $
    Angles are preserved. Areas are multiplied by $9$, because both independent directions are enlarged.
  ]

  A smooth local map preserving angles is called *conformal*. A local map preserving the metric, and therefore lengths of paths within its domain, is called a *local isometry*. Section 7 will make the metric calculation concrete.

  A cylinder provides an essential test of your intuition. Its visible bending in three-dimensional space can coexist with a length-preserving local unrolling. Thus a picture that “looks curved” does not settle whether its intrinsic measurements match those of a plane.

  #activity([1D])[
    The map $F(u,v)=(2u,v)$ preserves the angle between the coordinate axes. Test the angle between $(1,1)$ and $(1,-1)$. Is preserving one pair of angles enough?
  ]
]

#leaf(s, [End-of-section exercises])[
  #task([1.1], [Circle length and a change of pace])[
    For $gamma(t)=(a cos t,a sin t)$, with $a>0$ and $0<=t<=pi$, calculate the speed and length. Reparametrise the same route over $0<=s<=1$ and recompute.
  ]
  #task([1.2], [A latitude route])[
    On a sphere of radius $2$, follow latitude $pi/3$ from longitude $0$ to longitude $pi/2$. Find the route length. Compare with the same longitude interval along the equator.
  ]
  #task([1.3], [One map, two direction scales])[
    For $F(u,v)=(4u,2v)$, find the length multipliers for the horizontal and vertical directions and for the direction $(1,1)$. State which lengths in your calculation are input lengths and which are output lengths.
  ]
  #task([1.4], [Read a claim precisely])[
    A map preserves angles at each point but has a location-dependent scale. Could a route have the same length accidentally? Does that equality imply every route has its length preserved? Explain the logical distinction.
  ]

  #panel([WRITE A ONE-SENTENCE EXPLANATION])[
    Explain how a coordinate map can identify each point correctly and still give incorrect distances when used with the ordinary ruler formula.
  ]
  #endlink("s1-answers")
]

#leaf(s, [Feedback and worked answers])[
  #response("s1-answers")
  #task([1A–1B], [Coordinates and scale])[
    *1A* Latitude circles shrink towards the poles. Equal longitude changes span shorter ground routes there. *1B* A vertical unit displacement becomes $(0,1)$. Its numerical length is still $1$, although the horizontal direction was stretched and tilted.
  ]
  #task([1C–1D], [Length and angle tests])[
    *1C* The speed is $2R$ and the time interval has length $pi/4$, so the same length $R pi/2$ results. *1D* The original vectors are perpendicular. Their images are $(2,1)$ and $(2,-1)$, with dot product $3$ and norms $sqrt(5)$. The new cosine is $3/5$, so the new angle is not a right angle.
  ]
  #task([1.1–1.2], [Lengths of circular routes])[
    *1.1* Speed is $a$ and length $a pi$. Use $eta(s)=(a cos(pi s),a sin(pi s))$ on $[0,1]$. Its speed is $a pi$, giving length $a pi$. *1.2* The latitude radius is $2cos(pi/3)=1$. The route length is $pi/2$, compared with $pi$ on the equator.
  ]
  #task([1.3–1.4], [What preservation means])[
    *1.3* The multipliers are $4$ and $2$. The vector $(1,1)$ has input length $sqrt(2)$ and image length $sqrt(20)$, giving multiplier $sqrt(10)$. *1.4* A particular route can agree in length by coincidence or cancellation of enlargement and contraction. Preserving all routes is a statement about every sufficiently small direction at every point, which one equality cannot establish.
  ]
]

#leaf(s, [What to retain])[
  #panel([THREE QUESTIONS])[
    Where is the point? Which route does it follow? How is that route measured? Coordinates, paths and lengths supply the corresponding information.
  ]

  The derivative of a path gives its velocity. Its norm gives speed. Integrating speed gives path length. This calculation works for surface routes expressed in ambient coordinates, and later we will reproduce it entirely in local coordinates.

  Coordinates can alter numerical lengths and angles. Once you know the conversion, a distorted map remains useful for measurement. “Equal grid spacing” is a convention on the map, whose ground meaning must be calculated.

  #sub[Explain without symbols]
  Draw an equator and a latitude circle near a pole. Mark the same longitude difference on both. Use the two circle radii to explain the scale difference. Then draw a stretched square grid in a plane to show that coordinate distortion can arise without a curved surface.

  #sub[Before the next section]
  We have treated a coordinate map as a rule that assigns numbers. We now need to say where that rule is valid, how to recover a point, and why one rule often cannot cover an entire surface. A single formula without its domain can hide precisely the points where it stops being a useful coordinate system.

  Further practice is available in Exercise Book Section W1.

  #panel([COMPUTER PRACTICE · LAB 1])[
    #text(size: 10.7pt)[Reproduce the quarter-equator benchmark with the round sphere metric. Compare the result with the ambient chord length.]
    #block[
      #set text(font: "DejaVu Sans Mono", size: 9.2pt)
      #raw("p = gs.array([1., 0., 0.])\nq = gs.array([0., 1., 0.])\nprint(sphere.metric.dist(p, q))  # pi/2\nprint(gs.linalg.norm(q - p))     # sqrt(2)", lang: "python", block: true)
    ]
    #text(size: 10.7pt)[See the Computer Book and the corresponding executed notebook.]
  ]

]
