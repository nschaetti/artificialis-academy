#import "../../../../../template/unit.typ": *
#import "../layout.typ": *
#let s = [CB4 / OTHER SPACES AND A FIRST ESTIMATOR]
#start([Other spaces and a first estimator], number: "CB4")[
  Geomstats’ pattern of “space plus metric plus data” extends beyond points written as vectors. A stored point can be a matrix. Its point shape then has two axes, and a batch introduces another leading axis.

  #code("04_spaces_and_statistics.py", "families", size: 9.2pt)
  #output[SPD: 3 (2, 2) True    SO(3): 3 (3, 3) True]

  A symmetric positive-definite $2 times 2$ matrix has three independent entries. The example’s leading principal entries and determinant are positive. It belongs to #raw("SPDMatrices(n=2)").

  A three-dimensional rotation matrix has nine stored entries and three local degrees of freedom. The example rotates the horizontal plane by $pi/2$ and leaves the vertical axis fixed. It is orthogonal and has determinant $1$.

  These spaces appear in the paper’s broader programme for manifold-valued data. Here they are a first tour of representations. Their metric choices, Lie-group structures and statistical applications receive fuller treatment as the corresponding course units develop.

  #panel([PREDICT THE BATCH SHAPE])[
    A batch of ten $3 times 3$ rotation matrices has shape $(10,3,3)$. The final two axes belong to one point; the first enumerates ten points.
  ]
]

#leaf(s, [Represent a projective line by a projector])[
  Unit 1 represents a real projective point as a line spanned by a non-zero vector. A unit vector $z$ and its negative span the same line. The orthogonal projector $P=z z^T$ records that line without choosing a sign.

  #code("04_spaces_and_statistics.py", "projective", size: 9.2pt)
  #output[Projective line dimension and storage: 1 (2, 2)    Projector: [[0.2, 0.4], [0.4, 0.8]]]

  The projector is symmetric, idempotent and has rank one. Idempotent means $P^2=P$: once a vector has been projected onto the line, projecting again changes nothing.

  Geomstats’ #raw("Grassmannian(n=2, p=1)") uses projectors as its stored points. The lowercase parameter #raw("p") here is the subspace dimension. It is unrelated to a particular point variable also commonly called $p$ in mathematics.

  #example([Recover the slope locally])[
    The line spanned by $(1,2)$ has slope $2$. Its projector has $P_(1 1)=1/5$ and $P_(2 1)=2/5$. Where $P_(1 1)!=0$, the ratio $P_(2 1)/P_(1 1)$ recovers the slope. The vertical line requires the other projective chart.
  ]

  The slope is a local coordinate. The matrix is a global stored representation of this type of point.
]

#leaf(s, [Represent a plane from its graph coefficients])[
  Unit 1 describes a plane by $z=a x+b y$. Its graph chart stores only the two coefficients. To give this plane to Geomstats, first form a matrix whose columns span it:
  $ B=mat(1,0;0,1;a,b). $
  The orthogonal projector onto its column space is $P=B(B^T B)^(-1)B^T$.

  #code("04_spaces_and_statistics.py", "plane_graph", size: 9.2pt)

  The resulting $3 times 3$ matrix is a point in #raw("Grassmannian(n=3, p=2)"). The columns of $B$ are linearly independent because their first two components form the identity, so $B^T B$ is invertible.

  The check #raw("plane_projector @ basis == basis"), tested approximately, means that vectors already in the plane are unchanged by projection. Membership also checks the representation required by the space.

  #sub[Change the basis, keep the plane]
  Replacing $B$ by $B A$ for an invertible $2 times 2$ matrix $A$ changes the spanning columns but leaves the orthogonal projector unchanged. This is the subspace-level analogue of changing a non-zero spanning vector for a line.

  The graph pair $(a,b)$ supplies an economical chart. The projector provides the package’s stored point. Neither representation should be silently substituted for the other in an API call.
]

#leaf(s, [A first Fréchet mean])[
  The ordinary average of two sphere points can leave the sphere. A *Fréchet mean* minimises the average squared metric distance to the data:
  $ F(m)=1/N sum_(i=1)^N d(m,p_i)^2, quad m in M. $
  This replaces the Euclidean squared-distance objective with the chosen manifold metric. The estimator searches over points of the manifold.

  #code("04_spaces_and_statistics.py", "mean", size: 9.2pt)
  #output[Ambient average: [0.5 0.5 0.]    Riemannian mean: approximately [0.70710678 0.70710678 0.]]

  The ambient average has norm $1/sqrt(2)$ and fails sphere membership. For two perpendicular points, the unique shorter great-circle midpoint is $(1,1,0)/sqrt(2)$. It lies at distance $pi/4$ from each datum.

  The estimator follows the familiar #raw("fit(data)") pattern and stores its result in #raw("estimate_"). The final underscore is part of the attribute name. This example introduces the learning module through a result whose answer you can derive independently.
]

#leaf(s, [Check the objective and avoid an accidental rule])[
  #code("04_spaces_and_statistics.py", "objectives")
  #output[Objective at endpoint: approximately 1.23370055    Objective at mean: approximately 0.61685028]

  At an endpoint, the two squared distances are $0$ and $(pi/2)^2$, so their average is $pi^2/8$. At the midpoint, both are $(pi/4)^2$, so their average is $pi^2/16$. The second is smaller.

  Normalising the ambient average gives the same answer in this symmetric two-point example. That coincidence does not establish a general formula for the intrinsic mean. CB4.3 supplies a three-point example where the two answers differ.

  Fréchet means may require numerical optimisation, and uniqueness depends on the metric, the space and the data configuration. We use points on a short spherical arc to keep the first experiment interpretable. Keep the objective value and a known geometric benchmark alongside the estimator output.

  #panel([WHAT THE PAPER MOTIVATES])[
    When observations belong to a manifold, its distances provide an objective that respects the geometric model. The package’s learning classes build on the same spaces and metrics used in the preceding labs.
  ]
]

#leaf(s, [Exercises CB4.1–CB4.3])[
  #prompt([CB4.1], [An invalid positive-definite matrix])[
    Test whether $mat(1,0;0,-1)$ belongs to the positive-definite matrix space. Explain the result using a vector whose quadratic form is negative.
  ]
  #prompt([CB4.2], [Rescale a projective representative])[
    Build projective-line projectors from $(2,4)$ and $(-3,-6)$. Compare them to the projector from $(1,2)$. Explain why positive and negative non-zero rescalings describe the same projective point.
  ]
  #prompt([CB4.3], [Separate two notions of mean])[
    Take equatorial sphere points at unwrapped angles $0$, $pi/6$ and $pi/2$. Fit a Fréchet mean. Compare its angle with the angle of the normalised ambient average. Derive the short-arc intrinsic mean by minimising the squared angular differences.
  ]

  #sub[Hints]
  For CB4.1 use the second coordinate vector. For CB4.2 normalise before forming the outer product. For CB4.3 the data lie on a common arc of length $pi/2$; use its angle coordinate for the squared-distance objective around the minimiser.

  #sub[What to retain]
  Stored representations can use more entries than the manifold dimension. A learning estimator obtains geometric meaning through its space and metric. Verify a first result with a case whose analytic answer you know.

  #check("cb4-solutions")
]

#leaf(s, [Worked answers])[
  #answer("cb4-solutions")
  #prompt([CB4.1], [Test the quadratic form])[
    The matrix is symmetric but not positive definite. For $e_2=(0,1)$, $e_2^T A e_2=-1<0$. Its membership result is False.
  ]
  #prompt([CB4.2], [The sign cancels])[
    Both scaled vectors normalise to one of $z=(1,2)/sqrt(5)$ and $-z$. Their outer products are identical because $(-z)(-z)^T=z z^T$. The resulting matrix is $mat(1/5,2/5;2/5,4/5)$.
  ]
  #prompt([CB4.3], [Minimise in an unwrapped coordinate])[
    On the short arc around the minimiser, the sphere distance between two equatorial points equals their absolute angular difference. The objective for candidate angle $alpha$ is
    $ 1/3 (alpha^2+(alpha-pi/6)^2+(alpha-pi/2)^2). $
    Differentiate to obtain $(2/3)(3alpha-2pi/3)$. Setting it to zero gives $alpha=2pi/9 approx 0.69813170$. The second derivative is $2>0$. The hemisphere symmetry and short-arc configuration select the corresponding equatorial mean in this example.

    The normalised ambient average has angle
    $ arctan((3/2)/(1+sqrt(3)/2)) approx 0.67708. $
    Its angle differs from $2pi/9$. The final cells in Lab 4 compare both constructions and check the estimator against the derived intrinsic answer.
  ]

  The project that follows returns these package operations to Unit 1’s coordinate and measurement questions.
]
