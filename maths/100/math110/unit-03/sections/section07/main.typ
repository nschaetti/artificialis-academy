#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": cauchy, growth

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Indeterminate Forms and Asymptotic Analysis]
  #h2[Understanding indeterminate forms]

  Two sensors both read zero when a machine is switched off. Near shutdown one reading is divided by the other to estimate a calibration factor. Can the final readings tell us what happens to this ratio?

  #example("7.1",title:"Identical final readings",solution:[
    In each column the numerator and denominator tend to zero. Cancel a common factor for $t>0$ before taking the limit.
    #align(center,table(columns:5,align:center,stroke:none,inset:5pt,
      fill:(i,j)=>if calc.even(j){rgb("#E8F1FA")},
      [Ratio],[$t^2/t$],[$3t/t$],[$t/t^2$],[$(t sin(1/t))/t$],
      [Simplified],[$t$],[3],[$1/t$],[$sin(1/t)$],
      [Limit],[0],[3],[$+infinity$],[None]))
    In the last column the numerator tends to zero because its magnitude is at most $t$. The ratio still oscillates between $-1$ and 1.
  ])[Compare these ratios as the time remaining $t$ tends to zero from above.]

  #definition("Indeterminate form")[
    A form such as $0/0$ describes the separate limiting behaviours of two expressions. These behaviours alone do not determine the limit of their quotient. Division by zero at a point is undefined. The limit concerns values at nearby inputs where the quotient is defined.
  ]

  #activity([7.1])[As $x -> +infinity$, compare $x/x^2$, $(5x+1)/x$ and $x^2/x$. What do the three quotients have in common before simplification? Give a fourth example of the same form whose quotient oscillates.]

  Throughout this section symbols such as $infinity/infinity$ label limiting patterns. We will compare rates of change to discover which term dominates.

  #pagebreak(weak:true)
  #h2[Cauchy's Mean Value Theorem]

  In Section 1 the Mean Value Theorem related the change in a function to the change in its input. Suppose instead that we want the change in one sensor reading $f(t)$ per unit change in another reading $g(t)$. Plot $g(t)$ horizontally and $f(t)$ vertically. The slope of a chord is the ratio of the two changes.

  #cauchy

  #example("7.2",title:"Two readings on the same clock",solution:[
    The point moves from $(0,0)$ to $(4,8)$, so the chord has slope $8/4=2$. At an interior time $t$ the ratio of the rates is
    $ (f'(t))/(g'(t))=(3t^2)/(2t)=(3t)/2. $
    This equals 2 at $t=4/3$. The tangent at that instant is parallel to the chord. Both rates must be evaluated at the same time.
  ])[Let $g(t)=t^2$ and $f(t)=t^3$ on $[0,2]$. When is the instantaneous ratio equal to the overall ratio of changes?]

  #activity([7.2])[Keep the same two functions but use $[1,2]$. Find the chord slope and the corresponding time. Would applying the ordinary Mean Value Theorem to each function separately automatically give the same time?]

  #pagebreak(weak:true)
  #h3[One auxiliary function, one common point]

  #definition("Cauchy's Mean Value Theorem")[
    Let $a<b$ and let $f$ and $g$ be continuous on $[a,b]$ and differentiable on $(a,b)$. Write $Delta f=f(b)-f(a)$ and $Delta g=g(b)-g(a)$. At some $c in (a,b)$,
    $ Delta g dot f'(c)=Delta f dot g'(c). $
    If $g'$ never vanishes in the interior, then
    $ (f(b)-f(a))/(g(b)-g(a))=(f'(c))/(g'(c)). $
  ]

  *Proof.* Hold both total changes fixed and form
  $ H(t)=Delta g dot (f(t)-f(a))-Delta f dot (g(t)-g(a)). $
  The function $H$ inherits continuity and differentiability on the required intervals. At $a$ both differences vanish. At $b$ the two products cancel. Rolle's theorem gives an interior point $c$ where
  $ 0=H'(c)=Delta g dot f'(c)-Delta f dot g'(c). $
  This proves the first identity without division. If $g'$ never vanishes, Rolle's theorem also rules out $g(a)=g(b)$. We may then divide by $Delta g dot g'(c)$ to obtain the quotient form.

  #example("7.3",title:"Recovering a familiar theorem",solution:[
    With $g(t)=t$ the total change is $b-a$ and $g'(c)=1$. Substitution gives $(f(b)-f(a))/(b-a)=f'(c)$, exactly the result used throughout Section 1.
  ])[Which second function turns Cauchy's theorem into the ordinary Mean Value Theorem?]

  #activity([7.3])[Take $f(t)=t$ and $g(t)=t^2$ on $[-1,1]$. Find the point that satisfies the product identity. Which divisions would fail in the quotient version?]

  #pagebreak(weak:true)
  #h2[L'Hôpital's rule]

  Suppose both sensor readings tend to zero as $x -> a^+$. Assign the values $f(a)=g(a)=0$ to make the functions continuous at the endpoint. Changing or filling in these endpoint values leaves the limit unchanged.

  #definition("The zero-over-zero rule")[
    Suppose $f(x),g(x) -> 0$ as $x -> a^+$. On some interval $(a,a+delta)$ assume both functions are differentiable and $g'(x)!=0$. If $f'(x)/g'(x) -> L$, where $L$ is finite or $plus.minus infinity$, then
    $ lim_(x -> a^+) (f(x))/(g(x))=L. $
  ]

  *Proof.* For each nearby $x>a$, apply Cauchy's theorem on $[a,x]$. There is a point $c_x$ with $a<c_x<x$ such that
  $ (f(x))/(g(x))=(f(x)-f(a))/(g(x)-g(a))=(f'(c_x))/(g'(c_x)). $
  As $x -> a^+$ the intermediate point is squeezed towards $a$ from the right. The derivative ratio therefore tends to $L$. This argument also works for an infinite limit. For a left-hand limit use $[x,a]$. For a two-sided limit check that both sides agree.

  #example("7.4",title:"A ratio of small changes",solution:[
    Both functions tend to zero. They are differentiable near zero and the denominator derivative $2e^(2x)$ is positive. Thus
    $ lim_(x -> 0) (ln(1+3x))/(e^(2x)-1)
      =lim_(x -> 0) (3/(1+3x))/(2e^(2x))=3/2. $
  ])[Compare $ln(1+3x)$ with $e^(2x)-1$ near zero.]

  #activity([7.4])[Evaluate $lim_(x -> 0) (e^(2x)-1)/(sin(5x))$. Explain why the denominator derivative stays non-zero sufficiently close to zero even though it has zeros elsewhere.]

  #pagebreak(weak:true)
  #h3[Unbounded inputs and unbounded outputs]

  The input may tend to infinity while the two functions tend to zero. At positive infinity substitute $x=1/t$ with $t -> 0^+$. Differentiating both transformed functions introduces the same factor $-1/t^2$, which cancels in the ratio. At negative infinity use $t -> 0^-$.

  #definition("The infinity-over-infinity rule")[
    Consider a one-sided approach to a finite endpoint or a limit at $+infinity$ or $-infinity$. Suppose $abs(f(x))$ and $abs(g(x))$ both tend to infinity. On the approach interval assume differentiability and $g'!=0$. If $f'/g'$ has a finite or signed infinite limit, then $f/g$ has that same limit.
  ]

  Here there is no finite endpoint value to assign. To see the idea for $x -> +infinity$, choose $b$ far enough out that the derivative ratio stays close to its finite limit. For $x>b$, Cauchy's theorem gives the exact identity
  $ (f(x))/(g(x))=(f(b))/(g(x))+(f'(c))/(g'(c))(1-(g(b))/(g(x))), quad b<c<x. $
  For fixed $b$ the first term tends to zero and the bracket tends to 1. The middle ratio is as close to the proposed limit as we required when choosing $b$. The same argument with arbitrarily large one-sided bounds handles signed infinite limits.

  #example("7.5",title:"Checking the form twice",solution:[
    Both terms grow without bound and the denominator derivative is positive. The first derivative ratio still has the same indeterminate form, so we may apply the rule again.
    $ lim_(x -> infinity) x^2/e^x
       =lim_(x -> infinity) (2x)/e^x
       =lim_(x -> infinity) 2/e^x=0. $
  ])[Evaluate the limit of $x^2/e^x$ at positive infinity.]

  #activity([7.5])[For $x -> 0^+$ evaluate $(ln x)/(1/x)$. Check the signs of the unbounded quantities and determine from which side the quotient approaches its limit.]

  #pagebreak(weak:true)
  #h3[When the rule gives no answer]

  L'Hôpital's rule compares two limits. It does not assert that $f(x)/g(x)$ equals $f'(x)/g'(x)$ point by point. Nor does it ask us to differentiate the quotient using the quotient rule.

  #example("7.6",title:"An oscillating derivative ratio",solution:[
    The original quotient has form $infinity/infinity$. The derivative ratio is $1+cos x$, which takes the values 2 and 0 along $2pi n$ and $(2n+1)pi$. It has no limit. We can instead write
    $ (x+sin x)/x=1+(sin x)/x. $
    For positive $x$ the second term has magnitude at most $1/x$. The original limit is therefore 1.
  ])[Investigate $lim_(x -> infinity) (x+sin x)/x$. What can we conclude if the derivative ratio fails to converge?]

  #activity([7.6])[A student replaces $(1+x^2)/(1+2x^2)$ by the ratio of derivatives when taking the limit at zero. Compute both limits. Which hypothesis was overlooked?]

  #panel([A check before each application])[
    + Identify the approach direction and the real domain.
    + Find the two limits separately. Look for $0/0$ or two unbounded magnitudes.
    + Check differentiability and the non-vanishing denominator derivative on the approach interval.
    + Examine the new quotient. If another application is needed, verify the hypotheses again.
  ]

  For example, $x/x^2$ as $x -> 0^+$ gives the derivative ratio $1/(2x)$, which tends to positive infinity. Another differentiation would give zero and a false conclusion. The second quotient already has a definite limit.

  #pagebreak(weak:true)
  #h2[Transforming other indeterminate forms]

  Some expressions hide a quotient. Others hide a cancellation. Inspect the structure before deciding which transformation will help.

  #example("7.7",title:"A vanishing factor and a growing factor",solution:[
    As $x -> 0^+$, $x$ tends to zero while $ln x$ tends to negative infinity. Put the vanishing factor into the denominator as its reciprocal.
    $ x ln x=(ln x)/(1/x). $
    The denominator derivative $-1/x^2$ is non-zero for positive inputs. By the calculation in Activity 7.5 the limit is zero. The product approaches zero through negative values.
  ])[Find $lim_(x -> 0^+) x ln x$. Why is the right-hand direction essential?]

  #activity([7.7])[Find $lim_(x -> infinity) x e^(-2x)$ by rewriting the product. Which factor did you move into the denominator?]

  #h3[Differences of unbounded quantities]

  For $x -> +infinity$ the expression $sqrt(x^2+6x)-x$ has the form $infinity-infinity$. Multiplying by the conjugate exposes the cancellation.
  $ sqrt(x^2+6x)-x
    =(6x)/(sqrt(x^2+6x)+x)
    =6/(sqrt(1+6/x)+1) -> 3. $
  The last equality uses $sqrt(x^2)=x$ for $x>0$. At negative infinity the same replacement would be wrong. There $sqrt(x^2)=abs(x)=-x$, and the original difference grows without bound.

  #panel([A graphical interpretation])[
    The limit 3 means that the vertical gap between $sqrt(x^2+6x)$ and the line $Y=x+3$ tends to zero at positive infinity. The calculation has also identified an oblique asymptote.
  ]

  #pagebreak(weak:true)
  #h3[When both the base and exponent change]

  For a positive base $u(x)$, set $y=u(x)^(v(x))$. The logarithm turns the exponent into a factor.
  $ ln y=v(x) ln u(x), quad y=e^(v(x) ln u(x)). $
  The forms $1^infinity$, $0^0$ and $infinity^0$ describe limits of powers. In all three, the logarithm may give a product of a small and a large quantity. Once we have its limit, return to the original scale.

  #example("7.8",title:"Recovering a finite growth factor",solution:[
    For $x>0$ the base is positive. Write $y=(1+3/x)^x$ and set $t=1/x$. As $t -> 0^+$,
    $ ln y=(ln(1+3t))/t -> 3, $
    since the derivative ratio $3/(1+3t)$ tends to 3. Continuity of the exponential now gives $y -> e^3$.
  ])[Find $lim_(x -> infinity) (1+3/x)^x$.]

  #activity([7.8])[Use logarithms to find the limits of $x^x$ as $x -> 0^+$ and $x^(1/x)$ as $x -> +infinity$. Identify the original forms and explain why both limits agree.]

  #panel([The form does not fix the answer])[
    For $0<x<1$ the exponent $1/(ln x)$ tends to zero from below as $x -> 0^+$. Yet $x^(1/(ln x))=e$ throughout this interval. This is another $0^0$ limit. Replacing the exponent by $2/(ln x)$ changes the result to $e^2$.
  ]

  A real logarithm requires a positive argument. If the base changes sign, first establish where the original power is real. Taking the logarithm of its absolute value may discard sign information.

  #pagebreak(weak:true)
  #h2[Comparing asymptotic growth]

  The question “Which function is larger at 3?” differs from “Which grows faster eventually?” For eventually positive functions we can compare their ratio as $x -> +infinity$.

  #definition("Relative growth")[
    We write $f(x)=o(g(x))$ if $f(x)/g(x) -> 0$, and $f(x) tilde.op g(x)$ if $f(x)/g(x) -> 1$. The first means that $f$ becomes negligible relative to $g$. The second means that they are *asymptotically equivalent*. The direction of the limit must be specified.
  ]

  #example("7.9",title:"Even a small power wins",solution:[
    For fixed $p>0$ both expressions tend to infinity. The denominator derivative is positive for $x>0$. Hence
    $ lim_(x -> infinity) (ln x)/x^p
       =lim_(x -> infinity) (1/x)/(p x^(p-1))
       =lim_(x -> infinity) 1/(p x^p)=0. $
    This includes $p=0.01$. The limit tells us about eventual growth, without promising that the power is larger at a particular moderate input.
  ])[Compare $ln x$ with $x^p$ for every fixed positive $p$.]

  #activity([7.9])[Use the result with $p=1/3$ to show that $(ln x)^3/x -> 0$. Then find a simple asymptotic equivalent for $4x+(ln x)^3$ at positive infinity.]

  #h3[Keeping the dominant term]

  Divide $5x^3-2x+ln x$ by $5x^3$. The ratio is $1-2/(5x^2)+(ln x)/(5x^3)$, which tends to 1. The leading term gives the correct relative size. The absolute difference $-2x+ln x$ still tends to negative infinity. Relative accuracy and absolute accuracy answer different questions.

  #pagebreak(weak:true)
  #h3[Exponential growth and decay]

  For an integer $n>=1$ and $a>0$, successive applications of L'Hôpital's rule to $x^n/e^(a x)$ reduce the degree by one each time. Each denominator derivative remains positive. After $n$ steps the quotient is $(n!)/(a^n e^(a x))$, with limit zero. Here $n!$ is the product of the integers from 1 to $n$.

  #growth

  #example("7.10",title:"A temporary advantage",solution:[
    The ratio $R(x)=x^3/e^x$ exceeds 1 at 3 because $27>e^3$. Its derivative $R'(x)=x^2 e^(-x)(3-x)$ changes from positive to negative at 3. The peak is $27/e^3 approx 1.344$. The ratio then falls towards zero by the general argument above. The exponential eventually dominates.
  ])[How can $x^3$ exceed $e^x$ at 3 if $x^3 e^(-x) -> 0$?]

  #activity([7.10])[For $x>=0$ study $x^2 e^(-3x)$. Find the location and value of its maximum and prove that it tends to zero. How does the decay factor affect the tail?]

  For any positive real exponent $p$, choose an integer $n>p$. On $x>=1$ we have $0<=x^p e^(-a x)<=x^n e^(-a x)$. The squeeze argument extends the result to non-integer powers.

  #pagebreak(weak:true)
  #h2[Selecting a limit-solving method]

  It is tempting to differentiate whenever substitution gives $0/0$. First look for an exact simplification, a known limit or a bound. Often one of these explains the answer in a single line.

  #example("7.11",title:"Three short routes",solution:[
    *Factor.* For $x!=2$, $(x^2-4)/(x-2)=x+2$, giving 4 as $x -> 2$.

    *Recognise a standard limit.* In radians,
    $ (sin(3x))/x=3 (sin(3x))/(3x) -> 3 quad (x -> 0). $

    *Bound.* Since $abs(x sin(1/x))<=abs(x)$, the product tends to zero as $x -> 0$. Differentiating an oscillating factor would complicate the calculation.
  ])[Evaluate $(x^2-4)/(x-2)$ at the limit $x -> 2$, and $(sin(3x))/x$ and $x sin(1/x)$ at the limit $x -> 0$. Choose a direct method for each.]

  #activity([7.11])[Evaluate $lim_(x -> 0) (1-cos x)/x^2$ using $1-cos x=2sin^2 (x/2)$. Then verify the answer by L'Hôpital's rule using the trigonometric derivatives already established.]

  #panel([Avoiding a circular proof])[
    In Unit 2 the proof of $(sin x)'=cos x$ used the fundamental limit $(sin h)/h -> 1$ from Unit 1. Trying to establish that limit for the first time by differentiating sine would rely on the very result being proved. Once the limit has an independent proof, the derivative rule can be used to check it.
  ]

  #pagebreak(weak:true)
  #h3[How fast does a tangent error vanish?]

  In Unit 2 we approximated a function by its tangent. For $f(x)=e^x$ at zero the line is $Y=1+x$. We know that the error $E(x)=e^x-1-x$ satisfies $E(x)/x -> 0$. A more precise question asks whether dividing by $x^2$ leaves a meaningful scale.

  #example("7.12",title:"Measuring the first missing term",solution:[
    The numerator and denominator tend to zero. The derivative $2x$ is non-zero on each punctured side. Differentiating the two parts gives another $0/0$ form, this time with denominator derivative 2.
    $ lim_(x -> 0) (e^x-1-x)/x^2
      =lim_(x -> 0) (e^x-1)/(2x)
      =lim_(x -> 0) e^x/2=1/2. $
    Thus $E(x) tilde.op x^2/2$ as $x -> 0$. When a small step is halved, the error is approximately a quarter of its previous size.
  ])[Find the limiting ratio of the tangent error to $x^2$. Interpret the answer.]

  #activity([7.12])[For $f(x)=ln(1+x)$ the tangent at zero is $Y=x$. Find $lim_(x -> 0) (ln(1+x)-x)/x^2$. Which side of the tangent does the graph occupy near zero? Check your conclusion using concavity.]

  #h3[Looking ahead to Unit 4]

  The calculation suggests improving $1+x$ by adding $x^2/2$. Indeed,
  $ (e^x-(1+x+x^2/2))/x^2 -> 0. $
  The new error is negligible even compared with $x^2$. Unit 4 develops a systematic way to select polynomial coefficients from derivatives and to bound the remaining error. This is a local statement about a finite polynomial. It makes no claim about an infinite series.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 7]

  Identify the domain and limiting form. Try algebra, standard limits or bounds first. For a suitable quotient, Cauchy's theorem connects the ratio of changes to a ratio of derivatives. Check the hypotheses of L'Hôpital's rule at each step. To compare growth, divide by the proposed dominant expression and interpret the limiting ratio.

  #h2(numbered:false)[Exercises for Section 7]

  #prompt([7.1])[Construct examples of the form $0/0$ as $x -> 0^+$ with limits $-3$, $+infinity$ and no limit. Justify each answer.]

  #prompt([7.2])[Apply Cauchy's Mean Value Theorem to $f(t)=t^2$ and $g(t)=ln t$ on $[1,e]$. Find the common point and verify that it lies inside the interval.]

  #prompt([7.3])[Evaluate $lim_(x -> 0) (e^(3x)-1)/(ln(1+2x))$. State the local domain and check the derivative condition.]

  #prompt([7.4])[Find $lim_(x -> 0) (x-sin x)/x^3$. Justify each use of L'Hôpital's rule or use a known limit after the first step.]

  #prompt([7.5])[Evaluate $lim_(x -> infinity) (sqrt(4x^2+x)-2x)$ and identify the corresponding oblique asymptote.]

  #prompt([7.6])[Find $lim_(x -> 0^+) x^2 ln x$ and deduce $lim_(x -> 0^+) x^(x^2)$.]

  #prompt([7.7])[Evaluate $lim_(x -> 0) (1-2x)^(3/x)$, checking the base before taking logarithms.]

  #prompt([7.8])[Order $e^(x/2)$, $x^2$, $(ln x)^4$ and $sqrt(x)$ by increasing asymptotic growth as $x -> infinity$. Justify adjacent comparisons.]

  #prompt([7.9])[Find $lim_(x -> infinity) (2x+cos x)/(x+1)$. Explain why the ratio of derivatives does not settle this limit.]

  #prompt([7.10])[Determine the first non-zero asymptotic term of $sqrt(1+x)-1-x/2$ as $x -> 0$ by comparing the expression with $x^2$.]
]
