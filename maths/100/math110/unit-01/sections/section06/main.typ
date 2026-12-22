#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": gallery

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Continuity]
  #h2[Understanding continuity]

  Return to the instrument in Section 5. When the dial is set just below 2, the display reads 6.997. Just above 2 it reads 7.003. You set the dial exactly to 2 and the display reads 12. Should the technician accept the instrument?

  Suppose the instrument follows $f(x)=3x+1$ except at 2, where $f(2)=12$. Every calculation we made about the limit at 2 still works. The fault appears only when we compare the predicted reading with the actual reading.

  #definition("Continuity at an interior point")[
    A function $f$ is *continuous at* an interior point $a$ of its domain if
    $ lim_(x -> a) f(x)=f(a). $
    Check that the value is defined, that the finite limit exists and that the two numbers agree.
  ]

  The definition from Section 5 now has a particular target. For every $epsilon>0$ there must be a $delta>0$ such that, for all inputs in the domain,
  $ abs(x-a)<delta quad ==> quad abs(f(x)-f(a))<epsilon. $
  We can include $x=a$ because the output error there is zero. This gives a precise meaning to the idea that sufficiently small changes in the input produce small changes in the output.

  #example("6.1",title:"An isolated fault",solution:[
    At $x=2$ the value is 12. At every other input the output error relative to 7 is $3abs(x-2)$, so the limit is 7. The value and the limit disagree. Resetting the reading at 2 to 7 restores continuity there.
  ])[Which continuity check fails for the instrument? How would you correct it by changing a single reading?]

  #activity([6.1])[A second instrument reads $4x-1$ except at 2, where it reads 7. Is it continuous at 2? Give a rule for $delta$ that works for every $epsilon>0$.]

  #pagebreak(weak:true)
  #h3[Continuity on an interval]

  Suppose a camera records a journey from time 0 to time 4. There are no recorded positions before the start or after the finish. To ask whether the position varies continuously throughout the recording, we must use the available side at each endpoint.

  #definition("One-sided continuity")[
    The function $f$ is *right-continuous* at $a$ if $lim_(x -> a^+) f(x)=f(a)$. It is *left-continuous* at $b$ if $lim_(x -> b^-) f(x)=f(b)$.

    On $[a,b]$ we require continuity at every interior point, right-continuity at $a$ and left-continuity at $b$. On an open interval we check only its interior points.
  ]

  For a half-open interval, apply the endpoint test only at the included end. The function may have a perfectly good limit at an excluded endpoint, but no reading there is required for continuity on that interval.

  #example("6.2",title:"Turning round",solution:[
    For $0<=t<=2$, the position is $s(t)=t$. For $2<=t<=4$, it is $s(t)=4-t$. The rules are affine, hence continuous in the two open pieces. At 2 both approach 2 and $s(2)=2$. At the start $s(t) -> 0=s(0)$ from the right. At the finish $s(t) -> 0=s(4)$ from the left. The position is continuous on $[0,4]$.
  ])[A trolley has position $s(t)=2-abs(t-2)$ metres for $0<=t<=4$ seconds. Check continuity throughout the recording.]

  Draw this graph. Its two straight segments meet at a sharp corner. The trolley reverses direction at the meeting point in this idealised model. Continuity concerns agreement in position. The question of whether the slopes also agree will return in Unit 2.

  #activity([6.2])[A recording uses $s(t)=t^2$ for $0<=t<3$ but gives $s(3)=10$. Is it continuous on $[0,3)$? On $[0,3]$? Which one-sided test decides the second question?]

  #pagebreak(weak:true)
  #h2[Discontinuous functions]

  Compare the four graphs at $x=0$. Trace each branch towards the vertical axis. First ignore the value on the axis. Then ask whether adding or moving one point could make the graph continuous there.

  #gallery

  *A.* A finite limit exists, but the assigned value is different. This is a *removable discontinuity*. A missing value with a finite limit can be filled in by the same method.

  *B.* The two finite one-sided limits disagree. This is a *jump discontinuity*. Changing the value at zero cannot change the heights of the two branches.

  *C.* The output grows without bound as the input approaches zero. An *infinite discontinuity* occurs when at least one side has an infinite limit.

  *D.* The values stay bounded but keep oscillating through a fixed range. This *oscillatory discontinuity* prevents even a one-sided limit. The sketch shows only finitely many waves.

  #activity([6.3])[Match the rules below to the four sketches. The first two rules are defined only for $x != 0$. The last two are assigned the value 1 at zero.
    $ sin(pi/x), quad 1/(16x^2), quad x " for " x != 0, quad abs(x)/x " for " x != 0. $
  ]

  #pagebreak(weak:true)
  #h3[The role of the domain]

  Is $1/x$ continuous? The answer depends on the question being asked. Every input in its natural domain has a neighbourhood where the quotient law applies. The function is continuous on each of $(-infinity,0)$ and $(0,+infinity)$, and hence throughout its domain.

  At zero the formula has no value. Strictly speaking, continuity at a point requires that point to belong to the domain. When we speak of a discontinuity at an excluded input, we are asking what prevents the function from being extended continuously to that point.

  #example("6.3",title:"Two missing readings",solution:[
    For $x != 1$, the first rule simplifies to $x+1$. Both sides approach 2, so a value of 2 would fill the hole. For the second rule the left side tends to $-infinity$ and the right side to $+infinity$. No real value can agree with both. The formulas have identical domains, yet only the first admits a continuous extension at 1.
  ])[Compare $p(x)=(x^2-1)/(x-1)$ and $q(x)=1/(x-1)$ at the excluded input 1.]

  A defined value can be equally misleading. In graph B, the filled point matches the branch on the right. The function is right-continuous there, but the left-hand limit is different.

  #example("6.4",title:"Oscillation with a shrinking amplitude",solution:[
    Since $abs(x sin(pi/x))<=abs(x)$ for $x != 0$, the Squeeze Theorem gives a limit of zero. The assigned value agrees. The oscillations persist, but their height shrinks enough to give continuity.
  ])[Let $r(x)=x sin(pi/x)$ for $x != 0$ and $r(0)=0$. Is $r$ continuous at zero?]

  #activity([6.4])[For $x != 0$, compare $sin(pi/x)$ and $x^2 sin(pi/x)$. Assign each the value 0 at zero. Which is continuous there? For the other, find inputs approaching zero where the output is 1.]

  #pagebreak(weak:true)
  #h2[Properties of continuous functions]

  If $f$ and $g$ are continuous at $a$, their limits there are $f(a)$ and $g(a)$. The limit laws in Section 3 now give continuity rules. For example,
  $ lim_(x -> a) f(x)g(x)
    = (lim_(x -> a) f(x))(lim_(x -> a) g(x))=f(a)g(a). $
  The final expression is exactly the value of the product at $a$.

  #panel([Building continuous functions])[
    - Sums, differences and products of functions continuous at $a$ are continuous at $a$.
    - Their quotient is continuous at $a$ provided the denominator is non-zero there.
    - If $g$ is continuous at $a$ and $f$ is continuous at $g(a)$, then $f compose g$ is continuous at $a$, provided the composition is defined on the approach in question.
  ]

  For the composition, imagine specifying a tolerance for the final output $f(g(x))$. Continuity of $f$ at $g(a)$ gives an allowed error for its input. Use that error as the output tolerance for $g$ at $a$. This supplies the required restriction on $x$. The reasoning even works when $g(x)=g(a)$ for some nearby inputs.

  #example("6.5",title:"Working from the inside out",solution:[
    The inner polynomial $x^2+1$ is always positive. Its square root is therefore continuous everywhere, and so is the sine of that root. The denominator $x-2$ vanishes only at 2. The quotient is continuous on $(-infinity,2)$ and $(2,+infinity)$.
  ])[Find the intervals of continuity of $F(x)=sin(sqrt(x^2+1))/(x-2)$.]

  #activity([6.5])[Find the domain and intervals of continuity of $G(x)=sqrt(4-x^2)/(x+1)$. Mark included endpoints carefully. At which inputs do you use one-sided continuity?]

  #pagebreak(weak:true)
  #h3[Elementary families and changes of rule]

  Keep the natural domain in view. The following standard facts let us recognise continuous pieces before checking where they meet. We use the usual continuity properties of exponentials and logarithms here. Their detailed study comes later in the course.

  #align(center,table(columns:(56mm,70mm),inset:5pt,stroke:none,
    fill:(x,y)=>if calc.even(y) {rgb("#e4eff9")},
    [*Family*],[*Where continuous*],
    [Polynomials and $abs(x)$],[All real inputs],
    [Rational functions],[Where the denominator is non-zero],
    [$sqrt(x)$ and odd roots],[$[0,+infinity)$ and $RR$, respectively],
    [$sin x$, $cos x$, $tan x$],[All real inputs for sine and cosine. For tangent, require $cos x != 0$.],
    [$b^x$ and $log_b x$],[$RR$ and $(0,+infinity)$ respectively, for $b>0$, $b != 1$.]))

  #example("6.6",title:"Joining two pricing rules",solution:[
    At two hours the first rule gives 6 francs and the left-hand limit is 6. From the right the price approaches $2+1.5(2)=5$ francs. Booking slightly more than two hours costs less than booking exactly two hours. For continuity we need $c+1.5(2)=6$, giving $c=3$.
  ])[Room hire costs $3t$ francs for $0<=t<=2$ hours and $2+1.5t$ francs for $t>2$. Check the transition. Replace the constant 2 in the second price formula by $c$ to eliminate the jump.]

  At a transition, calculate the two limits using their respective rules. Then use the rule whose condition includes the boundary to find the actual value. The three quantities must agree.

  #activity([6.6])[A function equals $x^2+k$ for $x<1$, equals $m$ at 1, and equals $4x-1$ for $x>1$. Find both constants that make it continuous everywhere.]

  #pagebreak(weak:true)
  #h2[Continuous extensions]

  A removable gap asks a constructive question. Can we add a value to the function while leaving every existing reading unchanged?

  #definition("Continuous extension at a missing input")[
    Suppose $f$ is continuous on a punctured neighbourhood of $a$ and is undefined at $a$. A continuous extension there agrees with $f$ off $a$ and is continuous at $a$. Such an extension exists exactly when $lim_(x -> a) f(x)$ exists as a finite number $L$. Its only possible new value is $L$.
  ]

  *Why?* If a continuous extension exists, its limit equals its new value. The original function has the same nearby values, hence the same limit. Conversely, if the finite limit exists, assigning it at $a$ makes the value and limit agree. Uniqueness follows from Section 5.

  #example("6.7",title:"A missing secant slope",solution:[
    For $h != 0$, expanding the square gives
    $ V(h)=((2+h)^2-4)/h=(4h+h^2)/h=4+h. $
    Define $W(h)=4+h$ for all real $h$. It agrees with $V$ at every allowed input and gives $W(0)=4$. This extension is continuous because it is affine.
  ])[Extend the trolley's difference quotient $V(h)=((2+h)^2-4)/h$ continuously to $h=0$, treating it as an algebraic formula for all non-zero $h$.]

  The original quotient still describes two distinct observation times. The extension gives a meaning to the limiting slope at the missing input. We will use this distinction when defining the derivative.

  #activity([6.7])[Extend $p(x)=(x^2-5x+6)/(x-2)$ continuously to 2. State the original and extended domains. If the value 8 had already been assigned at 2, would your operation still be an extension?]

  #pagebreak(weak:true)
  #h3[Extensions without a common factor]

  An algebraic cancellation is convenient when it is available. The criterion itself uses only the existence of a finite limit. In particular, it applies to trigonometric functions.

  #example("6.8",title:"Completing the sine quotient",solution:[
    For non-zero $x$, multiply and divide by 3 to obtain
    $ (sin(3x))/x=3 (sin(3x))/(3x). $
    By the fundamental sine limit, the quotient on the right approaches 1 as $x -> 0$. Define
    $ S(x)=cases((sin(3x))/x & "if" x != 0, 3 & "if" x=0.) $
    The new function is continuous at zero by construction. It is continuous elsewhere by the quotient law.
  ])[Find a continuous extension of $sin(3x)/x$ at zero. Angles are in radians.]

  #activity([6.8])[For each formula below decide whether it admits a continuous extension at zero. Give the new value or identify the obstruction.
    $ (1-cos x)/x^2, quad abs(x)/x, quad (sin x)/abs(x). $
    For the last expression consider the sign of $x$ before applying the sine limit.]

  #h3[Adding an endpoint]

  Sometimes the original function is given on just one side of a missing point. The function $u(x)=sqrt(x)$ restricted to $x>0$ has right-hand limit zero at the missing endpoint. We can extend it continuously to $[0,+infinity)$ by assigning $u(0)=0$.

  Does that determine what should happen for negative inputs? Both $sqrt(abs(x))$ and $sqrt(max(x,0))$ agree with the positive-input rule and are continuous at zero. At $x=-1$ they give 1 and 0 respectively. The limit determines a unique value at the endpoint. It leaves room for different rules beyond it.

  #pagebreak(weak:true)
  #h2[Continuity and the real number system]

  Suppose you are allowed to enter only rational numbers between 1 and 2. You want the output of $P(x)=x^2-2$ to be zero. The polynomial is continuous as a real function, and its values at 1 and 2 have opposite signs. Can you find an exact rational input?

  #align(center,table(columns:3,align:center,inset:5pt,stroke:none,
    fill:(x,y)=>if y==0 {rgb("#e4eff9")},
    [*Input interval*],[*Left output*],[*Right output*],
    [$[1,2]$],[$-1$],[$2$],
    [$[1.4,1.5]$],[$-0.04$],[$0.25$],
    [$[1.41,1.42]$],[$-0.0119$],[$0.0164$],
    [$[1.414,1.415]$],[$-0.000604$],[$0.002225$]))

  #example("6.9",title:"A missing rational input",solution:[
    Suppose $x=p/q$ in lowest terms with positive integers $p,q$. Then $p^2=2q^2$, so $p^2$ is even and $p$ must be even. Write $p=2k$. Substitution gives $q^2=2k^2$, so $q$ is even too. This contradicts the assumption that the fraction was in lowest terms.
  ])[Why can no rational input in the table's first interval give output exactly zero?]

  Over the real numbers the missing input is $sqrt(2)$. Every interval in the table contains it. The rational numbers are dense, so every open interval around that input contains rationals. Density alone does not put the limiting point into the rational number system.

  #activity([6.9])[Square 1.4142 and 1.4143 to obtain a tighter interval. Explain why a display rounded to four decimal places could show an output of zero even though the exact output at 1.4142 is negative.]

  #pagebreak(weak:true)
  #h3[Bounds and completeness]

  A set is *bounded above* if there is a real number at least as large as every member. A *least upper bound* is an upper bound no larger than any other upper bound. For instance, 1 is the least upper bound of $(0,1)$. It bounds the interval, and every smaller number misses some points near the right end. The interval has no largest member.

  One way to express the *completeness* of the real numbers is that every non-empty set of real numbers bounded above has a real least upper bound. Consider
  $ A= \{x in QQ mid 1<=x<=2 " and " x^2< 2\}. $
  Its real least upper bound is $sqrt(2)$. Every smaller candidate leaves room for a rational number between it and $sqrt(2)$ that belongs to $A$. There is no rational least upper bound. This is the gap exposed by the preceding calculation.

  #h3[Can the outputs escape every bound?]

  A function is *bounded* on an interval if some finite $B>=0$ satisfies $abs(f(x))<=B$ throughout that interval. Continuity at each point gives control nearby. Controlling an entire interval also depends on the interval itself.

  #example("6.10",title:"The effect of a missing endpoint",solution:[
    On $[1/4,1]$, taking reciprocals gives $1<=1/x<=4$. On $(0,1]$ the inputs $x=1/n$ for positive integers $n$ give outputs $n$. These exceed any proposed bound. The formula is continuous on both intervals.
  ])[Compare the boundedness of $1/x$ on $[1/4,1]$ and $(0,1]$.]

  #activity([6.10])[For $f(x)=x$ compare $(0,1)$, $[0,1]$ and $[0,+infinity)$. On which intervals is the function bounded? Where does it attain a largest or smallest value?]

  Section 7 examines what continuity guarantees on a closed, bounded real interval. The full theory of completeness and compactness is developed in MATH230.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 6]

  #panel([Checking continuity])[
    + Identify the domain. Use the available side at included endpoints.
    + At each interior transition compare the left limit, right limit and actual value.
    + On each remaining piece use known continuous functions and check restrictions on quotients and compositions.
    + At a missing input, a finite limit gives the unique value for a continuous extension.
  ]

  A continuous function on an interval with an excluded endpoint may be unbounded. An interval of rational inputs may omit a value needed to solve an equation exactly.

  #h2(numbered:false)[Exercises for Section 6]

  #prompt([6.1])[Let $f(x)=abs(x-3)$. Check continuity at 3 using both one-sided limits, then give an epsilon-delta proof there.]

  #prompt([6.2])[A meter reads $x+2$ for $x<1$ and $5-x$ for $x>=1$. Classify the transition at 1. Is it continuous from either side?]

  #prompt([6.3])[Classify the behaviour at zero of $1/x^2$, $sin(1/x)$ and $x cos(1/x)$. Which admit a continuous extension?]

  #prompt([6.4])[Find the domain and intervals of continuity of $sqrt(x+2)/(x^2-1)$. Check the included endpoint explicitly.]

  #prompt([6.5])[Determine where $ln(4-x^2)$ is continuous. Explain what happens as $x$ approaches either endpoint from inside the domain.]

  #prompt([6.6])[A function equals $2x+1$ for $x<0$, $a x+b$ for $0<=x<=2$ and $x^2$ for $x>2$. Find $a,b$ for continuity everywhere.]

  #prompt([6.7])[Extend $(sqrt(1+x)-1)/x$ continuously to zero. Give the full domain of the extension.]

  #prompt([6.8])[Find the value at zero that makes $sin(4x)/sin(2x)$ continuous there. Does this single change define a function on all of $RR$?]

  #prompt([6.9])[Give a continuous function on $(0,1)$ that is bounded but has no maximum, and one that is unbounded. Justify both answers.]

  #prompt([6.10])[Restrict $x^2-2$ to rational inputs in $[1,2]$. Explain why the sign change does not give a rational zero. Which input becomes available over the reals?]
]
