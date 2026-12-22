#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": bends, signs

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Monotonicity, Extrema and Concavity]
  #h2[Increasing and decreasing behaviour]

  In Section 1 we found two horizontal tangents to $f(x)=x^3-3x$. Imagine tracing the graph from the high point $(-1,2)$ to the low point $(1,-2)$. Does it descend all the way? Could it rise briefly without our noticing? A few plotted points cannot settle the question.

  #definition("Monotonicity on an interval")[
    Take any $u<v$ in an interval $I$. A function is *strictly increasing* if $f(u)<f(v)$ for every such pair, and *non-decreasing* if $f(u)<=f(v)$. Reverse these inequalities for *strictly decreasing* and *non-increasing*. A function that keeps one of these directions throughout $I$ is *monotone* there.
  ]

  Suppose $f$ is continuous on $I$ and differentiable in its interior. The Mean Value Theorem applied on $[u,v]$ gives
  $ f(v)-f(u)=f'(c)(v-u) quad "for some" quad u<c<v. $
  The factor $v-u$ is positive. If the derivative is negative everywhere in the interior, the difference must be negative for every pair. This proves strict decrease. The other signs give the corresponding conclusions in the same way.

  #example("2.1",title:"Checking every pair at once",solution:[
    On $-1<x<1$ we have $x^2<1$, so $f'(x)=3(x^2-1)<0$. Thus $f$ is strictly decreasing on $[-1,1]$. The zero slopes at the ends cause no difficulty because $c$ lies strictly between the two inputs.
  ])[Does $x^3-3x$ decrease all the way from $-1$ to 1?]

  #activity([2.1])[For the same cubic prove strict increase on $(-infinity,-1]$ and on $[1,infinity)$. Can you claim strict increase on their union? Test the two inputs $-1$ and 1.]

  #pagebreak(weak:true)
  #h3[Is a positive derivative necessary?]

  If $f$ is strictly increasing, a step to the right gives a positive change. A step to the left gives a negative change. Both difference quotients are positive, but their limit can be zero. Thus where the derivative exists we can conclude $f'(x)>=0$.

  #example("2.2",title:"A pause or a plateau?",solution:[
    The derivative of $x^3$ is $3x^2$. The function increases strictly on each side of zero. For inputs straddling zero we have $u^3<0<v^3$, so strict increase holds across zero too.

    In contrast, $g$ is constant on $[-1,1]$. It is non-decreasing on $RR$, since the outside pieces increase towards and away from the common level 0. The two inputs $-1$ and 1 give equal outputs.
  ])[Compare $x^3$ with the function
    $ g(x)=cases((x+1)^3 & quad "if" x< -1, 0 & quad "if" -1<=x<=1, (x-1)^3 & quad "if" x>1). $
    Which is strictly increasing on $RR$?]

  #activity([2.2])[Verify from the difference quotient that $g'(-1)=g'(1)=0$. Give the full set of inputs where $g'$ vanishes. Explain why $g'$ being non-negative is consistent with the plateau.]

  #panel([Recognising a constant interval])[
    If $f$ is continuous on $[a,b]$ and $f'=0$ throughout $(a,b)$, the Mean Value Theorem makes every pair of outputs equal. Conversely, a constant function has zero derivative at every interior point. A single zero of $f'$ does not establish a constant interval.
  ]

  #pagebreak(weak:true)
  #h2[The first derivative test]

  For the cubic, factor the derivative as $3(x+1)(x-1)$. The two roots divide the line into three intervals. Each linear factor keeps its sign within each interval. Reading the product from left to right gives the following table.

  #signs(([$x$],[$(-infinity,-1)$],[$-1$],[$(-1,1)$],[$1$],[$(1,infinity)$],
    [$f'$],[$+$],[0],[$-$],[0],[$+$],
    [$f$],[Rises],[2],[Falls],[$-2$],[Rises]))

  #definition("First derivative test")[
    Suppose $f$ is continuous at an interior point $c$ and differentiable on each side nearby. Read the sign of $f'$ immediately to the left and right.
    - A change from positive to negative gives a strict local maximum.
    - A change from negative to positive gives a strict local minimum.
    - The same strict sign on both sides gives neither.
  ]

  For the first case, apply the monotonicity result on a short interval ending at $c$ and another starting there. The first rises to $f(c)$ and the second falls from it. Both sides have smaller values. The other two cases follow by the same comparisons. Continuity at $c$ lets us include its value in both comparisons.

  #example("2.3",title:"Reading the turning points",solution:[
    At $-1$ the sign changes from $+$ to $-$, giving a local maximum of 2. At 1 the change is from $-$ to $+$, giving a local minimum of $-2$. These are exactly the points we found by factoring differences in Section 1.
  ])[Use the table to classify both stationary points of $x^3-3x$.]

  #activity([2.3])[Construct a sign table for $p(x)=x^3-12x+1$. Find the intervals of strict monotonicity and give the coordinates of both local extrema.]

  #pagebreak(weak:true)
  #h3[Critical points with different outcomes]

  A derivative can touch zero without changing sign. It can also change sign across a point where it does not exist. In both situations, keep the point in the sign table and compare the adjacent intervals.

  #example("2.4",title:"A repeated factor in the derivative",solution:[
    Differentiation gives $p'(x)=4x^2(x-3)$. The squared factor vanishes at zero but is positive on either side. Only the last factor reverses sign.
    #signs(([$x$],[$(-infinity,0)$],[0],[$(0,3)$],[3],[$(3,infinity)$],
      [$p'$],[$-$],[0],[$-$],[0],[$+$],
      [$p$],[Falls],[0],[Falls],[$-27$],[Rises]))
    At zero the graph levels out and continues downwards. At 3 the slope changes from negative to positive, giving a local minimum of $-27$.
  ])[Classify the critical points of $p(x)=x^4-4x^3$.]

  #activity([2.4])[For $q(x)=abs(x^2-1)$, write the formula on each side of the two corners and between them. Include every critical number in a sign table. Classify the three critical points.]

  #panel([Why continuity at the join matters])[
    Set $F(x)=x$ for $x!=0$ and $F(0)=1$. The derivative is 1 on both sides of zero. Nevertheless, every sufficiently close neighbouring value is smaller than $F(0)$. The isolated high value breaks continuity, so the test does not apply at the join.
  ]

  #pagebreak(weak:true)
  #h2[Absolute extrema]

  An *absolute* extremum is another name for a global extremum. Its status depends on the entire domain. A local maximum may lose the comparison to a distant endpoint, or tie with it.

  On a closed bounded interval, continuity guarantees that both extreme values occur. Fermat's theorem tells us where to look in the interior. With a finite candidate list we can settle the question by comparing values, without classifying each candidate first.

  #example("2.5",title:"One value attained twice",solution:[
    The polynomial is continuous on the closed interval. The only interior critical numbers are $-1$ and 1. Include both endpoints before comparing.
    #align(center,table(columns:5,inset:5pt,align:center,stroke:none,
      fill:(i,j)=>if j==0 {rgb("#E8F1FA")},
      [$x$],[$-2$],[$-1$],[1],[3],
      [$f(x)$],[$-2$],[2],[$-2$],[18]))
    The absolute minimum is $-2$, attained at both $-2$ and 1. The absolute maximum is 18 at 3. The local maximum at $-1$ is smaller.
  ])[Find the absolute extrema of $f(x)=x^3-3x$ on $[-2,3]$.]

  #activity([2.5])[Repeat the search on $[-3,2]$. Predict the answers first using $f(-x)=-f(x)$. Then compute the candidate values and identify all ties.]

  #panel([A candidate list can be infinite])[
    For $g$ in Example 2.2 every point of the plateau is stationary. Rather than listing points individually, record the common value once and describe the whole set of inputs giving that value.
  ]

  #pagebreak(weak:true)
  #h3[When a bound is never reached]

  On an open or unbounded interval the Extreme Value Theorem gives no general guarantee. A useful strategy is to combine monotonicity with limits at the ends. A limiting height only counts as an extreme value if some allowed input reaches it.

  #example("2.6",title:"A maximum on an unbounded domain",solution:[
    The derivative is $-2x/(1+x^2)^2$. The function rises up to zero and falls afterwards, giving the absolute maximum $f(0)=1$. At either end $f(x) -> 0$, but $1/(1+x^2)>0$ for every real $x$. There is no minimum. Given any input, a larger absolute input gives a smaller positive value.
  ])[Find the absolute extrema of $f(x)=1/(1+x^2)$ on $RR$.]

  #activity([2.6])[Study the same function on $(0,2]$ and then on $(0,2)$. Give the range in each case. Which extreme values are attained?]

  #h3[Checking a missing input]

  For $r(x)=1/x$, the derivative is negative wherever it exists. The function decreases strictly on each of $(-infinity,0)$ and $(0,infinity)$. Yet $r(-1)=-1<1=r(1)$. The interval between these inputs contains a point outside the domain. There is no Mean Value Theorem argument connecting them.

  The missing input zero is not a critical number of $r$. A critical number must belong to the domain. We mark the gap because it separates two intervals of analysis.

  #pagebreak(weak:true)
  #h2[Concavity]

  Return to the cubic $f(x)=x^3-3x$. Follow it from $-1$ to 1. It falls throughout this stretch, but the descent first becomes steeper and then becomes gentler.

  #bends

  #definition("Concavity for differentiable functions")[
    On an interval, the graph is *concave up* if $f'$ is non-decreasing and *concave down* if $f'$ is non-increasing. With this convention a straight line satisfies both weak conditions.
  ]

  #example("2.7",title:"One descent, two bends",solution:[
    The slopes at $-1,0,1$ are $0,-3,0$. More generally, $3x^2-3$ decreases as $x$ moves from $-1$ to 0 and increases from 0 to 1. The steepest descent occurs at $x=0$. The first part is concave down and the second concave up, although both parts descend.
  ])[Where is the downward slope steepest between the two stationary points? Explain the change of bend.]

  #activity([2.7])[For the same cubic compare the intervals $(-2,-1)$ and $(1,2)$. On each interval does the height increase or decrease? Does the slope increase or decrease?]

  #pagebreak(weak:true)
  #h3[The second derivative and the tangent line]

  Apply the monotonicity argument to $f'$ itself. If $f''>0$ throughout an open interval, then $f'$ increases strictly there and the graph is concave up. If $f''<0$, the slopes decrease and the graph is concave down. Non-strict inequalities give the corresponding weak conclusions.

  Why does a concave-up graph lie above its tangents, allowing contact? Fix $a$ and choose $x>a$ in the interval. The Mean Value Theorem gives
  $ f(x)-f(a)=f'(c)(x-a)>=f'(a)(x-a) $
  since $a<c<x$. For $x<a$ we have $f'(c)<=f'(a)$, but the factor $x-a$ is now negative, giving the same final inequality. Thus
  $ f(x)>=f(a)+f'(a)(x-a). $
  For concave-down graphs the inequality reverses.

  #example("2.8",title:"Predicting the direction of an error",solution:[
    For $f(x)=ln x$ on $(0,infinity)$, $f''(x)=-1/x^2<0$. The tangent at 1 is $Y=x-1$. Hence $ln x<=x-1$ for all positive $x$. Setting $x=1.1$ gives $ln(1.1)<=0.1$. The tangent estimate is an upper bound.
  ])[Use concavity to compare $ln(1.1)$ with the linear estimate from Section 1.]

  #activity([2.8])[Use the tangent to $e^x$ at zero to prove $e^x>=1+x$ on $RR$. Obtain a lower bound for $e^(-0.2)$. Why does a negative step leave the direction of the inequality unchanged?]

  #panel([Two separate readings])[
    The first derivative gives the direction of travel up or down the graph. The second tells us how the tangent turns. The function $e^(-x)$ is decreasing and concave up because its negative slopes approach zero.
  ]

  #pagebreak(weak:true)
  #h2[Inflection points]

  The cubic changes its bend at the origin, where its slope is $-3$. This is the steepest part of the descent. A horizontal tangent is not required for a change in concavity.

  #definition("Inflection point")[
    We call $(c,f(c))$ an *inflection point* when $f$ is continuous at an interior input $c$ and the graph changes from concave up to concave down or conversely across $c$. We require a genuine change of bend, excluding a straight segment counted both ways.
  ]

  #example("2.9",title:"Two zeros, two outcomes",solution:[
    For $f(x)=x^3$ we have $f''(x)=6x$, negative on the left and positive on the right. The origin is an inflection point. For $g(x)=x^4$, $g''(x)=12x^2$ is positive on both sides. Its graph remains concave up through the origin. Both second derivatives vanish there.
  ])[Is $f''(c)=0$ sufficient to establish an inflection point? Compare $x^3$ and $x^4$ at zero.]

  #activity([2.9])[For $p(x)=x^4-4x^3$ from Example 2.4, factor $p''$ and make a sign table. Find both inflection points. Which one is stationary?]

  #h3[Why search for zeros at all?]

  Suppose $f$ is differentiable near $c$ and the bend changes from down to up. Then $f'$ decreases towards $c$ and increases away from it in the weak sense, so $f'$ has a local minimum there. If $f''(c)$ exists, Fermat's theorem applied to $f'$ gives $f''(c)=0$. The reverse change produces a local maximum of $f'$ and the same conclusion.

  #pagebreak(weak:true)
  #h3[When the second derivative is missing]

  If a graph changes concavity where $f''$ is undefined, solving $f''=0$ alone will miss the point. We can still inspect the two sides.

  #example("2.10",title:"A continuous slope with a corner",solution:[
    To the left the formula is $-x^2$, so the second derivative is $-2$. To the right the formula is $x^2$, so the second derivative is 2. The pieces meet continuously at zero. The change of bend gives an inflection point at $(0,0)$.

    From Unit 2, $f'(x)=2abs(x)$, including at zero. This derivative has a corner at zero, so $f''(0)$ does not exist.
  ])[Find the inflection points of $f(x)=x abs(x)$. Does the second derivative vanish at the change of bend?]

  #activity([2.10])[For $r(x)=1/x$, compare the signs of $r''$ on either side of zero. Why is there no inflection point? Contrast this with Example 2.10.]

  #panel([Necessary and sufficient conditions])[
    - If $f$ is differentiable near an inflection and $f''$ exists there, its value must be zero. A zero alone is inconclusive.
    - Opposite strict signs of $f''$ on the two adjacent open intervals, together with continuity at their common point, suffice for an inflection.
    - Include points where $f''$ fails to exist in the search. Check that the graph actually contains the point and is continuous there.
  ]

  #pagebreak(weak:true)
  #h2[The second derivative test]

  At a stationary point the slope is zero. If the slope passes through zero at a positive rate, the graph should descend towards the point and rise away from it. We can justify this using only the definition of a derivative and the first derivative test.

  #definition("Second derivative test")[
    Suppose $f$ is differentiable near an interior point $c$, $f'(c)=0$ and $f''(c)$ exists.
    - If $f''(c)>0$, then $f$ has a strict local minimum at $c$.
    - If $f''(c)<0$, then $f$ has a strict local maximum at $c$.
    - If $f''(c)=0$, the test is inconclusive.
  ]

  *Proof.* Suppose $f''(c)>0$. Since $f'(c)=0$,
  $ lim_(h -> 0) (f'(c+h)-f'(c))/h=lim_(h -> 0) (f'(c+h))/h=f''(c)>0. $
  A quotient with a positive limit is positive for all sufficiently small non-zero $h$. Its numerator must then have the sign of $h$. Thus $f'$ is negative just to the left and positive just to the right. The first derivative test gives a strict local minimum. For a negative limit both signs reverse, yielding a strict local maximum.

  #example("2.11",title:"Checking the cubic a second way",solution:[
    For $f(x)=x^3-3x$, $f'(x)=3x^2-3$ vanishes at $-1$ and 1. Since $f''(x)=6x$, we obtain $f''(-1)=-6$ and $f''(1)=6$. This confirms the local maximum at $(-1,2)$ and the local minimum at $(1,-2)$.
  ])[Classify the two stationary points of our cubic using the second derivative test.]

  #activity([2.11])[Find the stationary points of $f(x)=x+4/x$ for $x!=0$. Use the second derivative test to classify them. Is either of these extrema absolute on the full domain?]

  #pagebreak(weak:true)
  #h3[Choosing between the tests]

  The second derivative test is convenient when $f'$ vanishes and $f''$ is easy to evaluate. Only the value of $f''$ at the point is needed. A sign table for $f'$ takes more work in some examples, but also tells us what happens across whole intervals.

  #example("2.12",title:"A flat minimum and a flat crossing",solution:[
    For $f(x)=x^4$ and $g(x)=x^5$, both first derivatives and both second derivatives vanish at zero. The second derivative test gives no classification.

    Now $f'(x)=4x^3$ changes from negative to positive. This gives a strict local minimum. In contrast $g'(x)=5x^4$ stays positive on both sides. The graph rises through its horizontal tangent and has no local extremum. The function $-x^4$ gives a third outcome, a strict local maximum.
  ])[What can the first derivative test tell us about $x^4$ and $x^5$ at zero after the second derivative test fails?]

  #activity([2.12])[For $p(x)=x^4-4x^3$, apply the second derivative test at both stationary points. Where does it settle the classification? Combine the first derivative and concavity information to describe the other point.]

  #panel([A check before using a test])[
    At $x=1$ the exponential has $f''(1)=e>0$. Yet it has no minimum there because $f'(1)=e!=0$. A positive second derivative tells us that slopes are increasing locally in this example. Stationarity is the extra condition that lets us classify the point.
  ]

  In Section 3 we will combine these tests with domain restrictions, intercepts, symmetry and limiting behaviour to construct a graph from its formula.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 2]

  #panel([Reading signs])[
    - Use $f'$ for the direction of change and $f''$ for the change in slope. Work on intervals contained in the domain.
    - A reversal of the sign of $f'$ at a continuous join gives a local extremum. A change of concavity gives an inflection.
    - At a stationary point, a positive second derivative gives a local minimum and a negative one gives a local maximum. If it vanishes, return to the first derivative or compare nearby values.
    - For absolute extrema compare all candidates. Check endpoints, excluded inputs and limiting values for attainment.
  ]

  #h2(numbered:false)[Exercises for Section 2]

  #prompt([2.1])[Show that $f(x)=(x-2)^3+1$ is strictly increasing on $RR$ even though $f'(2)=0$.]

  #prompt([2.2])[For $f(x)=x^3-6x^2+9x$, use a sign table to determine intervals of strict monotonicity and classify all critical points.]

  #prompt([2.3])[Find all critical numbers of $f(x)=abs(x-2)+x/2$. Classify each by the first derivative test.]

  #prompt([2.4])[Find all absolute extrema of $x^4-2x^2$ on $[-2,1]$. State where each occurs.]

  #prompt([2.5])[Find the range of $x/(1+x)$ on $[0,infinity)$. Which bounds are attained?]

  #prompt([2.6])[Determine the intervals of concavity and the inflection points of $x^3-6x^2+9x$. Is the tangent horizontal at an inflection?]

  #prompt([2.7])[Use concavity and the tangent at 4 to bound $sqrt(4.2)$ from above.]

  #prompt([2.8])[For $f(x)=x^5-5x$, locate and classify the stationary points using the second derivative test. Find any inflections.]

  #prompt([2.9])[Classify the origin for $f(x)=x^6$ and $g(x)=x^7$. Compare the conclusions of both derivative tests and check concavity.]

  #prompt([2.10])[For $f(x)=x e^(-x)$ on $[0,infinity)$, find the absolute extrema and the inflection point. Where is the graph decreasing and concave up?]
]
