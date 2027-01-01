#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#h1[Continuity]

The technician has replaced the failed probe from Section 4. The new display reads 23 °C at the centre of the plate. Measurements nearby settle towards 20 °C from every direction. Could both observations be consistent with a continuous temperature field?

A limit gives a prediction from nearby values. Continuity asks whether the value at the point agrees with that prediction. We will use this local idea to answer a question about an entire plate. Must there be a hottest point?

#h2[Comparing a value with its limit]

Let $f:D -> RR$ and let $a in D$. We say that $f$ is *continuous at* $a$ if, for every $epsilon>0$, there is a $delta>0$ such that for every $p in D$,
$ norm(p-a)<delta quad ==> quad abs(f(p)-f(a))<epsilon. $
The output error is measured from the actual value $f(a)$. We can now include $p=a$ because the error there is zero. The choice of radius can depend on the point and the tolerance.

When other points of the domain lie arbitrarily close to $a$, this definition is equivalent to
$ lim_(p -> a) f(p)=f(a). $
First check that the point belongs to the domain. Next establish the limit. Finally compare it with the assigned value. A function is *continuous on* $D$ when it is continuous at every point of $D$.

#block(breakable:false)[
#example("5.1",title:"A replacement reading",solution:[
  Write $r=sqrt(x^2+y^2)$. Away from the centre the difference from 20 is $r^2$, which tends to zero. The limit is therefore 20. The assigned value 23 disagrees with it.

  Take a tolerance of one degree around 23. For any proposed radius $delta>0$, choose $r=min(delta/2,1/2)$ and test $(r,0)$. The reading is at most $20.25$, outside the allowed band. No positive radius works.
])[Suppose $T(x,y)=20+x^2+y^2$ except at the origin, where $T(0,0)=23$. Test continuity at the origin.]
]

#activity("5.1")[Replace 23 by 20. Find a radius guaranteeing an error below $0.04$ degrees at the centre. Explain why even a small fixed discrepancy, such as a central reading of $20.01$, would still break continuity.]

The calculation reveals a conflict between the model and the measurement. To decide whether the probe is faulty, we would need independent evidence about the instrument and the plate.

#h2[Can a missing value be filled in?]

Suppose a formula is undefined at $a$, but has a finite limit $L$ there. Defining a new function equal to the old one elsewhere and assigning $L$ at $a$ gives a *continuous extension at* $a$. It is the only possible continuous choice, since changing one value cannot change the punctured limit.

#diagram(image("../../figures/repair.svg",width:99%),[Profiles through the centre of the plate. An open circle marks a missing point. A filled dot gives the assigned value.])

Each panel shows the slice $y=0$. One slice can expose a mismatch. Agreement on that slice alone cannot prove continuity on the plate. The estimate $r^2$ from Example 5.1 works throughout the disc.

#block(breakable:false)[
#example("5.2",title:"Two missing values, two different outcomes",solution:[
  For the first formula, Section 4 gave
  $ abs((x^2 y)/(x^2+y^2)) <= abs(y) <= sqrt(x^2+y^2). $
  Thus the limit is zero. Assigning zero gives continuity at the origin.

  For the second formula, the values along $(t,0)$ and $(t,t)$ are respectively 0 and $1/2$ for $t!=0$. A single central value cannot agree with both. There is no continuous extension at the origin.
])[Which of the following formulas admit a continuous extension at the origin?
$ g(x,y)=(x^2 y)/(x^2+y^2), quad h(x,y)=(x y)/(x^2+y^2). $]
]

#activity("5.2")[Set $s=x^2+y^2$. For $s>0$ define $F(x,y)=(sqrt(1+s)-1)/s$. Multiply numerator and denominator by $sqrt(1+s)+1$. Which value should be assigned at the origin?]

#h2[Building continuous functions]

It would take a long time to find a fresh radius for every formula. The limit laws give a shorter route. Each coordinate function is continuous because the change in a single coordinate is bounded by the length of the whole displacement. Constants are continuous too. Starting from these building blocks, we can use the following rules.

- Sums, differences and products of continuous scalar functions are continuous. In particular, every polynomial in the coordinates is continuous.
- A quotient of continuous functions is continuous wherever its denominator is nonzero.
- If $F$ is continuous at $a$ and $G$ is continuous at $F(a)$, then $G compose F$ is continuous at $a$, provided the outputs of $F$ lie in the domain of $G$.

To see why composition works, start with an acceptable error in the final answer. Continuity of $G$ tells us how close its input must be to $F(a)$. Use that intermediate tolerance as the output tolerance for $F$. Continuity of $F$ now supplies the required radius around $a$. We work backwards through the calculation.

#block(breakable:false)[
#example("5.3",title:"A dome with a rim",solution:[
  The inside function $u(x,y)=9-x^2-y^2$ is a polynomial. On the closed disc $D$ given by $x^2+y^2<=9$, its values lie in $[0,9]$. The square root is continuous on $[0,infinity)$, including at zero. Composition proves continuity throughout $D$.

  At $(3,0)$ only inputs in $D$ enter the test. For instance, $(3-t,0)$ is allowed for small positive $t$, but $(3+t,0)$ is outside the dome. We need no height there.
])[Where is $H(x,y)=sqrt(9-x^2-y^2)$ continuous? Examine the point $(3,0)$ explicitly.]
]

At a boundary, the domain determines which approaches count. This is the multivariable version of testing continuity from the right at the left endpoint of an interval.

#activity("5.3")[Find the largest real domain of $K(x,y)=ln(4-x^2-y^2)/(x-y)$. Explain why the function is continuous throughout that domain. Does the same reasoning apply on the circle of radius 2?]

#h2[Checking a vector one component at a time]

A wind sensor reports a pair of velocities. If the two readings each change by less than one unit, must the vector change by less than one unit? A change of $(0.8,0.8)$ has length $sqrt(1.28)>1$. We need a way to share the error budget.

For $F:D -> RR^m$, continuity at $a$ means that we can make $norm(F(p)-F(a))$ arbitrarily small by keeping $p$ sufficiently close to $a$ in $D$. Write $F=(F_1,dots,F_m)$. Then
$ F " is continuous at " a quad <==> quad "every " F_i " is continuous at " a. $

#diagram(image("../../figures/vector-error.svg",width:95%),[In the output plane, individual errors below 1 allow the marked point outside the unit disc. The smaller open square fits inside the disc.])

*From the vector to its components.* Each absolute component error is at most the norm of the full error. Any radius that works for the vector therefore works for every component.

*From the components to the vector.* Give each component a tolerance of $epsilon/sqrt(m)$. Let $delta_i$ be a positive radius that achieves it for component $i$. Choose the smallest of the finitely many radii. Inside this common radius,
$ norm(F(p)-F(a))^2 = sum_(i=1)^m abs(F_i(p)-F_i(a))^2 < m (epsilon/sqrt(m))^2 = epsilon^2. $
Taking square roots proves the claim.

#block(breakable:false)[
#example("5.4",title:"Can a speed display hide a jump?",solution:[
  On either side of the line $x=0$ the speed is 1. The speed is also 1 on the line, so it is continuous everywhere. The first velocity component changes from $-1$ to 1 across the line. Approaching from the left gives the wrong value at every point on it. The vector field is discontinuous there.
])[A wind model gives $W=(-1,0)$ for $x<0$ and $W=(1,0)$ for $x>=0$. Compare continuity of the wind and of its speed.]
]

#activity("5.4")[Three channels have output errors bounded by $r$, $2r$ and $2r$, where $r$ is the input distance. Bound the vector error directly. What radius guarantees a vector error below $0.06$?]

#pagebreak(weak:true)
#h2[Closed and bounded regions]

Imagine searching for the hottest point by taking readings closer and closer to the edge. Your search might lead towards a point that is missing from the domain. On an unlimited plate it might instead take you farther and farther away. Two properties of a region prevent these failures.

A set is *bounded* if it fits inside some ball of finite radius. A set is *closed* if every convergent sequence of its points has its limit in the set. By the Heine–Borel theorem, a subset of finite-dimensional Euclidean space is *compact* exactly when it is closed and bounded.

#diagram(image("../../figures/discs.svg",width:98%),[The points approach the same eastern endpoint. Only the closed disc includes it. The two discs have the same radius.])

#block(breakable:false)[
#example("5.5",title:"A missing endpoint",solution:[
  Both discs fit inside the ball of radius 2 about the origin. The sequence $p_n=(1-1/n,0)$ for $n>=1$ lies in the open disc and tends to $(1,0)$, which is excluded. The open disc is therefore not closed.

  For the closed disc, if $(x_n,y_n) -> (x,y)$ and $x_n^2+y_n^2<=1$, passing to the limit gives $x^2+y^2<=1$. The limit remains in the disc. Thus this disc is compact.
])[Compare $x^2+y^2<1$ with $x^2+y^2<=1$. Which sets are bounded? Which are closed?]
]

The whole plane is closed because any limit in the plane belongs to it. Yet no finite ball contains the plane. Closedness and boundedness are independent conditions.

#activity("5.5")[Classify each region as closed or not closed, and bounded or unbounded. Give a reason in each case. (a) $1<=x^2+y^2<=4$. (b) $0<x^2+y^2<=4$. (c) $y>=x^2$.]

#pagebreak(weak:true)
#h2[Does a hottest point exist?]

A *maximum* is a value achieved at some point of the domain that is at least as large as every other value. An upper bound merely has to be at least as large as every value. Even the least upper bound, called the *supremum*, can be missing from the range.

*Extreme value theorem.* If $D subset.eq RR^n$ is nonempty, closed and bounded, and $f:D -> RR$ is continuous, there exist points $p_min,p_max in D$ such that
$ f(p_min)<=f(p)<=f(p_max) quad "for every " p in D. $
The theorem guarantees existence. Finding the points or showing that either is unique requires more work.

#block(breakable:false)[
#example("5.6",title:"Two versions of the same plate",solution:[
  On the closed disc, $-1<=x<=1$. The coldest temperature is 18 °C at $(-1,0)$ and the hottest is 22 °C at $(1,0)$.

  On the open disc, $-1<x<1$. The sequence from Example 5.5 gives temperatures $22-2/n$, arbitrarily close to 22 without attaining it. Thus 22 is the supremum and no maximum exists. The same argument at the western edge rules out a minimum.
])[Find the extreme temperatures of $T(x,y)=20+2x$ on each disc in Example 5.5.]
]

*Why the theorem works.* A compact Euclidean set has a useful property from the theory of sequences. Every sequence in it has a subsequence converging to a point of the set. If $f$ were unbounded above, we could choose $p_n$ with $f(p_n)>n$. A convergent subsequence would force its readings to approach the finite value at its limit by continuity, a contradiction.

Now let $M$ be the supremum. Choose $p_n$ with $M-1/n<f(p_n)<=M$. A subsequence converges to some $p$ in the set. Its readings tend to $M$ by the bounds and to $f(p)$ by continuity. Hence $f(p)=M$. Apply the same argument to $-f$ for the minimum.

#activity("5.6")[On the open unit disc, does $S(x,y)=20-x^2-y^2$ attain a maximum? A minimum? Give a continuous example on the same disc that attains both. What does this tell you about the hypotheses of the theorem?]

#pagebreak(weak:true)
#h2(numbered:false)[Summary]
- At a point approached by other domain points, continuity means the limit exists and equals the assigned value.
- A finite limit determines the unique continuous extension at a missing point. Conflicting path limits rule one out.
- Check the domains of all stages of a composition. Test vector continuity component by component.
- A continuous scalar function on a nonempty compact Euclidean set attains both extrema. If a hypothesis fails, investigate the function directly.

#h2(numbered:false)[Exercises]
#prompt("5.1")[A sensor reports $12+2x^2+2y^2$ away from the origin and $b$ at the origin. Choose $b$ for continuity and give a radius for an arbitrary tolerance $epsilon>0$.]
#prompt("5.2")[For $(x,y)!=(0,0)$ define $f(x,y)=sin(x^2+y^2)/(x^2+y^2)$. Use a one-variable limit to extend $f$ continuously. Explain why the argument covers every path.]
#prompt("5.3")[Find the domain of continuity of $G(x,y)=sqrt(1-x^2-y^2)/ln(2+x)$. Decide separately whether $(0,0)$, $(-1,0)$ and $(0,1)$ belong to it.]
#prompt("5.4")[For $F(x,y)=(x+y,(x y)/(x^2+y^2))$ away from the origin, can you choose a pair at the origin to make the map continuous? Justify your answer.]
#prompt("5.5")[A calibration map is $A(x,y)=(2x-y,x+y)$ and the display is $B(u,v)=sqrt(u^2+v^2)$. Find the composite and prove its continuity. At which inputs does it vanish?]
#prompt("5.6")[For each region decide whether the extreme value theorem guarantees extrema for every continuous real function. (a) $[0,1] times [0,2]$. (b) $[0,1) times [0,2]$. (c) The entire line $y=0$. Where the guarantee fails, give a continuous function without a maximum.]
#prompt("5.7")[On the closed unit disc find the maximum and minimum of $3x+4y$ and points attaining them. Use Cauchy–Schwarz. What changes on the open disc?]
#prompt("5.8")[On the closed unit disc let $f(x,y)=x^2+y^2$ in the interior and $f(x,y)=0$ on the rim. Determine its range and extrema. Explain precisely why the extreme value theorem does not apply.]
