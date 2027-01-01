#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let ink = rgb("#583B83")
#let warm = rgb("#aa422c")
#let grey = rgb("#8c8695")
#h1[Arc length]

A cable must follow the inspection rail from Section 2. The tank has radius 2 m. The rail makes two complete turns while climbing 6 m. A technician measures the distance between the two ends and gets 6 m. Another measures twice the circumference and gets about 25.13 m. Would a 25.5 m cable reach?

#h2[Polygonal approximation]

Lay a piece of thread along a drawn curve. Pin it at the ends and pull it tight between the pins. It cuts across the bend. Add a pin on the curve and tighten the two pieces separately. Can the new total be shorter?

#let sketch(n) = block(width:42mm,height:42mm,{
  let p(t) = (5mm+30mm*calc.cos(t),33mm - 30mm*calc.sin(t))
  let point(i,k) = p(i*calc.pi/(2*k))
  for i in range(60) {
    place(line(start:point(i,60),end:point(i+1,60),stroke:ink+1.4pt))
  }
  for i in range(n) {
    place(line(start:point(i,n),end:point(i+1,n),stroke:warm+.9pt))
  }
  for i in range(n+1) {
    let q = point(i,n)
    place(dx:q.at(0) - .8mm,dy:q.at(1) - .8mm,circle(radius:.8mm,fill:warm))
  }
  place(bottom+center,text(size:9pt)[$n=#n$])
})
#align(center,grid(columns:3,gutter:3mm,sketch(1),sketch(2),sketch(4)))
#align(center,text(size:9pt)[The purple arc stays fixed. The orange chords join successive pins.])

Take a quarter circle of radius 2. Its known length is $pi$, so we can test our measuring method. The chord joining $(2,0)$ and $(0,2)$ has length $sqrt(8) approx 2.828$. It misses about a tenth of the arc.

#example("4.1",title:"Adding the middle pin",solution:[
  Each chord subtends angle $pi/4$ at the centre. Bisect the isosceles triangle formed by two radii and one chord. Half the chord has length $2 sin(pi/8)$, so the two chords together measure $8 sin(pi/8) approx 3.061$. The shortfall is now about $0.080$.
])[Divide the quarter circle into two equal arcs. How long is the broken line joining the three pins? Use radians.]

#activity("4.1")[With four equal arcs, what angle does each chord subtend? Find the total chord length and its shortfall from $pi$. Keep at least four decimal places until the final subtraction.]

#pagebreak(weak:true)
*What does it mean to refine a measurement?*

For a continuous curve $r$ on $[a,b]$, choose parameter values
$ P = (t_0,t_1,dots,t_n), quad a=t_0 < t_1 < dots < t_n=b. $
Such a list is a *partition*. Join consecutive points in parameter order, even when the curve crosses itself. The length of this polygonal path is
$ L(P)=sum_(i=1)^n norm(r(t_i)-r(t_(i-1))). $
Inserting a new point $B$ between successive points $A$ and $C$ replaces one chord by two. The triangle inequality gives
$ norm(C-A) <= norm(B-A)+norm(C-B). $
This answers the thread question. Keeping the old pins and adding new ones can only increase the estimate or leave it unchanged.

We define the *arc length* $L$ as the least upper bound of all these sums, written $L=sup_P L(P)$. If the sums are unbounded the length is infinite. A curve of finite length is called *rectifiable*. All the continuously differentiable curves we use on closed bounded intervals have finite length.

#example("4.2",title:"Sampling once per turn",solution:[
  The recorded points are $(2,0,0)$, $(2,0,3)$ and $(2,0,6)$. The sum is $3+3=6$ m. Both chords are vertical. Every sample is taken at the same stage of a revolution, so the data hide all the horizontal motion.
])[The technician adds a measurement halfway along the two-turn rail, after exactly one turn. What does the polygonal estimate become?]

#activity("4.2")[Record a position every half turn instead. How far apart are two successive points horizontally and vertically? Find the total of the four chord lengths. Does this settle whether 25.5 m is enough?]

#pagebreak(weak:true)
#h2[Integrating speed]

To replace the many chords by an integral, suppose $r$ has a continuous derivative on $[a,b]$. On a short interval of width $Delta t_i=t_i-t_(i-1)$, the linear approximation gives
$ r(t_i)-r(t_(i-1)) approx r'(t_(i-1)) Delta t_i. $
Taking lengths and adding gives a Riemann sum for the continuous function $norm(r'(t))$. This suggests the *arc length formula*
$ L=integral_a^b norm(r'(t)) dif t
  =integral_a^b sqrt(x'(t)^2+y'(t)^2+z'(t)^2) dif t. $
In the plane omit the last term. For a path with finitely many smooth pieces, calculate the length of each piece and add. When $t$ is time, the integrand is speed. For an angle it measures length per radian.

#example("4.3",title:"A speed that varies",solution:[
  Differentiate first. We get $r'(t)=(1-t^2,2t)$, so
  $ norm(r'(t)) &= sqrt((1-t^2)^2+4t^2) \
    &= sqrt((1+t^2)^2)=1+t^2. $
  The last equality uses $1+t^2>0$. Hence the length is
  $ integral_0^1 (1+t^2) dif t = 1+1/3=4/3. $
  The endpoint displacement is $(2/3,1)$, with length $sqrt(13)/3 approx 1.202$. The chord is shorter, as expected.
])[Find the length of $r(t)=(t-t^3/3,t^2)$ for $0 <= t <= 1$. Compare it with the distance between the endpoints.]

#activity("4.3")[Split the time interval in Example 4.3 at $t=1/2$. Find the distance travelled in each half. Explain which half should be longer before you integrate.]

*Watch the order of operations.* Integrating the velocity vector gives the displacement. Integrating its length gives the distance travelled. On a complete lap of a track the first quantity vanishes while the second is positive.

#pagebreak(weak:true)
*Why do the small errors add up to so little?*

The linear approximation explains where the formula comes from. A remaining question is whether the errors from many short chords could accumulate. We can bound their total without assuming that the velocity is constant anywhere.

Consider one interval $[p,q]$. The fundamental theorem of calculus, applied coordinate by coordinate, gives
$ r(q)-r(p)=integral_p^q r'(t) dif t. $
The length of a vector sum is at most the sum of the lengths. Applying this inequality to Riemann sums and passing to the limit gives
$ norm(r(q)-r(p)) <= integral_p^q norm(r'(t)) dif t. $
Adding over any partition proves that the integral is an upper bound.

For the other direction, suppose the velocity differs from $v_0=r'(p)$ by at most $epsilon$ on this interval. The speed is then at most $norm(v_0)+epsilon$. The displacement differs from $(q-p)v_0$ by the integral of $r'(t)-v_0$, whose length is at most $epsilon(q-p)$. Hence
$ integral_p^q norm(r'(t)) dif t &<= (norm(v_0)+epsilon)(q-p), \
  norm(r(q)-r(p)) &>= (norm(v_0)-epsilon)(q-p). $
Subtract. The gap is at most $2 epsilon(q-p)$. Since $r'$ is continuous on a closed bounded interval, it is uniformly continuous. For any $epsilon>0$ we can make every interval short enough for this estimate to hold. Their widths add to $b-a$, so the total gap is at most $2 epsilon(b-a)$. It can be made arbitrarily small. The least upper bound is therefore the integral.

#example("4.4",title:"A bound for a tracking experiment",solution:[
  Use $b-a=5$ s and $epsilon=0.02$ m/s. The total gap is at most $2(0.02)(5)=0.20$ m. The measured total of 12.40 m therefore places the length between 12.40 and 12.60 m.
])[Over 5 seconds, each interval's velocity stays within 0.02 m/s of its initial vector. The chords total 12.40 m. Bound the distance travelled.]

#activity("4.4")[For the same duration, what bound on velocity variation would guarantee a total gap of at most 5 cm? Would a bound on the change in speed alone suffice?]

#pagebreak(weak:true)
*Measuring the helical cable*

Return to the rail, using the angle $t$ in radians. The factor $3/(2 pi)$ converts one revolution into a rise of 3 m. We can calculate the cable length in space and check it by cutting open the cylinder along a vertical line.

#align(center,block(width:124mm,height:43mm,{
  let p=(8mm,33mm)
  let q=(62mm,20mm)
  let s=(116mm,7mm)
  place(dx:8mm,dy:7mm,rect(width:108mm,height:26mm,stroke:grey+.6pt,fill:rgb("#f6f3fa")))
  place(line(start:(62mm,7mm),end:(62mm,33mm),stroke:(paint:grey,dash:"dashed")))
  place(line(start:p,end:s,stroke:ink+1.6pt))
  for pt in (p,q,s) {place(dx:pt.at(0) - 1mm,dy:pt.at(1) - 1mm,circle(radius:1mm,fill:warm))}
  place(dx:3mm,dy:31mm,[$A$])
  place(dx:56mm,dy:13mm,[$B$])
  place(dx:118mm,dy:4mm,[$C$])
  place(dx:117mm,dy:19mm,text(size:9pt)[6 m])
  for x in (31mm,85mm) {place(dx:x,dy:35mm,[$4 pi$ m])}
}))
#align(center,text(size:9pt)[Two copies of the unrolled cylinder, one for each revolution.])

#example("4.5",title:"Would the cable reach?",solution:[
  Set $b=3/(2 pi)$. Differentiation gives $(-2 sin t,2 cos t,b)$, of constant length $sqrt(4+b^2)$. Thus
  $ L=integral_0^(4 pi) sqrt(4+b^2) dif t
  =4 pi sqrt(4+b^2)=sqrt((8 pi)^2+6^2). $
  In the diagram the horizontal span is twice the circumference. The rise is 6 m. Unrolling preserves lengths along the surface, so Pythagoras gives the same diagonal. The cable needs about 25.839 m along the rail. A 25.5 m cable falls short by about 34 cm, even before allowing for connections.
])[Find the length of $r(t)=(2 cos t,2 sin t,3t/(2 pi))$ for $0 <= t <= 4 pi$. Check it using the unrolled surface.]

#activity("4.5")[A second rail reaches the same height in three turns on the same tank. Predict how the length changes. Calculate it from the diagram extended to three panels, then check by changing the formula for $z(t)$ and the angle interval.]

#pagebreak(weak:true)
#h2[Reparametrisation and length]

Imagine installing the cable from the top down. We expect the length to be unchanged. To see how the integral handles the reversal, let $q(s)=r(phi(s))$, where the new clock $phi$ is continuously differentiable and runs monotonically through the whole original interval $[a,b]$ as $s$ goes from $c$ to $d$.

By the chain rule the length of the new path is
$ integral_c^d norm(q'(s)) dif s
  =integral_c^d norm(r'(phi(s))) abs(phi'(s)) dif s. $
If the clock increases, $abs(phi')=phi'$ and the substitution $t=phi(s)$ gives the original length. If it decreases, $abs(phi')=-phi'$ and the limits reverse. The two changes cancel.
$ -integral_b^a norm(r'(t)) dif t=integral_a^b norm(r'(t)) dif t. $
The absolute value matters. A backwards traversal contributes positive distance. The argument still works if the clock pauses, although the resulting parametrisation may fail to be regular.

#example("4.6",title:"Down the rail at a changing speed",solution:[
  The angle begins at $4 pi$ and ends at zero. Its derivative is $-8 pi s$, so the motion starts from rest and runs backwards. Put $K=sqrt(4+(3/(2 pi))^2)$. The speed with respect to $s$ is $8 pi s K$. The resulting length is
  $ integral_0^1 8 pi s K dif s=4 pi K. $
  This agrees with Example 4.5. Dropping the absolute value would have produced a negative answer.
])[Use $phi(s)=4 pi(1-s^2)$ on $[0,1]$ to traverse the helix of Example 4.5. Verify its length directly.]

#activity("4.6")[Use the increasing clock $phi(s)=2 pi(s+s^2)$ from Section 2. Verify the total length. What fraction of the cable has been covered by $s=1/2$? Compare with the descending motion at that instant.]

#pagebreak(weak:true)
*Length as a parameter*

For a regular curve the accumulated length
$ ell(t)=integral_a^t norm(r'(w)) dif w $
increases strictly because $ell'(t)=norm(r'(t))>0$. We can therefore label positions by distance along the path. Let $t=t(s)$ be the inverse of $s=ell(t)$. The inverse function rule gives
$ (dif t)/(dif s)=1/norm(r'(t(s))). $
For $q(s)=r(t(s))$, the chain rule now yields
$ q'(s)=r'(t(s))/norm(r'(t(s)))=T(t(s)). $
The derivative has length one. This is a *unit-speed parametrisation*. A step of one unit in $s$ covers one unit of arc length, even when the straight-line distance between the two positions is smaller.

#example("4.7",title:"Marking the cable by distance",solution:[
  The length per radian is the constant $K$ of Example 4.6. Hence $ell(t)=K t$ and $t=s/K$. Substitution gives the new curve.
  $ q(s)=(2 cos(s/K),2 sin(s/K),(3s)/(2 pi K)), quad 0 <= s <= 4 pi K. $
  At $s=pi K$ the angle is $pi$. The mark is at $(-2,0,3/2)$, half a turn from the start. Its distance along the cable is approximately 6.46 m.
])[Parametrise the ascending rail by distance from the bottom. Locate the mark one quarter of the way along the cable.]

#activity("4.7")[A pen travels along $p(t)=(t^2,0)$ on $[-1,1]$. Find the length by integrating its speed. Compare it with the trace of $q(s)=(s,0)$ on $[0,1]$. Which condition in the change-of-clock argument fails?]

*Counting repeated visits* A journey can cover a piece of its trace more than once. Arc length counts each traversal. For instance, an inspection robot that goes to the top and returns travels twice the length of the installed cable. Split the journey at each reversal before applying a monotone change of parameter.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]

- Join successive samples in parameter order. Adding pins while keeping the old ones cannot shorten the polygonal path.
- For a continuously differentiable curve, $L=integral_a^b norm(r'(t)) dif t$. For a piecewise smooth path, add the lengths of its pieces.
- A monotone change of clock covering the full interval preserves length in either direction. Retracing counts again.
- On a regular curve the accumulated length can itself serve as parameter. The resulting derivative is the unit tangent.

#h2(numbered:false)[Exercises]

#prompt("4.1")[A tracker records $(0,0)$, $(3,4)$ and $(6,0)$ in that order. Find the polygonal length and endpoint distance. A new reading $(1,2)$ is inserted between the first two. Find the increase. Can the exact length be deduced?]

#prompt("4.2")[For a semicircle of radius 3, derive the sum of $n$ equal chords. Use $lim_(x -> 0) sin(x)/x=1$ to find the limit. Check by integrating the speed of a parametrisation.]

#prompt("4.3")[Find the length of $r(t)=(2t, t^2, t^3/3)$ on $[0,2]$. Look for a perfect square after computing the squared speed.]

#prompt("4.4")[A road profile is $y=2x^(3/2)/3$ for $0 <= x <= 3$. Parametrise by $x$, derive the graph length integral and evaluate it. Check against the endpoint distance.]

#prompt("4.5")[A cable makes four turns around a cylinder of radius 1 m, rising 2 m per turn. Parametrise it from bottom to top and then from top to bottom. Verify both lengths and check by unrolling.]

#prompt("4.6")[A marker follows $(cos t,sin t)$ for $0 <= t <= 4 pi$. Compare the trace with that of a single lap. Find the distance travelled and the displacement. Explain why a monotone clock on a single lap cannot describe this motion.]

#prompt("4.7")[For $r(t)=(3 cos(2t),3 sin(2t),4t)$, $0 <= t <= pi$, find a unit-speed parametrisation and its interval. Check by differentiating.]

#prompt("4.8")[A robot follows $r(t)=(t,t^2)$ on $[0,1]$. For $n$ equal time intervals, use the error estimate from Example 4.4 to give a sufficient value of $n$ for a gap of at most 0.01. Is it necessarily the smallest possible value?]
