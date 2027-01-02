#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let ink = rgb("#583B83")
#let warm = rgb("#b14426")
#let grey = rgb("#a7a1b5")
#let arrow(p,q,col:ink) = {
  let dx = q.at(0) - p.at(0)
  let dy = q.at(1) - p.at(1)
  place(line(start:p,end:q,stroke:col+.85pt))
  place(dx:p.at(0)+.62*dx,dy:p.at(1)+.62*dy,rotate(calc.atan2(dx/1mm,dy/1mm),origin:top+left,
    polygon((-2.4mm,-1.1mm),(0mm,0mm),(-2.4mm,1.1mm),fill:col)))
}
#h1[Planar flux and area]

A boat follows a closed route. How much water crosses its path? If the current meter fails, can we still find the enclosed area from the boat's coordinates alone?

#h2[Outward normals and flux]

Walk along the positively oriented boundary of a region $D$. The region is on your left, so the *outward unit normal* $n$ points to your right. At a smooth point, turn the unit tangent $T$ through a right angle clockwise. The rule for this turn is $(u,v) mapsto (v,-u)$.

#align(center,block(width:112mm,height:41mm,{
  place(polygon((6mm,3mm),(6mm,32mm),(64mm,3mm),fill:rgb("#eeeaf6")))
  place(line(start:(6mm,32mm),end:(64mm,3mm),stroke:grey+.7pt))
  place(dx:12mm,dy:7mm,[$D$])
  arrow((32mm,19mm),(52mm,9mm))
  arrow((32mm,19mm),(42mm,39mm),col:warm)
  place(dx:47mm,dy:4mm,text(fill:ink)[$T$])
  place(dx:44mm,dy:32mm,text(fill:warm)[$n$])
  place(dx:67mm,dy:9mm,text(fill:ink)[Along the boundary])
  place(dx:67mm,dy:24mm,text(fill:warm)[Across the boundary])
}))

As in Unit 1, multiply normal velocity by length. On a curved bank the normal and velocity can both vary. Sum the contributions $(F dot n) Delta s$ of short pieces and take the limit,
$ Phi = integral_(partial D) F dot n dif s. $
Outflow is positive and inflow negative. Velocity in m/s gives flux in m²/s. At corners, integrate each smooth piece separately.

#example("7.1",title:"Crossing a sloping bank",solution:[
  The displacement is $(4,3)$ and its length is 5. Thus $T=(4,3)/5$ and $n=(3,-4)/5$. The outward speed is $(6-4)/5=2/5$. Multiplying by 5 gives a flux of 2 square metres per second.
])[A straight bank runs from $(0,0)$ to $(4,3)$ with water on the left. Distances are in metres. Find the outward flux of $F=(2,1)$ m/s across the bank.]

#activity("7.1")[Keep the bank fixed. Calculate the outward flux for $(4,3)$ and for $(0,2)$. Sketch both arrows before calculating. Which field is tangent to the bank?]

#pagebreak(weak:true)
*Absorbing the arc length into the normal*

Let $r(t)=(x(t),y(t))$ follow a regular piece of the positive boundary. Dividing the velocity by its speed gives the unit tangent. Turning it clockwise gives
$ T=(x',y')/norm(r'), quad n=(y',-x')/norm(r'). $
A short time interval contributes arc length $dif s=norm(r') dif t$. The speed in this expression cancels the denominator in the normal, leaving
$ n dif s=(y',-x') dif t=(dif y,-dif x). $
Thus for $F=(P,Q)$ we have two ways to use the same pair of coordinate increments.
#align(center,table(columns:3,stroke:none,inset:5pt,
  [*Measurement*],[*Direction*],[*Contribution*],
  [Circulation],[Along $T$],[$P dif x+Q dif y$],
  [Outward flux],[Along $n$],[$P dif y-Q dif x$],
))

*Check the sign* On a bottom edge travelled to the right, $dif x>0$ and $dif y=0$. An upward current has $Q>0$ and enters the region. The expression $-Q dif x$ is indeed negative.

#example("7.2",title:"Two measurements on the same circle",solution:[
  Take $r(t)=(2 cos t,2 sin t)$ for $0 <= t <= 2 pi$. Then
  $ dif r=(-2 sin t,2 cos t) dif t, quad n dif s=(2 cos t,2 sin t) dif t. $
  The radial field equals $(2 cos t,2 sin t)$ on the circle. Its dot product with $dif r$ is zero. Its dot product with $n dif s$ is $4(cos^2 t+sin^2 t) dif t=4 dif t$. The circulation is zero and the outward flux is $8 pi$.
])[Compare circulation and outward flux for $F=(x,y)$ on the positive circle of radius 2 centred at the origin.]

#activity("7.2")[On the same circle use $F=(-y,x)$. Predict both measurements from the direction of the arrows. Check with the two coordinate formulas.]

*If the boat turns round* The physical outward direction still points away from the disc. A clockwise trip puts that direction on the boat's left. To use a clockwise parametrisation for outward flux, use $(-dif y,dif x)$ instead. Reversing the walk changes circulation but leaves flux through a fixed outward normal unchanged.

#pagebreak(weak:true)
#h2[Green's theorem in flux form]

Consider a small patch of water inside the survey route. Water leaving that patch across a shared edge enters the next patch. When we add the signed outflows of all the patches, these internal transfers cancel. Only the exchange across the outside boundary and any island boundaries survives.

To turn this observation into an exact equation, look at the flux integrand again. It is the work integrand for a different field,
$ P dif y-Q dif x=(-Q) dif x+P dif y. $
Apply Section 6 to $G=(-Q,P)$. Its scalar curl is $P_x-(-Q)_y=P_x+Q_y$, precisely the divergence of $F$.

*Planar divergence theorem* Let $D$ be a bounded region of the kind considered in Section 6, with positively oriented, piecewise smooth boundary. Suppose $P$ and $Q$ have continuous first partial derivatives on an open set containing the closed region. Then
$ integral.cont_(partial D) (P dif y-Q dif x)
  = integral.double_D (P_x+Q_y) dif A. $
The right side adds up local net outflow per unit area. A zero total allows inflow and outflow at different places on the boundary.

#example("7.3",title:"A budget with both inflow and outflow",solution:[
  Here $P_x=2x$ and $Q_y=-1$. The theorem gives
  $ Phi=integral_0^2 integral_0^1 (2x-1) dif y dif x
    = 4-2=2. $
  On the right edge the outward speed is 4 over length 1. On the top edge it is $-1$ over length 2. The other two edges have zero normal speed. Hence the edge total is $4-2=2$.
])[Find the outward flux of $F=(x^2,-y)$ across the boundary of $[0,2] times [0,1]$. Check by inspecting the edges.]

#activity("7.3")[Move the right edge to $x=b$ with $b>0$. Find the value of $b$ giving zero net flux. At that value, how much crosses the right edge and how much enters across the top?]

*Choosing a method* Here the edge check was short because the normals lined up with the axes. If the boundary had many sloping or curved pieces, the single expression $2x-1$ might still be easy to integrate over the interior.

#pagebreak(weak:true)
*Where does the water enter an annulus?*

Take $1 <= x^2+y^2 <= 9$. Follow a ray from the centre to the right. At the inner circle, leaving the shaded region means moving towards the centre. At the outer circle it means moving away from the centre.

#align(center,block(width:118mm,height:50mm,{
  place(dx:8mm,dy:2mm,circle(radius:23mm,fill:rgb("#eeeaf6"),stroke:ink+.8pt))
  place(dx:23.33mm,dy:17.33mm,circle(radius:7.67mm,fill:white,stroke:ink+.8pt))
  arrow((38.67mm,25mm),(29mm,25mm),col:warm)
  arrow((54mm,25mm),(65mm,25mm),col:warm)
  arrow((38.67mm,25mm),(38.67mm,37mm))
  arrow((54mm,25mm),(54mm,13mm))
  place(dx:70mm,dy:12mm,text(fill:ink)[Positive tangent])
  place(dx:70mm,dy:23mm,text(fill:warm)[Outward normal])
  place(dx:70mm,dy:34mm,[$1 <= x^2+y^2 <= 9$])
}))

#example("7.4",title:"A source outside the water",solution:[
  Write $r=sqrt(x^2+y^2)$. The field points radially away from the centre with magnitude $1/r$. On the outer circle the flux is $(1/3)(6 pi)=2 pi$. On the inner circle it is $(-1)(2 pi)=-2 pi$. The total is zero.

  Indeed, away from the centre,
  $ P_x=(y^2-x^2)/r^4, quad Q_y=(x^2-y^2)/r^4. $
  The divergence vanishes everywhere in the annulus. All the water that enters through the inner circle leaves through the outer one.
])[For $F=(x,y)/(x^2+y^2)$ compute the signed flux through each boundary component. Check the total using divergence.]

#activity("7.4")[Replace the field by $(x,y)$. Calculate the two signed fluxes and check their sum by integrating the divergence over the annulus.]

*Revisiting the vortex* Turning the field of Example 7.4 anticlockwise through a right angle gives the vortex of Section 5. The outward flux across a circle about the origin becomes anticlockwise circulation around that circle. In both problems a calculation over the entire disc would fail at the origin.

#pagebreak(weak:true)
#h2[Area from a boundary]

Suppose the boat recorded only its position. We still know the coordinates along the boundary. Could a suitable choice of field make its flux equal the area of the lake?

The area is $integral.double_D 1 dif A$. We therefore want a field whose divergence is 1. The simplest choice is $(x,0)$. Another is $(0,y)$. Averaging them gives $(x/2,y/2)$. The flux theorem applied to these three fields gives three formulas for the same area,
$ A=integral.cont_(partial D) x dif y
  =-integral.cont_(partial D) y dif x
  =1/2 integral.cont_(partial D) (x dif y-y dif x). $

*Reading the first formula geometrically* Imagine a horizontal strip of thickness $dif y$ in a disc. Travel upwards on the right and downwards on the left. At the same height the two contributions combine to give $(x_"right"-x_"left") dif y$, the area of the strip. This also explains why moving the disc sideways leaves the result unchanged.

#example("7.5",title:"Let the straight edge disappear",solution:[
  Use $-integral.cont y dif x$. The bottom edge has $y=0$ so it contributes nothing. On the parabola, the positive direction takes us from $(2,0)$ back to $(0,0)$. Thus
  $ A=-integral_2^0 (2x-x^2) dif x=4-8/3=4/3. $
  The minus sign in the formula and the decreasing limits are both needed.
])[Find the area enclosed by $y=2x-x^2$ and the horizontal axis. Choose a formula that makes one piece of the calculation vanish.]

#activity("7.5")[Check Example 7.5 using $integral.cont x dif y$. Write $dif y$ in terms of $dif x$ on the upper arc. Why is there no need to split the arc at its highest point?]

*What if the route has several components?* Use each formula on the full positive boundary. A clockwise trip round an island automatically subtracts its area. A second anticlockwise lap of the outer shore would count its enclosed area twice. Check the record for repeated laps before interpreting the result.

#pagebreak(weak:true)
*An ellipse from a single lap*

For $a,b>0$ the ellipse with horizontal and vertical semi-axes $a$ and $b$ has parametrisation
$ x=a cos t, quad y=b sin t, quad 0 <= t <= 2 pi. $
At $t=0$ the point is $(a,0)$ and its velocity is $(0,b)$. This is the upward direction at the rightmost point, as required.

#align(center,block(width:104mm,height:48mm,{
  place(dx:8mm,dy:5mm,ellipse(width:80mm,height:38mm,fill:rgb("#eeeaf6"),stroke:ink+.8pt))
  place(line(start:(4mm,24mm),end:(94mm,24mm),stroke:grey+.6pt))
  place(line(start:(48mm,1mm),end:(48mm,47mm),stroke:grey+.6pt))
  arrow((88mm,24mm),(88mm,7mm),col:warm)
  place(dx:90mm,dy:6mm,text(fill:warm)[$r'(0)$])
  place(dx:89mm,dy:26mm,[$(a,0)$])
  place(dx:64mm,dy:18mm,[$a$])
  place(dx:50mm,dy:12mm,[$b$])
  place(dx:42mm,dy:26mm,[$O$])
}))

#example("7.6",title:"A constant integrand on a changing curve",solution:[
  Differentiating gives $x'=-a sin t$ and $y'=b cos t$. The two products combine neatly,
  $ x y'-y x'=a b cos^2 t+a b sin^2 t=a b. $
  Hence $A=1/2 integral_0^(2 pi) a b dif t=pi a b$. For $a=b=R$ this reduces to $pi R^2$. Doubling just the horizontal semi-axis doubles the area, as stretching the picture suggests.
])[Use the symmetric formula to derive the area of the ellipse. Check the circular case.]

The constant above has a geometric meaning. The line from the centre to the moving point sweeps out equal areas in equal parameter intervals. The speed along the ellipse, however, is $b$ at the rightmost point and $a$ at the top.

#activity("7.6")[A track has $x=5+3 cos t$ and $y=-2+2 sin t$ for one full turn starting at $t=0$. Use $integral.cont x dif y$ to find its area. Identify the term that integrates to zero. What signed result would a clockwise lap give?]

#pagebreak(weak:true)
*When the survey gives a list of points*

A position recorder supplies samples, not a continuous formula. Join consecutive readings by straight segments and close the last gap. This gives an exact area for the resulting simple polygon. The area of a curved shoreline may differ from it.

For one segment from $(u,v)$ to $(w,z)$ put
$ x=u+t(w-u), quad y=v+t(z-v), quad 0 <= t <= 1. $
Substitute into the symmetric formula. The two terms containing $t$ cancel,
$ x y'-y x'=u(z-v)-v(w-u)=u z-v w. $
Thus one edge contributes $(u z-v w)/2$. Add these signed contributions around the polygon. This is the *shoelace formula*. Individual terms may be negative even when the polygon is traversed anticlockwise.

#example("7.7",title:"Four survey markers",solution:[
  For each row multiply the first horizontal coordinate by the second vertical coordinate, then subtract the other diagonal product.
  #align(center,table(columns:3,stroke:none,inset:3pt,
    [*From*],[*To*],[$u z-v w$],
    [$(1,1)$],[$(5,1)$],[$1-5=-4$],
    [$(5,1)$],[$(4,3)$],[$15-4=11$],
    [$(4,3)$],[$(1,3)$],[$12-3=9$],
    [$(1,3)$],[$(1,1)$],[$1-3=-2$],
  ))
  The sum is 14, giving area 7. The parallel sides have lengths 4 and 3 and are 2 units apart. The trapezium formula gives $(4+3) times 2/2=7$ too.
])[A survey visits $(1,1)$, $(5,1)$, $(4,3)$ and $(1,3)$ in order before returning to the start. Find the area and check it geometrically.]

#activity("7.7")[The recorder missed the last segment back to the starting point. What result would the incomplete sum give? Now reverse the complete trip. Explain why taking absolute values edge by edge would give the wrong area.]

*Back to the boat* If the route crosses itself, a signed sum can count one lobe positively and another negatively. For the total area of two disjoint interiors meeting at a crossing, separate the loops and orient each one positively before adding.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]

- With the region on the left, the outward normal points right. Use $n dif s=(dif y,-dif x)$, including on the boundary of a hole.
- Circulation adds the tangential component. Outward flux adds the normal component. Green's theorem converts them into integrals of $Q_x-P_y$ and $P_x+Q_y$, respectively, under the regularity conditions of Section 6.
- A field with divergence 1 gives area as outward flux. For a single positive lap the symmetric formula is $1/2 integral.cont (x dif y-y dif x)$. For straight segments it yields the shoelace formula.

#h2(numbered:false)[Exercises]

#prompt("7.1")[Travel from $(1,4)$ to $(4,0)$ with the region on your left. Find the outward unit normal and the flux of $(2,-1)$ across this segment.]

#prompt("7.2")[For $F=(x-y,x+y)$ find both the circulation and outward flux on the positive circle of radius 3 centred at the origin. Check by separating radial and tangential parts.]

#prompt("7.3")[Calculate the outward flux of $(x^2,x y)$ across the triangle with vertices $(0,0)$, $(2,0)$ and $(0,1)$. Verify by integrating on the sloping side.]

#prompt("7.4")[For $(x,y)/(x^2+y^2)$ find the outward flux across the square $[-2,2] times [-2,2]$ by removing a small disc. What changes for $[1,5] times [-2,2]$?]

#prompt("7.5")[Find the area between $x=y^2$ and $x=2y$ using a boundary integral. Indicate the direction on each arc.]

#prompt("7.6")[A boat follows $(4 cos t,-3 sin t)$ for $0 <= t <= 2 pi$. Compute the symmetric signed area and the actual enclosed area. Find the outward flux of $(2x,y)$ across the ellipse.]

#prompt("7.7")[A plot has vertices $(0,0)$, $(4,0)$, $(4,1)$, $(2,1)$, $(2,3)$ and $(0,3)$ in order. Use the shoelace formula and check by subdivision.]

#prompt("7.8")[An elliptical lake with semi-axes 5 and 3 contains a circular island of radius 1. For $F=(x-y,x+y)$ find the outward flux and positive circulation over the full water boundary. How much would each answer change if you omitted the island boundary?]
