#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": tangent, cobweb

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Numerical Solution of Equations]
  #h2[The problem of finding roots]

  In Section 1 we proved that $x^3+x-1=0$ has exactly one real root. We even showed that 0.68 is within 0.005568 of it. Suppose a calculation needs the root to within one millionth. How can we obtain that accuracy and show that we have reached it?

  An equation $F(x)=G(x)$ can be written as a root problem by setting $f(x)=F(x)-G(x)$. Keep the original domain when making this change. A *root* is an input $r$ for which $f(r)=0$.

  #example("6.1",title:"A root before a decimal",solution:[
    Write $f(x)=x^3+x-1$. The polynomial is continuous and $f(0)=-1$, $f(1)=1$. The Intermediate Value Theorem puts a root in $(0,1)$. Since $f'(x)=3x^2+1>=1$, the function increases strictly on $RR$. There can be no other real root.

    The description “the unique real root of $x^3+x-1$” specifies an exact number. The decimal 0.68 is an approximation because $f(0.68)=-0.005568$.
  ])[Explain how we can specify the answer exactly before computing its digits.]

  #activity([6.1])[Write $cos x=x$ as a root problem. Prove that there is exactly one solution on $[0,1]$. Use radians. Can a real solution lie outside this interval?]

  Some equations, such as $cos x=x$, have no standard elementary formula for their solution. Even when a formula exists, as for our cubic, an iterative calculation may be easier to use. We shall compare three ways of generating approximations.

  #pagebreak(weak:true)
  #h3[Reviewing bisection]

  A *bracket* is an interval $[a,b]$ known to contain a root. For a continuous function, opposite signs at the endpoints give such a bracket. Evaluate $f$ at the midpoint. If the value is zero, stop. Otherwise keep the half whose endpoints have opposite signs.

  #example("6.2",title:"Four halvings",solution:[
    Start with $[0,1]$. The negative endpoint value is on the left. A negative midpoint replaces the left endpoint and a positive midpoint replaces the right.
    #align(center,table(columns:4,align:center,stroke:none,inset:4pt,
      fill:(i,j)=>if calc.even(j){rgb("#E8F1FA")},
      [Step],[Midpoint],[Sign of $f$],[New bracket],
      [1],[0.5],[$-$],[$[0.5,1]$],
      [2],[0.75],[$+$],[$[0.5,0.75]$],
      [3],[0.625],[$-$],[$[0.625,0.75]$],
      [4],[0.6875],[$+$],[$[0.625,0.6875]$]))
    The midpoint of the retained interval is 0.65625. Its distance from the root is at most half the width, or 0.03125.
  ])[Bisect four times for $f(x)=x^3+x-1$. Give the resulting midpoint estimate and an error bound.]

  #activity([6.2])[Carry out two more halvings. Give the new bracket, its midpoint and the corresponding error bound. Why is this midpoint different from the last point tested?]

  #panel([Counting updates])[
    Starting with width $W$, after $n$ halvings the width is $W/2^n$. The midpoint of that interval has error at most $W/2^(n+1)$. This counts bracket updates, with the original bracket labelled $n=0$. It assumes that the signs used to retain each half are correct.
  ]

  #pagebreak(weak:true)
  #h2[Newton's method]

  Bisection uses the sign of the function value. A derivative gives extra information about how far to move. At a current estimate $x_n$, replace the graph locally by its tangent and use the intercept of that line as the next estimate.

  #tangent

  #example("6.3",title:"The first tangent",solution:[
    At $x_0=1$ we have $f(1)=1$ and $f'(1)=4$. The tangent is $y=1+4(x-1)=4x-3$. Its zero is $x_1=3/4$. The curve itself is still above the axis there, since $f(0.75)=0.171875$. The next tangent will start at this point on the curve.
  ])[For our cubic start at 1. Find the intercept of the tangent and check whether it is a root of the cubic.]

  #activity([6.3])[At $x_1=3/4$ compute the slope and write the next tangent equation. Find its horizontal intercept as an exact fraction and then as a decimal.]

  #pagebreak(weak:true)
  #h3[From one tangent to an iteration]

  At $x_n$ the tangent has equation $y=f(x_n)+f'(x_n)(x-x_n)$. Put $y=0$ and solve for the new input. The correction has the opposite sign to the ratio of the height to the slope.

  #definition("Newton iteration")[
    Given a starting value $x_0$, repeat
    $ x_(n+1)=x_n-f(x_n)/(f'(x_n)). $
    Check for a root before dividing. Otherwise the derivative must exist and be non-zero, and the new input must belong to the domain.
  ]

  #example("6.4",title:"Tracking the residual",solution:[
    Use $x_(n+1)=x_n-(x_n^3+x_n-1)/(3x_n^2+1)$. Retain extra digits between steps. The last column uses the unrounded iterates.
    #align(center,table(columns:3,align:center,inset:4pt,stroke:none,
      fill:(i,j)=>if calc.even(j){rgb("#E8F1FA")},
      [$n$],[$x_n$ (rounded)],[$abs(f(x_n))$ (approx.)],
      [0],[1.0000000000],[1],
      [1],[0.7500000000],[0.171875],
      [2],[0.6860465116],[$8.94 times 10^(-3)$],
      [3],[0.6823395826],[$2.82 times 10^(-5)$],
      [4],[0.6823278039],[$2.84 times 10^(-10)$]))
    By Section 1, $abs(x_n-r)<=abs(f(x_n))$ because $f'>=1$. Four updates comfortably meet the requested tolerance of $10^(-6)$.
  ])[Continue from $x_0=1$ until the slope bound establishes the required accuracy.]

  #activity([6.4])[Suppose you report only $p=0.682328$. Substitute this decimal into the original cubic and bound its error. Why should you recompute the residual after rounding?]

  #pagebreak(weak:true)
  #h2[Convergence and failure]

  A sequence of estimates *converges* to $r$ if $x_n -> r$ as $n -> infinity$. Our cubic has worked well from 1. To see why, consider the Newton map $N(x)=x-f(x)/f'(x)$ and use the exact identity $r^3+r=1$.
  $ N(x)-r&=(2x^3+1-r(3x^2+1))/(3x^2+1) \
           &=((x-r)^2(2x+r))/(3x^2+1). $
  For $r<=x<=1$ this expression is non-negative. Also $f(x)>=0$ and $f'(x)>0$, so $N(x)<=x$. Each step stays above or at the root and moves left until it reaches the root.

  #example("6.5",title:"Why digits accumulate",solution:[
    The iterates decrease and are bounded below by $r$, so they have a limit $L$. The map $N$ is continuous. Passing to the limit gives $L=N(L)$ and hence $f(L)=0$. Uniqueness forces $L=r$.

    On $[r,1]$ the numerator factor $2x+r$ is at most 3 and the denominator is at least 1. Thus $abs(N(x)-r)<=3abs(x-r)^2$. An error of at most 0.001 leads to one of at most 0.000003.
  ])[Prove convergence from 1 and give a bound on the next error when the current error is at most 0.001.]

  #activity([6.5])[For $f(x)=(x-2)^2$ simplify the Newton update for $x!=2$. Starting at 6, compute three updates. What fraction of the preceding error remains at each step?]

  The squared error in our cubic illustrates *quadratic convergence*. A repeated root can give slower convergence, as in the activity. Advanced convergence theory is developed in MATH260.

  #pagebreak(weak:true)
  #h3[Starting too close to a horizontal tangent]

  A horizontal tangent above or below the axis has no horizontal intercept. A nearly horizontal one may intersect the axis very far from its point of contact. This makes the initial choice particularly important.

  #example("6.6",title:"Three starts for the same equation",solution:[
    For $f(x)=x^2-2$ the update is $N(x)=(x+2/x)/2$ when $x!=0$.
    - Starting at 0 gives a zero denominator with $f(0)=-2$.
    - Starting at 0.01 sends the next estimate to 100.005. The slope is only 0.02.
    - Starting at $-1$ gives $-1.5$ and then approximately $-1.41667$. Every negative input gives another negative input, so these steps cannot approach the requested positive root.

    A start at 1 instead gives $1.5$, $1.41667$ and then about $1.41422$.
  ])[We want the positive square root of 2. Compare the starting values 0, 0.01 and $-1$ with a start at 1.]

  #activity([6.6])[For $f(x)=ln x$ start Newton's method at $x_0=3$. Show that the next input lies outside the domain. Give a starting value in $(1,2)$ whose first update remains positive.]

  #panel([Choosing a starting value])[
    Locate the intended root first. Sketch the curve or use signs to isolate it. Check the domain after each proposed step. A small derivative matters through the size of the correction $f(x)/f'(x)$. Multiplying the whole equation by a small non-zero constant leaves this ratio unchanged.
  ]

  #pagebreak(weak:true)
  #h3[Cycles and divergence]

  A calculation may continue indefinitely with every step defined and still fail to approach a solution. Two different warning signs are a repeated pattern and a growing distance from the root.

  #example("6.7",title:"A two-step cycle",solution:[
    For $f(x)=x^3-2x+2$ we have $f'(x)=3x^2-2$. Starting with $x_0=0$ gives
    $ x_1=0-2/(-2)=1, quad x_2=1-1/1=0. $
    The same inputs produce the same outputs, so the sequence alternates between 0 and 1. Neither is a root. Yet $f(-2)=-2$ and $f(-1)=3$, so continuity guarantees a root between them. Bisection on that interval would make progress.
  ])[Does Newton's method from zero find a root of $x^3-2x+2$?]

  #activity([6.7])[For $f(x)=root(3,x)$ and $x!=0$, use $f'(x)=1/(3(root(3,x))^2)$ to show that Newton's method gives $x_(n+1)=-2x_n$. Start at 1. Do the alternating signs indicate convergence?]

  #h3[How to respond to a failed step]

  A cycle can be detected by comparing the proposed value with earlier values. Detecting a two-step cycle alone will miss longer patterns. Always set a limit on the number of iterations. When the limit is reached, report the last estimate, residual and reason for stopping. A failed run leaves open the mathematical question of whether a root exists.

  If a continuous function has a known sign-changing bracket, we can return to that interval and try a midpoint step. A practical way to combine the two methods appears at the end of this section.

  #pagebreak(weak:true)
  #h2[Fixed-point iteration]

  An iteration is a rule that takes the present estimate and produces the next one. Suppose we can rewrite the equation as $x=g(x)$. A solution then stays exactly where it is when we apply $g$.

  #definition("Fixed point")[
    A number $r$ with $g(r)=r$ is a *fixed point* of $g$. Starting from $x_0$, the rule $x_(n+1)=g(x_n)$ generates an *orbit*. If the orbit converges to a point $L$ in the domain and $g$ is continuous at $L$, then $L=g(L)$.
  ]

  To justify the last statement, observe that removing the first term leaves the limit unchanged. Thus $x_(n+1) -> L$ while continuity gives $g(x_n) -> g(L)$. These are the same sequence.

  #example("6.8",title:"Two maps, one equation",solution:[
    We can write $x(1+x^2)=1$ or $x=1-x^3$. Since $1+x^2$ is positive, both maps below have exactly the desired fixed point.
    $ g(x)=1/(1+x^2), quad p(x)=1-x^3. $
    From zero both maps give 1. For $g$ the next three values are $0.5,0.8,0.609756 dots$. For $p$ the next value is 0. The second orbit repeats forever.
  ])[Rearrange $x^3+x-1=0$ in two ways. Compare the iterations starting at zero.]

  #activity([6.8])[Rewrite $x^2=2$ as $x=2/x$ for $x!=0$. Start at 1 and compute four updates. Compare with the Newton rule in Example 6.6. How is that rule obtained by averaging the old input and $2/x$?]

  #pagebreak(weak:true)
  #h3[Drawing an orbit]

  A *cobweb diagram* records successive inputs and outputs in a single picture. Draw $y=g(x)$ and the diagonal $y=x$. Their intersections are precisely the fixed points.

  #cobweb

  #example("6.9",title:"Following the red path",solution:[
    From $x_0=0.5$ move vertically to the curve at $(0.5,0.8)$. Move horizontally to $(0.8,0.8)$ on the diagonal. The previous output has now become the new horizontal coordinate.

    The next vertical move reaches $g(0.8)=25/41 approx 0.609756$. Copy this height to the diagonal and repeat. The next values are about 0.728968 and 0.653000. The path switches sides and the steps shrink.
  ])[Read the first few iterates from the diagram and check them numerically.]

  #activity([6.9])[For $g(x)=1-x/2$ find the fixed point. Sketch a cobweb starting at zero and label the first four outputs. How does the signed error change at each step?]

  Iterating a map is a simple discrete dynamical system. The current state determines the next state. A fixed point is an equilibrium, a two-cycle is a periodic orbit, and a shrinking cobweb suggests an attracting equilibrium. The next page gives a way to test this suggestion.

  #pagebreak(weak:true)
  #h3[When is a fixed point attracting?]

  Suppose $g$ maps a closed interval $I$ into itself, $r$ is a fixed point in $I$, and $g$ is continuous there and differentiable in its interior. If $abs(g'(x))<=q<1$ throughout the interior, the Mean Value Theorem gives
  $ abs(x_(n+1)-r)=abs(g(x_n)-g(r))<=q abs(x_n-r). $
  Repeating yields $abs(x_n-r)<=q^n abs(x_0-r)$, which tends to zero. The same inequality rules out two different fixed points in $I$.

  #example("6.10",title:"Certifying the shrinking cobweb",solution:[
    For $g(x)=1/(1+x^2)$, every input in $[0,1]$ gives an output in $[1/2,1]$. There,
    $ abs(g'(x))=(2x)/(1+x^2)^2. $
    On $[0,1]$ the derivative of this last expression is $2(1-3x^2)/(1+x^2)^3$. Its sign changes from positive to negative at $1/sqrt(3)$. The maximum is $3sqrt(3)/8 approx 0.650$, strictly below 1. Every start in $[0,1]$ therefore converges to our root.
  ])[Prove that the map in the diagram attracts every starting point in $[0,1]$.]

  #activity([6.10])[For the alternative map $p(x)=1-x^3$, use $r>0.68$ to show $abs(p'(r))>1$. What happens to a sufficiently small non-zero error after one step?]

  #panel([A local test])[
    If $g'$ is continuous near $r$ and $abs(g'(r))<1$, a small closed interval centred on $r$ has a slope bound $q<1$. The inequality above keeps nearby inputs inside it. If $abs(g'(r))>1$, nearby non-zero errors grow while the orbit remains close. Equality gives no general verdict.
  ]

  #pagebreak(weak:true)
  #h2[Comparing numerical methods]

  Suppose we require $abs(p-r)<=10^(-6)$ for our cubic. We can compare methods fairly only after specifying how the error is checked. A short table of estimates may hide a large difference in the work needed per update.

  #example("6.11",title:"One tolerance, three methods",solution:[
    With bisection from $[0,1]$, the midpoint after 19 halvings has error at most $1/2^20 approx 9.54 times 10^(-7)$. Newton's method from 1 took four updates using the derivative bound from Section 1. For the fixed-point map starting at 0.5 we can use $abs(x_0-r)<=0.5$ and $q=0.65$.
    $ abs(x_n-r)<=0.5(0.65)^n. $
    At $n=31$ this bound is below $10^(-6)$. These counts suffice for the stated guarantees. The actual error can meet the target earlier.
  ])[How many updates suffice for each method using the bounds already established?]

  #activity([6.11])[Starting with a bracket of width 3, find the minimum number of halvings that guarantees a midpoint error at most $10^(-4)$. Compare the bounds for the last two consecutive counts.]

  #align(center,table(columns:(1fr,1.3fr,1.5fr),inset:5pt,stroke:none,
    fill:(i,j)=>if calc.even(j){rgb("#E8F1FA")},
    [Method],[Each update],[Main check],
    [Bisection],[One new midpoint value],[Continuity and a valid bracket],
    [Newton],[Function and derivative],[Reliable slope and suitable start],
    [Fixed point],[One map value],[An invariant interval with a contraction bound]))

  Newton can gain accuracy rapidly near a simple root. Bisection gives a predictable width even without a derivative. A fixed-point map can be inexpensive, but equivalent algebraic forms can behave quite differently.

  #pagebreak(weak:true)
  #h3[Deciding when to stop]

  Three common tests measure different things. A small *step* means the iteration moved little. A small *residual* means the equation is nearly satisfied in output units. A small *bracket* limits the possible input error directly if it still contains a root.

  #example("6.12",title:"A misleading success message",solution:[
    For $f(x)=10^(-8)(x-5)$ the residual at 0 is $-5 times 10^(-8)$. A residual tolerance of $10^(-6)$ would accept 0, yet the root is 5. Using $abs(f')=10^(-8)$ gives the correct error bound $abs(f(0))/10^(-8)=5$.
  ])[Can a residual smaller than one millionth guarantee six-place input accuracy for every equation?]

  #activity([6.12])[The map $g(x)=x+10^(-8)(5-x)$ starts at zero. Calculate its first step and the remaining error. Would a step tolerance of $10^(-6)$ give a safe stopping rule?]

  #panel([A safeguarded iteration])[
    Start with a continuous function and finite endpoint values of opposite sign. Return an exact endpoint root immediately.
    + If the bracket half-width meets the input tolerance, return the midpoint with this bound.
    + Try Newton from the midpoint if the derivative is available and safe to divide by. Accept a finite proposal only inside the middle half of the bracket. Otherwise use the midpoint.
    + Evaluate the candidate. Check for a root, then replace the endpoint of the same sign. Every successful update leaves at most three quarters of the old width.
    + Stop with a warning if a value is non-finite, rounding prevents progress or the iteration budget is exhausted.
  ]

  Retain working precision until reporting. In floating-point arithmetic even a computed zero can result from rounding. A rigorous bracket requires trustworthy signs, particularly near a root.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 6]

  Isolate the intended root and check the domain. Bisection reduces a bracket, Newton follows tangent intercepts and fixed-point iteration repeatedly applies a map. Report an estimate together with a justified error bound whenever possible. A failed iteration does not establish that the equation has no solution.

  #h2(numbered:false)[Exercises for Section 6]

  #prompt([6.1])[Prove that $x^3+2x-5=0$ has exactly one real root. Starting from $[1,2]$, bisect three times and give the new midpoint and error bound.]

  #prompt([6.2])[Why does a sign change across $[-1,1]$ fail to establish a root of $1/x$? Give a continuous function with a root in this interval and no sign change.]

  #prompt([6.3])[Derive Newton's rule for $x^2-3=0$. Starting at 2, compute two updates as fractions. Bound the final error using $f'$ on $[1,2]$.]

  #prompt([6.4])[For $f(x)=cos x-x$, take two Newton steps from zero in radians. Use the residual and a slope bound to estimate the error after the second step.]

  #prompt([6.5])[For $f(x)=(x-1)^3$ find the Newton update and the ratio of successive non-zero errors. Compare with a simple root.]

  #prompt([6.6])[For $f(x)=x^3-3x$, examine Newton starts at 1 and at $sqrt(3/5)$. Show that the latter leads to a two-cycle.]

  #prompt([6.7])[For $g(x)=(x+3)/4$, find the fixed point and a formula for the error after $n$ updates from zero. How many give error below $10^(-5)$?]

  #prompt([6.8])[Show that $g(x)=cos x$ maps $[0,1]$ into itself and is a contraction there. Sketch the first three cobweb steps from zero.]

  #prompt([6.9])[For $f(x)=x^2-2$ on $[1,2]$ and $p=1.4142$, bound the input error. What happens to this bound if $f$ is multiplied by 1000?]

  #prompt([6.10])[For $x^3-0.001=0$ on $[0,1]$ try a Newton step from the midpoint. Apply the middle-half safeguard and give the retained bracket.]
]
