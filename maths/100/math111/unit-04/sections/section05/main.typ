#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let diagram(name) = image("figures/"+name+".svg",width:100%)
#with-margin-notes(enabled:true)[
#h1(new-page:false)[Mass, Moments and Centres of Mass]
#h2[Continuous distributions of mass]

A glazier reinforces one end of a metal strip. Equal lengths now have different masses. How can we find the total?

For separate objects we add masses. For a strip, let $lambda(x)$ be its *linear density* at position $x$, measured in kilograms per metre. A short piece of length $Delta x_i$ has approximate mass $lambda(x_i^*) Delta x_i$. Adding and taking the limit for a continuous density gives
$ m=lim_(max Delta x_i -> 0) sum_(i=1)^n lambda(x_i^*) Delta x_i
=integral_a^b lambda(x) dif x. $

#align(center,image("figures/density.svg",width:90%))

#example("5.1",title:"Equal lengths with unequal masses",solution:[
Multiply the midpoint densities 1.25, 1.75, 2.25 and 2.75 by the width 0.5. The four masses shown sum to 4 kg. Indeed,
$ m=integral_0^2 (1+x) dif x=2+2=4 "kg". $
Each rectangle has the exact area under its part of the straight line. The triangular excess and deficit cancel.
])[A two-metre strip has $lambda(x)=1+x$ in kilograms per metre, with $x$ in metres. Use four equal pieces, then check by integration.]

#activity([5.1])[Find the mass of each half and the fraction in the right half. Compare the mean density with the midpoint density.]

#pagebreak(weak:true)
#h3[Following a curved wire]

For wire bent into a curve, use the length along the wire. A piece of length $Delta s$ near a point of density $lambda$ contributes approximately $lambda Delta s$. The limiting rule is $dif m=lambda dif s$.

If a parameter $t$ traces the wire once, insert the length element from Section 4. Writing $lambda(t)$ for the density per unit length at the point labelled by $t$ gives
$ m=integral_a^b lambda(t) sqrt(x'(t)^2+y'(t)^2) dif t. $
The factor multiplying the density converts a parameter step into a length. The density is still measured per metre, even if $t$ is an angle.

#example("5.2",title:"A reinforcing wire around the vent",solution:[
Use $x=1/2 cos t$ and $y=1+1/2 sin t$ for $0<=t<=2pi$. The length element is $dif s=1/2 dif t$. Thus
$ m=1/2 integral_0^(2pi) (20+4 sin t) dif t=20pi "g". $
The wire is heavier near the top and lighter near the bottom. Those changes cancel in the total mass. The uniform wire has length $pi$ metres and the same mass.
])[The vent has radius half a metre. Its rim carries wire with density $20+4 sin t$ grams per metre at angle $t$ from the positive horizontal direction. Compare its mass with uniform wire of density 20 grams per metre.]

#activity([5.2])[Calculate the masses of the upper and lower halves separately. Predict whether the wire would balance at the centre of the circle. Explain why the total mass alone cannot settle that question.]

#panel([What is being counted?])[
A cutter may travel twice round the same wire. For the mass of a single loop count each piece once. For two physical turns of wire count both, even if they have the same projected path.
]

#pagebreak(weak:true)
#h2[Mathematical moments]

Place two small loads on a light horizontal beam. Moving the support changes the tendency to turn without changing the total mass. To distinguish the two sides of a support at coordinate $c$, assign a mass $m_i$ at $x_i$ the signed contribution $(x_i-c)m_i$.

#diagram("balance")

The sum $M_c=sum_i (x_i-c)m_i$ is the *first moment of mass* about the support. We take rightward offsets as positive. Under uniform downward gravity the clockwise turning moment is $g M_c$, where $g$ is the magnitude of gravitational acceleration. The mass moment has units of kg m and the turning moment has units of N m.

#example("5.3",title:"Choosing the position of a support",solution:[
At $c=1$ the contributions are $-1 dot 1$ and $2 dot 2$. The moment is $3 "kg m"$, so the right side tends to fall. At $c=2$ the contributions are $-2 dot 1$ and $1 dot 2$. The moment is zero. The heavier mass needs only half the lever arm to balance the lighter one.
])[Place 1 kg at $x=0$ and 2 kg at $x=3$ metres. Neglect the beam's mass. Compare the two supports shown.]

#activity([5.3])[Keep the support at $x=1$. At which coordinate should the 2 kg load be placed to balance the 1 kg load at the origin? Check by giving both signed contributions.]

#pagebreak(weak:true)
#h3[From point masses to a distributed load]

For a rod, imagine concentrating each short piece at a representative point $x_i^*$. Its approximate moment about $c$ is
$ (x_i^*-c)lambda(x_i^*) Delta x_i. $
Adding these contributions and shrinking the pieces gives
$ M_c=integral_a^b (x-c)lambda(x) dif x
=integral_a^b x lambda(x) dif x-c integral_a^b lambda(x) dif x. $
In particular, $M_c=M_0-c m$. Once the mass and the moment about the origin are known, we can move the support without integrating again.

#example("5.4",title:"Can the reinforced strip balance halfway along?",solution:[
With $lambda(x)=1+x$ on $[0,2]$,
$ M_0=integral_0^2 (x+x^2) dif x=2+8/3=14/3 "kg m". $
The mass is 4 kg. At the middle,
$ M_1=14/3-4=2/3 "kg m". $
The positive sign agrees with the heavier right half. To reduce the moment we must move the support to the right.
])[Find the moment of the strip in Example 5.1 about its left end and then about its midpoint.]

#activity([5.4])[Check $M_1$ by integrating $(x-1)(1+x)$ separately over $[0,1]$ and $[1,2]$. Compare the magnitudes. What goes wrong if you replace $x-1$ by $abs(x-1)$?]

#panel([Keep the reference point visible])[
If all positions and the support are translated by the same amount, every difference $x_i-c$ stays fixed. Changing only the support changes every contribution. Always specify the point about which you calculate a first moment.
]

#pagebreak(weak:true)
#h2[Centres of mass]

The balance point is the position at which the first moment vanishes. For a total mass $m>0$, setting $M_c=M_0-c m=0$ gives one solution. We call it the *centre of mass* and denote its coordinate by $overline(x)$.

For discrete loads and for a continuous rod respectively,
$ overline(x)=(sum_i x_i m_i)/(sum_i m_i), quad
overline(x)=(integral_a^b x lambda(x) dif x)/(integral_a^b lambda(x) dif x). $
Each coordinate is weighted by its share of the total mass. This explains why the result has units of length and lies between the smallest and largest positions for non-negative masses.

#example("5.5",title:"Replacing a distribution by a single load",solution:[
For the two point masses in Example 5.3,
$ overline(x)=(0 dot 1+3 dot 2)/(1+2)=2 "m". $
For the reinforced strip in Example 5.4,
$ overline(x)=(14/3)/4=7/6 "m". $
The support moves $1/6$ metre to the right of the midpoint. A single 4 kg load there gives moment $4(7/6-c)$ about any support $c$, just like the strip.
])[Find both balance points from the same weighted-average principle. Check that replacing the strip by one point mass preserves its first moment about any support.]

#activity([5.5])[Find the position $b$ that divides the reinforced strip into two equal masses. Is $b=overline(x)$? Explain why equal masses on opposite sides need not balance.]

#panel([A scaling check])[
Multiplying every density by the same positive factor multiplies the numerator and denominator by that factor. The total mass changes, but its centre stays fixed.
]

#pagebreak(weak:true)
#h3[Moving from one coordinate to two]

For a body in the plane, the signed distance to the vertical axis is measured by $x$. Thus the moment *about the y-axis* is $M_y=integral x dif m$. Likewise $M_x=integral y dif m$. Matching both moments with a single mass gives
$ overline(x)=M_y/m, quad overline(y)=M_x/m. $
The subscripts name the axes. On the preceding pages $M_c$ instead referred to the numerical position of a support on a line.

#example("5.6",title:"Where is the centre of a semicircular wire?",solution:[
Use $x=R cos t$, $y=R sin t$, with $0<=t<=pi$. Let the constant linear density be $lambda_0$. Then $dif m=lambda_0 R dif t$ and $m=pi lambda_0 R$.

Reflection across the vertical axis pairs each mass at $x$ with an equal mass at $-x$, so $overline(x)=0$. For the other coordinate,
$ M_x=lambda_0 R^2 integral_0^pi sin t dif t=2lambda_0 R^2, $
$ overline(y)=(2lambda_0 R^2)/(pi lambda_0 R)=(2R)/pi. $
The centre is inside the semicircle, in empty space. No piece of wire has to occupy that point.
])[A uniform wire follows the upper semicircle of radius $R$ centred at the origin. Find its centre of mass.]

#activity([5.6])[Return to the full vent wire in Example 5.2. Use symmetry to find $overline(x)$. Calculate the first moment about the line $y=1$ and hence the vertical shift of the centre from the circle centre. Use $integral_0^(2pi) sin^2 t dif t=pi$.]

#pagebreak(weak:true)
#h2[Centroids of plane regions]

A thin flat sheet is often modelled as a *lamina*. For a uniform sheet of mass per unit area $sigma$, we have $dif m=sigma dif A$ and $m=sigma A$. The constant density cancels from each centre-of-mass ratio. The resulting geometric centre of the region is called its *centroid*.

Suppose $g(x)<=y<=f(x)$ on $[a,b]$. A thin vertical strip has area approximately $(f(x)-g(x)) Delta x$. Its mass is spread evenly between its lower and upper edges, so its midpoint height is $(f(x)+g(x))/2$.

#diagram("strip")

#example("5.7",title:"A strip can have a negative moment",solution:[
Both strips have height $3/2$. The first runs from 0 to $3/2$ and has midpoint height $3/4$. Its area moment about the horizontal axis is approximately $(9/8) Delta x$.

After moving down one unit, the endpoints are $-1$ and $1/2$. The midpoint height is $-1/4$, giving $(-3/8) Delta x$. The strip area has stayed positive throughout.
])[At $x=3/2$, compare a strip between $y=0$ and $y=x$ with one between $y=-1$ and $y=x-1$. Calculate their contributions to the first moment of area about the horizontal axis.]

#activity([5.7])[Multiply strip height by midpoint height to show that the moment per unit width is $(f^2-g^2)/2$. Check it for a strip extending from $-2$ to 2. Why is the result zero?]

#pagebreak(weak:true)
#h3[Adding the strip moments]

Summing the elementary areas and taking limits gives $A=integral_a^b (f-g) dif x$. For the centroid, multiply each strip area by its horizontal position or its midpoint height and divide the resulting moment by the area.
$ overline(x)=1/A integral_a^b x(f-g) dif x, quad
overline(y)=1/(2A) integral_a^b (f^2-g^2) dif x. $
Here $f$ and $g$ are evaluated at $x$. The first moments of area have units of length cubed. Dividing by area restores units of length.

#example("5.8",title:"Checking a triangle by changing direction",solution:[
Using vertical strips, $f=x$, $g=0$ and $A=integral_0^2 x dif x=2$. Therefore
$ overline(x)=1/2 integral_0^2 x^2 dif x=4/3, quad
overline(y)=1/4 integral_0^2 x^2 dif x=2/3. $
For a horizontal check, at height $y$ the strip extends from $x=y$ to $x=2$. Then
$ overline(y)=1/2 integral_0^2 y(2-y) dif y=1/2(4-8/3)=2/3. $
Both descriptions weight the same region, even though they group its points differently.
])[Find the centroid of the triangle $0<=y<=x<=2$. Check the vertical coordinate using horizontal strips.]

#activity([5.8])[Translate the triangle down by one unit, as in Example 5.7. Predict its centroid. Verify both coordinates using the strip formulas with $f=x-1$ and $g=-1$.]

#panel([Where the formula applies])[
If a vertical line meets several separate intervals, add their areas and moments separately. A midpoint across the outermost endpoints would include material in the gap.
]

#pagebreak(weak:true)
#h3[Same outline, different distribution]

The semicircular wire from Example 5.6 carries mass along its arc. Now fill the upper half-disk with a uniform sheet. Before calculating, decide which centre should be closer to the diameter.

#diagram("semi")

#example("5.9",title:"The centroid of a half-disk",solution:[
Reflection gives $overline(x)=0$. Above the diameter the boundary is $f(x)=sqrt(R^2-x^2)$. The area is $pi R^2/2$, and the first moment of area about the diameter is
$ 1/2 integral_(-R)^R (R^2-x^2) dif x=R^3-R^3/3=2R^3/3. $
Dividing by the area gives
$ overline(y)=(2R^3/3)/(pi R^2/2)=(4R)/(3pi). $
This is two thirds of the wire's height $(2R)/pi$. The sheet includes material near the diameter all the way across the interior.
])[Find the centroid of a uniform half-disk of radius $R$ and compare its height with that of the wire.]

#activity([5.9])[Check the sheet's moment using horizontal strips of width $2sqrt(R^2-y^2)$. Evaluate the integral with $u=R^2-y^2$. Where would the centroid of the lower half-disk lie?]

Reflection is useful only when the mass distribution respects it. A symmetric outline alone does not force the centre of a coated sheet onto its symmetry axis.

#pagebreak(weak:true)
#h3[Removing material from the window]

The window is bounded by the sill $y=0$ and the arch $y=4-x^2$. The circular vent has radius $1/2$ metre and centre $(0,1)$. Both figures retain vertical symmetry. The labels give the height of the centroid in metres.

#diagram("pane")

#example("5.10",title:"Does cutting a hole raise the balance point?",solution:[
From Section 1 the intact area is $32/3$. Its first moment of area about the sill is
$ 1/2 integral_(-2)^2 (4-x^2)^2 dif x
=integral_0^2 (16-8x^2+x^4) dif x=256/15. $
Thus $overline(y)=(256/15)/(32/3)=8/5$. The missing disk has area $pi/4$ and centroid height 1. Subtract its moment and area separately.
$ overline(y)_"new"=(256/15-pi/4)/(32/3-pi/4) approx 1.64769 "m". $
Removing material below the old centre raises it by about 4.77 cm. Both horizontal coordinates are zero.
])[Find the centroid before and after cutting the vent. Assume the glass has uniform thickness and density. Ignore the frame and wire.]

#activity([5.10])[Move the vent centre to $(1/2,1)$ without changing its radius. Check that the disk fits. Predict the direction of the horizontal shift, then compute both coordinates of the remaining centroid.]

#pagebreak(weak:true)
#h2[Applications of moments]

#h3[Restoring balance with a counterweight]

Suppose a support must stay fixed because its position is already built into a frame. Instead of moving the support to the centre of mass, we can move the centre of mass to the support by adding a load.

#example("5.11",title:"Balancing the reinforced strip",solution:[
The strip alone has moment $2/3 "kg m"$ about the support at $x=1$. A point mass $q$ at the left end adds $(0-1)q$. For rotational equilibrium,
$ 2/3-q=0, quad q=2/3 "kg". $
Check using the combined centre of mass. The new load adds nothing to the moment about the origin, but increases the total mass, so
$ overline(x)=(14/3)/(4+2/3)=1 "m". $
For full static equilibrium the support must also provide an upward force equal to the total weight, $(14/3)g$ newtons when $g$ is in metres per second squared.
])[The support for the strip of Example 5.4 is fixed at its midpoint. What mass must be attached at the left end? Assume the support exerts no additional turning moment.]

#activity([5.11])[Only a 1 kg counterweight is available. At what position along the strip should it be attached? If the mounting rail only covers $0.5<=x<=1$, what is the smallest mass that can restore balance?]

#panel([Mass and force])[
For loads in a uniform gravitational field, the same factor $g$ multiplies every mass moment and cancels in the balance equation. To report the actual turning moment in newton metres, include $g$. To check force equilibrium, include the support reaction.
]

#pagebreak(weak:true)
#h3[How far is the mass from the axis?]

A balanced beam can still be hard to set spinning. Move two equal masses outwards by the same amount on opposite sides. Their first moments still cancel. Yet a point twice as far from the rotation axis must travel twice as fast for the same angular speed.

#diagram("inertia")

For a point mass at perpendicular distance $r_i$ from a fixed axis, its contribution to the *moment of inertia* is $m_i r_i^2$. Thus
$ I=sum_i m_i r_i^2, quad I=integral r^2 dif m $
for discrete and continuous distributions respectively. The units are $ "kg" dot "m"^2 $. Every contribution is non-negative.

#example("5.12",title:"Doubling the distance from the axis",solution:[
For the first pair $I=2m a^2$. For the second pair $I=2m(2a)^2=8m a^2$. The first moments about the midpoint vanish in both cases. The second pair has four times the inertia.

To see why the square occurs, take angular speed $omega$. The speed of each mass is $r_i omega$. Adding the kinetic energies gives $sum_i 1/2 m_i(r_i omega)^2=1/2 I omega^2$.
])[Compare the moments of inertia of the two pairs shown. Ignore the connecting rod. Explain the effect on kinetic energy at the same angular speed.]

#activity([5.12])[Two masses of 0.5 kg are each 0.4 m from the axis. Calculate their moment of inertia and their total kinetic energy at 3 radians per second. What happens to each quantity if the distances are halved?]

#pagebreak(weak:true)
#h3[Moving the rotation axis]

Consider a uniform slender rod of mass $m$ and length $L$. The axis is perpendicular to the rod. A piece of length $dif x$ has mass $(m/L) dif x$. Moving the axis changes the squared distance of each piece without changing its mass.

#example("5.13",title:"Spinning a rod at its centre or at its end",solution:[
Measure $x$ from the left end. For an axis at that end,
$ I_0=m/L integral_0^L x^2 dif x=(m L^2)/3. $
For the axis through the centre, use $u=x-L/2$. By symmetry,
$ I_"centre"=(2m)/L integral_0^(L/2) u^2 dif u=(m L^2)/12. $
The end value is four times the centre value. The first moment about the centre is zero, yet the moment of inertia is positive.
])[Find the moments of inertia about parallel axes through the left end and the midpoint. Compare the results.]

For a general rod, write $x-c=(x-overline(x))+(overline(x)-c)$. Square and integrate against $dif m$. The cross term contains $integral (x-overline(x)) dif m=0$ by the balance equation. The remaining terms give the *parallel-axis theorem* for this rod,
$ I_c=I_"centre"+m(overline(x)-c)^2. $
The centre axis gives the smallest inertia among these parallel axes.

#activity([5.13])[For the reinforced strip with $lambda(x)=1+x$ on $[0,2]$, compute $I_0$ directly. Use $overline(x)=7/6$ to find the inertia about its centre of mass. Check the result by integrating $(x-7/6)^2(1+x)$.]

#pagebreak(weak:true)
#h2(numbered:false)[Summary of Section 5]

#h3(numbered:false)[Choose the elementary mass]

For a straight rod use $dif m=lambda(x) dif x$. For a curved wire use $dif m=lambda dif s$, tracing every physical piece once. For a uniform sheet use $dif m=sigma dif A$. In each case density times the appropriate geometric element has units of mass.

#align(center,table(columns:(1.25fr,1fr,0.8fr),inset:5pt,stroke:none,fill:(i,j)=>if j==0 or j==2 {rgb("#e4eff9")},
[*Quantity*],[*Integral*],[*SI unit*],
[Total mass],[$integral dif m$],[kg],
[First moment about $c$],[$integral (x-c) dif m$],[kg m],
[Centre coordinate],[$(integral x dif m)/m$],[m],
[Moment of inertia],[$integral r^2 dif m$],[$"kg" dot "m"^2$]))

#h3(numbered:false)[Choose the weight in the integral]

- For balance, use a signed offset. The first moment about the centre of mass vanishes.
- For rotation, use the square of the perpendicular distance to the axis. Contributions from opposite sides add.
- For a uniform lamina, density cancels. A vertical strip between $g$ and $f$ contributes area $(f-g) dif x$ at midpoint height $(f+g)/2$.
- For a cut-out, subtract its moment and its area before dividing. For a composite object with different materials use actual masses.

#panel([Checks worth making])[
Does the centre lie between the extreme coordinates? Does the density respect the symmetry you used? Have you measured distances from the correct axis? A centre of mass can lie in a hole, but a moment of inertia cannot be negative.
]

Section 6 applies the same idea of accumulating small contributions to work done by a varying force and to probabilities over continuous intervals.

#pagebreak(weak:true)
#h2(numbered:false)[Exercises for Section 5]

Use metres and kilograms unless stated otherwise. Specify the reference point or axis.
#set par(leading:0.44em)

#prompt([5.1])[A rod has density $lambda(x)=2+x^2$ on $[0,3]$. Find its mass, average density and the mass of the final metre.]

#prompt([5.2])[A wire follows $(3 cos t,3 sin t)$ for $0<=t<=pi$. Its density is $2+sin t$ per metre. Calculate its mass. Why is integrating the density against $dif t$ alone incorrect?]

#prompt([5.3])[Masses 2, 1 and 3 lie at $x=-2,1,4$ respectively. Find their first moments about 0 and 2, then locate the balance point.]

#prompt([5.4])[A rod of length $L$ has $lambda(x)=k x$ for $0<=x<=L$, with $k>0$. Find $k$ in terms of its mass $m$. Determine the centre of mass.]

#prompt([5.5])[A uniform beam of length 4 and mass 6 carries a point mass of 2 at its right end. Where must a single support go? Include the beam's own mass.]

#prompt([5.6])[A uniform wire runs from $(0,0)$ to $(4,0)$ and then to $(4,2)$. Find its centre of mass using the two segment midpoints.]

#prompt([5.7])[Find the centroid of the region enclosed by $y=x^2$ and $y=2x$. Justify the limits and check the result against the sketch.]

#prompt([5.8])[A uniform sheet occupies $0<=y<=4$ and $0<=x<=sqrt(y)$. Use horizontal strips to calculate both centroid coordinates.]

#prompt([5.9])[A uniform rectangle $[0,6] times [0,4]$ has a circular hole of radius 1 centred at $(4,2)$. Find the centroid. Predict the shift before calculating.]

#prompt([5.10])[A rod lies on $[-1,1]$ with density $1+x$. Find its mass, centre of mass and moment of inertia about a perpendicular axis through 0.]

#prompt([5.11])[For a uniform rod of mass $m$ and length $L$, find the inertia about an axis perpendicular to it at one quarter of its length. Check by direct integration.]

#prompt([5.12])[A uniform circular wire of radius $R$ and mass $m$ lies in the plane. Compare its moments of inertia about a diameter and about the perpendicular axis through its centre.]

]
