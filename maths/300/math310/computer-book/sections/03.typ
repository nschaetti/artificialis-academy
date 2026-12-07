#import "../../../../../template/unit.typ": *
#import "../layout.typ": *
#let s = [CB3 / VELOCITIES, METRICS AND PATHS]
#start([Velocities, metrics and paths], number: "CB3")[
  Unit 1 writes a surface velocity as $r_u u'+r_v v'$. It is a vector in the surrounding space, attached to a point on the surface. Geomstats can test and measure such tangent vectors.

  On the unit sphere at point $p$, a tangent vector $v$ satisfies $p dot v=0$. The ambient vector $w$ can be projected to that tangent plane:
  $ v=w-(p dot w)p. $
  This removes the radial component when $norm(p)=1$.

  #code("03_measurements.py", "tangent", size: 9.2pt)
  #output[Projected tangent: [0. 3. 0.]    Tangent membership: True    Norm: 3.0]

  The same stored vector can be tangent at one base point and not another. Therefore the base point accompanies the vector in #raw("to_tangent"), #raw("is_tangent") and the metric call.

  #panel([COMPARE TWO PROJECTIONS])[
    Projecting a point to the sphere normalises a non-zero direction. Projecting an ambient vector to a tangent plane removes its radial component relative to a specified base point. Write the inputs and output of each operation.
  ]
]

#leaf(s, [The local metric from a chart Jacobian])[
  Let $J$ be the $3 times 2$ Jacobian of the stereographic inverse at a coordinate pair. A coordinate velocity $a in RR^2$ becomes the ambient tangent vector $J a in RR^3$. If $G$ represents the ambient inner product, the chart metric is
  $ g=J^T G J. $
  Then $a^T g a=(J a)^T G(J a)$ gives the same squared speed in either representation.

  #code("03_measurements.py", "pullback", size: 9.2pt)
  #output[Ambient metric shape: (3, 3)    Chart metric: approximately diag(2.32199546, 2.32199546)]

  The returned ambient metric matrix is $3 times 3$ for this extrinsic sphere representation. It acts on ambient components of tangent vectors. The chart matrix is $2 times 2$ and acts on coordinate velocities.

  #raw("north_jacobian") is our explicit derivative from Unit 1. Its columns are tangent vectors; the loop in the excerpt verifies both at the reconstructed point. The package supplies the metric operations, while the course code supplies this chosen chart.
]

#leaf(s, [Check a derivative numerically])[
  You can compare a derived Jacobian with central differences:
  $ D r(q)e_i approx (r(q+h e_i)-r(q-h e_i))/(2h). $
  This approximation uses coordinate points on either side of $q$. Both must remain inside the chart domain.

  #code("03_measurements.py", "jacobian_check", size: 9.2pt)
  #output[Jacobian discrepancy: approximately 1.1 × 10⁻¹⁰]

  The discrepancy is the largest absolute entrywise difference. For smooth functions, central-difference truncation error initially decreases like $h^2$. At sufficiently small steps, subtracting close floating-point numbers introduces rounding error.

  Test several step sizes. In Lab 3, values $10^(-2)$, $10^(-4)$ and $10^(-6)$ give decreasing discrepancies in the tested environment. This finite list does not guarantee that every further decrease improves the result.

  #sub[Use the right reference]
  The analytic Jacobian came from differentiating the actual chart formula. A finite-difference match checks this formula’s numerical implementation at selected points. It does not replace a proof of the derivative identity on the full domain.
]

#leaf(s, [The same velocity in two representations])[
  Choose coordinate velocity $(1,-2)$ at the coordinate pair $(0.5,0.25)$. Use the Jacobian to construct its surface velocity, then measure it in two ways.

  #code("03_measurements.py", "velocity")
  #output[Speed, two calculations: approximately 3.40734168 and 3.40734168]

  The first norm uses the sphere’s metric on a three-component tangent vector. The second uses the two-component velocity and the chart metric. Their agreement is the defining purpose of the pullback calculation.

  Repeat this at the stereographic origin and at $(1,0)$. At the origin the chart metric is $4I$, while at $(1,0)$ it is $I$. A coordinate unit vector therefore has surface speed $2$ in the first case and $1$ in the second.

  #example([An explicit calculation])[
    At $(u,v)=(0.5,0.25)$, $1+u^2+v^2=21/16$. The local squared-length multiplier is $4/(21/16)^2=1024/441$. The coordinate velocity has squared norm $5$. Thus squared surface speed is $5120/441$ and speed is $sqrt(5120/441)$, matching the numerical output.
  ]

  Direction and position both matter in a general metric. The round sphere’s stereographic metric happens to use the same scalar for every direction at a fixed position.
]

#leaf(s, [Convert angular velocities correctly])[
  Coordinate velocities transform as derivatives of their coordinate rules. Since polar angle equals $pi/2$ minus latitude, its derivative is the negative latitude rate. Azimuth rate equals longitude rate.

  #code("03_measurements.py", "latitude", size: 9.2pt)
  #output[Speed along latitude: 1.0]

  Unit 1’s coordinate velocity here is $(theta',lambda')=(2,0)$ at latitude $pi/3$. Geomstats receives $(beta',alpha')=(0,2)$ at polar angle $pi/6$.

  Its sphere speed is $cos(pi/3) times 2=1$. The conversion of the base point and the conversion of the velocity must follow the same convention.

  #panel([CHANGE THE EXPERIMENT])[
    Keep latitude $pi/3$, but use a northward unit latitude rate with zero longitude rate. The Geomstats rate pair becomes $(-1,0)$. Predict its ambient velocity and verify its norm is $1$.
  ]

  Near the poles, spherical angular coordinates lose regularity. Using a well-behaved ambient representation of the point does not make those particular angular coordinates a valid chart at the pole.
]

#leaf(s, [Route length and endpoint distance])[
  A path along latitude $pi/3$ from longitude $0$ to $pi/2$ has length
  $ L=cos(pi/3)pi/2=pi/4 approx 0.78539816. $
  The shortest sphere distance between its endpoints is about $0.72273425$. The latitude route is longer than the shortest connecting route.

  Sample the specified path at increasing resolutions. The ambient chord sum joins adjacent samples through the surrounding space. The sphere arc sum joins them by shortest sphere segments.

  #code("03_measurements.py", "length", size: 9.2pt)

  The exact route length is a reference computed from the velocity formula. Each segment method approaches it as the largest sampling gap tends to zero along this smooth curve. The one-shot endpoint distance answers a different question and does not change when you refine the samples.
]

#leaf(s, [Plot the convergence])[
  #diagram(image("../figures/03_measurements-length_plot.svg", width: 100%, alt: "Both chord-sum and sphere-arc-sum length errors decrease as the number of latitude segments increases."), [A refinement experiment from Lab 3, using the exact latitude length as the reference.])

  At 8 segments, the chord sum is about $0.78413712$ and the arc sum about $0.78445136$. At 128 segments they are about $0.78539324$ and $0.78539447$. Both approach $pi/4$ from below in this example.

  The arc sum is closer because each small sphere segment stays on the sphere, whereas an ambient chord cuts through space. Neither finite-resolution sum has to equal the length of the latitude curve exactly.

  #sub[An informative plot needs a reference]
  State the curve, angular interval, metric and exact target beside the plotted errors. A decreasing curve alone says little if its target quantity has been chosen incorrectly.

  #panel([SPECIAL CASE])[
    For a short great-circle arc, the adjacent sphere distances sum to the full arc length exactly up to floating-point error, provided the segments follow the same minimal arc without backtracking. Test the quarter-equator case in CB3.3.
  ]
]

#leaf(s, [Preview the geodesic API])[
  Geomstats packages several operations that later units will explain fully. On the round sphere, the logarithm at $p$ supplies an initial tangent vector towards a nearby or non-antipodal target $q$. The exponential follows that initial velocity for time one. A geodesic call returns a callable path.

  #code("03_measurements.py", "geodesic", size: 9.2pt)
  #output[Log vector: approximately [0, π/2, 0]    Path shape: (5, 3)]

  The norm of this log vector equals the distance $pi/2$. Evaluating the path at five times returns five stored sphere points. Its endpoints agree with $p$ and $q$.

  #raw("metric.exp") is a Riemannian exponential map. It takes a tangent vector and a base point, and returns a manifold point. Ordinary elementwise #raw("gs.exp") exponentiates array entries. Their signatures and meanings differ.

  These experiments introduce the API through a case whose exact curve is $(cos(pi t/2),sin(pi t/2),0)$. The theory of geodesic equations, local minimisation and the exponential map comes later in MATH310.
]

#leaf(s, [Exercises CB3.1–CB3.3])[
  #prompt([CB3.1], [Inspect two different metric matrices])[
    Compute the stereographic chart metric at $(0,0)$ and $(1,0)$ using the Jacobian and Geomstats inner products. Explain why the sphere object can return a $3 times 3$ matrix even though the manifold dimension is $2$.
  ]
  #prompt([CB3.2], [Try three derivative steps])[
    Recompute the central-difference Jacobian at $(0.5,0.25)$ using $h=10^(-2),10^(-4),10^(-6)$. Record the errors. Explain the two competing sources of error and why a single successful check is insufficient.
  ]
  #prompt([CB3.3], [Use an equatorial benchmark])[
    Sample the quarter-equator with 16 segments. Compare the ambient chord sum, sphere arc sum and endpoint distance. Derive which two should agree and why this equality need not hold on a latitude circle.
  ]

  #sub[What to retain]
  A tangent vector comes with a base point. A chart Jacobian converts its coordinate representation. The metric measures it. Integrating speed or refining segment sums measures a specified path. Endpoint distance chooses a shortest connection between two points.

  The corresponding cells and solution checks are in Lab 3.
  #check("cb3-solutions")
]

#leaf(s, [Worked answers])[
  #answer("cb3-solutions")
  #prompt([CB3.1], [Ambient components and local components])[
    At the stereographic origin the chart matrix is $4I_2$. At $(1,0)$ it is $I_2$. The extrinsic sphere metric acts on ambient three-component tangent vectors using $I_3$. The Jacobian transforms a coordinate pair to such a tangent vector, giving the $2 times 2$ matrix $J^T I_3 J$.
  ]
  #prompt([CB3.2], [Convergence at the chosen point])[
    In the tested environment the maximum errors are approximately $1.095 times 10^(-4)$, $1.095 times 10^(-8)$ and $7.03 times 10^(-11)$. The first two reflect the expected quadratic decrease in truncation error when the step drops by a factor of $100$. Eventually cancellation and rounding compete with this improvement. Repeat at other points and with analytic identities as additional checks.
  ]
  #prompt([CB3.3], [A minimal great-circle arc])[
    Each sphere segment spans $pi/32$ radians. Summing 16 such distances gives $pi/2$, agreeing with the endpoint distance. The ambient chord sum is $32sin(pi/64)$, slightly smaller than $pi/2$.

    The quarter-equator lies along a single shortest great-circle arc. A non-equatorial latitude segment bends away from that shortest connection, so its route length exceeds its endpoint distance. Refining a specified route preserves the route being measured instead of replacing it by the one-shot shortest connection.
  ]

  Later units will revisit these computations with the formal theory of tangent spaces, pullback metrics and geodesics.
]
