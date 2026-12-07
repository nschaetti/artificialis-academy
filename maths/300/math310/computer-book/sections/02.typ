#import "../../../../../template/unit.typ": *
#import "../layout.typ": *
#let s = [CB2 / COORDINATES AND CHARTS]
#start([Coordinates and charts], number: "CB2")[
  A sphere point can be stored as an ambient triple while also having a pair of local coordinates. The array’s shape alone does not tell you which coordinate system a pair represents. Declare its convention before converting.

  Unit 1 uses longitude $theta$ and latitude $lambda$, giving
  $ (cos lambda cos theta,cos lambda sin theta,sin lambda). $
  Geomstats 2.8.0’s spherical methods take *polar angle first* and *azimuth second*. If we call them $beta$ and $alpha$, the ambient point is
  $ (sin beta cos alpha,sin beta sin alpha,cos beta). $
  Thus $beta=pi/2-lambda$ and $alpha=theta$.

  #code("02_coordinates.py", "angles", size: 9.2pt)
  #output[Ambient point: [0.61237244 0.61237244 0.5]]

  Latitude $pi/6$ is positive, so height is $1/2$. Longitude $pi/4$ makes $x=y>0$. These qualitative checks catch a swapped order before a round-trip test could do so.

  In this book, the stored pair named #raw("angles") always follows Geomstats’ polar/azimuth order.
]

#leaf(s, [Round trips and coordinate seams])[
  Convert to spherical coordinates and reconstruct the ambient point:
  #code("02_coordinates.py", "roundtrip")

  The equality being tested is equality of the reconstructed point. Angular coordinates can differ by a full turn while representing that same point. Geomstats’ inverse returns its chosen principal-angle range.

  #code("02_coordinates.py", "seam", size: 9.2pt)
  #output[Input: [3.1 3.2]    Recovered: [3.1 −3.08318531]    Small circle distance: about 0.1]

  The second recovered angle differs from its input by $2pi$. The reconstructed circle point agrees. A small physical motion can therefore accompany a large jump in the displayed principal angle.

  These conversion routines are useful representations. Their pole and seam conventions do not by themselves supply a globally valid chart in the sense of Unit 1. Use overlapping local descriptions when your argument needs a smooth atlas.
]

#leaf(s, [Build the upper-hemisphere chart])[
  The upper graph inverse from Unit 1 is
  $ r(u,v)=(u,v,sqrt(1-u^2-v^2)), quad u^2+v^2<1. $
  The companion module #raw("charts.py") implements this formula as #raw("upper_inverse"). It is course-written Python, used alongside Geomstats’ membership and metric operations.

  #code("02_coordinates.py", "upper")
  #output[Upper-hemisphere point: [0.6 0. 0.8]]

  Open #raw("charts.py") and follow its four steps. Convert the input to a backend array. Sum the coordinate squares along the last axis. Reject values on or outside the boundary. Append the positive square root as the last component.

  The use of #raw("axis=-1") permits both one pair and a batch of pairs. The expression #raw("height[..., None]") adds a final singleton axis, allowing concatenation with the original two coordinates.

  #example([Trace the shapes])[
    For an input batch of shape $(N,2)$, squared radii have shape $(N,)$. Heights also have shape $(N,)$. Adding the singleton axis gives $(N,1)$, which concatenates with $(N,2)$ to make $(N,3)$.
  ]

  The routine’s domain check refers to the mathematical open disk. It rejects the equator even though equatorial points themselves belong to the sphere and can be described through other charts.
]

#leaf(s, [Stereographic coordinates in Python])[
  The north chart and its inverse are
  $ sigma_N (x,y,z)=(x/(1-z),y/(1-z)), $
  $ s_N (u,v)=1/(1+u^2+v^2)(2u,2v,u^2+v^2-1). $
  The inverse is defined for every finite plane pair. The forward map omits the north pole. Lab 2 applies the explicit functions in #raw("charts.py").

  #code("02_coordinates.py", "stereo", size: 9.2pt)
  #output[North and south coordinates: [3. 0.] [0.33333333 0.]]

  This starts from the upper-hemisphere point $(0.6,0,0.8)$. The three pairs $(0.6,0)$, $(3,0)$ and $(1/3,0)$ belong to three different coordinate systems for that same sphere point.

  The transition divides north coordinates by their squared radius. Its own domain omits the coordinate origin, which represents the south pole and therefore lies outside the south chart.

  #panel([CHECK THREE DISTINCT CLAIMS])[
    Check the reconstructed point, membership of that point, and equality between the two ways of obtaining the south coordinates. These tests inspect different stages of the calculation.
  ]
]

#leaf(s, [Vectorise the reconstruction])[
  The chart inverse also acts on batches:
  #code("02_coordinates.py", "chart_batch")
  #output[Coordinate batch: (3, 2)    Surface batch: (3, 3)]

  The whole plane is the coordinate image of the punctured sphere, so #raw("(0, 0)") is a valid input to #raw("north_inverse"). It reconstructs the south pole. A later call to #raw("transition") on that same pair would have a different domain and must reject it.

  #diagram(image("../figures/02_coordinates-chart_plot.svg", width: 100%, alt: "Horizontal plane coordinate lines are mapped to sphere curves, displayed in an x-z projection."), [The same coordinate samples displayed in the map plane and on the sphere. The surface view collapses the y-axis.])

  The right panel is a projected picture of the reconstructed surface curves. Distinct surface points may overlap in a two-dimensional display. Use the full stored triples to check identities and distances rather than inferring them from the projected drawing.
]

#leaf(s, [Domains are part of the computation])[
  #code("02_coordinates.py", "domains", size: 9.2pt)

  The three calls are expected to raise #raw("ValueError"). The first asks the north chart to describe its missing pole. The second asks the transition to operate at a coordinate outside the overlap. The third asks the upper graph inverse to include the boundary of its open disk.

  The small #raw("try") block makes the anticipated domain failure visible while allowing the rest of the lab to continue. If no exception is raised, the final assertion detects that the expected rejection did not occur.

  Near a stereographic pole, a valid denominator can be very small. The corresponding large coordinate magnitudes agree with the mathematical chart but make numerical round trips sensitive to rounding. Another chart offers a better-conditioned representation in that region.

  #sub[What a numerical check establishes]
  Successful round trips at selected points support the implementation of a derived formula. They do not establish continuity, smooth compatibility or coverage for every point. Unit 1 supplies the mathematical reasoning for those claims.

  #panel([PRACTICE])[
    Choose a sphere point near the north pole and compare the magnitudes of its north and south coordinates. Record the denominators and the reconstruction discrepancies. Explain your observations using the formula.
  ]
]

#leaf(s, [Exercises CB2.1–CB2.3])[
  #prompt([CB2.1], [Convert a southern point])[
    Convert latitude $-pi/6$ and longitude $3pi/2$ to Geomstats spherical input, then to an ambient sphere point. Predict the signs before running the cell.
  ]
  #prompt([CB2.2], [Two stereographic addresses])[
    For $(0,0.8,-0.6)$, compute both coordinate pairs. Verify the transition and reconstruct the point from its north coordinates. State which arrays have two and which have three components.
  ]
  #prompt([CB2.3], [The same input numbers, different domains])[
    Explain why #raw("north_inverse([0, 0])") is valid while #raw("transition([0, 0])") is rejected. Which point does the pair represent in the first map? What second chart is needed for the transition?
  ]

  #sub[Hints]
  Subtract latitude from $pi/2$ to obtain the polar angle. Use the two different denominators $1-z$ and $1+z$. For the last problem, draw the poles and label each chart’s omitted point.

  #sub[What to retain]
  Declare coordinate order, convert through explicit functions, and compare reconstructed points. Keep a local chart’s domain separate from the membership test of its resulting surface points.

  #check("cb2-solutions")
]

#leaf(s, [Worked answers])[
  #answer("cb2-solutions")
  #prompt([CB2.1], [Signs as a first check])[
    The polar angle is $pi/2-(-pi/6)=2pi/3$, so the input is $(2pi/3,3pi/2)$. The ambient point is $(0,-sqrt(3)/2,-1/2)$ to floating-point accuracy. A tiny numerical $x$ value such as $-1.6 times 10^(-16)$ is consistent with the exact zero.
  ]
  #prompt([CB2.2], [Check the overlap])[
    The north denominator is $1.6$, giving $(0,0.5)$. The south denominator is $0.4$, giving $(0,2)$. The squared north radius is $0.25$, so transition divides $0.5$ by $0.25$ to obtain $2$. Applying #raw("north_inverse") to $(0,0.5)$ returns $(0,0.8,-0.6)$.

    Coordinate pairs have shape $(2,)$. The stored sphere point has shape $(3,)$. The two coordinate pairs are addresses in different charts, despite sharing the same array shape.
  ]
  #prompt([CB2.3], [An inverse domain and a transition domain])[
    The north inverse sends $(0,0)$ to $S=(0,0,-1)$, which belongs to its punctured sphere. The transition then attempts to describe $S$ in the south chart. That chart omits $S$, so the second stage cannot be completed. The zero denominator in the transition records this geometric restriction.
  ]

  Lab 2’s final cells reproduce these answers. Keep the chart functions for later units; their derivatives will be useful again.
]
