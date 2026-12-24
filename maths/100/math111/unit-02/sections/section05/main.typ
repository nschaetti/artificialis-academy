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
  #h1(new-page:false)[Improper Integrals]
  #h2[Extending definite integration]

  Imagine painting a strip that begins at $x=1$ and extends indefinitely to the right. The width at position $x$ is either $1/x$ or $1/x^2$. Both widths approach zero. Could a finite tin of paint cover the entire strip at a fixed thickness?

  #pair("slow","fast",[$y=1/x$],[$y=1/x^2$])

  The drawings stop at 8. To keep track of what happens beyond the frame, replace 8 by a variable endpoint $R>1$. Each area is now an ordinary definite integral.

  #example("5.1",title:"Moving the right boundary",solution:[
    The first gain is $[ln x]_R^(2R)=ln 2$. The second is
    $ [-1/x]_R^(2R)=1/R-1/(2R)=1/(2R). $
    Every doubling adds the same area to the first strip. In the second, each new piece has half the area of the preceding piece.
  ])[How much area does each strip gain when the endpoint moves from $R$ to $2R$?]

  #activity([5.1])[Find the total areas from 1 to $R$ for $R=2,4,8$. Which total appears to approach a ceiling? Find a formula that proves your prediction.]

  The shrinking increments in the second calculation are a clue. To prove a finite total we need the limit of the accumulated area.

  #pagebreak(weak:true)
  #h3[What makes an integral improper?]

  The ordinary definite integral studied in Unit 1 uses a bounded function on a finite closed interval. Two things can go wrong. The interval may extend indefinitely, or the function may become unbounded near a point of a finite interval.

  We first remove the difficulty by cutting the interval short. We integrate over the remaining closed interval and then let the cut approach the missing boundary. For a continuous function on $[a,infinity)$ we define
  $ integral_a^infinity f(x) dif x=lim_(R->infinity) integral_a^R f(x) dif x $
  whenever the limit exists as a finite real number. In that case the integral *converges*. Otherwise it *diverges*.

  #example("5.2",title:"How much paint is still needed?",solution:[
    The total is $lim_(R->infinity)(1-1/R)=1$. Stopping at $R$ leaves $1/R$ square units. Solve $1/R<=0.01$ to get $R>=100$. Even at $R=8$ the drawing omits one eighth of the total.
  ])[For the second strip, how far must we paint to leave at most 1% of the total area uncovered?]

  #activity([5.2])[For the first strip, find the endpoint needed to accumulate area 10. Could a plot stopping at 100 suggest a misleading conclusion?]

   #panel([A limit has a direction])[At a left endpoint 0, for example, integrate from $epsilon$ to 1 and let $epsilon$ decrease to 0 through positive values. The notation $epsilon -> 0^+$ records which side lies inside the interval.]

  #pagebreak(weak:true)
  #h2[Integrals over unbounded intervals]

  At a negative infinite endpoint the moving boundary is the lower one. If $f$ is continuous on $(-infinity,b]$, use
  $ integral_(-infinity)^b f(x) dif x=lim_(L->-infinity) integral_L^b f(x) dif x. $
  On the whole real line choose any finite point $c$ and calculate the two integrals separately. Both limits must be finite before we add them.

  #example("5.3",title:"Two tails of a familiar curve",solution:[
    Use the primitive $arctan x$. The left side gives
    $ lim_(L->-infinity) (arctan 0-arctan L)=0-(-pi/2)=pi/2. $
    On the right we get $lim_(R->infinity) arctan R=pi/2$. Both limits exist, so the total area is $pi$.
  ])[Evaluate $integral_(-infinity)^infinity 1/(1+x^2) dif x$ by splitting at 0.]

  #activity([5.3])[Split the same integral at 1. Find the area on each side. Explain why moving the split cannot change the total.]

   #panel([Choosing a split point])[Moving the split from $c$ to $d>c$ adds $integral_c^d f(x) dif x$ to one part and subtracts it from the other. This finite adjustment preserves convergence when $f$ is continuous between the points.]

  #pagebreak(weak:true)
  #h3[The danger of symmetric cancellation]

  For an odd function, every integral over $[-R,R]$ vanishes. Does this settle the integral over the real line? A symmetric window forces its two edges to move together. The definition allows the left and right edges to move independently.

  #example("5.4",title:"A zero that depends on the window",solution:[
    With $A,B>=0$, put $u=1+x^2$ on each side of zero. This gives
    $ integral_(-A)^B x/(1+x^2) dif x=1/2 ln ((1+B^2)/(1+A^2)). $
    Setting $A=0$ and sending $B$ to infinity gives unbounded positive growth. The left half diverges to $-infinity$. Hence the ordinary improper integral diverges.

    If $A=B=R$, the expression is always zero. If $A=R$ and $B=2R$, the ratio tends to 4 and the result tends to $ln 2$.
  ])[Investigate $f(x)=x/(1+x^2)$ on the real line.]

  #activity([5.4])[Set $A=R$ and $B=k R$ with $k>0$. Which value of $k$ makes the limiting integral equal to $-ln 3$?]

  The *Cauchy principal value* on the real line is the limit obtained specifically with $A=B=R$. Here it exists and equals zero. An ordinary convergent integral has the same principal value because each half tends to its own finite limit. The converse fails in this example.

  #pagebreak(weak:true)
  #h2[Integrals with singularities]

  A finite interval may contain arbitrarily large heights. The left graph below omits $[0,0.04)$ and the right graph omits a gap of radius $0.04$ around 1.

  #pair("peak","split",[$1/sqrt(x)$],[$1/sqrt(abs(x-1))$])

  For a singularity at the left endpoint $a$, keep $t>a$ until after integration. The required limit is $lim_(t->a^+) integral_t^b f(x) dif x$.

  #example("5.5",title:"An infinitely high edge",solution:[
    For $0<t<1$ the area is
    $ integral_t^1 x^(-1/2) dif x=[2sqrt(x)]_t^1=2-2sqrt(t). $
    The limit is 2. At $t=0.04$ the missing area is $2sqrt(0.04)=0.4$, a fifth of the whole area.
  ])[Find the area under $1/sqrt(x)$ from 0 to 1. How much is missing in the left graph?]

  #activity([5.5])[Reflect the graph about $x=1/2$. Compute $integral_0^1 1/sqrt(1-x) dif x$ with an upper cutoff $b<1$. How close must $b$ be to 1 to omit at most 0.02 units of area?]

  

  #pagebreak(weak:true)
  #h3[Splitting at an interior singularity]

  At a singular point $c$ inside $(a,b)$ approach from both sides. Write
  $ lim_(s->c^-) integral_a^s f(x) dif x + lim_(t->c^+) integral_t^b f(x) dif x. $
  Check each limit before carrying out the addition. For the right graph on the preceding page the distances to 1 are $1-x$ on the left and $x-1$ on the right.

  #example("5.6",title:"Integrating on either side of a peak",solution:[
    On the left use $u=1-x$. For the right use $u=x-1$. With positive cutoffs $h$ and $k$ the areas are
    $ integral_h^1 u^(-1/2) dif u=2-2sqrt(h), quad
       integral_k^1 u^(-1/2) dif u=2-2sqrt(k). $
    Each tends independently to 2, so the full integral is 4.
  ])[Evaluate $integral_0^2 1/sqrt(abs(x-1)) dif x$.]

  #activity([5.6])[Replace the integrand by $1/(x-1)$. Use $ln abs(x-1)$ separately on each side. What goes wrong if you use the primitive just at 0 and 2?]

   #panel([Return to Exercise 3.12])[For $1/(x^2-1)$ the partial fractions give $1/(2(x-1))-1/(2(x+1))$. The second term stays bounded on $[0,2]$. The first has exactly the failure you just investigated.]

  #pagebreak(weak:true)
  #h2[Fundamental convergence examples]

  The same power $x^(-p)$ can misbehave at either end of the positive axis. We can classify all real exponents $p$ by keeping the two limits separate.

  For $p!=1$, the power rule gives
  $ integral_1^R x^(-p) dif x=(R^(1-p)-1)/(1-p), quad
    integral_t^1 x^(-p) dif x=(1-t^(1-p))/(1-p). $
  If $p>1$, the exponent $1-p$ is negative. Then $R^(1-p)$ tends to zero at infinity while $t^(1-p)$ becomes unbounded near zero. For $p<1$ these roles reverse. When $p=1$ the answers are $ln R$ and $-ln t$, both unbounded.

  #readings(3,[Interval],[Converges when],[Value],
    [$[1,infinity)$],[$p>1$],[$1/(p-1)$],
    [$(0,1]$],[$p<1$],[$1/(1-p)$])

  #example("5.7",title:"One exponent, two outcomes",solution:[
    Here $1-p=-1/2$. On $[1,R]$ we get $2-2/sqrt(R)$, tending to 2. On $[t,1]$ we get $2/sqrt(t)-2$, which grows without bound.
  ])[Classify $x^(-3/2)$ at each end and evaluate the convergent integral.]

  #activity([5.7])[Repeat for $p=2/3$. Is there any real $p$ for which $integral_0^infinity x^(-p) dif x$ converges? Justify your answer.]

  Use the table only at the endpoint in question. A finite change to the regular end of an interval changes the value but preserves convergence.

  #pagebreak(weak:true)
  #h3[Exponential decay and logarithmic growth]

  For $k>0$ a decaying exponential leaves a particularly simple remainder. For any $a>=0$,
  $ integral_a^R e^(-k x) dif x=(e^(-k a)-e^(-k R))/k. $
  Sending $R$ to infinity gives $e^(-k a)/k$. The sign of $k$ matters. At $k=0$ the function is constant, and for $k<0$ it grows.

  Now ask how little we need to change the divergent function $1/x$ to obtain a finite area. A logarithmic factor can be enough.

  #example("5.8",title:"A second power test in disguise",solution:[
    First stop at $R>e$. With $u=ln x$, $dif u=(1/x) dif x$ and the lower limit becomes 1. Thus
    $ integral_e^R 1/(x(ln x)^q) dif x=integral_1^(ln R) u^(-q) dif u. $
    Since $ln R$ tends to infinity, the first row of the table applies. For $q>1$ the value is $1/(q-1)$. For $q<=1$ the integral diverges.
  ])[For what values of $q$ does $integral_e^infinity 1/(x(ln x)^q) dif x$ converge?]

  #activity([5.8])[For $q=2$ find the area beyond $R$ and the cutoff needed for this area to be at most 0.01. Compare with $e^(-x)$ for the same tolerance.]

  If the lower endpoint were 1 instead of $e$, then $u$ would start at 0. For positive $q$ this would introduce a second singularity. Always transform the endpoints as well as the integrand.

  #pagebreak(weak:true)
  #h2[Comparison tests]

  Some areas can be proved finite even when we cannot write down an elementary primitive. Suppose $0<=f(x)<=g(x)$ for $x>=a$, with both functions continuous there. For every $R>a$,
  $ 0<=integral_a^R f(x) dif x<=integral_a^R g(x) dif x. $
  If the integral of $g$ converges, the accumulated area for $f$ increases or stays constant and has a finite upper bound. It therefore has a finite limit. Conversely, if the integral of $f$ diverges, the larger area must diverge too.

  The same reasoning works near a finite singularity. Move the cutoff towards the singularity so that the included area increases.

  #example("5.9",title:"Bounding a Gaussian tail",solution:[
    For $x>=1$ we have $x^2>=x$, so $0<e^(-x^2)<=e^(-x)$. The part from 0 to 1 is finite by continuity. Comparison settles the rest.

    For $x>=3$ the stronger inequality $x^2>=3x$ gives
    $ integral_3^infinity e^(-x^2) dif x<=integral_3^infinity e^(-3x) dif x=e^(-9)/3. $
  ])[Prove that $integral_0^infinity e^(-x^2) dif x$ converges. Give an upper bound for the area beyond 3.]

  #activity([5.9])[Use $x+1<=2x$ for $x>=1$ to prove divergence of $integral_1^infinity 1/(x+1) dif x$. Why would the bound $1/(x+1)<=1/x$ be inconclusive?]

  

  #pagebreak(weak:true)
  #h3[Limit comparison]

  For two positive functions, the ratio $f(x)/g(x)$ measures their relative size. Suppose it tends to a number $L$ with $0<L<infinity$ at the troublesome endpoint. Eventually
  $ L/2 < f(x)/g(x) < (3L)/2. $
  Indeed, the ratio eventually lies within $L/2$ of its limit. Multiplying by $g(x)$ traps $f$ between two positive multiples of $g$. Direct comparison in both directions shows that the integrals converge or diverge together, provided the rest of the interval is regular.

  #example("5.10",title:"Finding the right power",solution:[
    The numerator grows like $3x$ and the denominator like $x^(5/2)$. Try $g(x)=x^(-3/2)$. Dividing gives
    $ (f(x))/(g(x))=(3+1/x)/sqrt(1+4/x^5) -> 3. $
    The comparison integral converges because $3/2>1$. Hence the given integral converges. The ratio determines the behaviour of the tail, without giving the exact total area.
  ])[Determine whether $integral_1^infinity (3x+1)/sqrt(x^5+4) dif x$ converges.]

  #activity([5.10])[Compare $1/sqrt(x+x^3)$ with $1/sqrt(x)$ near zero. Then choose a different power at infinity. Does the integral over the whole positive axis converge?]

   #panel([When the ratio tends to zero])[A zero limit only tells us that $f<=g$ eventually. If $g$ is integrable, that suffices. If $g$ has infinite area, the smaller function needs another test.]

  #pagebreak(weak:true)
  #h2[Applications and interpretation]

  In the opening strip problem, the total area under $1/x^2$ from 1 onwards was exactly one. This lets us interpret area as probability.

  A probability density is a non-negative function with total integral 1. The probability of a range is the integral over that range. Given a non-negative shape $w$ with total area $M$, we can form a density $w/M$ provided $0<M<infinity$. This scaling is called *normalisation*.

  #example("5.11",title:"Choosing a normalising constant",solution:[
    The unscaled area is
    $ lim_(R->infinity) [-1/(2x^2)]_2^R=1/8. $
    Hence $C=8$. If $X$ denotes a value drawn from this density, then for $b>=2$
    $ P(X>b)=integral_b^infinity 8/x^3 dif x=4/b^2. $
    In particular $P(X>4)=1/4$. The same formula gives 1 at $b=2$, as it should.
  ])[Let $f(x)=C/x^3$ for $x>=2$ and zero elsewhere. Find $C$ and the probability of a value above 4.]

  #activity([5.11])[Find the median $m$ by requiring half the area to lie above it. Could $C/x$ on $[2,infinity)$ be normalised by choosing a very small positive $C$?]

  A density measures probability per unit of the variable. If distances are in metres, the density has units of inverse metres and integration gives a dimensionless probability.

  #pagebreak(weak:true)
  #h3[Accumulation over unlimited time]

  Suppose the laboratory pump from the unit introduction now has two additional programmes. A rate can become very small long before the accumulated quantity is close to its limiting value. To decide when to stop measuring, calculate the amount remaining after a proposed time.

  #example("5.12",title:"A pump that never quite stops",solution:[
    At time $T$ the delivered volume in litres is
    $ V(T)=integral_0^T 6e^(-t/4) dif t=24(1-e^(-T/4)). $
    The limiting volume is 24 litres. The fraction still to come is $e^(-T/4)$. Set this equal to $0.05$ to obtain
    $ T=4ln 20 approx 11.98 " minutes". $
    Checking the units, the initial rate of 6 litres per minute times the decay time of 4 minutes gives 24 litres.
  ])[A pump delivers water at $r(t)=6e^(-t/4)$ litres per minute, where $t$ is measured in minutes. Find the eventual volume and the time by which 95% has been delivered.]

  #activity([5.12])[A second pump delivers $6/(1+t/4)$ litres per minute. Compare the initial rates and long-term rates. Calculate the second volume up to time $T$ and decide whether a 30 litre tank can hold the entire output.]

   #panel([A check on the model])[The second rate assumes an unlimited supply. If the source contains only 30 litres, the rate law must cease to apply by the time those 30 litres have been delivered. A divergent integral can reveal a physical limitation of a model.]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 5]

  #h3(numbered:false)[Locate every difficulty]

  Scan the interval for infinite endpoints and for points where the function becomes unbounded. Mark each one before choosing a primitive. Split the integral so that each piece has only one troublesome endpoint.

  #readings(2,[Difficulty],[Required limit],
    [Right tail],[$lim_(R->infinity) integral_a^R f(x) dif x$],
    [Left tail],[$lim_(L->-infinity) integral_L^b f(x) dif x$],
    [Singularity at $a$],[$lim_(t->a^+) integral_t^b f(x) dif x$],
    [Singularity at $b$],[$lim_(t->b^-) integral_a^t f(x) dif x$])

  Add the results only when each limit exists and is finite. Symmetric cutoffs on the real line can produce a principal value even if the separate limits fail.

  #h3(numbered:false)[Choose a test]

  - When a primitive is available, evaluate it with finite cutoffs first.
  - For $1/x^p$ remember the change of direction. At infinity we need $p>1$. Near zero we need $p<1$. At $p=1$ the logarithm diverges at both ends.
  - For non-negative functions, look for an integrable upper bound or a divergent lower bound. For positive functions a finite, strictly positive limiting ratio transfers convergence or divergence.

  #h3(numbered:false)[Interpret the result]

  A finite area can normalise a density if the area is positive and the function is non-negative. For a non-negative rate the remaining tail is the amount still to come. Bounding that tail can tell us when a measurement is accurate enough to stop.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 5]

  Identify all improper endpoints. Show the limits or justify the comparison used in each case.

  #prompt([5.1])[Find $integral_2^infinity 3/x^2 dif x$. How large must the upper cutoff be to omit at most 0.001 units of area?]

  #prompt([5.2])[Evaluate $integral_(-infinity)^0 e^(2x) dif x$. Show the moving lower endpoint explicitly.]

  #prompt([5.3])[Does $integral_0^infinity cos x dif x$ converge? Compare cutoffs $2n pi$ and $2n pi+pi/2$ as the integer $n$ increases.]

  #prompt([5.4])[Find the principal value of $integral_(-infinity)^infinity x dif x$. Decide separately whether the ordinary integral exists.]

  #prompt([5.5])[Calculate $integral_0^3 1/sqrt(3-x) dif x$ as a one-sided limit.]

  #prompt([5.6])[Split $integral_0^3 1/sqrt(abs(x-1)) dif x$ at the singularity and find each contribution.]

  #prompt([5.7])[Find all real $p$ for which $integral_0^infinity x^(-p)/(1+x) dif x$ converges. Test both boundary values.]

  #prompt([5.8])[Evaluate $integral_0^1 ln x dif x$ by parts. You may use $lim_(t->0^+) t ln t=0$.]

  #prompt([5.9])[Prove convergence of $integral_1^infinity (2+sin x)/x^2 dif x$ and bound the total between two numbers.]

  #prompt([5.10])[Use limit comparison to classify $integral_1^infinity sqrt(x^2+1)/(x^2+4) dif x$.]

  #prompt([5.11])[Normalise $C/(1+x^2)$ on the real line. What probability lies between $-1$ and 1?]

  #prompt([5.12])[For the original pump rates $e^(-t^2)$ and $2t e^(-t^2)$, prove both total volumes are finite. Evaluate the second and bound the amount remaining after 3 minutes for each.]
]
