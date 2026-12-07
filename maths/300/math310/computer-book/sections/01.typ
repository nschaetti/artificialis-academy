#import "../../../../../template/unit.typ": *
#import "../layout.typ": *
#let s = [CB1 / THE BASIC WORKFLOW]
#start([The basic workflow], number: "CB1")[
  Geomstats organises computations around spaces and their metrics. A space object knows how its points are represented and how to check them. A metric object supplies measurements and geometric operations on that space.

  In the 2018 paper this architecture supports calculations on sphere-valued data, positive-definite matrices and transformations. We begin with the sphere because Unit 1 gives explicit formulas against which to test the software.

  #code("01_first_steps.py", "space")
  #output[Sphere dimension and stored shape: 2 (3,)    Plane dimension and stored shape: 2 (2,)]

  Both spaces have dimension two. A Euclidean plane point uses two stored coordinates. A point on the sphere uses three ambient components constrained by one equation. The object’s #raw("dim") records its manifold dimension, while #raw("shape") describes a single stored point.

  #panel([PREDICT BEFORE RUNNING])[
    If you stack ten sphere points, what should the array shape be? What should the membership checker return for that batch? Write the two shapes before opening Lab 1.
  ]

  The printed examples use the default round metric attached when #raw("Hypersphere(dim=2)") is constructed. The radius is one in these examples. Physical lengths on a radius-$R$ sphere are $R$ times the corresponding unit-sphere lengths.
]

#leaf(s, [Points and batches])[
  A *point shape* describes one mathematical object. A *batch shape* describes how many such objects you are processing. For sphere points, #raw("(3,)") stores one point and #raw("(N, 3)") stores a batch.

  #code("01_first_steps.py", "membership")
  #output[Point: True    Batch: [ True False]]

  The first row satisfies $x^2+y^2+z^2=1$. The second has squared radius $4$. The checker returns one Boolean per point. It preserves the batch axes and consumes the point axes.

  When a method accepts a single reference point and a batch of target points, broadcasting can repeat that reference across the batch. Lab 1 computes three distances from one reference point without an explicit loop.

  #example([Read the last axis])[
    An array with shape $(8,3)$ is eight points on $S^2$ in the default representation. A list of eight coordinate triples becomes a backend array using #raw("gs.array"). Stacking existing points uses #raw("gs.stack(points, axis=0)"). These operations organise data; they do not enforce the sphere constraint.
  ]

  #sub[Try it]
  Change the first point to $(0,0,-1)$ and the second to $(1,1,0)$. Predict the result from their squared norms, then verify it. The shape stays the same while membership changes.
]

#leaf(s, [Projection changes the input])[
  A point failing the sphere equation may be projected back to the sphere. For a non-zero ambient vector $x$, the sphere’s radial projection is $x/norm(x)$.

  #code("01_first_steps.py", "projection")
  #output[Projected: [1. 0. 0.]    Belongs after projection: True]

  Projection has discarded the vector’s radius and retained its direction. The vectors $(2,0,0)$, $(6,0,0)$ and $(1,0,0)$ share the same output. This is an operation that changes the point supplied to the function.

  A coordinate conversion has a different job: it gives a new description of the same surface point. Calling projection whenever an array fails a check can therefore change the intended data model. Ask whether the data are noisy directions, incorrect coordinates or points in a different space.

  #example([A measured direction])[
    A sensor returns $(3,4,0)$. Its norm is $5$, so the projected direction is $(3/5,4/5,0)$. If the original norm encoded signal magnitude, keep that magnitude separately before normalising.
  ]

  The origin has no preferred radial direction. We use non-zero vectors for projection throughout this book.

  #panel([EXPERIMENT])[
    Multiply a non-zero vector by two positive scalars and project both. Then use a negative scalar. Explain why the last result points to the opposite side of the sphere.
  ]
]

#leaf(s, [Generate data and inspect tolerances])[
  Random sampling provides test data. A fixed seed makes a computation repeatable within this environment, while explicit geometric checks tell you whether its output fits your assumptions.
  #code("01_first_steps.py", "batch", size: 9.2pt)

  The sample batch has shape $(5,3)$ and its membership result has shape $(5,)$. The fixed batch of coordinate-axis points provides a deterministic distance benchmark independent of sampling.

  #code("01_first_steps.py", "tolerance", size: 9.2pt)

  For the almost-unit vector, the squared-radius residual is about $2 times 10^(-7)$. A tolerance of $10^(-6)$ accepts this residual, while $10^(-10)$ rejects it. The method’s Boolean result includes the specified numerical tolerance.

  Write down the tolerance when it affects an interpretation. Floating-point arithmetic stores approximations, so checking #raw("gs.allclose") with a stated accuracy is more meaningful than requiring every analytically equal quantity to have identical bits.
]

#leaf(s, [A first measurement])[
  Two unit-sphere points can be joined by a surface route or by an ambient straight segment. Unit 1 computed both distances for a quarter-equator.

  #code("01_first_steps.py", "distance")
  #output[Surface distance: 1.5707963267948966    Chord length: 1.4142135623730951]

  Here #raw("sphere.metric.dist") uses the round sphere metric. The ordinary norm of the difference computes the chord length. They answer different questions about the same pair of endpoints.

  For unit vectors $p,q$, the spherical distance is $arccos(p dot q)$, with the numerical dot product clipped to $[-1,1]$ if computing it directly. The quarter-equator example has dot product zero and therefore angle $pi/2$.

  #sub[A numerical comparison]
  Moving the second point close to the first makes the two values close. For angular separation $alpha$, the unit-sphere chord length is $2sin(alpha/2)$ and the short great-circle distance is $alpha$. The approximation $sin x approx x$ explains their agreement for small separations.

  #panel([CONNECT TO UNIT 1])[
    Revisit the quarter-equator calculation in Course Text Section 1. Explain which line of Python corresponds to integrating speed along the sphere’s shortest connecting arc in this example.
  ]
]

#leaf(s, [Exercises CB1.1–CB1.3])[
  #prompt([CB1.1], [Extend a batch])[
    Add a valid point and an invalid point to the two-row batch in Lab 1. Predict the membership output, its shape and the new point-batch shape. Explain the meaning of each axis.
  ]
  #prompt([CB1.2], [Project a measured vector])[
    Project $(3,4,0)$ and $(6,8,0)$. State what information they share and what the operation discards. Predict what a negative multiple produces.
  ]
  #prompt([CB1.3], [Opposite points])[
    Compare sphere distance and chord length for $(1,0,0)$ and $(-1,0,0)$. How many shortest great-circle arcs can join them? Why should this case receive special attention before applying a logarithm map?
  ]

  #sub[Hints]
  Count rows for the batch. For projection, divide by the positive norm. For opposite points, draw several meridians connecting a pair of antipodal poles.

  #sub[What to retain]
  Instantiate a space, inspect its storage shape, supply backend arrays, check membership and choose the metric operation matching your question. Run the full Lab 1 script or notebook to reproduce the examples and its solution checks.

  #check("cb1-solutions")
]

#leaf(s, [Worked answers])[
  #answer("cb1-solutions")
  #prompt([CB1.1], [Four rows, four tests])[
    Add $(0,-1,0)$ and $(1,1,0)$. The point batch has shape $(4,3)$ and the Boolean result has shape $(4,)$. The expected result is #raw("[True, False, True, False]"). The last axis stores each ambient triple. The leading axis enumerates four points.
  ]
  #prompt([CB1.2], [Direction and magnitude])[
    The norms are $5$ and $10$. Both positive multiples project to $(0.6,0.8,0)$. Radius or magnitude has been removed. A negative multiple projects to $(-0.6,-0.8,0)$, the opposite direction. Projection therefore respects positive rescaling of a direction but distinguishes its orientation.
  ]
  #prompt([CB1.3], [A unique distance with many minimisers])[
    The sphere distance is $pi$ and the chord length is $2$. Every great circle through the two points contributes a semicircle of length $pi$, so the shortest route is not unique.

    A logarithm chooses an initial velocity for a shortest connecting geodesic in its regular domain. At an antipode that velocity has no unique geometric choice. The distance remains well-defined while a chosen logarithm becomes ambiguous. Lab 3 uses perpendicular endpoints, keeping the initial API experiment away from this ambiguity.
  ]

  #panel([AN OUTPUT IS AN OBSERVATION])[
    A printed Boolean or number should always be accompanied by the object represented, the metric used and the accuracy needed. These details let a computational result inform a geometric argument.
  ]
]
