#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#h1[Limits along paths]

A temperature probe has failed at the centre of a test plate. You can take readings as close to the centre as you like. Approaching from the east, your readings settle towards 20 °C. Approaching from the north, they do the same. Would you fill in the missing reading with 20 °C?

Before deciding, think about the paths you have missed. You could approach diagonally, follow a curve or spiral inwards. In this section we ask how to make a prediction that survives every possible approach.

#h2[One tolerance for all nearby inputs]

On the real line you could approach a point from the left or the right. In the plane a small open disc takes the place of an interval. Write $a$ for the target point and $p$ for a nearby input. The condition
$ 0 < norm(p-a) < delta $
puts $p$ inside the disc of radius $delta$ about $a$ and removes its centre. This is a *punctured neighbourhood*. We leave out the centre because a limit concerns what happens as we approach it.

#diagram(image("../../figures/tolerance.svg",width:98%),[An input tolerance and an output tolerance. Every allowed point in the punctured disc must give a value inside the open interval.])

Let $f:D -> RR$, where $D subset.eq RR^n$. Assume that there are points of $D$ different from $a$ arbitrarily close to $a$. We write $lim_(p -> a) f(p)=L$ if for every $epsilon>0$ we can find a $delta>0$ such that, for every $p in D$,
$ 0 < norm(p-a) < delta quad ==> quad abs(f(p)-L) < epsilon. $

The order matters. Someone else sets the allowed output error $epsilon$. You then choose a radius $delta$. They can now test *any* allowed point inside that radius. You must succeed even if they choose the most inconvenient direction.

#block(breakable:false)[
#example("4.1",title:"A tolerance from a contour",solution:[
  The error is $abs(f(x,y)-20)=x^2+y^2=r^2$, where $r$ is distance from the origin. For error below $0.01$ choose $delta=0.1$. Indeed $0<r<0.1$ implies $r^2<0.01$. For any $epsilon>0$, the choice $delta=sqrt(epsilon)$ works by the same argument.
])[A model gives $f(x,y)=20+x^2+y^2$ away from the origin. How close must we stay to guarantee an error below $0.01$ relative to 20? What if the tolerance changes?]
]

#activity("4.1")[Suppose $g(x,y)=7+3sqrt(x^2+y^2)$ away from the origin, and $g(0,0)=100$. Find a radius for an error below $0.06$ relative to 7. Give a rule for any $epsilon>0$. Does the central value affect the limit?]

#h2[Using two paths to rule out a limit]

A *path* gives a position for each value of a parameter. For example, $p(t)=(2t,t)$ approaches the origin as $t -> 0$. Substituting these coordinates into a two-variable function produces a function of the single variable $t$. You can now use the limit techniques of MATH110.

Why does this help? If $f$ has limit $L$, pick a radius that works for the required output tolerance. Any path approaching $a$ must eventually lie inside this radius. Provided the path stays in the domain and avoids $a$ for sufficiently small nonzero $t$, its outputs must approach $L$. Two different path limits therefore rule out a common limit.

#block(breakable:false)[
#example("4.2",title:"A misleading agreement on the axes",solution:[
  On the horizontal axis $f(t,0)=0$ for $t!=0$. On the vertical axis $f(0,t)=0$ as well. This makes zero a candidate.

  On the diagonal, however,
  $ f(t,t)=(t^2)/(2t^2)=1/2 quad (t!=0). $
  We can get arbitrarily close to the origin with output 0 or with output $1/2$. The two-variable limit does not exist.
])[Investigate $f(x,y)=(x y)/(x^2+y^2)$ as $(x,y) -> (0,0)$. Try both coordinate axes before choosing a third path.]
]

#diagram(image("../../figures/path-tests.svg",width:97%),[Left, three approaches in the input plane. Right, the resulting outputs for positive values of the path parameter. Open circles mark the missing endpoint.])

The diagonal is useful because neither coordinate vanishes there. More generally, the substitution $y=m x$ gives $m/(1+m^2)$ for every nonzero $x$. Changing the slope changes the answer. No choice of $f(0,0)$ can resolve that disagreement.

#activity("4.2")[Test $(x^2-y^2)/(x^2+y^2)$ on the two coordinate axes and on $y=x$. What would you conclude if you had only checked the two diagonals $y=x$ and $y=-x$?]

#pagebreak(weak:true)
#h2[When every straight line agrees]

Change the powers of $x$ in the function from Example 4.2. This gives
$ h(x,y)=(x^2 y)/(x^4+y^2), quad (x,y)!=(0,0). $
At first sight the additional power of $x$ might seem to settle the question. Test this impression before reading further.

#block(breakable:false)[
#example("4.3",title:"Finding the hidden path",solution:[
  For any fixed slope $m!=0$, substitute $(x,y)=(t,m t)$ and cancel $t^2$:
  $ h(t,m t)=(m t^3)/(t^4+m^2 t^2)=(m t)/(t^2+m^2) -> 0. $
  For $m=0$ the output is identically zero. The vertical line, which has no finite slope, gives $h(0,t)=0$. This accounts for every straight line through the origin.

  Look again at the denominator. Its two terms have equal size when $y^2=x^4$. Taking $y=x^2$ gives
  $ h(t,t^2)=(t^4)/(t^4+t^4)=1/2 quad (t!=0). $
  The parabola and the horizontal axis disagree, so the limit fails.
])[Do all straight lines give the same limiting value for $h$? Decide whether the full limit exists.]
]

#diagram(image("../../figures/parabolic-path.svg",width:96%),[The parabola gets closer to the horizontal axis as it approaches the origin. The output difference between the two paths stays equal to one half.])

The useful idea is to *balance the terms* in the denominator. A straight line keeps $y/x$ fixed, whereas the formula responds to $y/x^2$. Indeed, choosing $y=k x^2$ makes the output $k/(1+k^2)$ for every $x!=0$. Taking $k=-1$ gives yet another path limit.

#activity("4.3")[For $q(x,y)=(x^3 y)/(x^6+y^2)$, find a curved path on which the value is $1/2$. Check the horizontal axis. Explain how you chose the exponent in your path.]

#h2[Proving a limit with a distance bound]

Path tests can disprove a proposed limit quickly. To establish one, look for an estimate that covers an entire punctured disc at once. Write $r=sqrt(x^2+y^2)$. Since both squares are nonnegative,
$ abs(x)<=r, quad abs(y)<=r, quad x^2/(x^2+y^2)<=1 quad (r>0). $
These simple inequalities often avoid much harder algebra.

#block(breakable:false)[
#example("4.4",title:"A denominator that changes the answer",solution:[
  Keep the numerator intact for a moment. Its factor $x^2$ is already one of the terms in the denominator. For every $r>0$,
  $ abs((x^2 y)/(x^2+y^2)) = x^2/(x^2+y^2) abs(y) <= abs(y) <= r. $
  The absolute error relative to zero cannot exceed the distance from the origin. Given any $epsilon>0$, set $delta=epsilon$. If $0<r<delta$, the error is strictly below $epsilon$. Hence the limit is zero.
])[Prove that $g(x,y)=(x^2 y)/(x^2+y^2)$ tends to zero at the origin.]
]

Compare this with Example 4.3. The numerators are identical. In the earlier denominator the term $x^4$ can be much smaller than $x^2$ near zero. The estimate $x^2/(x^4+y^2)<=1$ fails, for example at $(1/2,0)$. The curved path exposed precisely the difficulty that the new denominator removes.

A useful general pattern is
$ abs(f(p)-L) <= C norm(p-a)^alpha, quad C>0, quad alpha>0. $
If this bound holds whenever $0<norm(p-a)<rho$, then choose
$ delta=min(rho,(epsilon/C)^(1/alpha)). $
The first entry keeps the argument in the region where the estimate is valid. The second makes the error small enough. A radius smaller than this choice works too.

#activity("4.4")[Prove that $(3x^2 y^2)/(x^2+y^2)$ tends to zero by bounding its absolute value by $3r^2$. Give a radius for $epsilon=0.003$ and check whether $delta=0.03$ also works.]

#h2[Directions that change with distance]

In polar coordinates we write $x=r cos theta$ and $y=r sin theta$, with $r>0$. The limit at the origin asks what happens as $r$ shrinks, including journeys on which $theta$ changes. A useful bound must work for every angle at the same radius.

#block(breakable:false)[
#example("4.5",title:"An oscillating direction",solution:[
  In polar coordinates the expression becomes
  $ (r^3 cos^3 theta - r^3 sin^3 theta)/r^2 = r(cos^3 theta-sin^3 theta). $
  The absolute values of sine and cosine never exceed 1. By the triangle inequality, the error is at most $2r$ for every angle. Thus $delta=epsilon/2$ works, even for a path winding infinitely often around the origin.
])[Use polar coordinates to prove that $(x^3-y^3)/(x^2+y^2)$ tends to zero. Would the proof still work on a spiral?]
]

To see the problem with fixing an angle, return to the function $h$ from Example 4.3. For a fixed nonzero slope $m$ we obtained
$ abs(h(t,m t)) = (abs(m) abs(t))/(t^2+m^2) <= abs(t)/abs(m). $
For this particular line, $abs(t)<epsilon abs(m)$ suffices. The permitted step in this estimate shrinks as the slope approaches zero. The calculation supplies no single positive step that covers every slope.

Now allow the slope to depend on the step. Set $m=t$ for $t>0$. Then $(t,m t)=(t,t^2)$, exactly the parabola on which $h=1/2$. This is why an argument for each fixed angle can miss a path whose direction changes. Failure to find a common bound alone would leave the problem open. The parabola settles it.

#activity("4.5")[In polar coordinates, compare $(x y)/(x^2+y^2)$ and $(x y)/sqrt(x^2+y^2)$. Which expression has a limit at the origin? Give either two conflicting directions or an angle-independent bound for each answer.]

#h2[Moving the target and respecting the domain]

At a target $a=(a_1,a_2)$ introduce displacements $u=x-a_1$ and $v=y-a_2$. The distance to the target is now $sqrt(u^2+v^2)$. This translation lets us use the same methods as at the origin. We must still ask which displacements are possible.

#block(breakable:false)[
#example("4.6",title:"A sensor on the edge of a plate",solution:[
  Put $u=x-2$ and $v=y+1$. The allowed inputs have $v>=0$. Away from the target the expression becomes $u^2 v/(u^2+v^2)$. Its absolute value is at most $abs(v)<=sqrt(u^2+v^2)$. The limit is zero, with $delta=epsilon$.

  The path $(2,-1-t)$ for $t>0$ approaches the target from outside the plate. A reading there cannot be used to test this limit.
])[A plate occupies $y>=-1$. Its measured response away from $(2,-1)$ is
$ F(x,y)=((x-2)^2 (y+1))/((x-2)^2+(y+1)^2). $
Find the limit at $(2,-1)$ using readings on the plate.]
]

Restricting a domain can even change whether a limit exists. For instance $x y/(x^2+y^2)$ is zero everywhere on the horizontal axis except at the origin, where it is undefined. If the horizontal axis is the entire measurement domain, zero is the correct limit. On the full punctured plane Example 4.2 rules it out.

#activity("4.6")[Restrict $f(x,y)=(x y)/(x^2+y^2)$ to the strip between the curves $y=-x^2$ and $y=x^2$, excluding the origin. Use $abs(y)<=x^2$ to prove that the limit is zero. Why is the diagonal from Example 4.2 unavailable close to the origin?]

*Back to the failed probe.* Agreement on two approaches gives a candidate reading. A bound on every nearby reading can justify a limiting value. Even then, identifying this prediction with the actual value at the centre requires an extra assumption. That is the subject of Section 5.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]
- Choose the input radius after the output tolerance. The same radius must work for every allowed input in the punctured neighbourhood.
- Two paths with different limiting values disprove a limit. Agreement on all straight lines can still miss a curved approach.
- Balance powers to find revealing paths. For a proof, bound the absolute error by a quantity that vanishes with distance.
- Translate a nonzero target to the origin and check the domain before choosing paths.

#h2(numbered:false)[Exercises]
#prompt("4.1")[A model has error at most $5r^2$ whenever the distance $r$ to the target satisfies $0<r<0.2$. Give a radius for any tolerance $epsilon>0$. Evaluate it for $epsilon=0.05$ and $epsilon=1$.]
#prompt("4.2")[Investigate $(2x^2+3y^2)/(x^2+y^2)$ at the origin. Does assigning the value $2.5$ at the origin change your conclusion?]
#prompt("4.3")[For $f(x,y)=(x^2 y^2)/(x^4+y^4)$ compare both axes and the line $y=2x$. Can you find a line on which the value is $1/2$?]
#prompt("4.4")[Show that $g(x,y)=(x y^2)/(x^2+y^4)$ tends to zero along every straight line through the origin. Find a path that gives a different answer.]
#prompt("4.5")[Use the distance from the origin to prove that $(x^4+y^4)/(x^2+y^2)$ has limit zero. Supply a choice of $delta$ for any positive $epsilon$.]
#prompt("4.6")[At $(1,-2)$ investigate $((x-1)(y+2))/((x-1)^2+(y+2)^2)$. Write your paths in the original coordinates.]
#prompt("4.7")[A function is defined for $x>0$ and $0<=y<=x^2$ by $f(x,y)=y/x$. Determine its limit at the origin. Repeat for the larger domain $x>0$, $0<=y<=x$.]
#prompt("4.8")[A student argues that $r sin(1/r)+cos(2theta)$ tends to zero because $r$ tends to zero and trigonometric functions are bounded. Diagnose the error. Insert one pair of parentheses to obtain an expression for which this reasoning works and prove the new limit.]
