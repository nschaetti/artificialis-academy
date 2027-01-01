#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let ink = rgb("#583B83")
#let warm = rgb("#af4229")
#let grey = rgb("#9c92ab")
#h1[Scalar path integrals]

The cable in Unit 1 was about 25.84 m long. Near the top of the tank it needs a heavier protective sleeve. The supplier quotes a mass per metre at each height. Which of these numbers should we multiply by the total length?

#h2[Weighted lengths]

Start with a cable made of three uniform pieces. A metre in one piece can contribute more mass than a metre in another. The diagram shows the length of each piece and its mass per metre.

#align(center,block(width:127mm,height:30mm,{
  for (x,w,l,d,c) in ((3,40,2,100,ink),(43,20,1,180,warm),(63,60,3,120,ink)) {
    place(dx:x*1mm,dy:13mm-d*.014mm,rect(width:w*1mm,height:d*.028mm,fill:c))
    place(dx:x*1mm,dy:3mm,block(width:w*1mm,align(center,text(size:9pt)[#d g/m])))
    place(dx:x*1mm,dy:20mm,block(width:w*1mm,align(center,[$#l$ m])))
  }
  for x in (3,43,63,123) {
    place(line(start:(x*1mm,17mm),end:(x*1mm,20mm),stroke:grey+.6pt))
  }
}))

#example("1.1",title:"Which average belongs on the label?",solution:[
  The pieces contribute $2 times 100=200$ g, $1 times 180=180$ g and $3 times 120=360$ g. The total is 740 g. Spread evenly over 6 m, this is about 123.33 g/m. Averaging the three labels equally gives about 133.33 g/m, assigning the shortest piece as much influence as the longest.
])[Find the mass of the cable and the mass per metre of a uniform cable of the same length and mass.]

#activity("1.1")[Keep the first piece unchanged. Exchange the lengths of the 180 g/m and 120 g/m pieces. Predict the change in mass before calculating it. Does the unweighted average of the labels change?]

Each contribution is a product of a local value and a length. If a scalar field $f$ gives the local value and the pieces have lengths $Delta s_i$, our sum has the form
$ sum_(i=1)^n f(p_i) Delta s_i, $
where $p_i$ is a point on piece $i$. This is exact for a constant value on each piece. What if the coating changes continuously?

#pagebreak(weak:true)
*From samples to an integral*

Suppose a continuous scalar field $f$ is defined along a piecewise smooth path $C$. Mark points in traversal order. On each short arc, choose a sample point $p_i$ and use its value throughout that arc. As the largest arc length tends to zero, the weighted sums converge to the *scalar path integral*, also called a scalar line integral,
$ integral_C f dif s = lim_(max_i Delta s_i -> 0) sum_(i=1)^n f(p_i) Delta s_i. $
The symbol $dif s$ tells us to accumulate with respect to distance along the path. The subscript $C$ tells us where to sample. With $f=1$ every piece contributes just its own length, so $integral_C 1 dif s=L(C)$.

#example("1.2",title:"Bracketing the answer",solution:[
  The two pieces each have length 1 m. Left endpoints give $100+110=210$ g, while right endpoints give $110+120=230$ g. Because the density increases, these are lower and upper bounds. The midpoints give $105+115=220$ g. For this linear variation each midpoint value equals the average over its piece, so the midpoint estimate is exact.
])[A straight wire runs from $x=0$ to $x=2$ metres. Its density is $100+10x$ g/m. Split it into two equal pieces and estimate the mass using left endpoints, right endpoints and midpoints.]

#activity("1.2")[Repeat the lower and upper estimates with four equal pieces. What happens to the width of the interval containing the true mass? Why must each sample now be multiplied by $1/2$?]

*An estimate worth keeping* If $m <= f <= M$ everywhere along a path of length $L$, each short piece satisfies
$ m Delta s_i <= f(p_i) Delta s_i <= M Delta s_i. $
Add and take the limit to obtain
$ m L <= integral_C f dif s <= M L. $
For the wire above, even the two extreme densities give the quick check $200 <= "mass in grams" <= 240$.

#pagebreak(weak:true)
*How to calculate with a parameter*

Let $r(t)$ trace the path for $a <= t <= b$. In Unit 1 we found the accumulated length
$ s(t)=integral_a^t norm(r'(u)) dif u. $
The fundamental theorem of calculus gives $s'(t)=norm(r'(t))$. Thus a small parameter step $Delta t$ covers approximately $norm(r'(t)) Delta t$ units of length. Substitution in the weighted sum gives our working formula
$ integral_C f dif s=integral_a^b f(r(t)) norm(r'(t)) dif t. $
The factor $f(r(t))$ samples the field. The factor $norm(r'(t))$ converts a parameter interval into length. For a path with corners, use this formula on each smooth piece and add.

#example("1.3",title:"A diagonal sensor strip",solution:[
  Along the strip, $x=3t$ and $y=4t$, so $f(r(t))=1+3t$. The derivative is $(3,4)$, with length 5. Hence
  $ integral_C f dif s=integral_0^1 (1+3t)5 dif t
    =5(1+3/2)=25/2. $
  As a check, the strip has length 5 and the field varies linearly from 1 to 4. Its average along the strip is $5/2$. Omitting the factor 5 would return only $5/2$.
])[A strip runs from $(0,0)$ to $(3,4)$ along $r(t)=(3t,4t)$ for $0 <= t <= 1$. Integrate the field $f(x,y)=1+x$ along it.]

#activity("1.3")[Describe the same segment using $q(u)=(3u/5,4u/5)$ for $0 <= u <= 5$. Find $f(q(u))$, the speed and the integral. What does the parameter $u$ measure?]

When the parameter is distance itself the conversion factor equals one. With any other parameter, calculate the factor before deciding whether you can simplify it.

#pagebreak(weak:true)
#h2[Density and mass]

The *linear density* $lambda$ of a thin wire gives mass per unit length. If coordinates are measured in metres and density in grams per metre, the mass in grams is
$ m=integral_C lambda dif s. $
A physical density is nonnegative. A signed quantity such as charge per metre can also be integrated, but positive and negative contributions may cancel.

#example("1.4",title:"A curved wire with a thick end",solution:[
  On the curve the density is $6t$ and the derivative is $(1,2t)$. The speed is $sqrt(1+4t^2)$. Thus
  $ m=integral_0^1 6t sqrt(1+4t^2) dif t. $
  Put $u=1+4t^2$, so $dif u=8t dif t$. At the endpoints $u=1$ and $u=5$. We obtain
  $ m=3/4 integral_1^5 sqrt(u) dif u
     =1/2 (5 sqrt(5)-1) approx 5.09 " g". $
  Ignoring the slope gives $integral_0^1 6t dif t=3$ g. That calculation assigns one horizontal metre to the wire and misses the extra length where the wire is steepest.
])[A fine wire follows $r(t)=(t,t^2)$, $0 <= t <= 1$, with coordinates in metres. Its linear density is $lambda(x,y)=6x$ g/m. Find its mass.]

#activity("1.4")[At what parameter value does the height reach $1/4$ m? Find the mass up to that point. Does the first half of the horizontal span contain half the mass? Give two reasons for your answer.]

For a graph $y=g(x)$ we may take $r(x)=(x,g(x))$. This gives a useful form of the same rule,
$ integral_C f dif s=integral_a^b f(x,g(x)) sqrt(1+g'(x)^2) dif x. $
The square root accounts for the slope. A vertical segment requires another parameter, for example its height.

#pagebreak(weak:true)
*The helical cable*

Return to the two-turn rail of radius 2 m and total rise 6 m. Unroll the tank as in Unit 1. The cable becomes a straight diagonal. Its coating grows heavier with height, from 100 g/m at the bottom to 160 g/m at the top.

#align(center,block(width:128mm,height:49mm,{
  let p(t)=(7mm+94mm*t,36mm - 27mm*t)
  place(dx:7mm,dy:9mm,rect(width:94mm,height:27mm,stroke:grey+.6pt,fill:rgb("#f5f2fa")))
  place(line(start:(54mm,9mm),end:(54mm,36mm),stroke:(paint:grey,dash:"dashed")))
  for i in range(60) {
    place(line(start:p(i/60),end:p((i+1)/60),stroke:ink+(1.2+i*.04)*1pt))
  }
  for (i,d) in (100,130,160).enumerate() {
    let a=p(i/2)
    place(dx:a.at(0) - 1mm,dy:a.at(1) - 1mm,circle(radius:1mm,fill:warm))
    place(dx:a.at(0)+2mm,dy:a.at(1) - 7mm,text(size:9pt)[#d g/m])
  }
  place(dx:103mm,dy:20mm,[$6$ m])
  place(dx:23mm,dy:39mm,[$4 pi$ m])
  place(dx:70mm,dy:39mm,[$4 pi$ m])
}))
#example("1.5",title:"Mass of the two-turn cable",solution:[
  Write $b=3/(2 pi)$ and $K=sqrt(4+b^2)$. The derivative $(-2 sin t,2 cos t,b)$ has constant length $K$. Since $z=b t$, the mass is
  $ m &= K integral_0^(4 pi) (100+10 b t) dif t \
      &= K (400 pi+80 b pi^2)=130(4 pi K). $
  The length $4 pi K=sqrt(64 pi^2+36)$ is approximately 25.839 m. The mass is about 3359 g, or 3.36 kg. Each metre gains the same amount of height, so the mean density is exactly halfway between the endpoint values.
])[Use $r(t)=(2 cos t,2 sin t,3t/(2 pi))$ for $0 <= t <= 4 pi$ and $lambda=100+10z$ g/m. Find the cable mass.]

#activity("1.5")[The two turns have equal lengths. Calculate the average density on each turn and the fraction of the mass in the upper turn. Would a uniform cable of the same total mass give the same fraction?]

#pagebreak(weak:true)
*Which average does a sensor report?*

A scanner moves along a straight wire of length 1 m. Its position after $t$ seconds is $x=t^2$ for $0 <= t <= 1$. It samples density at equal time intervals. Near the start it moves slowly and records many readings in a short distance.

#let marks(square) = block(width:129mm,height:17mm,{
  place(dx:0mm,dy:3mm,text(size:9pt,if square [Equal times] else [Equal lengths]))
  place(line(start:(27mm,5mm),end:(123mm,5mm),stroke:grey+.8pt))
  for i in range(5) {
    let u=i/4
    let x=27mm+96mm*(if square {u*u} else {u})
    place(dx:x - .85mm,dy:4.15mm,circle(radius:.85mm,fill:if square {warm} else {ink}))
  }
  place(dx:26mm,dy:8mm,text(size:8pt)[0])
  place(dx:120mm,dy:8mm,text(size:8pt)[1 m])
})
#align(center,stack(dir:ttb,marks(true),marks(false)))
For a path of positive length $L$, the *average with respect to length* is
$ overline(f)_C=1/L integral_C f dif s. $
For density, this is the density of a uniform wire with the same length and mass. Each metre receives the same weight.

#example("1.6",title:"A scanner that speeds up",solution:[
  The reading is $3t^2$. The time average over one second is $integral_0^1 3t^2 dif t=1$ g/m. The speed is $2t$ m/s. Weighting by distance gives the mass
  $ m=integral_0^1 3t^2 (2t) dif t=3/2 " g". $
  Dividing by 1 m gives 1.5 g/m. The time average is smaller because the scanner spends more time near the low-density end.
])[For $lambda(x)=3x$ g/m compare the continuous time average of the readings with the average density along the wire.]

#activity("1.6")[A second scanner follows $x=1-(1-t)^2$ over the same second. Predict which end it samples more heavily. Calculate the time average and verify the length average using its speed.]

#pagebreak(weak:true)
#h2[Orientation independence]

Suppose a wire is measured from the other end. For $r$ on $[a,b]$, set $q(u)=r(a+b-u)$ on the same interval. Then
$ q'(u)=-r'(a+b-u), quad norm(q'(u))=norm(r'(a+b-u)). $
The sign disappears when we take the length. Substituting $t=a+b-u$ gives
$ integral_a^b f(q(u))norm(q'(u)) dif u
  &= -integral_b^a f(r(t))norm(r'(t)) dif t \
  &= integral_a^b f(r(t))norm(r'(t)) dif t. $
The reversed bounds cancel the minus sign from the substitution. The argument works even when $f$ takes negative values.

#example("1.7",title:"Starting at the top",solution:[
  Take $q(u)=r(4 pi-u)$, $0 <= u <= 4 pi$. Now $z=6-b u$ and the density is $160-10b u$. The speed remains $K$. Thus
  $ m=K integral_0^(4 pi)(160-10 b u) dif u
    =K(640 pi-80 b pi^2)=130(4 pi K). $
  The first metre now carries the heaviest coating. The total still agrees with Example 1.5.
])[Reverse the helical cable parametrisation and recompute its mass. Use $b=3/(2 pi)$ and $K=sqrt(4+b^2)$.]

#activity("1.7")[A wire on $0 <= x <= 2$ has signed charge density $x-1$ coulombs per metre. Integrate in both directions. Find the separate charges on the two halves. Does zero total charge imply zero charge density?]

More generally, if $q(u)=r(phi(u))$ then $norm(q'(u))=norm(r'(phi(u))) abs(phi'(u))$. A continuously differentiable monotone clock covering the original interval once preserves the integral, just as it preserves arc length. A clock that doubles back can count a piece twice.

#pagebreak(weak:true)
*Same endpoints, different routes*

Compare a straight segment from $A=(0,0)$ to $B=(1,1)$ with the broken path through $D=(1,0)$. On both routes use $f(x,y)=1+y$. Every point on the upper part of the diagram carries a larger weight than a point directly below it.

#align(center,block(width:114mm,height:44mm,{
  let a=(14mm,35mm)
  let d=(46mm,35mm)
  let b=(46mm,3mm)
  place(line(start:a,end:d,stroke:warm+1.5pt))
  place(line(start:d,end:b,stroke:warm+1.5pt))
  place(line(start:a,end:b,stroke:ink+1.5pt))
  for p in (a,d,b) {
    place(dx:p.at(0) - .85mm,dy:p.at(1) - .85mm,circle(radius:.85mm,fill:black))
  }
  place(dx:8mm,dy:35mm,[$A$])
  place(dx:48mm,dy:35mm,[$D$])
  place(dx:48mm,dy:1mm,[$B$])
  place(dx:63mm,dy:12mm,text(fill:ink)[Direct segment $A B$])
  place(dx:63mm,dy:23mm,text(fill:warm)[Two pieces $A D B$])
}))
#example("1.8",title:"Comparing two installations",solution:[
  On $A B$ take $r(t)=(t,t)$ for $0 <= t <= 1$. The speed is $sqrt(2)$ and $f=1+t$, so the integral is $3 sqrt(2)/2$.

  Along $A D$ the field equals 1 and the length is 1. Along $D B$ use $(1,t)$ with speed 1. The total for the broken path is
  $ 1+integral_0^1 (1+t) dif t=5/2. $
  Each route gives its own value, which is unchanged if we walk that route backwards.
])[Compute the scalar path integral on both routes. Do the endpoints determine the result?]

#activity("1.8")[Replace $D$ by $E=(0,1)$. Compare the length and weighted integral of $A E B$ with those of $A D B$. Which part of the new route explains the difference?]

Returning along the direct segment after going out on it contributes another $3 sqrt(2)/2$. This makes sense for two strands of wire. When using a scanner to weigh a single strand, include each piece once, even if the scanner visits it twice.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]

- A scalar path integral adds the field value times the length of each small piece. Compute $integral_C f dif s$ by integrating $f(r(t)) norm(r'(t))$ over the parameter interval.
- The integral of 1 gives length. Integrating linear density gives mass. Divide a weighted integral by the positive path length to obtain the length average.
- Reverse the orientation and the value stays the same. Change the route or traverse a piece again and the value can change.

#h2(numbered:false)[Exercises]

#prompt("1.1")[A cable has 4 m at 70 g/m and 2 m at 130 g/m. Find its total mass and mean density. How much mass would you add by replacing one metre of the lighter cable with the heavier type?]

#prompt("1.2")[For $r(t)=(3t,4t)$, $0 <= t <= 2$, integrate $f(x,y)=x+y$ with respect to length. Find the length average. Check it against the endpoint values.]

#prompt("1.3")[A wire follows the upper semicircle of radius 2 m centred at the origin. Its density is $4+y$ g/m. Parametrise the wire, find its mass and give bounds based on the smallest and largest densities.]

#prompt("1.4")[For the graph $y=x^2$, $0 <= x <= 1$, integrate $f=x sqrt(1+4x^2)$ along the curve. Explain why two square-root factors occur.]

#prompt("1.5")[A helix has $r(t)=(3 cos t,3 sin t,4t)$ for $0 <= t <= pi$. Coordinates are in metres. For density $2+z$ g/m compute the mass, then verify it using $q(u)=r(pi-u)$.]

#prompt("1.6")[On the unit segment $0 <= x <= 1$ compare the parametrisations $x=t$ and $x=t^3$ on $[0,1]$ for $f(x)=x^2$. Calculate the two unweighted parameter integrals and the two scalar path integrals.]

#prompt("1.7")[A path goes from $(0,0)$ to $(2,0)$ to $(2,1)$ and back along the same two segments. For $f=2+x$ calculate the integral on each outward segment and over the full trip.]

#prompt("1.8")[On the unit circle the signed field is $f(x,y)=y$. Integrate over the upper and lower semicircles separately. Give the integral and average over the whole circle. What changes if you use $abs(y)$?]
