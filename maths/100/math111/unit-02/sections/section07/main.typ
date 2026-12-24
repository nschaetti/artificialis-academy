#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let readings(n, ..cells) = align(center, table(columns:n, align:center, stroke:none,
  inset:5pt, fill:(x,y)=>if y==0 or x==0 {rgb("#e4eff9")}, ..cells.pos()))
#let pair(a,b,left,right) = block(breakable:false)[
  #grid(columns:(1fr,1fr),gutter:7pt,
    image("figures/"+a+".svg",width:100%),image("figures/"+b+".svg",width:100%),
    align(center,left),align(center,right))
]

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Selecting and Combining Integration Methods]
  #h2[Classification of integration problems]

  An exercise headed “integration by parts” gives away a decision. In a new problem, start by writing a sentence about the answer you need. Compare the following tasks involving $f(x)=1/(1+x^2)$.

  #readings(2,[Request],[What would settle it?],
    [Find a primitive],[A function and a derivative check],
    [Find the area from 0 to 1],[A number with a justification],
    [Find the area from 0 to $infinity$],[A finite limit or proof of divergence],
    [Estimate from sensor data],[A rule and its assumptions])

  The last question can overlap the others. A definite integral can be evaluated exactly or estimated to a requested tolerance.

  #example("7.1",title:"One function, three conclusions",solution:[
    Since $(arctan x)'=1/(1+x^2)$, the primitives are $arctan x+C$. The area over $[0,1]$ is $arctan 1-arctan 0=pi/4$. For the third request first stop at $R$ and then take
    $ lim_(R->infinity) (arctan R-arctan 0)=pi/2. $
    The limiting step establishes convergence.
  ])[Give exact answers to the first three requests. What extra step does the third require?]

  #activity([7.1])[Now suppose you know only the heights 1, 0.8 and 0.5 at 0, 0.5 and 1. Use Simpson’s rule. Compare with the exact answer and explain why three readings alone cannot certify the error.]

   #panel([A first decision])[Before looking for a substitution, mark the interval, any excluded points and the units of the answer. A finite pair of endpoints does not guarantee a proper integral.]

  #pagebreak(weak:true)
  #h2[Combining analytical techniques]

  A substitution need only make the next step clearer. Consider
  $ integral (e^(2x))/(1+e^x) dif x. $
  Substituting the denominator looks tempting. Its derivative supplies just one factor of $e^x$. What happens to the other one?

  Write $e^(2x)=e^x e^x$. Keep one factor with the differential and put $u=e^x$. The remaining exponential becomes $u$. The entire problem is now rational.

  #example("7.2",title:"Substitute, then divide",solution:[
    With the first choice we obtain
    $ integral u/(1+u) dif u=integral (1-1/(1+u)) dif u
      =u-ln(1+u)+C. $
    Thus the answer is $e^x-ln(1+e^x)+C$. The logarithm has positive argument for every real $x$.

    With the second choice, the integral becomes $integral (v-1)/v dif v=v-ln v+C$. After substitution the two displayed primitives differ by exactly 1. This difference is absorbed into the constant.
  ])[Find a primitive and compare the choices $u=e^x$ and $v=1+e^x$.]

  #activity([7.2])[Evaluate $integral_0^(ln 2) (e^(3x))/(1+e^x) dif x$. Transform the bounds and divide before integrating. Check the sign of your answer.]

  Ask what remains after reserving the differential. If every remaining factor can be expressed in the new variable, try writing the transformed integral before judging its difficulty.

  #pagebreak(weak:true)
  #h3[When substitution leaves a product]

  The factor $x$ in $x^3 e^(-x^2)$ suggests a change of variable. The other two powers of $x$ will survive that change. They will also give us a factor that becomes simpler when differentiated.

  #example("7.3",title:"A substitution followed by parts",solution:[
    Put $u=x^2$. Then $x^3 dif x=x^2(x dif x)=u dif u/2$ and both endpoints retain their numerical values. We get
    $ I=1/2 integral_0^1 u e^(-u) dif u. $
    Differentiate $u$ and integrate $e^(-u)$ to obtain
    $ I=1/2 ([-u e^(-u)]_0^1+integral_0^1 e^(-u) dif u)
      =1/2-1/e. $
    Since $1/e<=e^(-x^2)<=1$ on this interval, we have $1/(4e)<=I<=1/4$. The answer is about 0.132, within these bounds.
  ])[Evaluate $integral_0^1 x^3 e^(-x^2) dif x$ and give a quick numerical check.]

  #activity([7.3])[Replace the upper bound by $sqrt(2)$. Carry out the substitution again and explain why leaving the upper bound unchanged would now give a wrong answer.]

   #panel([What if the exponent is negative?])[Taking $v=-x^2$ works too. Both $x^2=-v$ and $x dif x=-dif v/2$ contribute a minus sign. The transformed interval runs from 0 down to $-1$. The sign of the integral is a useful check on the bookkeeping.]

  #pagebreak(weak:true)
  #h3[From a trigonometric expression to partial fractions]

  A quotient of trigonometric functions can hide a rational integral. Look for a numerator that supplies the derivative of a repeated expression. Then factor the new denominator before deciding whether to use a standard form.

  #example("7.4",title:"Following the denominator",solution:[
    On the interval the denominator is at least 3. With $u=sin x$ the bounds become 0 and 1. Now
    $ 1/(4-u^2)=1/4(1/(2-u)+1/(2+u)). $
    The derivative of $2-u$ is negative. Integrating gives
    $ 1/4 [-ln(2-u)+ln(2+u)]_0^1=(ln 3)/4. $
    For a check, replace the denominator by 4 and by 3 in turn. Since $cos x>=0$ and its integral is 1, the result must lie between $1/4$ and $1/3$.
  ])[Find $integral_0^(pi/2) (cos x)/(4-sin^2 x) dif x$ by partial fractions.]

  #activity([7.4])[Change the minus sign in the original denominator to a plus sign. Use the same substitution. Which standard primitive replaces the logarithms? Predict which of the two integrals is larger before calculating.]

   #panel([A useful fork in the calculation])[For $a>0$, $a^2-u^2$ factors over the reals and may vanish. The expression $a^2+u^2$ stays positive and suggests a scaled inverse tangent. A single sign changes both the method and the domain check.]

  #pagebreak(weak:true)
  #h2[Verification]

  A derivative check tests a formula where it is defined. A separate domain check tells us where we may use it. Consider the two proposed answers for $integral 1/(x^2-1) dif x$.
  $ F(x)=1/2 ln ((x-1)/(x+1)), quad
     G(x)=1/2 ln abs((x-1)/(x+1)). $
  Before differentiating, substitute $x=0$ into each expression. The integrand is defined there. Which proposed answer is real?

  #example("7.5",title:"A correct derivative on the wrong interval",solution:[
    The ratio is positive for $x<-1$ or $x>1$, so $F$ works on those intervals. The absolute value extends $G$ to $-1<x<1$ as well. On each interval,
    $ G'(x)=1/2 (1/(x-1)-1/(x+1))=1/(x^2-1). $
    We obtain $G(1/2)-G(0)=-(ln 3)/2$. The result is negative, as expected from the integrand.
  ])[Determine the real domains of $F$ and $G$. Use the appropriate expression to integrate from 0 to $1/2$.]

  #activity([7.5])[Could you use $G(2)-G(0)$ to evaluate the integral from 0 to 2? Examine $G(1-h)$ and $G(1+h)$ as $h$ decreases to zero.]

  An arbitrary constant can be chosen independently on each connected interval. Subtracting primitive values across a singularity ignores this freedom as well as the required one-sided limits.

  #pagebreak(weak:true)
  #h3[Checking a change of variable]

  A student tries $u=sin x$ in $integral_0^pi sin x dif x$. Both new endpoints are 0. Replacing $cos x$ by $sqrt(1-u^2)$ then seems to give zero. But the original function is positive throughout the open interval. Which step lost information?

  #example("7.6",title:"Two branches of one substitution",solution:[
    The equation $cos^2 x=1-u^2$ gives two signs. On the first half $cos x>=0$. On the second $cos x<=0$. Split at $pi/2$ to obtain
    $ integral_0^1 u/sqrt(1-u^2) dif u
       +integral_1^0 (-u)/sqrt(1-u^2) dif u. $
    The second reversal of sign makes the two contributions equal. Each is a one-sided limit of $[-sqrt(1-u^2)]_0^b$ as $b->1^-$ and equals 1. The total is 2, agreeing with $[-cos x]_0^pi$.
  ])[Repair the substitution and compare it with direct integration.]

  #activity([7.6])[Now evaluate $integral_0^pi sin x cos x dif x$ using $u=sin x$. Why are equal transformed endpoints legitimate this time?]

   #panel([A check before you split])[If the integrand already has the form $f(g(x))g'(x)$ with $f$ continuous on the range of $g$, the chain rule applies across a turning point. When you recover $x$ or a missing factor from $u$, check whether a single branch works.]

  #pagebreak(weak:true)
  #h2[Symbolic and numerical computation]

  A computer algebra system can return an exact expression involving a function you have never met. In Python, try the following with the SymPy package installed.

  #code-listing("7.1",title:"Ask for a primitive and check it",```python
import sympy as sp
x = sp.symbols("x", real=True)
f = sp.exp(-x**2)
F = sp.integrate(f, x)
print(F)
print(sp.simplify(sp.diff(F, x) - f))
```)

  The output is `sqrt(pi)*erf(x)/2` followed by zero. The *error function* is defined by
  $ op("erf")(x)=2/sqrt(pi) integral_0^x e^(-t^2) dif t. $

  #example("7.7",title:"Interpreting a new symbol",solution:[
    By the fundamental theorem of calculus the derivative of $(sqrt(pi))/2 op("erf")(x)$ is $e^(-x^2)$. The lower endpoint contributes zero at $x=0$. For the pump we therefore need $(sqrt(pi))/2 op("erf")(1)$. To give a decimal answer we must evaluate this special function or use quadrature.
  ])[Why is the symbolic answer correct? What further work is needed to report a volume in litres?]

  #activity([7.7])[Change the integrand in Code 7.1 to `2*x*f`, updating the derivative check too. Predict a primitive and the exact integral over $[0,1]$ before running the code.]

  An unevaluated integral records an unfinished calculation. Its appearance alone cannot prove that no elementary primitive exists. A symbolic result can also depend on assumptions about signs and domains.

  #pagebreak(weak:true)
  #h3[Comparing independent calculations]

  Use two routes to the same quantity. The first calls a special function in Python’s standard library. The second uses the composite Simpson implementation from Section 6. Put this code after Code 6.1 so that `rules` is available.

  #code-listing("7.2",title:"First-minute volume in litres",```python
from math import erf, exp, pi, sqrt
v = sqrt(pi)*erf(1)/2
for n in (8, 16, 32):
    q = rules(lambda t: exp(-t*t), 0, 1, n)[2]
    print(n, q, abs(q-v))
```)

  #readings(3,[$n$],[Simpson estimate],[Absolute difference],
    [8],[0.746826121],[$1.99 dot 10^(-6)$],
    [16],[0.746824257],[$1.25 dot 10^(-7)$],
    [32],[0.746824141],[$7.79 dot 10^(-9)$])

  #example("7.8",title:"Which digits can we defend?",solution:[
    For 32 strips the truncation error is at most $76/(180 dot 32^4)<4.03 dot 10^(-7)$. Allowing for the displayed rounding, the integral lies between 0.7468237 and 0.7468246, assuming negligible arithmetic error. Both endpoints round to 0.74682.
  ])[Use the fourth derivative bound $K_4=76$ from Section 6 to justify rounding the last estimate to 0.74682 litres.]

  #activity([7.8])[Does the same bound with 16 strips establish the same five decimal places? Explain the difference between a failed guarantee and a wrong approximation.]

  A comparison can expose a programming error. The derivative bound provides a separate mathematical argument. Neither checks whether the chosen rate models the actual pump accurately.

  #pagebreak(weak:true)
  #h2[Synthesis problems]

  For the remaining problems, cover the solution before reading it. Write down the first transformation you would try, what it would simplify and how you plan to check the answer.

  #example("7.9",title:"Using symmetry before algebra",solution:[
    The denominator is positive throughout the interval. Reflect the interval by putting $u=pi/2-x$. After reversing the bounds we get
    $ I=integral_0^(pi/2) (cos u)/(cos u+sin u) dif u. $
    Add the two representations using the same variable. The numerators add to the denominator, so $2I=pi/2$ and $I=pi/4$.

    Alternatively set $D(x)=sin x+cos x$. Since $2sin x=D(x)-D'(x)$, a primitive on this interval is
    $ x/2-1/2 ln D(x). $
    The logarithms cancel because $D(0)=D(pi/2)=1$. This route also works with a different upper bound inside the interval.
  ])[Evaluate $I=integral_0^(pi/2) (sin x)/(sin x+cos x) dif x$. Find two routes and decide which one depends on the limits.]

  #activity([7.9])[Change the upper bound to $pi/4$. Evaluate the integral and explain why halving the previous answer is incorrect.]

   #panel([What made reflection useful?])[On $[a,b]$ the map $x -> a+b-x$ exchanges the endpoints. Check whether $f(x)+f(a+b-x)$ is simpler than either term. This can reveal a definite integral even when finding a primitive is difficult.]

  #pagebreak(weak:true)
  #h3[Two infinite pieces that must stay together]

  A decomposition that is helpful on finite intervals can be misleading at infinity. Consider
  $ I=integral_0^infinity 1/((x+1)(x+3)) dif x. $
  The integrand is continuous at zero. For $x>=1$ it lies between 0 and $1/x^2$, so we know the integral converges before computing its value.

  #example("7.10",title:"Keeping a common cutoff",solution:[
    Stop at $R$. The difference of the two linear factors is 2, so
    $ I(R)=1/2 integral_0^R (1/(x+1)-1/(x+3)) dif x. $
    Each term now has a finite integral. Combine the logarithms before taking the limit.
    $ I(R)=1/2 (ln ((R+1)/(R+3))+ln 3). $
    The ratio tends to 1. Thus $I=(ln 3)/2$. Integrating each term to infinity first would leave two divergent integrals, whose difference is undefined.
  ])[Use partial fractions to evaluate $I$. Why does integrating each fraction separately to infinity fail?]

  #activity([7.10])[Replace 3 by a parameter $a>1$. Compute the new integral. Check its limit as $a$ tends to 1 from above against the integral obtained by setting $a=1$ directly.]

   #panel([Compare with Section 5])[Here the original integrand is one function on one tail. Both fractions come from an identity on the same truncated interval. At an interior singularity there are two distinct sides, each of which must converge independently.]

  #pagebreak(weak:true)
  #h3[When does the second pump catch up?]

  The two programmes deliver $r(t)=e^(-t^2)$ and $s(t)=2t e^(-t^2)$ litres per minute. Both start with empty collecting vessels. In the graphs the solid blue line represents the first programme and the dashed orange line the second.

  #pair("rates","volumes",[Rate (litres per minute)],[Volume (litres)])

  The horizontal axis measures minutes. The dots mark the positive crossing in each graph. Why are the two crossings so far apart?

  #example("7.11",title:"Finding the largest lead",solution:[
    The accumulated difference is
    $ D(t)=integral_0^t e^(-x^2) dif x-(1-e^(-t^2)). $
    By the fundamental theorem, $D'(t)=(1-2t)e^(-t^2)$. Thus $D$ increases from zero to its maximum at $t=1/2$ and then decreases strictly. There can be at most one positive tie. At the instant the rates match, the first vessel is still ahead.
  ])[Let $D(t)$ be the first volume minus the second. Find when the first programme has its largest lead. Can the programmes tie more than once after starting?]

  #activity([7.11])[Use the first-minute results to estimate $D(1)$. Which programme is delivering water faster at that time? Which vessel contains more water?]

  We have proved uniqueness if a positive tie exists. To prove existence we need a later time at which the difference is negative.

  #pagebreak(weak:true)
  #h3[Certifying the crossing time]

  Use a numerical estimate of $D$ to locate a change of sign. Starting with 1 and 1.4 minutes, evaluate at interior points and keep a pair with opposite signs. The following code checks a narrow candidate interval using Code 6.1.

  #code-listing("7.3",title:"A sign test with a margin for error",```python
from math import exp
for t in (1.342, 1.343):
    q = rules(lambda x: exp(-x*x), 0, t, 32)[2]
    print(t, q - (1 - exp(-t*t)))
```)

  The printed differences are about $+0.00022007$ and $-0.00005782$ litres. We must ensure the quadrature error cannot reverse either sign.

  #example("7.12",title:"From a decimal to an interval",solution:[
    On $[0,1.4]$ the fourth derivative of $r$ has magnitude at most
    $ 16(1.4)^4+48(1.4)^2+12<170. $
    Section 6 bounds the Simpson error for either integral by
    $ (170(1.4)^5)/(180 dot 32^4)<0.00000485. $
    Both differences exceed this bound in magnitude. The true signs are opposite, so continuity gives a tie. The preceding derivative argument proves it is the only positive tie.
  ])[Prove that the second vessel catches up between 1.342 and 1.343 minutes, assuming negligible floating-point error.]

  #activity([7.12])[Convert the bracket into seconds. Report its midpoint with a maximum timing error. Does the same error bound certify the negative sign if we use 16 strips and obtain approximately $-0.000058$ litre?]

  The timing uncertainty comes from the width of the bracket. The volume error bound establishes the signs that make the bracket valid. These quantities have different units.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 7]

  #h3(numbered:false)[A strategy for an unfamiliar integral]

  Begin with the question. A primitive, a signed area, a convergence decision and a numerical estimate with a tolerance require different evidence. Inspect the real domain and the full interval before simplifying.

  #readings(2,[What you see],[A first step to try],
    [A function and its derivative],[Reserve the differential],
    [A rational expression],[Divide, then factor],
    [A logarithm in a product],[Differentiate it by parts],
    [A symmetric interval],[Reflect and add],
    [A singularity or infinite tail],[Use a cutoff and test convergence],
    [A table of observations],[Check spacing and units])

  #h3(numbered:false)[Decide again after each transformation]

  A substitution may expose a rational function or a product. Write down the new integral in full, including its limits, and choose the next method from its new form. If the calculation becomes harder, return to the last expression you understood and try another route.

  #h3(numbered:false)[Check the conclusion]

  - Differentiate a proposed primitive on every interval where you intend to use it. Keep track of absolute values and signs.
  - Check the sign and scale of a definite integral. For an improper integral verify each required limit separately.
  - Compare a numerical result with a second calculation. State which errors you can bound and which assumptions concern the data.

  #panel([From integrals to series])[In Section 5 we asked whether the areas up to a moving endpoint approach a finite limit. In Unit 3 we will ask a related question about sums. What happens to the total when we keep adding terms, one at a time?]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 7]

  Give a reason for your first step and include a check on each conclusion.

  #prompt([7.1])[For $f(x)=1/sqrt(x)$, find a primitive on $x>0$, evaluate the integral from 0 to 4 and classify the integral from 4 to infinity.]

  #prompt([7.2])[Evaluate $integral_0^1 x^3/(1+x^2) dif x$ by two different first steps.]

  #prompt([7.3])[Find $integral_0^1 x ln(1+x^2) dif x$ and check its sign and size.]

  #prompt([7.4])[Evaluate $integral_0^(pi/2) (sin x)/(9-cos^2 x) dif x$. Explain how the negative differential affects the bounds.]

  #prompt([7.5])[A proposed primitive of $1/(x ln x)$ is $ln(ln x)$. Find its domain, extend the formula where possible and evaluate the integral from $e^(-2)$ to $e^(-1)$.]

  #prompt([7.6])[A program reports zero for $integral_(-2)^2 1/x dif x$. Give one interpretation under which zero is valid and decide ordinary convergence.]

  #prompt([7.7])[Compute $integral_0^infinity x e^(-2x) dif x$. Explain why the boundary term vanishes.]

  #prompt([7.8])[Find $integral_0^infinity 1/((x+2)(x+5)) dif x$. Check your result against an integrable upper bound.]

  #prompt([7.9])[Evaluate $integral_0^1 x/(sqrt(x)+sqrt(1-x)) dif x$ in terms of $J=integral_0^1 1/(sqrt(x)+sqrt(1-x)) dif x$. No decimal approximation is needed.]

  #prompt([7.10])[Use $S_4$ for $integral_0^1 e^x dif x$. Compare with the exact answer and the bound from $K_4=e$.]

  #prompt([7.11])[A sensor gives rates of 0, 4 and 0 litres per minute at 0, 1 and 2 minutes. Give two continuous non-negative models through these samples with different volumes.]

  #prompt([7.12])[A modified second programme delivers $4t e^(-t^2)$ litres per minute. When is the first vessel furthest ahead? Prove that exactly one positive tie occurs before one minute.]
]
