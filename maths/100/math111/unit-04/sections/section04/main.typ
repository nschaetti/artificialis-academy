#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let diagram(name) = image("figures/"+name+".svg",width:100%)
#with-margin-notes(enabled:true)[
#h1(new-page:false)[Arc Length and Surface Area]
#h2[Understanding arc length]

The cutter from Section 3 travels once around the circular vent of radius half a metre. It finishes exactly where it started. The operator needs to know how far the blade has travelled to estimate wear. What would a record of the starting and finishing positions tell us?

#diagram("travel")

The *displacement* is the final position minus the initial position. Its magnitude measures the straight-line separation of the endpoints. The *distance travelled* adds the lengths of all parts of the journey, including any repeated parts.

#example("4.1",title:"Two readings from one journey",solution:[
For the first quarter turn the cutter goes from $(1/2,1)$ to $(0,3/2)$. Its displacement is $(-1/2,1/2)$ metres, with magnitude $sqrt(2)/2$ metres. The blue arc measures one quarter of the circumference, or $pi/4$ metres.

After a full turn the displacement is $(0,0)$, while the distance is $2pi(1/2)=pi$ metres. Only the first calculation allows a movement in one direction to cancel a later movement in the opposite direction.
])[Compare the magnitude of the displacement with the distance travelled after a quarter turn and after a full turn.]

#activity([4.1])[The cutter travels from the rightmost point to the top along the short arc, returns by the same route and then makes a full turn. Find its displacement, the length of the distinct rim reached and its total distance travelled.]

#pagebreak(weak:true)
#h3[Measuring a curve with straight pieces]

Mark successive positions along the path and join consecutive marks by straight segments called *chords*. The resulting polygonal length is a lower bound on the distance travelled. Inserting another mark replaces one side of a triangle by the other two. By the triangle inequality this cannot shorten the sum.

#diagram("polygon")

#example("4.2",title:"Approaching the length of the rim",solution:[
Each chord subtends $2pi/n$ at the centre. Bisecting its isosceles triangle gives a half-chord of length $(1/2)sin(pi/n)$. The polygonal length in metres is therefore
$ L_n=n sin(pi/n)=pi (sin(pi/n))/(pi/n). $
For $n=4,8,16$ the lengths are approximately 2.8284, 3.0615 and 3.1214. Since $sin u/u -> 1$ as $u -> 0$, the limit is $pi$, the circumference.
])[Join $n$ equally spaced points around the vent and close the polygon. Derive the total length and find its limit.]

#activity([4.2])[Compare the errors for 8 and 16 chords using unrounded values. Estimate the error for 32 chords from their ratio, then check it. Is the ratio exact?]

For a continuous path, its length is the least upper bound of all such ordered polygonal lengths, provided they are bounded. For the piecewise smooth paths studied here, we can reach this value by letting the largest parameter step tend to zero. Adding many marks in just one corner would leave long chords elsewhere.

#pagebreak(weak:true)
#h2[Arc length of function graphs]

Let $y=f(x)$ have a continuous derivative on $[a,b]$. Partition the interval at $a=x_0<x_1<dots<x_n=b$. On a typical subinterval the chord has horizontal increment $Delta x_i>0$ and vertical increment $Delta y_i=f(x_i)-f(x_(i-1))$.

#diagram("chord")

Pythagoras gives the chord length. By the mean value theorem there is some $xi_i$ inside the interval with $(Delta y_i)/(Delta x_i)=f'(xi_i)$. Consequently
$ c_i=sqrt((Delta x_i)^2+(Delta y_i)^2)
= sqrt(1+f'(xi_i)^2) Delta x_i. $
Summing gives a Riemann sum. Its limit is the *arc length*
$ L=lim_(max Delta x_i ->0) sum_(i=1)^n c_i
=integral_a^b sqrt(1+f'(x)^2) dif x. $

#example("4.3",title:"Testing the formula on a straight line",solution:[
With $f'=-3/4$, the integrand is $sqrt(1+9/16)=5/4$. Integrating from 0 to 4 gives 5. A horizontal change of 4 and a drop of 3 give the same distance by Pythagoras. The negative slope contributes positively to length.
])[Find the length of $y=3-(3x)/4$ from $x=0$ to $x=4$ in two ways.]

#activity([4.3])[A student integrates $abs(f'(x))$ instead. What value does this give on the line above? Explain what it measures and give a graph where it produces zero despite positive length.]

#pagebreak(weak:true)
#h3[How much trim does the arch need?]

Return to the window with profile $y=4-x^2$ on $[-2,2]$. We want the length of the curved edge alone. The small length element $dif s=sqrt(1+4x^2) dif x$ shows why the same horizontal step needs more trim near the sides than near the top.

#example("4.4",title:"An exact length and a numerical check",solution:[
By symmetry and the substitution $u=2x$,
$ L=2 integral_0^2 sqrt(1+4x^2) dif x=integral_0^4 sqrt(1+u^2) dif u. $
Write the last integral as $I$. Integration by parts, differentiating the square root, gives
$ I=4sqrt(17)-integral_0^4 u^2/sqrt(1+u^2) dif u. $
Use $u^2=(1+u^2)-1$ to obtain
$ 2I=4sqrt(17)+integral_0^4 1/sqrt(1+u^2) dif u. $
The derivative of $ln(u+sqrt(1+u^2))$ is $1/sqrt(1+u^2)$. Hence
$ L=2sqrt(17)+1/2 ln(4+sqrt(17)) approx 9.293568 "m". $
As an independent check, composite Simpson estimates for the integral on $[0,4]$ with 4, 8 and 16 subintervals are 9.300402, 9.293669 and 9.293567 metres respectively.
])[Find the curved length exactly. Compare the result with numerical integration.]

#activity([4.4])[Use two chords through the top to bound the curved length from below. Reproduce the four-subinterval Simpson estimate. How much trim is needed for the entire outer boundary, including the sill, to the nearest centimetre?]

#pagebreak(weak:true)
#h2[Arc length of parametric curves]

A single function graph cannot follow the cutter all the way around the vent. For the path $P(t)=(x(t),y(t))$, let both coordinates have continuous derivatives on $[a,b]$. Each chord has length
$ c_i=sqrt(((Delta x_i)/(Delta t_i))^2+((Delta y_i)/(Delta t_i))^2) Delta t_i. $
The two difference quotients approach the coordinate velocities on short intervals. The mean value theorem may give different intermediate times for the two components. Continuity of both derivatives on the closed interval makes that difference in sampling immaterial in the limit.

Adding the chords and letting the largest time step shrink gives
$ L=integral_a^b sqrt(x'(t)^2+y'(t)^2) dif t=integral_a^b v(t) dif t. $
Here $v(t)$ is the speed. Choosing $x=t$ and $y=f(t)$ recovers the graph formula.

#example("4.5",title:"Changing the clock without changing the length",solution:[
The coordinates are $x=1/2 cos u$, $y=1+1/2 sin u$. By the chain rule the velocity is
$ 1/2 u'(t)(-sin u,cos u). $
The speed is $abs(u'(t))/2$. With $u=2pi t^2$ on $[0,1]$ this is $2pi t$, so $L=integral_0^1 2pi t dif t=pi$. The cutter starts at rest and speeds up, completing one circuit of length $pi$ metres.
])[Find the distance travelled around the vent when the angle is $u(t)=2pi t^2$ for $0<=t<=1$.]

#activity([4.5])[Try $u(t)=2pi(1-t)$ and then $u(t)=4pi t$ on the same interval. Compare speeds, distances and final displacements. Where does the absolute value matter?]

#pagebreak(weak:true)
#h3[Pauses, reversals and repeated arcs]

Suppose we run the cutter round the top half of the vent and back. Integrating angular velocity alone gives zero because the net angle change vanishes. Speed retains the contribution of the return trip.

#example("4.6",title:"Splitting an integral at the turning time",solution:[
From Example 4.5, $v(t)=pi/2 abs(cos t)$. The cosine changes sign at $pi/2$, so
$ L=pi/2 (integral_0^(pi/2) cos t dif t-integral_(pi/2)^pi cos t dif t) $
$ =pi/2 (1-(-1))=pi. $
The angle increases from 0 to $pi$ and then decreases to 0. Each half of the journey measures $pi/2$ metres. Only the upper semicircle is cut.
])[Use $u(t)=pi sin t$ from Activity 3.4 for $0<=t<=pi$. Find the distance and the distinct length cut.]

#activity([4.6])[For the cusp $(t^2,t^3)$ from Example 3.7, show that $v(t)=abs(t)sqrt(4+9t^2)$. Integrate on $[-1,1]$. Does the pause at zero cause either branch to be retraced?]

#panel([A test for a change of parameter])[
If $t=g(u)$, the new speed is $v(g(u)) abs(g'(u))$. A smooth monotone change covering the original interval once preserves length, even in reverse. If $g$ changes direction, split at the turns and check which arcs are counted again.
]

#pagebreak(weak:true)
#h2[Arc length of polar curves]

For $r=r(theta)$, use the angle in radians as the parameter. Write $r'=(dif r)/(dif theta)$. Differentiating both Cartesian coordinates gives
$ x'=r' cos theta-r sin theta, quad y'=r' sin theta+r cos theta. $
On squaring and adding, the two mixed terms cancel. Each pair of squared sine and cosine terms combines to give 1, leaving $x'^2+y'^2=(r')^2+r^2$. Thus
$ L=integral_alpha^beta sqrt(r(theta)^2+r'(theta)^2) dif theta. $
The two terms account for radial change and turning. A circle of constant radius $a>0$ gives $a(beta-alpha)$, as expected.

#diagram("polar")

#example("4.7",title:"The first radian of a spiral",solution:[
Here $r'=1$. The length is $integral_0^1 sqrt(theta^2+1) dif theta$. The calculation in Example 4.4 with upper limit 1 gives
$ L=1/2 (sqrt(2)+ln(1+sqrt(2))) approx 1.14779. $
The endpoint is one unit from the pole. The extra distance comes from turning while moving outwards.
])[Find the length of the initial part $0<=theta<=1$ of the spiral on the left.]

#activity([4.7])[Use the polar formula on $r=2 cos theta$ for $-pi/2<=theta<=pi/2$. Check against the Cartesian circle from Example 3.10. What would a full turn of the angle measure?]

#pagebreak(weak:true)
#h3[Removing a square root carefully]

The right-hand curve on the preceding page is a *cardioid*. It reaches the pole at $theta=pi$. The speed with respect to the angular parameter vanishes there. This gives a useful warning about simplifying a square root.

#example("4.8",title:"A complete cardioid",solution:[
With $r'=-sin theta$ we obtain
$ r^2+(r')^2=1+2cos theta+cos^2 theta+sin^2 theta $
$ =2+2cos theta=4cos^2(theta/2). $
The square root is $2abs(cos(theta/2))$. On $[0,pi]$ the cosine is non-negative. Reflection across the horizontal axis supplies the other half, so
$ L=2 integral_0^pi 2cos(theta/2) dif theta=8. $
If we dropped the absolute value on $[0,2pi]$, the two halves would cancel. A negative contribution to distance would signal the error.
])[Find the length of $r=1+cos theta$ on $[0,2pi]$. Explain why the curve is covered once.]

For $0<theta<pi$ the positive radius places the point above the axis. For $pi<theta<2pi$ it lies below. Distinct rays with positive radii give distinct points, and the pole occurs only once.

#activity([4.8])[Find the length of $r=a(1-cos theta)$ for $a>0$ on $[0,2pi]$. Locate the cusp. Explain your result by comparing the shape and scale with Example 4.8.]

#panel([Area or length?])[
A sector contributes approximately $1/2 r^2 Delta theta$ to area. An arc contributes approximately $sqrt(r^2+(r')^2) Delta theta$ to length. Doubling every radius quadruples the area but only doubles the length.
]

#pagebreak(weak:true)
#h2[Surfaces of revolution]

Rotate a short straight segment about a line in its plane, keeping the segment on one side of the axis. Its endpoints describe circles of radii $a$ and $b$. For $0<a<b$ and positive axial height, the surface is the sloping side of a truncated cone, or *frustum*.

#diagram("frustum")

#example("4.9",title:"Why the average circumference appears",solution:[
Extend the sloping sides to a common tip. Let $p$ and $q$ be the slant lengths from this tip to the small and large rims. Then $q-p=ell$ and $a q=b p$ by similarity.

A cone of slant length $q$ and base radius $b$ unrolls to a sector of radius $q$ and arc length $2pi b$. Its area is half their product, $pi b q$. Subtract the smaller cone to get
$ S=pi(b q-a p)=pi(a+b)(q-p)=pi(a+b)ell. $
The middle equality uses $a q=b p$. Thus the lateral area equals the mean of the two circumferences times the slant length.
])[Derive the lateral area of a frustum with slant length $ell$ and radii $a,b$. Omit both end disks.]

#activity([4.9])[A lampshade has radii 6 and 14 cm and axial height 15 cm. Find its slant length and the fabric area without seams. By what percentage would using the axial height underestimate the fabric area?]

#pagebreak(weak:true)
#h3[From a band to a smooth surface]

Replace a smooth profile by chords. Let $rho_i$ be the distance of endpoint $i$ from the axis, and $c_i$ the chord length. Each rotated chord contributes a band of area
$ 2pi ((rho_(i-1)+rho_i)/2)c_i. $
For equal radii this gives a cylinder band. If one radius is zero the band is a cone. As the chords shrink, the average radius approaches the local radius and the chord lengths provide the arc length sum. The limiting lateral area is
$ S=integral 2pi rho dif s
=2pi integral_a^b rho(t) sqrt(x'(t)^2+y'(t)^2) dif t. $
Use a piecewise smooth profile on one side of the axis that generates each surface patch once. Add end faces separately if required.

#example("4.10",title:"Closing a conical container",solution:[
The radius to the $x$-axis is $y=(3x)/4$. The slope is $3/4$, so $dif s=5/4 dif x$. The lateral area is
$ S=2pi integral_0^4 ((3x)/4)(5/4) dif x=15pi. $
The wide end has radius 3, hence closing it adds $9pi$, giving $24pi$ square units. The slant length is 5, so the cone formula gives the same lateral area $pi dot 3 dot 5$.
])[Rotate $y=(3x)/4$ on $[0,4]$ about the $x$-axis. How much area does the profile generate? What is the area after closing the open end?]

#activity([4.10])[Rotate the same segment about $y=-1$. Write the radius as a function of $x$. Calculate the lateral area by integration and check using the frustum formula.]

#pagebreak(weak:true)
#h3[Choosing the radius and the variable]

The window from Section 2 now forms the profile of a dome. We need the amount of sheet material for the curved roof. At $P=(1,3)$ the distances to the two possible axes are different. The length element along the arch stays the same.

#diagram("radii")

#example("4.11",title:"Covering the rotating window",solution:[
The right half $0<=x<=2$ generates the complete dome about the vertical axis. Its radius is $x$ and $dif s=sqrt(1+4x^2) dif x$. Therefore
$ S=2pi integral_0^2 x sqrt(1+4x^2) dif x. $
Putting $u=1+4x^2$ gives $dif u=8x dif x$, so
$ S=pi/4 integral_1^17 sqrt(u) dif u=pi/6 (17sqrt(17)-1) $
$ approx 36.177 "m"^2. $
The volume in Example 2.3 was $8pi$ cubic metres. That calculation added disks of thickness $dif y$. The roof calculation adds bands with slant width $dif s$.
])[Rotate the arch $y=4-x^2$ about the $y$-axis. Find the curved area, excluding the floor. Why use just half the arch?]

#activity([4.11])[Set up the same area using $x=sqrt(4-y)$ for $0<=y<=4$. Simplify the product of the radius and the length factor before evaluating. How should the endpoint $y=4$ be handled?]

#pagebreak(weak:true)
#h3[Choosing a smooth parameter]

A graph may have an unbounded derivative at an endpoint even when its length and surface area are finite. A well-chosen parameter can make both coordinate derivatives continuous there.

#example("4.12",title:"The area of a sphere",solution:[
Use the upper semicircle $x=a cos t$, $y=a sin t$, with $0<=t<=pi$. Its distance from the $x$-axis is $a sin t$ and the speed is
$ sqrt((-a sin t)^2+(a cos t)^2)=a. $
Each band contributes $2pi a^2 sin t dif t$. Integration gives
$ S=2pi a^2 integral_0^pi sin t dif t=4pi a^2. $
The endpoints generate points and require no end caps. Rotating the lower semicircle as well would cover the surface twice.
])[Derive the surface area of the sphere of radius $a>0$ without differentiating a square root at a vertical tangent.]

#activity([4.12])[For $0<h<=2a$, find the area of the spherical cap cut off by $x=a-h$ on the side containing $(a,0)$. Compare with the lateral area of a cylinder of radius $a$ and height $h$. Check the cases $h=a$ and $h=2a$.]

#panel([A material estimate])[
If a coating covers 5 square metres per litre, a sphere of radius 2 metres needs $16pi/5 approx 10.05$ litres for one uniform coat. If the coating comes in whole one-litre tins, this requires 11 tins even before allowing for losses.
]

#pagebreak(weak:true)
#h2(numbered:false)[Summary of Section 4]

#h3(numbered:false)[Start with the path]

Trace the curve in order. Decide whether you need the length of the geometric trace or all the distance travelled. A repeated arc adds to the journey. The displacement only depends on the endpoints.

For increasing integration variables the following length elements come from the Pythagorean theorem applied to short chords.

#align(center,table(columns:(1fr,1.25fr),stroke:none,inset:6pt,fill:(i,j)=>if j==0 or j==2 {rgb("#e4eff9")},
[*Description*],[*Length element*],
[$y=f(x)$],[$sqrt(1+f'(x)^2) dif x$],
[$x=x(t), y=y(t)$],[$sqrt(x'(t)^2+y'(t)^2) dif t$],
[$r=r(theta)$],[$sqrt(r^2+((dif r)/(dif theta))^2) dif theta$]))

Integrate $dif s$ over the required interval. Check that the result is at least the distance between the endpoints. When simplifying a square root, remember that $sqrt(u^2)=abs(u)$.

#h3(numbered:false)[Rotate a short segment]

#diagram("frustum")

A band of slant length $ell$ and radii $a,b$ has area $pi(a+b)ell$. In the limit use $dif S=2pi rho dif s$, with $rho$ the perpendicular distance to the axis. Count the surface once, check whether end faces are required and report square units.

In Section 5 we shall use the same length element to measure the mass of a wire whose density varies along its path.

#pagebreak(weak:true)
#h2(numbered:false)[Exercises for Section 4]

Identify the interval and the length element. State which parts of a surface you include.
#set par(leading:0.45em)

#prompt([4.1])[A robot follows three sides of a square of side 2 metres, then returns directly to its start. Find its distance and displacement. What length would a logger record if it sampled only the start, the opposite corner and the finish?]

#prompt([4.2])[For $y=x^2$ on $[0,2]$, compare the single chord with the two chords obtained by inserting $x=1$. Explain why both sums underestimate the length.]

#prompt([4.3])[Find the exact length of $y=2x^(3/2)/3$ on $[0,3]$. Compare it with the distance between the endpoints.]

#prompt([4.4])[For $y=ln(cos x)$ on $[0,pi/3]$, simplify the length integrand and evaluate it. Justify your choice of sign.]

#prompt([4.5])[Find the distance travelled by $(3t^2,2t^3)$ on $[-1,1]$. Does the curve retrace itself?]

#prompt([4.6])[A point follows $(2 cos t,2 sin t)$ from $t=0$ to $5pi/2$. Find the total distance, distinct trace length and magnitude of the displacement.]

#prompt([4.7])[Find the length of the logarithmic spiral $r=e^theta$ on $[0,ln 2]$. Compare it with the change in radius.]

#prompt([4.8])[Show that $r=3 sin theta$ traces a circle once on $[0,pi]$. Compute its length in polar coordinates and check geometrically.]

#prompt([4.9])[A straight segment joins $(0,2)$ to $(4,5)$. Rotate it about the $x$-axis. Find the lateral area and the total area including both disks.]

#prompt([4.10])[Rotate $y=x^2$ for $0<=x<=1$ about the $y$-axis. Find the curved area. Which disk would close the resulting bowl?]

#prompt([4.11])[Rotate $y=2x$ on $[0,2]$ about $x=3$ and then about $y=-1$. Compute the two lateral areas and explain their difference.]

#prompt([4.12])[A circle $(R+a cos t,a sin t)$ with $R>a>0$ rotates about the $y$-axis. Derive the area of the resulting torus. Why does one full circuit of the generating circle suffice?]

]
