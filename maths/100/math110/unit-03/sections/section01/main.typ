#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": journeys

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Fundamental Theorems of Differential Calculus]
  #h2[Local extrema and stationary points]

  How far behind the constant-velocity trolley could the first trolley fall? For the model $s(t)=t^2$ the signed difference in position is
  $ D(t)=t^2-(4t-3)=(t-2)^2-1, quad 1<=t<=3. $
  This difference is zero at both photographs. Between them it is negative. The greatest distance behind corresponds to the *smallest* signed difference.

  #definition("Global and local extrema")[
    Let $c$ belong to the domain of $f$. The value $f(c)$ is a *global maximum* if $f(x)<=f(c)$ throughout the domain. It is a *local maximum* if the inequality holds for all domain points with $abs(x-c)<delta$ for some $delta>0$. Reverse the inequalities for a minimum. A maximum or minimum is an *extremum*.
  ]

  #example("1.1",title:"A value and where it occurs",solution:[
    On this interval $0<=(t-2)^2<=1$. The global minimum is $-1$ metre at $t=2$ seconds. The global maximum is 0 metres, attained at both 1 and 3 seconds. The first trolley falls at most one metre behind.
  ])[Find the extreme values of $D$ and every time at which each occurs.]

  #activity([1.1])[Keep the same formula but restrict the domain to $1<t<3$. Which extreme value is still attained? Show why no point can give the other one.]

  #pagebreak(weak:true)
  #h3[Which points deserve a closer look?]

  A local comparison only uses nearby values. Consider $f(x)=x^3-3x$ on $[-3,3]$. Since
  $ f(x)-f(1)=(x-1)^2(x+2), $
  we have $f(x)>=f(1)$ near 1. Yet $f(-3)=-18$ is smaller than $f(1)=-2$. The minimum at 1 is local and fails the global comparison.

  #definition("Stationary and critical points")[
    A *stationary point* has $f'(c)=0$. In this unit we call an interior input $c$ a *critical number* if $f'(c)=0$ or if $f(c)$ exists but $f'(c)$ does not. The corresponding graph point is a *critical point*. We check included endpoints separately.
  ]

  With the domain-based definition on the previous page, an endpoint can be a local extremum. Only points from the available side enter the comparison. This is why the word “interior” will matter in the next theorem.

  #example("1.2",title:"A corner and two endpoints",solution:[
    The slope is $-1$ for $x<1$ and 1 for $x>1$. The only critical number is 1, where the derivative does not exist. The values at $-1,1,4$ are 2, 0 and 3. The corner gives the global minimum and the right endpoint gives the global maximum. Neither is stationary.
  ])[Find the critical numbers and global extrema of $f(x)=abs(x-1)$ on $[-1,4]$.]

  #activity([1.2])[For $f(x)=x^3-3x$ on $[-3,3]$, find all stationary points. Factor $f(x)-f(-1)$ to classify the point at $-1$ locally. Compare its height with $f(3)$.]

  #pagebreak(weak:true)
  #h2[Fermat's theorem]

  Imagine resting a ruler across the top of a smooth hill. A tilted tangent would suggest that we can move a little to one side and find a greater height. The signs of the secant slopes make this intuition precise.

  #definition("Fermat's theorem")[
    If $f$ has a local maximum or minimum at an interior point $c$ of an interval and is differentiable at $c$, then $f'(c)=0$.
  ]

  *Proof.* Suppose first that $f(c)$ is a local maximum. For all sufficiently small non-zero steps $h$ we have $f(c+h)-f(c)<=0$. Dividing by $h$ has opposite effects on the two sides.
  $ (f(c+h)-f(c))/h >= 0 quad (h<0), $
  $ (f(c+h)-f(c))/h <= 0 quad (h>0). $
  Because $c$ is interior, both kinds of step are available. Because $f$ is differentiable at $c$, both quotients tend to the same number. This number is simultaneously non-negative and non-positive, so it must be zero. For a local minimum apply the maximum case to $-f$ and use $(-f)'=-f'$.

  #example("1.3",title:"A condition on an unknown parameter",solution:[
    The polynomial is differentiable everywhere. At an interior minimum we must have $2(3)+b=0$, giving $b=-6$. Substitution gives $x^2-6x+10=(x-3)^2+1$, confirming a minimum at 3.
  ])[The function $x^2+b x+10$ on $RR$ has a minimum at 3. Determine $b$ and verify the conclusion.]

  #activity([1.3])[Write the two quotient inequalities for a local minimum directly. Apply them to $f(x)=abs(x)$ at zero. Which line of the proof cannot be used?]

  #pagebreak(weak:true)
  #h3[A necessary condition and its converse]

  Under Fermat's hypotheses, a non-zero derivative rules out a local extremum. What can a zero derivative tell us? Compare three smooth functions whose graphs have the same tangent at the origin.

  #align(center,table(columns:4,stroke:none,inset:5pt,align:center,
    fill:(i,j)=>if calc.even(j){rgb("#E8F1FA")},
    [Function],[$f'(0)$],[Nearby values],[At zero],
    [$x^2$],[0],[Non-negative],[Minimum],
    [$-x^2$],[0],[Non-positive],[Maximum],
    [$x^3$],[0],[Both signs],[Neither]))

  #example("1.4",title:"A stationary point without a turn",solution:[
    The derivative is $3(x-2)^2$, which vanishes at 2. For every $h>0$ we have $f(2-h)=5-h^3$ and $f(2+h)=5+h^3$. Every neighbourhood contains values both below and above 5.
  ])[Does $f(x)=(x-2)^3+5$ have a local extremum at 2?]

  #activity([1.4])[For $f(x)=x$ on $[0,1]$, identify both global extrema. Explain why the derivative of the extended formula is 1 at both inputs without contradicting Fermat's theorem.]

  #panel([A complete search on a closed interval])[
    For a continuous function on $[a,b]$, the Extreme Value Theorem from Unit 1 guarantees a maximum and a minimum. Fermat's theorem narrows the search to included endpoints, interior stationary points and interior points of non-differentiability. If this list is finite, compare the values at every candidate. Keep all ties.
  ]

  #pagebreak(weak:true)
  #h2[Rolle's theorem]

  A graph starts and ends at the same height. If it rises above that level, it must attain a highest point somewhere inside the interval, provided the curve is continuous. If the graph has a tangent of finite slope there, Fermat's theorem tells us its direction.

  #definition("Rolle's theorem")[
    Let $a<b$. If $f$ is continuous on $[a,b]$, differentiable on $(a,b)$ and $f(a)=f(b)$, there exists at least one $c in (a,b)$ such that $f'(c)=0$.
  ]

  *Proof.* If $f$ is constant, every interior point works. Otherwise some value differs from the common endpoint value. If it is greater, the Extreme Value Theorem gives a global maximum whose value exceeds both endpoint values. It must be attained inside the interval. If it is smaller, the same reasoning gives an interior global minimum. In either case Fermat's theorem applies at that interior point.

  #example("1.5",title:"Returning to the same level",solution:[
    The polynomial is continuous and differentiable everywhere and $f(1)=f(5)=0$. Hence a horizontal tangent exists between 1 and 5. Expanding gives $f'(x)=2x-6$, which vanishes only at 3. The tangent has equation $Y=f(3)=-4$.
  ])[Apply Rolle's theorem to $f(x)=(x-1)(x-5)$ on $[1,5]$. Find all the guaranteed points and the tangent line there.]

  #activity([1.5])[Apply Rolle's theorem to $sin x$ on $[0,2pi]$. Find every possible $c$. What does this show about the phrase “at least one”?]

  #pagebreak(weak:true)
  #h3[Testing the assumptions and counting roots]

  The function $abs(x)$ has equal endpoint values on $[-1,1]$ and is continuous throughout. Its only possible turning point is a corner. The derivative is either $-1$ or 1 wherever it exists. The missing hypothesis is differentiability at every interior point.

  #example("1.6",title:"How many roots are possible?",solution:[
    If two distinct roots $r<s$ existed, the polynomial would be continuous on $[r,s]$, differentiable inside and zero at both ends. Rolle's theorem would give $3c^2+1=0$ somewhere between them. This is impossible over the reals. Since $f(0)=-1$ and $f(1)=1$, the Intermediate Value Theorem also guarantees a root in $(0,1)$. There is exactly one real root.
  ])[Determine the number of real roots of $f(x)=x^3+x-1$ without finding their values.]

  #activity([1.6])[Define $f(0)=1$ and $f(x)=x$ for $0<x<=1$. Check the three hypotheses of Rolle's theorem on $[0,1]$. Does the conclusion hold?]

  #h3[Several gaps between roots]

  If a differentiable function on $RR$ has distinct roots $r_1<r_2<r_3$, apply Rolle's theorem separately on $[r_1,r_2]$ and $[r_2,r_3]$. The derivative has a root in each open gap. The gaps do not overlap, so the roots are distinct.

  In general, $n$ distinct roots give at least $n-1$ distinct roots of the derivative for $n>=2$. We can use this observation backwards. If the derivative has only two distinct roots, four distinct roots of the original function would be impossible.

  #pagebreak(weak:true)
  #h2[The Mean Value Theorem]

  Return to the photographs. The endpoints of the journey have different heights on the position graph. Subtracting the position of a trolley with constant velocity makes the endpoints agree.

  #journeys
  #align(center,text(size:9pt)[Left · Position and secant. #h(5mm) Right · Signed difference from the secant.])

  #example("1.7",title:"Two views of one journey",solution:[
    The green secant has slope $(9-1)/(3-1)=4$ and equation $S=4t-3$. Subtract it to get $D(t)=(t-2)^2-1$. At $t=2$ the difference has a horizontal tangent, so the original curve has slope 4. The red tangent on the left is $S=4+4(t-2)=4t-4$. It is parallel to the secant and one metre below it.
  ])[For $s(t)=t^2$ on $[1,3]$, relate the two red tangents in the diagrams.]

  #activity([1.7])[Repeat the construction for $s(t)=t^2$ on $[2,6]$. Find the secant, the signed difference and the instant when the velocities agree.]

  The trick works for any suitable graph. Subtract a line with the same average rate. The new function has equal endpoint values, so we can apply Rolle's theorem.

  #pagebreak(weak:true)
  #h3[Subtracting the secant line]

  #definition("Mean Value Theorem")[
    If $a<b$, $f$ is continuous on $[a,b]$ and differentiable on $(a,b)$, there is at least one $c in (a,b)$ for which
    $ f'(c)=(f(b)-f(a))/(b-a). $
  ]

  *Proof.* Let $m=(f(b)-f(a))/(b-a)$ and set
  $ L(x)=f(a)+m(x-a), quad g(x)=f(x)-L(x). $
  Since $L$ is a line, $g$ inherits continuity on $[a,b]$ and differentiability on $(a,b)$. By construction $L(a)=f(a)$ and $L(b)=f(b)$, so $g(a)=g(b)=0$. Rolle's theorem supplies $c in (a,b)$ with $g'(c)=0$. But $g'(c)=f'(c)-m$, giving the required equality.

  #example("1.8",title:"Is the point always halfway?",solution:[
    The polynomial satisfies both regularity conditions. Its secant slope is $(8-0)/(2-0)=4$. Solve $3c^2=4$ and retain only $c=2/sqrt(3)$ inside $(0,2)$. This exceeds the midpoint 1.
  ])[Find every Mean Value Theorem point for $f(x)=x^3$ on $[0,2]$.]

  #activity([1.8])[Apply the theorem to $sqrt(x)$ on $[0,4]$. Find $c$ and explain why the vertical tangent at zero causes no difficulty.]

  #panel([An exact statement])[
    The identity $f(b)=f(a)+f'(c)(b-a)$ is exact. In the linear approximation from Unit 2 we used the known slope $f'(a)$ instead. The theorem tells us that a suitable intermediate slope exists, even if we cannot locate it.
  ]

  #pagebreak(weak:true)
  #h3[What can the photographs establish?]

  The photographs give the same secant slope for every compatible journey. The Mean Value Theorem guarantees an instant with velocity 4 m/s if the position is continuous over the journey and differentiable at every interior instant. We do not need a formula for the velocity or an assumption that velocity is continuous.

  #example("1.9",title:"An abrupt change of velocity",solution:[
    At $t=1$ the position is 1 and at $t=3$ it is 9. Both pieces give 3 at $t=2$, so there is no jump in position. Before 2 the velocity is 2 m/s and after 2 it is 6 m/s. The two one-sided velocities disagree at 2. The derivative never takes the value 4.
  ])[Consider an idealised journey with $s(t)=2t-1$ for $1<=t<=2$ and $s(t)=6t-9$ for $2<t<=3$. Does it fit both photographs? Does it ever have velocity 4 m/s?]

  #activity([1.9])[A different journey has $s(t)=1+(t-1)^3$ for $1<=t<=3$. Check both photographs, then find the time at which its velocity equals the average velocity. Compare with the quadratic journey in Example 1.7.]

  #panel([How much information is available?])[
    - The readings fix the average velocity.
    - The regularity assumptions guarantee that this velocity occurs.
    - A particular motion model can tell us when it occurs and whether that instant is unique.
  ]

  When only the endpoint readings are available, we cannot choose among the quadratic, cubic and constant-velocity journeys. The last one has the required velocity at every interior instant.

  #pagebreak(weak:true)
  #h2[Consequences of the Mean Value Theorem]

  If a function has zero derivative everywhere on an interval, can it change value between two points? Pick any $x_1<x_2$ in that interval. Provided the theorem applies, some $c$ between them satisfies
  $ f(x_2)-f(x_1)=f'(c)(x_2-x_1)=0. $
  Since the points were arbitrary, the function is constant.

  #definition("Equal derivatives on an interval")[
    Let $f$ and $g$ be continuous on an interval $I$ and differentiable in its interior. If $f'(x)=g'(x)$ at every interior point, then $f(x)=g(x)+C$ throughout $I$ for some constant $C$.
  ]

  To prove this, apply the zero-derivative argument to $f-g$. A single matching value at any point of the interval forces $C=0$.

  #example("1.10",title:"Two position sensors",solution:[
    The difference $p-q$ has zero derivative throughout the interior, so it is constant. At two seconds it equals $7.2-7.5=-0.3$ m. Hence $p(t)=q(t)-0.3$ m throughout the interval. The readings cannot coincide at a later time on this interval.
  ])[Two continuous position records have equal velocities throughout the interior of $[0,5]$. At two seconds the readings are 7.2 m and 7.5 m. Can the records later agree?]

  #activity([1.10])[Let $f(x)=x/abs(x)$ for $x!=0$. Find its derivative at every point of its domain. Explain why the zero-derivative argument cannot compare $f(-1)$ and $f(1)$.]

  #pagebreak(weak:true)
  #h3[Turning a rate bound into a change bound]

  Suppose $f$ satisfies the Mean Value Theorem hypotheses on $[a,b]$. If $m<=f'(x)<=M$ throughout the interior, then multiplying the inequalities at the guaranteed point by $b-a>0$ gives
  $ m(b-a)<=f(b)-f(a)<=M(b-a). $
  In particular, if $abs(f'(x))<=K$ between two inputs, with continuity at the endpoints, then
  $ abs(f(b)-f(a))<=K abs(b-a). $
  The absolute-value form works whichever input comes first.

  #example("1.11",title:"A guaranteed interval for a square root",solution:[
    On $[25,25.2]$ the square root is continuous and differentiable. Its slope $1/(2sqrt(x))$ lies between $1/12$ and $1/10$ because $5<=sqrt(x)<=6$. Therefore
    $ 5+0.2/12 <= sqrt(25.2) <= 5+0.2/10. $
    The estimate 5.02 from Unit 2 is an upper bound. Its error is at most $0.2(1/10-1/12)=1/300$.
  ])[Bound $sqrt(25.2)$ without evaluating it. How far could the linear estimate 5.02 be from the exact value?]

  #activity([1.11])[Use $abs(cos x)<=1$ to prove $abs(sin u-sin v)<=abs(u-v)$ for all real $u,v$. If a measured angle in radians is wrong by at most 0.003, what can you guarantee about its sine?]

  #panel([Where the bound comes from])[
    The slope at one endpoint predicts a change. A bound on the slope throughout the interval controls the actual change. One large intermediate slope could invalidate an argument based only on the initial reading.
  ]

  #pagebreak(weak:true)
  #h3[Certifying the accuracy of a root]

  Suppose a computed number $p$ almost solves $f(x)=0$. The number $f(p)$ is called the *residual*. Whether a small residual means a small error in $p$ depends on the slope.

  If $r$ is an exact root, $p!=r$ and the Mean Value Theorem applies between them, then
  $ abs(f(p))=abs(f'(c)) abs(p-r). $
  A lower bound $abs(f'(x))>=m>0$ throughout the intervening open interval therefore gives $abs(p-r)<=abs(f(p))/m$. If $p=r$, the bound is immediate.

  #example("1.12",title:"One root and a numerical check",solution:[
    We established in Example 1.6 that the unique root $r$ lies in $(0,1)$. Throughout this interval $f'(x)=3x^2+1>=1$. At $p=0.68$ the residual is $0.314432+0.68-1=-0.005568$. Hence $abs(0.68-r)<=0.005568$. The same lower bound also rules out two distinct roots, since the secant between them would have slope zero.
  ])[For $f(x)=x^3+x-1$, bound the distance from 0.68 to the root.]

  #activity([1.12])[Show that $f(x)=x^2-2$ has exactly one root in $[1,2]$. Use the derivative bound on that interval and the residual at 1.41 to bound the error in this approximation.]

  #panel([Why a lower bound matters])[
    For $g(x)=0.0001x$ the input 10 gives a residual of just 0.001. Yet the exact root is zero, ten units away. Dividing the residual magnitude by the slope magnitude gives the full error in this example.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 1]

  #panel([Three theorems, three questions])[
    - *Fermat.* At a differentiable interior extremum the tangent is horizontal. A horizontal tangent alone does not establish an extremum.
    - *Rolle.* With continuity on $[a,b]$, differentiability on $(a,b)$ and equal endpoint values, a horizontal tangent exists inside.
    - *Mean Value Theorem.* With the same regularity, subtract the secant line. Rolle's theorem then gives an interior tangent parallel to the original secant.
  ]

  #h2(numbered:false)[Exercises for Section 1]

  #prompt([1.1])[Find all critical numbers and global extrema of $x^2-4x+1$ on $[-1,4]$. Which endpoints are local extrema under our convention?]

  #prompt([1.2])[Classify zero for $f(x)=x^4$, $g(x)=x^5$ and $h(x)=-abs(x)$. In each case decide whether Fermat's theorem applies there.]

  #prompt([1.3])[A polynomial $p(x)=x^2+b x+d$ has an interior minimum of value 3 at $x=-2$. Find $b,d$ and check the result.]

  #prompt([1.4])[Apply Rolle's theorem to $f(x)=x^3-4x$ on $[-2,2]$. Find all possible $c$. Explain how the third root of $f$ helps predict their number.]

  #prompt([1.5])[The function $1/x^2$ has equal values at $-1$ and 1. Why can we not apply Rolle's theorem between these inputs? Check the derivative.]

  #prompt([1.6])[Find the Mean Value Theorem point for $ln x$ on $[1,e]$. Verify that it lies strictly inside the interval.]

  #prompt([1.7])[A continuous position record goes from 12 m at 2 s to 42 m at 8 s. Could its velocity exist and stay below 5 m/s throughout the open interval?]

  #prompt([1.8])[Suppose $f'(x)=2x+cos x$ on $RR$ and $f(0)=4$. Compare $f$ with $x^2+sin x$ to determine $f$ everywhere.]

  #prompt([1.9])[Use derivative bounds for $ln x$ on $[1,1.1]$ to enclose $ln(1.1)$ between two rational numbers.]

  #prompt([1.10])[Show that $x^3+2x=5$ has a unique real solution. Locate it in $[1,2]$ and use a lower slope bound there to estimate the error at $p=1.33$.]
]
