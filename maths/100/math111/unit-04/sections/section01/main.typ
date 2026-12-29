#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let diagram(name) = image("figures/"+name+".svg",width:100%)
#with-margin-notes(enabled:true)[
#h1(new-page:false)[Areas and Geometric Regions]
#h2[Understanding geometric integration]

Trace the boundary of the window with a finger. Starting at $(-2,0)$, follow the sill to $(2,0)$ and return along $y=4-x^2$. A vertical line through the window meets the sill first as you move upwards. Its length inside the glass is the height of the arch above the sill.

For a continuous height $h(x)>=0$ on $[a,b]$, a strip of width $Delta x_i$ has approximate area $h(x_i^*) Delta x_i$ for a sample point in that strip. The sum lies between the sums formed using the shortest and tallest heights in each strip. Continuity on the closed interval makes the gap between these bounds tend to zero as the largest width tends to zero. Hence
$ A=lim_(max Delta x_i -> 0) sum_(i=1)^n h(x_i^*) Delta x_i=integral_a^b h(x) dif x. $

#example("1.1",title:"How much glass stays in the frame?",solution:[
The four midpoint heights are $1.75,3.75,3.75,1.75$. Each width is one metre, giving $11 "m"^2$. For the exact area use the antiderivative $F(x)=4x-x^3/3$.
$ A=F(2)-F(-2)=16/3-(-16/3)=32/3. $
The estimate exceeds the true area by $1/3 "m"^2$. In each strip the tangent at the midpoint lies above the arch. Its linear slope contributes zero on average over the centred interval, so the midpoint rectangle has the same area as the region under that tangent.
])[Compare the four-strip estimate with the exact glass area. Explain the direction of the error.]

#activity([1.1])[Use just two midpoint strips. Find the error and compare it with the four-strip error. What fraction of the original rectangular sheet becomes offcuts?]

#pagebreak(weak:true)
#h3[Which coordinate changes from strip to strip?]

#diagram("direction")

Read the orange segments before writing an integral. On the left you hold $x$ fixed and travel upwards. To reach the next segment you move sideways, so the thickness is $dif x$. On the right you hold $y$ fixed and move from left to right. Now the thickness is $dif y$.

#example("1.2",title:"Turning the strips sideways",solution:[
At height $y$ the equation $x^2=4-y$ gives two endpoints, $-sqrt(4-y)$ and $sqrt(4-y)$. Their separation is $2sqrt(4-y)$. The lowest and highest levels are 0 and 4. Thus
$ A=integral_0^4 2sqrt(4-y) dif y
=2 integral_0^4 sqrt(u) dif u=32/3, $
where $u=4-y$ reverses the bounds. At $y=1$ the width is $2sqrt(3)$ metres, consistent with the right-hand drawing.
])[Compute the same area using horizontal strips.]

#activity([1.2])[For the triangle bounded by $x=0$, $y=0$ and $y=6-2x$, mark one strip in each direction. Set up and evaluate both integrals. Check using the base and height.]

#panel([A test for the bounds])[
Project the entire region onto the axis of integration. Its shadow gives the limits. Now draw a segment perpendicular to that axis. Its length supplies the integrand. A length times a length must give an area.
]

#pagebreak(weak:true)
#h2[Areas between curves]

Move the lower edge of a strip away from the axis. If its endpoints have ordinates $g(x)$ and $f(x)$ with $g(x)<=f(x)$, then the length is $f(x)-g(x)$. Adding the approximate areas $(f(x_i^*)-g(x_i^*))Delta x_i$ gives, in the limit,
$ A=integral_a^b (f(x)-g(x)) dif x. $
This works even when both endpoints are below the axis.

#diagram("lens")

#example("1.3",title:"Finding the limits from the curves",solution:[
The endpoints satisfy $x^2=2x$, or $x(x-2)=0$. Between 0 and 2 we have $2x-x^2=x(2-x)>0$. At $x=1$ the segment runs from 1 to 2. Thus
$ A=integral_0^2 (2x-x^2) dif x=4-8/3=4/3. $
The maximum height is 1, so the enclosing strip of width 2 and height 1 gives a useful upper bound of 2.
])[Find the area enclosed by $y=2x$ and $y=x^2$ using vertical strips.]

#activity([1.3])[Translate both curves down by 5. At $x=1$, give the two endpoint ordinates. Compute the new area and explain why taking absolute values of the ordinates before subtracting can give the wrong sign.]

#pagebreak(weak:true)
#h3[Measuring from left to right]

A horizontal segment starts at $x=L(y)$ and ends at $x=R(y)$. If there is just one segment at each level from $c$ to $d$, its width is $R(y)-L(y)$. Summing width times thickness and taking the limit gives
$ A=integral_c^d (R(y)-L(y)) dif y. $

#example("1.4",title:"Which square root belongs to the boundary?",solution:[
Our region has $0<=x<=2$, so only the positive branch of $x^2=y$ is relevant. At $y=2$ the line gives $x=1$ and the parabola gives $x=sqrt(2)$. Throughout $0<=y<=4$, $y/2<=sqrt(y)$ because $y^2<=4y$. Therefore
$ A=integral_0^4 (sqrt(y)-y/2) dif y=16/3-4=4/3. $
Using both roots would include points to the left of the line, outside the region.
])[Revisit Example 1.3 with horizontal strips. Explain why the negative root is excluded.]

#activity([1.4])[Sketch $x=y^2$ and $x=y+2$. Find their intersections and the horizontal width at $y=0$. Use horizontal strips to calculate the enclosed area.]

#panel([Choosing a direction before calculating])[
In Activity 1.4, a vertical strip at $x=1/4$ begins on the lower branch of the parabola. At $x=3$ it begins on the line. Locate the change on your sketch. One horizontal integral saves the work of following this change.
]

#pagebreak(weak:true)
#h2[Regions requiring several integrals]

At an intersection a strip may shrink to zero and then grow again with its endpoints reversed. To see what an integral of a single difference would measure, compare the two pictures.

#diagram("lobes")

#example("1.5",title:"Two lobes and a zero integral",solution:[
Solve $x^3=x$ to get $-1,0,1$. On $(-1,0)$ the cubic is higher, as $(-1/2)^3=-1/8>-1/2$. On $(0,1)$ the line is higher. Thus
$ A=integral_(-1)^0(x^3-x) dif x+integral_0^1(x-x^3) dif x
=1/4+1/4=1/2. $
The signed integral of $x-x^3$ gives $-1/4+1/4=0$. Taking its absolute value afterwards cannot recover the lost area.
])[Find the combined area between $y=x$ and $y=x^3$ on $[-1,1]$. Why does one signed integral give zero?]

#activity([1.5])[Find the area between $y=x^2$ and $y=1$ on $[-2,2]$. Calculate the signed integral of $1-x^2$ too. Which parts does it count negatively?]

An intersection is a candidate for a split. For $y=x^2$ and $y=0$ the curves touch at 0 and keep their order. Test the order on both sides before introducing extra integrals.

#pagebreak(weak:true)
#h3[When a different curve takes over]

Suppose a roof must lie below both $y=x$ and $y=3-2x$, and above the floor $y=0$. Its upper edge is the *lower* of the two lines. Try shading the points satisfying all three inequalities before choosing limits.

#example("1.6",title:"A roof with two slopes",solution:[
The lines meet at $(1,1)$. Their intercepts with the floor are 0 and $3/2$. The roof follows $x$ up to the ridge, then $3-2x$ down to the floor. Its area is
$ integral_0^1 x dif x + integral_1^(3/2) (3-2x) dif x=1/2+1/4=3/4. $
Horizontal strips run from $x=y$ to $x=(3-y)/2$. Hence
$ integral_0^1 ((3-y)/2-y) dif y=3/4. $
Both agree with the triangle formula, half the base times the height.
])[Compute the area under the roof in two ways.]

#activity([1.6])[A region satisfies $0<=y<=x$ and $y<=4-x^2$, with $x>=0$. Find the positive switching point $s$. Set up the two vertical integrals and one horizontal integral. Show that they agree without rounding $s$.]

#panel([What if a line meets two separate pieces?])[
Imagine taking a bite out of the middle of a strip. Measuring from its first to its last endpoint would include the missing part. Add the lengths of the surviving segments or subtract the gap from the full length. We shall use this idea for a circular opening.
]

#pagebreak(weak:true)
#h2[Geometric symmetry]

Fold the window along the vertical line through its highest point. The two halves coincide. Algebraically, replacing $x$ by $-x$ leaves both the sill and the arch unchanged, and the interval is centred at zero.

More generally, let $w(x)$ be the total length of glass on a vertical line. If $w(-x)=w(x)$ on $[-a,a]$, substitute $u=-x$ in the left half. Then
$ integral_(-a)^0 w(x) dif x=integral_0^a w(-u) dif u=integral_0^a w(u) dif u. $
So we may double the right half. Equal lengths suffice even if the segments lie at different heights.

#example("1.7",title:"A symmetry that is easy to miss",solution:[
The curves meet where $x^2=4$, giving $x=plus.minus 2$. Reflection in the vertical axis changes the sloping line. But the strip height is
$ (x+4)-(x^2+x)=4-x^2. $
At $x=-1$ the strip runs from 0 to 3 and at $x=1$ from 2 to 5. Both have length 3. Consequently
$ A=2 integral_0^2(4-x^2) dif x=32/3. $
Every strip of the original window has moved vertically by $x$, preserving its length.
])[Can we double the right half of the area enclosed by $y=x+4$ and $y=x^2+x$?]

#activity([1.7])[Consider $y=4-x^2$ above the sill $y=0$ on $[-1,2]$. A student doubles the integral from 0 to 2. Identify the extra piece and compute the correct area.]

#pagebreak(weak:true)
#h3[Finding the right centre]

Symmetry may be hidden by the choice of origin. To test a proposed centre $c$, compare $w(c-t)$ with $w(c+t)$ and check that the range of $t$ is the same on both sides.

#example("1.8",title:"Moving the origin to the centre of an arch",solution:[
Completing the square gives $6x-x^2=9-(x-3)^2$. The roots are 0 and 6, equally far from 3. At $3-t$ and $3+t$ the height is $9-t^2$. With $t=x-3$,
$ A=2 integral_0^3(9-t^2) dif t=2(27-9)=36. $
The bounding rectangle has area $6 dot 9=54$. The arch fills two thirds of it, just as in Example 1.1.
])[Find the area between $y=6x-x^2$ and the horizontal axis using symmetry.]

#activity([1.8])[The graph $y=5+4x-x^2$ encloses a region with the horizontal axis. Find the symmetry line and both intercepts. Does the area change from Example 1.8? Explain geometrically.]

#panel([A prediction to test])[
A short wide arch and a tall narrow arch both seem to occupy two thirds of their bounding rectangles. Is that fraction a consequence of symmetry alone? A triangular roof is symmetric when its slopes have equal magnitude, yet it fills only half its rectangle. Look for the role of the quadratic term.
]

#pagebreak(weak:true)
#h2[Applications]
#h3[Designing a parabolic opening]

Let $b>0$ denote the full span and $H>0$ the central height. With the origin at the centre of the base, a symmetric parabolic arch has equation $y=H-k x^2$. At either end $x=plus.minus b/2$, so $0=H-k b^2/4$. Thus $k=4H/b^2$.

#example("1.9",title:"One formula for every span",solution:[
Set $u=2x/b$. The right half now corresponds to $0<=u<=1$, with $dif x=(b/2) dif u$. Hence
$ A=2 integral_0^(b/2) H(1-4x^2/b^2) dif x $
$ =b H integral_0^1(1-u^2) dif u=b H(1-1/3)=2/3 b H. $
The factor $b H$ contains the dimensions. The integral measures the fraction occupied by the arch. For $b=4$ and $H=4$ we recover $32/3$ square metres.
])[Prove the two-thirds rule for an arbitrary parabolic arch.]

#activity([1.9])[A parabolic entrance must provide $18 "m"^2$ of open area across a span of $6 "m"$. Find its height and write an equation for its profile. How much clearance is there two metres from the centre?]

The substitution measures horizontal position in units of the half-span. It also lets us compare openings of different shapes with identical dimensions. For a half ellipse the corresponding height fraction will be $sqrt(1-u^2)$, which is larger than $1-u^2$ for $0<u<1$.

#pagebreak(weak:true)
#h3[Circles and ellipses]

In the first quadrant of $x^2/a^2+y^2/b^2=1$ with $a,b>0$, the upper boundary is $y=b sqrt(1-x^2/a^2)$. Here $a$ and $b$ are the horizontal and vertical *semi-axes*. The full widths are $2a$ and $2b$.

#example("1.10",title:"Deriving the ellipse area",solution:[
Both coordinate reflections preserve the equation, so four quadrants contribute equally. Put $x=a sin theta$, with $0<=theta<=pi/2$. Then $dif x=a cos theta dif theta$ and the square root equals $cos theta$ since this cosine is non-negative.
$ A=4 integral_0^a b sqrt(1-x^2/a^2) dif x $
$ =4a b integral_0^(pi/2) cos^2 theta dif theta $
$ =2a b integral_0^(pi/2) (1+cos(2theta)) dif theta=pi a b. $
For $a=b=r$ this gives $pi r^2$. The calculation did not assume a formula for the area of a circle.
])[Use trigonometric substitution to calculate the area of the full ellipse. Check the circular case.]

#activity([1.10])[Compare a semi-elliptical opening of span 4 and height 4 with the original parabolic window. Find the exact difference in area. Which has more headroom one metre from the centre?]

#panel([Check the dimensions])[
For the upper half of an ellipse the height equals one vertical semi-axis. The span equals two horizontal semi-axes. Halving both measurements would give the wrong height.
]

#pagebreak(weak:true)
#h3[Combining regions and using measurements]

#diagram("survey")

On the left, a circular vent of radius $1/2$ metre is centred at $(0,1)$. On the right, a surveyor measures the outer frame at metre intervals. The points are observations. The blue curve is the proposed model.

#example("1.11",title:"Subtracting a hole",solution:[
Across $|x|<=1/2$ the arch is at least $15/4$ high and the disk lies between heights $1/2$ and $3/2$. Thus the entire disk lies inside the pane. At each such $x$ the omitted length is $2sqrt(1/4-x^2)$. The remaining area is
$ integral_(-2)^2 (4-x^2) dif x-integral_(-1/2)^(1/2) 2sqrt(1/4-x^2) dif x $
$ =32/3-pi/4 approx 9.881 "m"^2. $
The second integral is a full disk, even though its vertical position does not appear in the length.
])[How much glass remains after cutting the vent? Justify the subtraction.]

#activity([1.11])[Move the centre of the same disk to $(0,0)$. Which part lies inside the pane? Write a strip integral for the area removed and find the remaining glass area.]

#pagebreak(weak:true)
#h3[What can five readings tell us?]

The surveyor reports the following heights above the sill, in metres. We start with the outer opening, before subtracting any vent.

#align(center,table(columns:6,stroke:none,align:center,inset:6pt,fill:(i,j)=>if j==0 or i==0 {rgb("#e4eff9")},
[$x$],[$-2$],[$-1$],[0],[1],[2],[Height],[0],[3.1],[4.0],[2.9],[0]))

#example("1.12",title:"Reconciling a model with survey data",solution:[
Joining consecutive readings by straight segments gives the trapezoidal estimate with step $h=1$,
$ T=1(0/2+3.1+4+2.9+0/2)=10 "m"^2. $
Using a quadratic through each successive group of three points, sharing the middle reading, gives Simpson's estimate
$ S=1/3 (0+4(3.1)+2(4)+4(2.9)+0)=32/3 "m"^2. $
This matches the ideal arch. The deviations $+0.1$ and $-0.1$ have equal weights and cancel. The readings themselves rule out an exact fit to the ideal curve if they are taken as exact.
])[Apply the composite trapezoidal and Simpson rules from Unit 2. Does agreement with the ideal area establish the shape of the frame?]

#activity([1.12])[The surveyor corrects the central reading to 3.9 metres. Without redoing either sum, update both area estimates. Use Simpson's result to estimate the glass area after subtracting the original vent, assuming it fits.]

#panel([Reporting an estimate])[
A different curve can pass through the same points and bulge between them. The difference between the estimates does not guarantee an error bound. More readings near a suspected bulge would help distinguish competing profiles.
]

#pagebreak(weak:true)
#h2(numbered:false)[Summary of Section 1]

#h3(numbered:false)[Build the integral from a segment]

Sketch the boundary and shade the required region. Mark the intersections and the points where a boundary starts or ends. Test a typical line through the shaded part.

- For a vertical line, sum the lengths from bottom to top. The thickness is $dif x$ and the limits come from the horizontal projection.
- For a horizontal line, sum the lengths from left to right. The thickness is $dif y$ and the limits come from the vertical projection.

#diagram("direction")

The same pane gives two descriptions.
$ integral_(-2)^2 (4-x^2) dif x=integral_0^4 2sqrt(4-y) dif y=32/3. $

#h3(numbered:false)[Check the geometry]

+ Split wherever the formula for the total length changes. A crossing can reverse the order of two curves. A gap can divide a segment in two.
+ Double a half only after verifying matching lengths and matching ranges. Check that any hole you subtract lies inside the region.
+ Compare the answer with a bounding rectangle. Give square units and distinguish an exact result for a model from an estimate based on measurements.

#panel([Looking ahead])[
Imagine stacking thin plates instead of placing narrow strips side by side. Each plate contributes its face area times its thickness. Section 2 uses this observation to calculate volumes.
]

#pagebreak(weak:true)
#h2(numbered:false)[Exercises for Section 1]

Sketch each region. Mark a typical strip and justify the limits before evaluating. Use exact values unless an estimate is requested.

#prompt([1.1])[Estimate the area under $y=1+x^2$ on $[0,2]$ with two equal midpoint strips. Compare with the integral and explain the sign of the error.]

#prompt([1.2])[Find the area enclosed by $y=3x$ and $y=x^2$ using both vertical and horizontal strips.]

#prompt([1.3])[Find the area between $y=x^2-6$ and $y=-2$ between their intersections. Explain the sign of each ordinate.]

#prompt([1.4])[Use horizontal strips for the region bounded by $x=4-y^2$ and $x=y+2$. Find its area.]

#prompt([1.5])[Calculate both the geometric area and the signed integral of $x^2-x-2$ between $x=-2$ and $x=3$, relative to the horizontal axis.]

#prompt([1.6])[A region lies above $y=0$ and below both $y=2x$ and $y=6-x$. Integrate in each direction. Which direction requires fewer pieces?]

#prompt([1.7])[For $0<=x<=4$, find the area between $y=2+sin(pi x/2)$ and $y=2$. Justify any symmetry you use.]

#prompt([1.8])[A parabolic bridge opening spans 12 metres with a maximum height of 6 metres. Find its area and the horizontal width at height 4 metres.]

#prompt([1.9])[An ellipse with full axes 10 and 6 contains a concentric circular hole of radius 2. Justify containment and find the remaining area.]

#prompt([1.10])[A rectangle $[-3,3] times [-2,2]$ has a centred circular hole of radius 1. Write an integral for the remaining area using vertical strips and symmetry. Evaluate it.]

#prompt([1.11])[A plot has widths 0, 4, 5, 6, 0 metres at consecutive stations spaced 2 metres apart. Estimate its area by trapezoids and Simpson's rule. Can you infer the exact area?]

#prompt([1.12])[A rectangular pane with vertical sides is fitted inside the original window with its base on the sill. For half-width $t$ and centre on the symmetry axis, find the largest possible rectangular area and its fraction of the arch area.]

]
