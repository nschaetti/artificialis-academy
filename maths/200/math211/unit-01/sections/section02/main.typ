#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#h1[Scalar and vector outputs]

At noon you tap a point on a weather map. The pressure layer reports 1008 hectopascals. The wind layer shows an arrow. You have selected exactly the same location twice. Why does one layer need a number and the other an arrow?

In Section 1 we used a pair of coordinates to locate a sensor. We now ask what a sensor at that point would report. Throughout the first example, keep the time and altitude fixed.

#h2[One input, two kinds of output]

Let $D$ be a region of the plane. A point $p=(x,y)$ in $D$ gives the distances east and north of a reference station, in kilometres. A function assigns *exactly one* output to each allowed input. The complete pair is one input.

A pressure map $P$ assigns a real number to each point. We write
$ P: D -> RR, quad (x,y) arrow.r.bar P(x,y). $
The first arrow tells us which sets are involved. Read the second as “is sent to”. We call $P$ a *scalar field* because it gives one scalar at each location.

For horizontal wind we want both the eastward and the northward velocity. Write
$ W: D -> RR^2, quad W(x,y)=(u(x,y),v(x,y)). $
The output is one vector with two components. Drawing that vector with its tail at the observation point gives a *vector field*. Its components are velocities in metres per second. Adding this pair directly to a position in kilometres would make no physical sense.

#block(breakable:false)[
#example("2.1",title:"Reading the layers",solution:[
  The pressure is $1012-2(3)+2=1008$ hPa. The wind is $(3,4)$ m/s, so the air is moving eastwards and northwards. Its speed is $sqrt(3^2+4^2)=5$ m/s. The pressure, velocity and speed all refer to the same point.
])[A local model uses $P(x,y)=1012-2x+y$ and $W(x,y)=(y+1,7-x)$. What would you report at $(3,2)$?]
]

#activity("2.1")[Use the same model at $(3,-4)$. Compare the speed with that at $(3,2)$. Could you reconstruct the wind arrow from speed alone? Give a second possible arrow.]

#h2[Which inputs are allowed?]

The *domain* is the set of inputs on which the function is defined. A formula can rule out some inputs. A physical model can impose further limits. A pressure formula may be easy to evaluate a thousand kilometres away even though a local forecast has no justification there.

Consider the surface height $H(x,y)=sqrt(9-x^2-y^2)$ in metres, with $x$ and $y$ also measured in metres. Real square roots require
$ 9-x^2-y^2 >= 0 quad <==> quad x^2+y^2 <= 9. $
The largest real domain is a closed disc. A point on the rim is allowed because $sqrt(0)=0$. What changes if we take the reciprocal of the height?

#diagram(image("../../figures/domains.svg",width:96%),[The same interior with two boundary rules. A solid circle includes the rim. A dashed circle excludes it.])

#block(breakable:false)[
#example("2.2",title:"Combining two restrictions",solution:[
  The square root requires $x^2+y^2<=9$. The denominator requires $y!=0$. Both must hold, so we remove the entire horizontal diameter from the closed disc. The point $(0,3)$ remains and gives zero. The point $(3,0)$ is excluded even though the numerator is zero there.
])[Find the largest real domain of $F(x,y)=sqrt(9-x^2-y^2)/y$. Test $(0,3)$ and $(3,0)$.]
]

#activity("2.2")[Find the largest real domain of $G(x,y)=ln(y-x^2)/sqrt(4-y)$. Sketch the two boundary curves. Decide whether $(0,1)$, $(1,1)$ and $(1,4)$ are allowed.]

#h2[Which outputs can occur?]

In $f:D -> Y$, the set $Y$ is the *codomain*. The *range*, also called the image of $D$, consists of the values that actually occur:
$ f(D) = {f(p) : p in D} subset.eq Y. $
An output in $Y$ may have no input that produces it. For instance, $H$ takes real values but can never give a negative height.

A range calculation needs two arguments. First exclude impossible values by finding bounds. Then show that each proposed value is attained. Finding the highest and lowest values alone can leave gaps undetected.

#block(breakable:false)[
#example("2.3",title:"Every height on the dome",solution:[
  On the closed disc, $0<=9-x^2-y^2<=9$, so $0<=H<=3$. Now choose any target height $t in [0,3]$. On the positive horizontal radius take $x=sqrt(9-t^2)$ and $y=0$. This point lies in the disc and gives
  $ H(x,0)=sqrt(9-(9-t^2))=abs(t)=t. $
  Every height in $[0,3]$ occurs. With the rim removed, the same construction works for $0<t<=3$, but no point gives zero. The range becomes $(0,3]$.
])[Find the range of $H$ on the closed disc. What changes on the open disc?]
]

There can be many ways to achieve a target. For example, $H(x,y)=2$ precisely when $x^2+y^2=5$. The inputs form a circle of radius $sqrt(5)$. In Section 3 we will use these sets of equal height to draw contour maps.

#activity("2.3")[Let $q(x,y)=x^2+y^2$ on the ring $1<=x^2+y^2<4$. Find the range and give an input for each attainable value. What is the set of inputs producing 1? What about 4?]

#h2[Components and dimensions]

Return to $W=(u,v)$. Reading only the eastward velocity gives the scalar function $u$. Reading only the northward velocity gives $v$. To reconstruct the arrow, evaluate both functions at the same point, in the agreed order.

In general, for $D subset.eq RR^n$ we can write
$ F: D -> RR^m, quad F(x)=(F_1(x),dots,F_m(x)). $
Here $x=(x_1,dots,x_n)$ is the whole input. Each component $F_i:D -> RR$ may depend on all $n$ coordinates. The index $i$ selects an output. It does not select which inputs the component is allowed to use.

#block(breakable:false)[
#example("2.4",title:"Three readings from two controls",solution:[
  The input has two coordinates. The output has three, so $F: RR^2 -> RR^3$. Substitution gives $F(4,1)=(5,3,8)$ and $F_2(4,1)=3$. Adding the first two components gives $(x+y)+(x-y)=2x$, exactly the third. The proposed triple fails because $5+3!=9$.
])[A device reports $F(x,y)=(x+y,x-y,2x)$. Specify its input and output dimensions. Find $F(4,1)$ and $F_2(4,1)$. Could it ever report $(5,3,9)$?]
]

Although the device displays three numbers, only two can be chosen freely. For any first two readings $a,b$, choosing $x=(a+b)/2$ and $y=(a-b)/2$ gives $(a,b,a+b)$. The range is a plane in three-dimensional output space. The number of output slots and the dimension of the range answer different questions.

#activity("2.4")[Define $T(s,t)=(s t,s+t,s-t)$. Evaluate $T(2,-1)$ and $T(-1,2)$. Which components change when the inputs are exchanged? Can $(0,2,0)$ occur?]

#h2[Building a colour map]

A camera associates a colour with every pixel. Imagine a continuous square image before sampling it on a grid. For a point $(x,y)$ in $[0,1]^2$, we want three intensities in the order red, green, blue. Each must be between 0 and 1. Our design is
$ C:[0,1]^2 -> [0,1]^3, quad C(x,y)=(x,y,1-x). $
Here $[0,1]^2$ means that both coordinates independently lie in $[0,1]$. Increasing $x$ raises red and lowers blue. Increasing $y$ raises green. Try predicting the four corners before looking at the figure.

#diagram(image("../../figures/colour.svg",width:94%),[Samples of the colour map. Moving right changes two channels. Moving up changes one. The marked sample has coordinates $(0.75,0.5)$.])

#block(breakable:false)[
#example("2.5",title:"Can the image contain pure green?",solution:[
  Each triple has red plus blue equal to 1. Pure green fails this test. The second triple passes, and the first two channels determine the input $(0.75,0.5)$. Substitution confirms the blue intensity $1-0.75=0.25$.
])[Can the map produce $(0,1,0)$ or $(0.75,0.5,0.25)$? For each possible colour, locate a pixel.]
]

#activity("2.5")[Design a colour map on the same square whose red intensity is $x$, whose green intensity is $y$, and whose blue intensity is the average of red and green. Check the output bounds. Can it show pure white? Can it show pure blue?]

A second function can process the output of the first. To make a simple greyscale preview, use the arithmetic mean $M(r,g,b)=(r+g+b)/3$. The composite function takes a location straight to a single intensity:
$ (M compose C)(x,y)=M(x,y,1-x)=(1+y)/3. $
All horizontal colour changes vanish from this preview. We can explain the loss of information directly. Red gains exactly what blue loses, so their sum stays constant. This mean is a convenient calculation for our model. A display designed for human vision may weight the channels differently.

#activity("2.6")[Replace the mean by $L(r,g,b)=(2r+g+b)/4$. Find $(L compose C)(x,y)$ and its range. Give two distinct points that have different colours but the same value of $L$.]

#h2(numbered:false)[Summary]
- A function assigns one output to each input in its domain. The output may have several components.
- The codomain specifies the target set. The range contains exactly the outputs achieved. Prove both containment and attainability.
- For $F:D -> RR^m$ with $D subset.eq RR^n$, count $n$ input coordinates and $m$ output components. Relations among the components can restrict the range.
- A scalar measurement of a vector can discard information, as speed does for wind direction.

#pagebreak(weak:true)
#h2(numbered:false)[Exercises]
#prompt("2.1")[At a fixed time, a station records pressure and three wind components at each location $(x,y,z)$. Write signatures for the pressure, wind, wind speed and combined pressure–wind record. Give units for each output.]
#prompt("2.2")[Find and sketch the largest real domains of $f(x,y)=sqrt(y-x^2)$ and $g(x,y)=1/sqrt(y-x^2)$. Choose a point that belongs to exactly one domain.]
#prompt("2.3")[A row of instruments reports $F(x,y)=(sqrt(x+y),ln(x-y))$. Find the joint domain. Evaluate $F(2,1)$ and explain why $F(1,1)$ cannot be reported.]
#prompt("2.4")[For $f(x,y)=x-y$ on $[0,1]^2$, prove that the range is $[-1,1]$ by constructing an input for each target. Find every input giving the maximum.]
#prompt("2.5")[Let $A(s,t)=(s+t,s-t,s^2-t^2)$. Derive a relation between the three outputs. Show that every triple satisfying it occurs. Test $(3,1,3)$ and $(3,1,4)$.]
#prompt("2.6")[At position $(x,y)$ a flow model gives $V(x,y)=(-y,x)$. Describe all positions where the speed is 2. Find the positions where the velocity is $(0,2)$ and explain the difference.]
#prompt("2.7")[A graphics program uses $K(x,y)=(x,y,1-x-y)$ on the unit square. Find the largest part of the square on which all three channels lie in $[0,1]$. Describe the exact range. Can it display three equal intensities?]
#prompt("2.8")[A microphone moves along $p(t)=(2t,1-t)$ for $0<=t<=1$. A sound model is $S(x,y)=x^2+4y^2$. Write the composite as a function of time and find its minimum and maximum by completing the square. Does a given reading determine the time?]
