#import "../../../../../template/unit.typ": *
#import "../layout.typ": *
#let s = [03 / PARAMETRISED SURFACES]
#start([Parametrised surfaces], number: "3")[
  A surface described by two coordinates can sit in three-dimensional space. You can move in two independent directions while staying on it. Its surrounding dimension and its own dimension answer different questions.

  For the graph $z=h(x,y)$ over an open set $V subset RR^2$, the coordinate map and its inverse are
  $ phi(x,y,h(x,y))=(x,y), quad r(u,v)=(u,v,h(u,v)). $
  The coordinate image is $V$. The inverse is one-to-one because its first two components retain the inputs. When $h$ is smooth, it gives a smooth parametrised surface.

  #example([A bowl with a global chart])[
    Let $r(u,v)=(u,v,u^2+v^2)$ on $RR^2$. The point $(1,2,5)$ has coordinates $(1,2)$. A coordinate line with $v=0$ becomes the parabola $(u,0,u^2)$, while a coordinate circle $u^2+v^2=1$ becomes a horizontal circle at height $1$.
  ]

  You can draw the coordinate grid in the parameter plane, then use $r$ to carry each line onto the surface. Straight coordinate lines can become curved space paths.

  #activity([3A])[
    For the bowl, describe the image of the coordinate line $u=1$ and the image of the disk $u^2+v^2<1$. Is the latter image a flat disk?
  ]
]

#leaf(s, [The sphere as six graph patches])[
  The unit sphere obeys $x^2+y^2+z^2=1$. On its upper hemisphere $z>0$, solve for the positive square root:
  $ z=sqrt(1-x^2-y^2). $
  Projecting to the first two coordinates gives a chart with image the open disk $D=\{(u,v):u^2+v^2<1\}$. Its inverse is
  $ r(u,v)=(u,v,sqrt(1-u^2-v^2)). $

  #diagram(image("../figures/hemisphere.svg", width: 100%, alt: "An upper hemisphere grid projects to an open unit disk with its boundary excluded."), [The coordinate image omits the boundary because the surface patch omits the equator.])

  The lower hemisphere uses the negative square root. Four more charts arise by solving for positive or negative $x$ or $y$. Together these six hemispheres cover the sphere: every point has at least one non-zero coordinate, and that coordinate has a sign.

  #activity([3B])[
    Which of these hemisphere charts contain $(0,0,1)$? Which contain $(1/sqrt(3),1/sqrt(3),1/sqrt(3))$? Can a point on the equator still belong to some chart?
  ]

  The square-root derivative becomes large as the disk boundary is approached. A different hemisphere chart can remain regular near the corresponding equatorial point.
]

#leaf(s, [Latitude and longitude: useful and limited])[
  The familiar sphere parametrisation is
  $ r(theta,lambda)=(cos lambda cos theta,cos lambda sin theta,sin lambda). $
  Use $-pi<theta<pi$ and $-pi/2<lambda<pi/2$ for one injective patch. This omits the poles and a meridian seam.

  At the north pole, all longitudes give the same point. Differentiating in the longitude direction gives
  $ r_theta=(-cos lambda sin theta,cos lambda cos theta,0). $
  At $lambda=pi/2$, this vector is zero. The longitude coordinate has lost its ability to distinguish nearby motion at the pole.

  #example([A bad coordinate and a good surface])[
    Near the north pole, graph coordinates $(u,v)=(x,y)$ recover the point as $(u,v,sqrt(1-u^2-v^2))$. At $(u,v)=(0,0)$, its two coordinate derivatives are $(1,0,0)$ and $(0,1,0)$. Both directions remain available. The pole is an ordinary surface point.
  ]

  #activity([3C])[
    A navigation display shows longitude changing rapidly when a traveller passes very close to the north pole. Why does this observation alone give no bound on the traveller’s physical speed?
  ]

  A coordinate singularity is a failure of a description. To decide whether the surface itself has a singularity, try a different local description and test its regularity.
]

#leaf(s, [Differentiate the parametrisation])[
  Let $gamma(t)=r(u(t),v(t))$ be a surface path. The multivariable chain rule gives
  $ gamma'=r_u u'+r_v v'. $
  The two coordinate derivatives are the surface velocities produced by changing one coordinate while holding the other fixed. For a regular surface parametrisation, these two vectors are linearly independent.

  The factor $u'$ says how quickly the first coordinate changes. Multiplying it by $r_u$ gives the velocity contribution from that coordinate. For example, on the bowl at $(1,0)$ a coordinate rate $u'=2$ contributes $(2,0,4)$. If $v'=-1$, the other contribution is $(0,-1,0)$, so the full velocity is $(2,-1,4)$.

  Taking the squared norm and expanding the dot product gives
  $ norm(gamma')^2=E(u')^2+2F u'v'+G(v')^2, $
  where $E=r_u dot r_u$, $F=r_u dot r_v$ and $G=r_v dot r_v$. These coefficients form the matrix of the induced metric in this chart.

  #example([Slopes change the local ruler])[
    On the bowl, $r_u=(1,0,2u)$ and $r_v=(0,1,2v)$. Thus $E=1+4u^2$, $F=4u v$ and $G=1+4v^2$.

    At $(u,v)=(1,0)$, a path with coordinate velocity $(1,0)$ has squared speed $5$. A path with coordinate velocity $(0,1)$ has squared speed $1$. Equal coordinate steps do not generally have equal surface lengths.
  ]

  #activity([3D])[
    At the bowl’s origin, find $E,F,G$. What speed does a coordinate velocity $(3,4)$ produce there? Does this one-point calculation make the entire bowl flat?
  ]
]

#leaf(s, [Read the sphere’s local ruler])[
  Differentiate latitude-longitude coordinates:
  $ r_theta=(-cos lambda sin theta,cos lambda cos theta,0), $
  $ r_lambda=(-sin lambda cos theta,-sin lambda sin theta,cos lambda). $
  Their dot product is zero. Their squared lengths are $cos^2 lambda$ and $1$. Therefore a path on the unit sphere has speed
  $ sqrt(cos^2 lambda (theta')^2+(lambda')^2). $
  For radius $R$, multiply the speed by $R$.

  #example([Two routes along a grid])[
    Along a meridian, $theta$ is constant, so the speed is $abs(lambda')$. A change of latitude $Delta lambda$ along that meridian has length $abs(Delta lambda)$ on the unit sphere.

    Along a fixed latitude $lambda_0$, the speed is $cos lambda_0 abs(theta')$. The length of a monotone longitude interval is $cos lambda_0 abs(Delta theta)$.
  ]

  The expression often written $d s^2=cos^2 lambda d theta^2+d lambda^2$ abbreviates this velocity rule. It tells you how to square the length of an infinitesimal displacement. To obtain a finite path length, substitute the path derivatives, take the square root and integrate.

  #activity([3E])[
    At latitude $pi/3$, compare the speeds of coordinate velocities $(theta',lambda')=(2,0)$ and $(0,1)$. Explain why their coordinate speeds differ while their surface speeds agree.
  ]
]

#leaf(s, [End-of-section exercises])[
  #task([3.1], [A saddle graph])[
    For $r(u,v)=(u,v,u^2-v^2)$, find $r_u,r_v,E,F,G$. Evaluate the speed of coordinate velocity $(1,1)$ at $(u,v)=(1,1)$.
  ]
  #task([3.2], [Choose a sphere patch])[
    Near the point $(1,0,0)$, give a graph parametrisation using $(y,z)$ as coordinates. State the open coordinate domain and compute both coordinate derivatives at its origin.
  ]
  #task([3.3], [An overlapping graph description])[
    Work where $z>0$ and $x>0$ on the sphere. Starting with upper-hemisphere coordinates $(u,v)=(x,y)$, express the coordinates $(a,b)=(y,z)$ of the positive-$x$ chart. Give the domain of this transition.
  ]
  #task([3.4], [A helix on a cylinder])[
    For $r(u,v)=(cos u,sin u,v)$ and the path $u=t$, $v=2t$, compute speed and length for $0<=t<=pi$. Compare this with the direct path calculation in the readiness check.
  ]

  #panel([DRAW A TEST])[
    Sketch the sphere’s north pole and show two coordinate directions from the graph parametrisation. Explain why longitude is unavailable there.
  ]
  #endlink("s3-answers")
]

#leaf(s, [Feedback and worked answers])[
  #response("s3-answers")
  #task([3A–3C], [Coverage and singular coordinates])[
    *3A* The line becomes $(1,v,1+v^2)$, a parabola. The disk becomes the curved bowl region below height $1$. *3B* The north pole belongs only to $z>0$. The three positive-coordinate patches contain the second point. An equatorial point has non-zero $x$ or $y$ and belongs to a corresponding signed patch. *3C* Longitude steps correspond to progressively smaller ground distances near a pole, since their scale is $cos lambda$.
  ]
  #task([3D–3E], [Pointwise speed])[
    *3D* $E=G=1$, $F=0$, so the speed is $5$. This describes the metric at one point only. *3E* The first squared speed is $(1/4)4=1$ and the second is $1$. Longitude has half the length scale at that latitude.
  ]
  #task([3.1–3.2], [Derivatives on two graphs])[
    *3.1* $r_u=(1,0,2u)$, $r_v=(0,1,-2v)$, giving $E=1+4u^2$, $F=-4u v$, $G=1+4v^2$. At $(1,1)$ the squared speed is $5-8+5=2$. *3.2* Use $r(a,b)=(sqrt(1-a^2-b^2),a,b)$ on $a^2+b^2<1$. The derivatives at zero are $(0,1,0)$ and $(0,0,1)$.
  ]
  #task([3.3–3.4], [Transitions and paths])[
    *3.3* $(a,b)=(v,sqrt(1-u^2-v^2))$ on $u>0$, $u^2+v^2<1$. *3.4* The coordinate derivatives are orthonormal, so speed is $sqrt(1+4)=sqrt(5)$ and length is $pi sqrt(5)$. At the endpoint a different cylinder chart may be needed to cover a neighbourhood, while the path calculation itself remains valid.
  ]
]

#leaf(s, [What to retain])[
  #panel([A SURFACE THROUGH TWO PARAMETERS])[
    The inverse of a chart places coordinate points on a surface. Its derivative converts coordinate velocities into actual velocities. Dot products of those derivative vectors give the local measurement rule.
  ]

  A graph has a natural coordinate projection. A sphere can be covered by several graph patches. A parametrisation that repeats points or loses an independent derivative direction may fail to supply a chart even though it still traces part of the surface.

  #sub[Keep three dimensions distinct]
  The sphere’s points are written using three ambient components. Its chart uses two independent coordinates. A path on the sphere has one parameter. These numbers describe the embedding space, the surface and the path, respectively.

  #sub[A complete calculation to rehearse]
  Choose a parametrisation $r$. Differentiate to obtain $r_u$ and $r_v$. Specify a coordinate path $(u(t),v(t))$. Use the chain rule for its surface velocity. Finally use the dot product to obtain its speed. Check the same result by first substituting the path into $r$ and differentiating directly.

  The next section supplies the topology behind our repeated use of “open patch” and “continuous inverse”. This formal language will let us recognise a manifold without relying on a surrounding picture.

  Further practice is available in Exercise Book Section W3.

  #panel([COMPUTER PRACTICE · LAB 2])[
    #text(size: 10.7pt)[Use the course-written graph inverse from charts.py. Geomstats checks the resulting ambient point. Run this in the Lab 2 notebook or its labs directory.]
    #block[
      #set text(font: "DejaVu Sans Mono", size: 9.2pt)
      #raw("from charts import upper_inverse\npoint = upper_inverse(gs.array([0.6, 0.0]))\nprint(point)  # [0.6, 0.0, 0.8]\nprint(sphere.belongs(point))", lang: "python", block: true)
    ]
    #text(size: 10.7pt)[See the Computer Book and the corresponding executed notebook.]
  ]

]
