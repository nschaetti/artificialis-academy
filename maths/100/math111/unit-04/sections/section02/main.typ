#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let diagram(name) = image("figures/"+name+".svg",width:100%)
#with-margin-notes(enabled:true)[
#h1(new-page:false)[Volumes and Solids of Revolution]
#h2[Volume through slicing]

Imagine walking through a tunnel whose entrance has the shape of the window from Section 1. The arch is four metres wide and four metres high. How much air is inside? Before integrating, ask what you would need to know about the tunnel beyond its entrance.

#example("2.1",title:"A tunnel with a constant profile",solution:[
Cut across the tunnel, perpendicular to its direction. At every distance $z$ from the entrance, the face has area
$ A(z)=integral_(-2)^2 (4-x^2) dif x=32/3 "m"^2. $
A metre of tunnel contains $32/3$ cubic metres of air. A slice of thickness $Delta z$ contains $(32/3) Delta z$. Adding all the slices gives
$ V=integral_0^6 32/3 dif z=64 "m"^3. $
As a check, a rectangular tunnel with the same span and height would enclose $4 dot 4 dot 6=96$ cubic metres. The arch occupies two thirds of this box.
])[The straight tunnel is six metres long. Its floor is flat and the profile $y=4-x^2$ stays unchanged. Calculate its internal volume.]

#activity([2.1])[A second tunnel has the same entrance and length. Its cross-sectional area decreases linearly to half the entrance area at the exit. Write $A(z)$ and calculate the volume. Explain why multiplying the entrance area by six now gives an overestimate.]

#panel([Read the units])[
In Section 1, a length multiplied by a thickness gave an area. Here the integrand already measures an area. Multiplying by a thickness produces cubic units. The direction of travel tells you which coordinate measures that thickness.
]

#pagebreak(weak:true)
#h3[From thin slabs to an integral]

Partition $[a,b]$ along the direction of travel. Inside slab $i$, choose a position $z_i^*$ and imagine holding the face there fixed as you move it through the slab. This makes a short prism of volume $A(z_i^*) Delta z_i$. For a changing profile this is an approximation.

For the ordinary solids used here, with continuous or piecewise continuous cross-sectional area, the approximations converge as the largest thickness tends to zero.
$ V=lim_(max Delta z_i ->0) sum_(i=1)^n A(z_i^*) Delta z_i=integral_a^b A(z) dif z. $
The shorthand $dif V=A(z) dif z$ records the area and the direction of accumulation. A slab of finite thickness may have a different volume from the prism we used to represent it.

#example("2.2",title:"Testing a two-slab estimate",solution:[
The midpoints are $1/2$ and $3/2$, each with thickness 1. The estimate is $5/4+13/4=9/2$. The integral gives
$ V=integral_0^2 (1+z^2) dif z=2+8/3=14/3. $
The estimate falls short by $1/6$ cubic unit. The arithmetic matches Exercise 1.1. There the function gave a height. Here it gives the area of a face.
])[A solid extends from $z=0$ to $z=2$ with face area $A(z)=1+z^2$. Estimate its volume with two equal midpoint slabs and calculate the exact volume.]

#activity([2.2])[Use the left and right ends of the same two slabs. Which estimate is an upper bound? Would changing every circular face to a square of equal area change the volume? Justify your answer.]

#pagebreak(weak:true)
#h2[The disk method]

Stand the original window upright and spin it through a full turn about its vertical centre line. At height $y$ the right edge is at $x=sqrt(4-y)$. Follow the segment from the axis to this edge. Every point traces a circle, and the circles together fill a disk.

#diagram("disk")

#example("2.3",title:"A solid made from the window",solution:[
At height 3 the highlighted radius is 1. At a general height the disk area is $pi (sqrt(4-y))^2=pi(4-y)$. A thin slab contributes approximately $pi(4-y) Delta y$. Summing and passing to the limit gives
$ V=pi integral_0^4 (4-y) dif y=pi(16-8)=8pi "m"^3. $
A cylinder with base radius 2 and height 4 holds $16pi$ cubic metres. Our disk areas decrease linearly from $4pi$ to zero, so their average is half the base area.
])[Determine the volume swept out by the window about the $y$-axis. Count the space swept out only once.]

#activity([2.3])[A student uses $2sqrt(4-y)$ as the radius. What does that length measure? Find the resulting volume and use the enclosing cylinder to disprove it.]

In general a slice perpendicular to the rotation axis gives a disk if the generating segment reaches the axis and covers all distances up to $R$. With $s$ measured along that axis, $dif V=pi R(s)^2 dif s$.

#pagebreak(weak:true)
#h3[Choosing a radius from the geometry]

A drawing may give a radius directly, as in a cone, or give its square, as in a sphere. Write the cross-sectional area before expanding or taking square roots.

#example("2.4",title:"Recovering the volume of a sphere",solution:[
The upper semicircle $y=sqrt(a^2-x^2)$, together with its diameter, bounds a half disk. Rotating the half disk about the $x$-axis gives a sphere. At each $x$ the disk radius is the height of the semicircle. Both halves give equal volumes, so
$ V=2pi integral_0^a (a^2-x^2) dif x $
$ =2pi(a^3-a^3/3)=4/3 pi a^3. $
The central face has area $pi a^2$ and the end faces shrink to points. The cylinder of radius $a$ and length $2a$ has volume $2pi a^3$. The sphere fills two thirds of it.
])[Derive the volume of a sphere of radius $a>0$ by slicing perpendicular to a diameter.]

#activity([2.4])[A right circular cone has height $H$ and base radius $b$. Measure $z$ from the tip towards the base. Use similar triangles to find the disk radius, then derive the cone volume. Why does the cone occupy a smaller fraction of its cylinder than the rotating window does?]

#panel([Predict before integrating])[
At half the height from the tip, a cone has half its base radius. Squaring gives just one quarter of the base area. At the corresponding level in the rotating window, the disk has half its base area. The way the area changes determines the fraction filled.
]

#pagebreak(weak:true)
#h2[The washer method]

Spin the region between $y=x^2$ and $y=x$ for $0<=x<=1$ about the horizontal axis $y=0$. A typical vertical segment stops short of the axis. Its rotation leaves a circular hole. The remaining ring is called a *washer*.

#diagram("washer")

#example("2.5",title:"Subtracting the missing disk",solution:[
At $x=1/2$ the outer radius is $1/2$ and the inner radius is $1/4$. The face has area $pi(1/4-1/16)=3pi/16$. In general $x>=x^2$ on this interval. A slab has approximate volume $pi(x^2-x^4) Delta x$. Thus
$ V=pi integral_0^1 (x^2-x^4) dif x=pi(1/3-1/5)=2pi/15. $
At each endpoint the two radii coincide, so both end faces have zero area.
])[Find the volume of the hollow solid. Check the cross-section at the marked position before integrating.]

#activity([2.5])[At $x=1/2$, compare $pi(R-r)^2$ with $pi(R^2-r^2)$. Explain what the first expression measures and give the factor by which it underestimates this face.]

The general face area is $pi R^2-pi r^2=pi(R-r)(R+r)$. The width $R-r$ alone cannot fix the area. A ring of that width has more area when it lies farther from the axis.

#pagebreak(weak:true)
#h3[Moving the axis]

Keep the same region but place the axis at $y=-1$. Imagine a ruler standing vertically with its zero on the new axis. Each reading increases by one. The length of the generating segment stays constant. Will the volume stay constant too?

#example("2.6",title:"A larger ring with the same width",solution:[
For a vertical segment from $x^2$ to $x$, the radii are $r=1+x^2$ and $R=1+x$. Hence
$ R^2-r^2=(1+x)^2-(1+x^2)^2 $
$ =(x^2-x^4)+2(x-x^2). $
The first part gives the earlier volume. The new contribution is twice $pi$ times the area of the original plane region, so
$ V=2pi/15+2pi integral_0^1 (x-x^2) dif x $
$ =2pi/15+pi/3=7pi/15. $
Every interior ring is now larger. The endpoints still give zero area.
])[Calculate the volume about $y=-1$. Isolate the increase caused by moving the axis.]

#activity([2.6])[Rotate the same region about $y=2$. At $x=1/2$, which curve is farther from the axis? Give both radius functions, set up the integral and evaluate it.]

#panel([A reliable way to label radii])[
Start at the axis and move towards the segment. The first point reached gives the inner radius. The last gives the outer radius. When the axis is above the region the lower curve is farther away. Distances must be non-negative.
]

#pagebreak(weak:true)
#h3[When the axis cuts through the region]

If a segment straddles the axis, its two parts sweep overlapping disks. Every radius from zero to the farther endpoint occurs. A formula using the two endpoint distances as the radii of a washer would remove a disk that is actually filled.

#diagram("axis")

#example("2.7",title:"Where does the farther endpoint change?",solution:[
The lower endpoint stays one unit from the axis. The upper endpoint is $x$ units away. For $0<=x<=1$ the lower endpoint reaches farther. For $1<=x<=2$ the upper endpoint does. Both slices are disks, giving
$ V=pi integral_0^1 1 dif x+pi integral_1^2 x^2 dif x $
$ =pi+pi(8-1)/3=10pi/3. $
The two expressions for the radius agree at the switch, as expected.
])[Rotate the region $0<=x<=2$, $-1<=y<=x$ about the $x$-axis. Find the volume.]

#activity([2.7])[Replace the lower boundary by $y=-2$ and let $x$ range from 0 to 3. Locate the switch. Find the volume and explain which part would be counted twice if you added the two whole disks at each position.]

#pagebreak(weak:true)
#h2[The cylindrical shell method]

Return to the rotating window. This time choose a vertical strip parallel to the $y$-axis, one metre from it. The strip wraps around the axis like a label on a tin. Its height is three metres. A small radial thickness makes a hollow cylindrical layer.

#diagram("shell")

Take a shell of constant height $h$, middle radius $r$ and thickness $Delta r$, with $r>=Delta r/2$. Subtract the inner cylinder from the outer one.
$ Delta V=pi h ((r+Delta r/2)^2-(r-Delta r/2)^2) $
$ =2pi r h Delta r. $
This identity is exact for constant height. If the height varies, use the middle height for each layer, add the approximations and let the largest thickness tend to zero.

#example("2.8",title:"One shell per radius",solution:[
Use the right half only. Each $x$ from 0 to 2 supplies a distinct radius. At that radius the height is $4-x^2$. Hence
$ V=2pi integral_0^2 x(4-x^2) dif x $
$ =2pi(8-4)=8pi "m"^3, $
in agreement with the disks in Example 2.3.
])[Recalculate the volume of the rotating window using shells.]

#activity([2.8])[What do you obtain if you integrate $2pi x(4-x^2)$ from $-2$ to 2? What if you replace $x$ by $abs(x)$ outside the parentheses? Explain both results in terms of the physical shells.]

#pagebreak(weak:true)
#h3[Comparing two descriptions of one solid]

For a vertical axis, a vertical strip produces a shell and a horizontal strip produces a disk or washer. Before choosing, try writing just the radius and height, or the two radii. One description may require you to solve an equation that the other avoids.

#example("2.9",title:"A check using a second method",solution:[
The curves meet at $x=0,1$. For shells, the distance to the vertical axis is $x$ and the height is $x-x^2$. Hence
$ V=2pi integral_0^1 x(x-x^2) dif x=2pi(1/3-1/4)=pi/6. $
For washers, solve the boundary equations for $x$. A horizontal segment runs from $x=y$ to $x=sqrt(y)$ because $y<=sqrt(y)$ on $[0,1]$. Thus
$ V=pi integral_0^1 ((sqrt(y))^2-y^2) dif y $
$ =pi(1/2-1/3)=pi/6. $
This differs from $2pi/15$ in Example 2.5. The plane region is unchanged but the axis has moved from horizontal to vertical.
])[Rotate the region between $y=x^2$ and $y=x$ on $[0,1]$ about the $y$-axis. Compute the volume twice.]

#activity([2.9])[Rotate the region under $y=1-x^3$ for $0<=x<=1$ above $y=0$ about the $y$-axis. Find its volume using shells. Write a disk integral too and check that the answers agree.]

#panel([Choosing between methods])[
For the window, horizontal disks gave a linear integrand. For the region in Activity 2.9, vertical shells use a polynomial directly. The easier orientation depends on the boundary equations as well as the axis.
]

#pagebreak(weak:true)
#h3[Horizontal shells]

With a horizontal axis the roles reverse. A horizontal strip wraps into a shell. Its distance from the axis gives the radius and its horizontal length gives the shell height, even though that dimension now runs sideways. The thickness is $dif y$.

#example("2.10",title:"A shifted axis revisited",solution:[
At level $y$ the strip has length $sqrt(y)-y$. Its distance from $y=-1$ is $1+y$. Summing cylindrical layers gives
$ V=2pi integral_0^1 (1+y)(sqrt(y)-y) dif y $
$ =2pi integral_0^1 (y^(1/2)-y+y^(3/2)-y^2) dif y $
$ =2pi(2/3-1/2+2/5-1/3)=7pi/15. $
The limits 0 and 1 refer to heights in the original coordinates. If we choose the radius $r=1+y$ as variable instead, the new limits are 1 and 2, and the length becomes $sqrt(r-1)-(r-1)$.
])[Check the volume in Example 2.6 by rotating horizontal strips between $x=y$ and $x=sqrt(y)$ about $y=-1$.]

#activity([2.10])[Rotate the triangle bounded by $x=0$, $y=0$ and $x+y=2$ about $y=-1$. Use horizontal shells. Check using washers and explain why the washer has a hole.]

#panel([A check on coverage])[
A shell integral needs one total occupied length for each radius. When two strips are equally far from an axis on opposite sides, first combine the intervals they cover along the axis. Count overlapping lengths just once.
]

#pagebreak(weak:true)
#h2[General cross-sectional volumes]

Lay the parabolic window flat in the $x y$-plane. At coordinate $y$ its width is $w=2sqrt(4-y)$. Build a solid above the pane by erecting a square on each such chord. Alternatively, use each chord as the diameter of a semicircle.

#diagram("faces")

#example("2.11",title:"One footprint, two different solids",solution:[
A square has face area $w^2=4(4-y)$. For a semicircle the radius is $w/2$, so its area is $pi w^2/8$. Each face is perpendicular to the $y$-axis and has thickness $dif y$. The volumes in cubic metres are
$ V_"square"=integral_0^4 4(4-y) dif y=32, $
$ V_"semi"=pi/8 V_"square"=4pi. $
The ratio $pi/8$ holds for each individual face, so it also holds for the sums and their limits.
])[Find both volumes. Can you obtain the second answer without evaluating a second integral?]

#activity([2.11])[Replace the squares by equilateral triangles on the same chords. Derive their altitude using Pythagoras. Calculate the volume and compare it with the semicircular result.]

A footprint by itself cannot determine a volume. The instruction that tells you what to build on a chord supplies the missing dimension. Ask whether the chord represents a side, a diagonal, a diameter or a radius.

#pagebreak(weak:true)
#h3[Why a pyramid occupies one third of a prism]

Take a square pyramid of height $H$ and base side $b$. Measure $z$ downwards from its tip. A plane parallel to the base produces a smaller square. In a central vertical section, similar triangles give the side length $b z/H$.

#diagram("pyramid")

#example("2.12",title:"From a side ratio to an area ratio",solution:[
At $z=H/2$ the side has halved, so the area is $b^2/4$. At a general level the face area is $b^2(z/H)^2$. Summing thin square slabs gives
$ V=integral_0^H b^2 z^2/H^2 dif z=b^2/H^2 dot H^3/3=b^2 H/3. $
For a prism each slice has area $b^2$, giving $b^2 H$. For any pyramid with base area $B$, similar faces scale in area by $(z/H)^2$. The same calculation yields $B H/3$.
])[Compare a pyramid with a prism having the same base and perpendicular height. Explain the factor of one third.]

#activity([2.12])[Cut the pyramid parallel to its base halfway from the tip. What fraction of the original volume belongs to the small pyramid? Check the volume of the remaining truncated pyramid by integrating over the lower half.]

#pagebreak(weak:true)
#h2(numbered:false)[Summary of Section 2]

#h3(numbered:false)[Decide what one thin piece looks like]

Choose a coordinate, mark its limits and draw one representative piece. Write its approximate volume before integrating. A piece with area $A(s)$ and small thickness $Delta s$ contributes approximately $A(s) Delta s$. The integral adds these contributions in the limit.

#align(center,table(columns:(1fr,1.4fr,1.2fr),inset:5pt,stroke:none,fill:(i,j)=>if j==0 or calc.odd(j) {rgb("#e4eff9")},
[*Piece*],[*Measurements*],[*Contribution*],
[Slab],[Face area $A$],[$A dif s$],
[Disk],[Radius $R$],[$pi R^2 dif s$],
[Washer],[Radii $R>=r$],[$pi(R^2-r^2) dif s$],
[Shell],[Radius $r$, length $h$],[$2pi r h dif r$]))

#h3(numbered:false)[Use the axis to choose the strip]

- A strip perpendicular to the axis sweeps out a disk or washer. Identify all distances covered, starting at the nearest point. If the strip crosses the axis, the inner radius is zero.
- A parallel strip produces a shell. The circumference is $2pi r$. Count each radius once, combining any overlapping lengths.
- For a solid built from prescribed faces, turn a chord length into a face area. A change in length scale by a factor of $k$ changes the area of a similar face by $k^2$.

#panel([Three checks before accepting a volume])[
Does each contribution have cubic units? Could the result fit inside a simple enclosing box or cylinder? If you change slicing direction while keeping the solid fixed, do both integrals give the same volume?
]

The next section considers curves described by a moving point or by an angle and a distance. The first task will again be geometric. We need to identify the region traced before we measure it.

#pagebreak(weak:true)
#h2(numbered:false)[Exercises for Section 2]

Sketch a slice, label its thickness and justify your limits. Give exact volumes where possible.

#set par(leading: 0.46em)
#prompt([2.1])[A tunnel has face areas 9, 12, 14 and 10 square metres at two-metre intervals. Estimate its volume by trapezoids. When is this exact?]

#prompt([2.2])[A solid extends from $z=0$ to $z=3$ with $A(z)=9-z^2$. Estimate its volume with three equal midpoint slabs and compare with the exact value.]

#prompt([2.3])[Rotate the region $0<=y<=sqrt(x)$, $0<=x<=4$ about the $x$-axis. Find its volume and check against an enclosing cylinder.]

#prompt([2.4])[Rotate the region between $y=x^2$ and $y=4$ about $y=4$. Identify the radius and explain why there is no hole.]

#prompt([2.5])[Rotate the same region as in Exercise 2.4 about $y=5$. Find the increase in volume and relate it to the area of the region.]

#prompt([2.6])[Rotate $0<=x<=3$, $x-1<=y<=x+1$ about $y=0$. Where does the cross-section change type? Find the total volume.]

#prompt([2.7])[Rotate the triangle with vertices $(0,0)$, $(3,0)$ and $(0,6)$ about the $y$-axis. Use shells and check using a familiar solid.]

#prompt([2.8])[Rotate the region $0<=y<=x^2$, $0<=x<=2$ about $x=3$. Find the volume by shells and write a washer integral for comparison.]

#prompt([2.9])[Use horizontal shells to rotate the upper half of the disk $x^2+y^2<=a^2$ about its diameter on the $x$-axis. Verify the sphere formula.]

#prompt([2.10])[The base of a solid is the disk $x^2+y^2<=9$. Perpendicular to the $x$-axis, each face is a square with the base chord as its diagonal. Find the volume.]

#prompt([2.11])[A square pyramid is cut parallel to its base. The remaining frustum has end sides 2 and 6 metres and height 3 metres. Derive its volume by slicing.]

#prompt([2.12])[Drill a cylindrical hole of radius 3 along a diameter of a sphere of radius 5. Find the remaining volume. Prove that it depends only on the remaining axial height.]

]
