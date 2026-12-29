#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let diagram(name) = image("figures/"+name+".svg",width:100%)
#with-margin-notes(enabled:true)[
#h1(new-page:false)[Parametric and Polar Curves]
#h2[Curves beyond explicit function graphs]

Imagine programming a cutter to make the circular opening in the window from Section 1. A drawing tells you where the rim lies. The machine also needs a starting point and a rule for moving along the rim. How much of that information does an equation contain?

A *locus* is the set of points satisfying a condition. The rim consists of points half a metre from $(0,1)$. By the distance formula its equation is $x^2+(y-1)^2=1/4$. An equation that relates the coordinates without solving for either one is called an *implicit equation*.

#diagram("branches")

The horizontal guide passes through the centre at $y=1$. The dashed line marks $x=1/4$.

#example("3.1",title:"Why the cutter needs two heights",solution:[
At $x=1/4$, $(y-1)^2=3/16$. Thus $y=1 plus.minus sqrt(3)/4$. One input would need two outputs. Solving for $y$ instead gives two branches
$ y=1+sqrt(1/4-x^2), quad y=1-sqrt(1/4-x^2). $
Both require $-1/2<=x<=1/2$. They meet at the extreme left and right. Each branch passes the vertical line test on its own.
])[Can one function $y=f(x)$ describe the entire rim? Test the vertical line shown on the left and find the domains of the two branches.]

#activity([3.1])[Try using $x$ as a function of $y$ instead. Write both branches and their common domain. At which heights do the branches meet?]

#pagebreak(weak:true)
#h3[Recognising conic sections]

A plane cutting a circular double cone can produce a circle, an ellipse, a parabola or a hyperbola. These curves are called *conic sections*. Their equations give clues about which coordinate, if either, makes a convenient input.

#align(center,table(columns:(1fr,1.5fr,1.5fr),inset:5pt,stroke:none,fill:(i,j)=>if j==0 or calc.even(j) {rgb("#e4eff9")},
[*Curve*],[*Example*],[*Useful feature*],
[Ellipse],[$x^2/9+y^2/4=1$],[Bounded in both directions],
[Parabola],[$y^2=4x$],[Opens to the right],
[Hyperbola],[$x^2/9-y^2/4=1$],[Two separate branches]))

A circle is an ellipse with equal semi-axes. A minus sign between the squared terms in the last row changes the geometry completely.

#example("3.2",title:"Reading the allowed coordinates",solution:[
For the ellipse, $y^2=4(1-x^2/9)$, so $|x|<=3$. For the hyperbola, $y^2=4(x^2/9-1)$, so $|x|>=3$. Both contain $(plus.minus 3,0)$. The ellipse joins these points above and below the axis. The hyperbola extends away from them with no points in the intervening vertical strip.
])[Compare the allowed $x$-values of the ellipse and hyperbola in the table. Which points do they share?]

#activity([3.2])[For $y^2=4x$, find the points with $x=1$. Then express $x$ as a single function of $y$. If $y$ increases from $-4$ to 4, describe the motion through the vertex.]

Choosing $y$ as input works for this sideways parabola. To trace the full rim of a circle with one continuous rule, introduce a third variable.

#pagebreak(weak:true)
#h2[Parametric descriptions]

A *parametrisation* gives two coordinate functions $x=x(t)$ and $y=y(t)$ on a stated interval. The parameter $t$ may represent time, an angle or simply a label. As $t$ increases, the point $P(t)=(x(t),y(t))$ traces the curve in a particular direction, its *orientation*.

#diagram("turn")

#example("3.3",title:"One circuit of the window opening",solution:[
Choose $x(t)=1/2 cos t$ and $y(t)=1+1/2 sin t$ for $0<=t<=2pi$. Then
$ x(t)^2+(y(t)-1)^2=1/4(cos^2 t+sin^2 t)=1/4. $
At $t=0,pi/2,pi,3pi/2,2pi$ we visit the right, top, left, bottom and right points in that order. The angle makes one full turn, so every point is reached and only the starting point is repeated.
])[Start at the rightmost point of the vent and trace it once anticlockwise. Check both the equation and the coverage.]

#activity([3.3])[Change just one sign to follow the clockwise arrows from the same starting point. Give the position at $t=pi/2$. What changes if the parameter now stops at $pi$?]

Substitution in the implicit equation proves that every generated point belongs to the locus. It cannot prove full coverage. Even a stationary point on the rim passes that test.

#pagebreak(weak:true)
#h3[Changing the clock]

Suppose the cutter turns through angle $u$ and we specify $u$ as a function of time $t$. Replacing $u$ by $u(t)$ in both coordinates changes the timing. The range and order of the angles determine which part of the rim is visited and how often.

#example("3.4",title:"Same track, different journeys",solution:[
On $0<=t<=1$, the first angle increases from 0 to $2pi$ at a constant rate. The second has the same range, but at $t=1/2$ it has reached only $pi/2$. The cutter is at the top while the first cutter is already at the left.

The third angle reaches $4pi$. It makes two complete turns and returns to the start halfway through. All three produce the same set of points.
])[In Example 3.3 replace the angle by $2pi t$, $2pi t^2$ and $4pi t$ in turn. Compare the paths on the time interval $[0,1]$.]

#activity([3.4])[Replace the angle by $u(t)=pi sin t$ on $[0,pi]$. Give the positions at the start, halfway through and at the end. Which part of the rim is traced twice?]

#panel([What elimination can hide])[
The equations $x=t^2$, $y=t^4$ imply $y=x^2$. Yet $x$ cannot be negative. For $-1<=t<=1$ only $0<=x<=1$ occurs, first in decreasing order and then in increasing order. Retain the interval when eliminating the parameter.
]

#pagebreak(weak:true)
#h2[Differentiation of parametric curves]

How steep is the cutter's path at an instant? Over a short interval the slope of the chord is $Delta y/Delta x$. Dividing numerator and denominator by $Delta t$ suggests the ratio of the coordinate derivatives.

More precisely, for continuously differentiable coordinates with $x'(t)!=0$, we can locally write $y=f(x)$. The chain rule gives $y'(t)=f'(x(t))x'(t)$, hence
$ (dif y)/(dif x)=y'(t)/x'(t). $
The vector $(x'(t),y'(t))$ points along the tangent when it is nonzero. When $t$ is time, it is the velocity, and its length $sqrt(x'(t)^2+y'(t)^2)$ is the speed.

#example("3.5",title:"Tangent direction and speed",solution:[
The point is $(1,2)$. The velocity is $(2t,3)$, giving $(2,3)$ at $t=1$. Thus the slope is $3/2$ and the tangent is
$ y-2=3/2(x-1). $
The speed is $sqrt(13)$ metres per second. The slope compares vertical and horizontal change. The speed compares distance travelled with elapsed time.
])[A tool moves according to $x=t^2$, $y=3t-1$, with metres and seconds as units. Find the tangent and speed at $t=1$.]

#activity([3.5])[Run the same path with $t=2s$, where $s$ is the new time. Find the velocity, speed and tangent slope at $s=1/2$. Which measurements change?]

The chain rule multiplies both velocity components by the new clock rate. As long as this rate is nonzero, it cancels from the slope.

#pagebreak(weak:true)
#h3[Horizontal and vertical tangents]

A nonzero velocity can point exactly along either axis. Check both components before dividing.

- If $y'=0$ and $x'!=0$, the tangent is horizontal.
- If $x'=0$ and $y'!=0$, the tangent is vertical. Its equation is $x=x(t)$ at the specified instant.

#example("3.6",title:"Four special points of an ellipse",solution:[
We have $x'=-3 sin t$ and $y'=2 cos t$. For a horizontal tangent, $cos t=0$ gives $pi/2$ and $3pi/2$. The points are $(0,2)$ and $(0,-2)$, with tangent lines $y=2$ and $y=-2$.

For a vertical tangent, $sin t=0$ gives 0 and $pi$. The points are $(3,0)$ and $(-3,0)$, with tangent lines $x=3$ and $x=-3$. At each of these four points the other derivative is nonzero.
])[Locate all horizontal and vertical tangents of $x=3 cos t$, $y=2 sin t$ for $0<=t<2pi$.]

#activity([3.6])[At $t=pi/4$ find the point and tangent slope on this ellipse. Check the slope independently by differentiating $x^2/9+y^2/4=1$ implicitly.]

#panel([A useful change of viewpoint])[
Near $(3,0)$ the ellipse has two heights for some nearby horizontal positions. Instead write $x=3sqrt(1-y^2/4)$. At $y=0$, $dif x/dif y=0$. The horizontal coordinate is momentarily stationary while the point moves vertically.
]

#pagebreak(weak:true)
#h3[When both derivatives vanish]

If $x'=y'=0$, the quotient gives $0/0$. The point may simply pause on a smooth path, or the path itself may have a sharp tip. Look at nearby points and the directions of secants through the point in question.

#diagram("cusp")

#example("3.7",title:"A pause and a cusp",solution:[
Both velocities vanish at 0. For $(t^3,t^3)$ every secant from the origin has slope 1. The point continues along the line $y=x$.

For $(t^2,t^3)$ the secant slope is $t^3/t^2=t$ for $t!=0$. Its limit is zero, so the tangent is $y=0$. Here $y^2=x^3$ and $x>=0$. The lower branch approaches the origin from the right and the upper branch leaves towards the right. The pointed turn is a *cusp*.
])[Compare $(t^3,t^3)$ with $(t^2,t^3)$ as $t$ passes through 0. Find the tangent in each case.]

#activity([3.7])[For $x=t^3$ and $y=t^2$, find the limiting tangent at the origin. Use the ratio $Delta x/Delta y$ and describe the two branches.]

#panel([A limit needs a check])[
If two approaches give different tangent lines there is no unique tangent there. A zero velocity by itself settles neither the existence nor the direction of a tangent.
]

#pagebreak(weak:true)
#h2[Polar coordinates]

Fix an origin $O$, called the *pole*, and take the positive horizontal axis as the polar axis. A polar pair $(r,theta)$ means turn through $theta$ from this axis and move a signed distance $r$ along that direction. We measure angles in radians, positive anticlockwise.

For $r>=0$, resolving the radius into horizontal and vertical components gives
$ x=r cos theta, quad y=r sin theta. $
Squaring and adding gives $r^2=x^2+y^2$. To recover an angle for a nonzero point, use both signs to determine the quadrant. The ratio $y/x$ alone cannot distinguish opposite directions.

#example("3.8",title:"Recovering the quadrant",solution:[
The radius is $sqrt(1+3)=2$. Thus $cos theta=-1/2$ and $sin theta=sqrt(3)/2$. The point lies in quadrant II, giving $theta=2pi/3$. Using only $arctan(-sqrt(3))$ would give $-pi/3$, pointing in the opposite direction.

Checking, $2 cos(2pi/3)=-1$ and $2 sin(2pi/3)=sqrt(3)$.
])[Write $(-1,sqrt(3))$ in polar coordinates with $r>=0$ and $0<=theta<2pi$. Convert back as a check.]

#activity([3.8])[Convert $(0,-3)$ and $(-2,-2)$ to polar coordinates in the same range. Which point makes the tangent ratio unusable? Give the angles too in the range $-pi<theta<=pi$.]

At the pole, $r=0$ works for every angle. A unique direction cannot be recovered there. Elsewhere a positive radius and a half-open interval of length $2pi$ select one representative.

#pagebreak(weak:true)
#h3[Negative radii and repeated descriptions]

With a negative radius, move backwards along the indicated direction. The dashed ray on the right shows the angle you face. The blue segment shows the displacement you actually make.

#diagram("radius")

#example("3.9",title:"Two ways to point to the same place",solution:[
The first pair gives $(-1,sqrt(3))$. For the second,
$ x=-2 cos(-pi/3)=-1, quad y=-2 sin(-pi/3)=sqrt(3). $
Reversing the radius has exactly compensated for turning the ray through half a revolution. A further whole revolution changes neither coordinate.
])[Compare the polar pairs $(2,2pi/3)$ and $(-2,-pi/3)$ by evaluating their Cartesian coordinates.]

#activity([3.9])[Find one representation of $(3,5pi/6)$ with a negative radius and an angle in $[0,2pi)$. Then give one with a positive radius and a negative angle. Verify both.]

For every integer $k$, the pairs
$ (r,theta), quad (r,theta+2k pi), quad (-r,theta+(2k+1)pi) $
represent the same point. This matters when sketching a polar curve. A negative value of the radial function can put a point in a different quadrant from the one suggested by the angle.


#pagebreak(weak:true)
#h2[Polar curves]

A rule $r=f(theta)$ gives the parametrisation $x=f(theta) cos theta$, $y=f(theta) sin theta$. Mark the zeros, sample a few angles and follow the points in order. Decide separately whether the path closes and whether it repeats.

#diagram("spiral")

#example("3.10",title:"Returning to a ray or to a point?",solution:[
For $r=2 cos theta$, multiplication by $r$ gives $x^2+y^2=2x$, or $(x-1)^2+y^2=1$. The pole belongs to the original curve. As $theta$ goes from $-pi/2$ to $pi/2$, the radius grows from 0 to 2 and falls to zero. The motion goes along the lower half and returns along the upper half.

For $r=theta$ at $0,2pi,4pi$, the points lie on the same ray at distances $0,2pi,4pi$. Each full turn adds $2pi$ to the radius. This is an Archimedean spiral.
])[Compare $r=2 cos theta$ on $[-pi/2,pi/2]$ with $r=theta$ on $[0,4pi]$. The two drawings use different scales.]

#activity([3.10])[Show that replacing $theta$ by $theta+pi$ on the circle leaves both Cartesian coordinates unchanged. How many times is the circle traced on $[0,2pi]$? Does the same argument work for the spiral?]

#pagebreak(weak:true)
#h3[Finding one petal of a rose]

Consider $r=2 cos(3theta)$. Start at $theta=0$, where $r=2$. To delimit the petal containing that tip, move in each angular direction until the radius first vanishes.

#diagram("rose")

#example("3.11",title:"Locating all three tips",solution:[
The adjacent zeros solve $3theta=plus.minus pi/2$. Thus the orange petal occupies $[-pi/6,pi/6]$. The radius is non-negative there and is unchanged by replacing $theta$ with $-theta$, giving reflection symmetry about the polar axis.

Adding $2pi/3$ to $theta$ adds $2pi$ inside the cosine. It rotates the petal without changing its shape. The tips therefore lie at angles $0,2pi/3,4pi/3$. Adding $pi$ reverses the sign of $r$ and reverses the ray, so the Cartesian point repeats. An interval of length $pi$ suffices for this rose.
])[Find the bounds of the right-hand petal and the directions of the other tips. Explain why a full turn of the angle is unnecessary.]

#activity([3.11])[At $theta=pi/3$ the radius is negative. Locate the point in Cartesian coordinates. Which tip is it? Then find a complete interval of length $pi$ beginning at the first zero of the orange petal and mark all intermediate zeros.]

Increasing the angle by a period of the radius function rotates the position vector through that angle. It need not return the moving point to the same location.

#pagebreak(weak:true)
#h3[Conics with a focus at the pole]

A second way to describe a conic uses a fixed point, the *focus*, and a fixed line, the *directrix*. The ratio of the distance to the focus to the distance to the line is the *eccentricity* $e>0$.

Put the focus at the pole and the line at $x=d>0$. On the side $x<d$, with $r>=0$, the distances are $r$ and $d-r cos theta$. Consequently
$ r=e(d-r cos theta), quad r=(e d)/(1+e cos theta). $
Use angles for which the denominator is positive. The cases $0<e<1$, $e=1$ and $e>1$ give an ellipse, a parabola and a hyperbola respectively. For the hyperbola this restriction describes one branch. The other side of the directrix requires the other sign for the distance.

#example("3.12",title:"Recovering a parabola",solution:[
Here $e=1$ and $d=2$. The equation $r+r cos theta=2$ gives $sqrt(x^2+y^2)=2-x$. Squaring yields
$ y^2=4-4x, quad x=1-y^2/4. $
All these points satisfy $x<=1$, so $2-x$ is positive and squaring added no solutions. The vertex is $(1,0)$. At $theta=pi$ the denominator vanishes, consistent with a curve extending arbitrarily far to the left.
])[Identify $r=2/(1+cos theta)$ and obtain its Cartesian equation. Check that squaring has preserved the locus.]

#activity([3.12])[For $r=3/(2+cos theta)$ identify $e$ and $d$. Find the two intercepts on the horizontal axis. Convert the equation to Cartesian form and verify that the locus is an ellipse.]

#pagebreak(weak:true)
#h2[Areas in polar coordinates]

To measure a region that extends from the pole to a continuous boundary $r=f(theta)>=0$, replace thin strips by narrow sectors. Choose an interval $[alpha,beta]$ of length at most $2pi$ so the interior is swept once.

#diagram("sectors")

A sector of radius $r$ and angle $Delta theta$ is the fraction $Delta theta/(2pi)$ of a disk. Its area is $1/2 r^2 Delta theta$. In each angular interval choose one sample radius. The sums lie between those using the minimum and maximum radii. By continuity these bounds approach the same limit as the largest angle shrinks.
$ A=lim_(max Delta theta_i ->0) sum_(i=1)^n 1/2 f(theta_i^*)^2 Delta theta_i
=1/2 integral_alpha^beta f(theta)^2 dif theta. $

#example("3.13",title:"Checking the factor of one half",solution:[
Use the single circuit in Example 3.10. Then
$ A=1/2 integral_(-pi/2)^(pi/2) 4cos^2 theta dif theta $
$ =integral_(-pi/2)^(pi/2) (1+cos(2theta)) dif theta=pi. $
This agrees with the disk of radius 1 centred at $(1,0)$. The blue sectors approximate this disk. Their outer edges approach the orange boundary.
])[Find the area enclosed by $r=2 cos theta$. Check it independently using Cartesian geometry.]

#activity([3.13])[What would the same integral give over $[0,2pi]$? Explain why squaring a negative radius cannot correct repeated tracing.]

#pagebreak(weak:true)
#h3[Choosing bounds before integrating]

A closed loop through the pole often begins and ends at consecutive zeros of $r$. Test an interior angle to identify which loop you are about to measure. For the rose, the right-hand petal is especially useful because its radius stays non-negative.

#example("3.14",title:"Area of a three-petalled rose",solution:[
On $[-pi/6,pi/6]$ the right-hand petal is swept once. Its area is
$ A_1=1/2 integral_(-pi/6)^(pi/6) 4cos^2(3theta) dif theta $
$ =integral_(-pi/6)^(pi/6) (1+cos(6theta)) dif theta=pi/3. $
The sine term in the antiderivative vanishes at both ends. The three congruent petals have disjoint interiors, so the total area is $3A_1=pi$. An integral over $[0,2pi]$ would count each petal twice.
])[Find the area of one petal of $r=2 cos(3theta)$ and the total area of the rose.]

#activity([3.14])[Find bounds for the petal of $r=2 sin(3theta)$ centred on $theta=pi/6$. Evaluate its area. Explain why a rotation could have predicted the answer.]

#panel([What closes a spiral region?])[
A spiral does not close by itself. For $r=theta$ from 0 to $2pi$, a segment on the positive horizontal axis joins the final point back to the pole. Each ray in the interior angular range then contributes exactly one radial interval. A second turn would overlap part of this first region if you continued measuring from the pole.
]

#pagebreak(weak:true)
#h3[Area between two polar curves]

On a ray where the region extends from $r_"in"$ to $r_"out"$ with $0<=r_"in"<=r_"out"$, subtract the smaller sector from the larger. As with washers in Section 2, the difference of squares matters.

#diagram("between")

#example("3.15",title:"Which side of the intersection?",solution:[
The positive radii agree when $2 cos theta=1$, at $theta=plus.minus pi/3$ in $[-pi,pi]$. Testing $theta=0$ gives $2>1$, so use the interval between these angles. By symmetry
$ A=1/2 integral_(-pi/3)^(pi/3) (4cos^2 theta-1) dif theta $
$ =integral_0^(pi/3) (1+2cos(2theta)) dif theta $
$ =pi/3+sqrt(3)/2. $
The result is below $pi$, the full blue disk area. We have retained only the part beyond the orange circle.
])[Find the area inside $r=2 cos theta$ and outside $r=1$. Both circles have radius 1 but their centres differ.]

#activity([3.15])[Find the area common to the two disks by subtraction. Check it by splitting the upper half at $pi/3$ and using the smaller outer radius on each interval.]

When looking for intersections, also test the pole separately. Two curves may pass through it at different parameter values.

#pagebreak(weak:true)
#h2(numbered:false)[Summary of Section 3]

#h3(numbered:false)[Separate the curve from the journey]

An implicit equation describes a set of points. A parametrisation gives an ordered journey through points. Check its interval, direction and repetitions. Eliminating the parameter can hide restrictions or repeated visits.

#diagram("turn")

For differentiable coordinates the velocity is $(x',y')$. If $x'!=0$, the slope is $y'/x'$. With $x'=0$ and $y'!=0$ the tangent is vertical. When both vanish, examine nearby secants.

#h3(numbered:false)[Follow the ray]

The polar point $(r,theta)$ has coordinates $(r cos theta,r sin theta)$. A negative radius reverses the ray. Record zeros, tips and symmetry before choosing the angular interval.

For each ray, identify the occupied distances. If each part is covered once and $0<=r_"in"<=r_"out"$, the area is
$ A=1/2 integral_alpha^beta (r_"out"^2-r_"in"^2) dif theta. $
Use radians. Split the integral wherever the boundary rule changes.

#panel([Looking ahead])[
A cutter travelling twice around the rim leaves the same opening but travels twice as far. To measure its journey we need a way to add short distances along a curve. Section 4 develops this idea using the coordinate derivatives.
]

#pagebreak(weak:true)
#h2(numbered:false)[Exercises for Section 3]

Sketch each path or region. Justify the parameter range, including any repeated points.
#set par(leading:0.46em)

#prompt([3.1])[Write the ellipse $4x^2+9y^2=36$ as two functions of $x$. Parametrise one clockwise circuit starting at the rightmost point.]

#prompt([3.2])[Eliminate $t$ from $x=t^2-1$, $y=2t$ on $[-2,1]$. Give the exact portion traced and its orientation.]

#prompt([3.3])[Compare $(cos t,sin t)$ and $(cos(3t),-sin(3t))$ on $[0,2pi]$. Give the directions, numbers of turns and speeds.]

#prompt([3.4])[Find the tangent and speed of $(t^2+1,t^3-3t)$ at $t=1$. Locate every vertical tangent for real $t$.]

#prompt([3.5])[The curve $(t^2-1,t^3-t)$ passes through the origin twice. Find both tangent lines and explain why one slope cannot describe the crossing.]

#prompt([3.6])[Convert the polar point $(-4,pi/6)$ to Cartesian coordinates. Give a positive-radius representation. Convert the Cartesian point $(1,-sqrt(3))$ to polar form too.]

#prompt([3.7])[Identify $r=4 sin theta$ in Cartesian coordinates. Find an interval for one circuit and calculate its area by sectors.]

#prompt([3.8])[For $r=theta/2$, $0<=theta<=2pi$, find the area enclosed by the spiral and the radial segment from its endpoint to the pole.]

#prompt([3.9])[For $r=3 cos(2theta)$ find the bounds and area of the right-hand petal. Locate all tips and deduce the total area.]

#prompt([3.10])[Classify $r=6/(2+3 cos theta)$ with $r>=0$. Identify the directrix and the allowed angles in $(-pi,pi]$. What happens near the limiting angles?]

#prompt([3.11])[Find the area inside $r=1+cos theta$ and outside $r=1$. Explain how you decide which angular interval contributes.]

#prompt([3.12])[A cutter follows $x=1/2 cos(2t)$, $y=1+1/2 sin(2t)$ for $0<=t<=2pi$. Find its speed, total distance travelled and the area of the opening. Explain the different roles of repeated tracing.]

]
