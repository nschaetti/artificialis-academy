#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": paired, failures

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[The Derivative as a Function]
  #h2[From local slopes to derivative functions]

  Imagine sliding a ruler along the parabola $f(x)=x^2-1$, keeping it tangent as you move. What shape would you get by plotting each slope against its input?

  At $x=-1$ the slope is $-2$, since the quotient $((-1+h)^2-1)/h$ simplifies to $-2+h$ for $h != 0$. At $x=1$ the height is again zero, but the slope is 2.

  #example("2.1",title:"Moving the starting point",solution:[
    Keep $x$ fixed while $h$ varies. For $h != 0$,
    $ (f(x+h)-f(x))/h
      &= ((x+h)^2-1-(x^2-1))/h \
      &= (2x h+h^2)/h=2x+h. $
    Letting $h -> 0$ leaves $2x$. Since the calculation works at every real input, the slope is given by $f'(x)=2x$.
  ])[Find a rule for the tangent slope of $f(x)=x^2-1$ at an arbitrary input $x$.]

  #definition("Derivative function")[
    The *derivative* $f'$ assigns to each input $x$ where the following finite limit exists the number
    $ f'(x)=lim_(h -> 0)(f(x+h)-f(x))/h. $
    Here we use a two-sided limit at interior points. Section 2.5 treats endpoints separately.
  ]

  #activity([2.1])[Make two rows of values, one for $f$ and one for $f'$, at $x=-2,-1,0,1,2$. Plot each row on its own axes before looking at the next page. Where does the slope vanish?]

  #pagebreak(weak:true)
  #h3[Reading a derivative graph]

  In the upper graph each orange segment shows a tangent. Follow a dotted line downwards. The height of the green point is the slope of the corresponding orange line. The two graphs use the same horizontal scale.

  #paired

  To sketch a derivative when you have only a graph, mark the inputs where the tangent is horizontal. These give zeros of the derivative. Next mark positive slopes above the axis and negative slopes below it. Estimate their magnitudes using the scales on both axes. The apparent angle alone can mislead you if the axes use different scales.

  #example("2.2",title:"Height and slope have different signs",solution:[
    At $x=1/2$ the height is $1/4-1=-3/4$, while the slope is $2(1/2)=1$. The graph lies below the horizontal axis and rises as we move to the right.
  ])[Find an input where $f(x)<0$ and $f'(x)>0$. Describe the curve there.]

  #activity([2.2])[A smooth curve rises steeply, flattens to a horizontal tangent at $x=2$, then falls more and more steeply. Sketch a possible derivative graph. How would it change if the entire original curve were lifted by five units?]

  #pagebreak(weak:true)
  #h2[Derivatives from first principles]

  A calculation *from first principles* begins with the difference quotient. We will use algebra and the limit laws from Unit 1. Each time, keep the input $x$ fixed, simplify for non-zero $h$ and then let $h$ tend to zero.

  #h3[Constant and affine functions]

  A constant function $f(x)=c$ gives the same output at both inputs. The difference quotient is $(c-c)/h=0$ for every $h != 0$. Hence $f'(x)=0$ everywhere. The graph of the derivative lies along the horizontal axis, whatever the height of the original line.

  #example("2.3",title:"A line of fixed slope",solution:[
    The new output is $m(x+h)+b$. Subtracting the starting output gives
    $ (m(x+h)+b-(m x+b))/h=(m h)/h=m. $
    All secants have slope $m$. Taking the limit gives $f'(x)=m$ for every real $x$. The intercept disappears in the subtraction.
  ])[Use the definition to differentiate $f(x)=m x+b$, where $m$ and $b$ are constants.]

  #activity([2.3])[A tank contains $V(t)=80-3t$ litres for $0<=t<=20$ minutes. Find the derivative at interior times from the definition. Interpret its sign and units. What if the starting volume were 100 litres?]

  #h3[A general quadratic]

  For $q(x)=A x^2+B x+C$, expand the whole difference before dividing. All terms independent of $h$ cancel.
  $ q(x+h)-q(x)&=A(2x h+h^2)+B h \
    &=h(2A x+A h+B). $
  Dividing by $h != 0$ and taking the limit gives $q'(x)=2A x+B$. The derivative of a quadratic is affine. Changing $C$ shifts the original graph vertically while leaving its derivative unchanged.

  #activity([2.4])[For $q(x)=3x^2-12x+8$, find the derivative by expanding the quotient. Locate the horizontal tangent and give its equation.]

  #pagebreak(weak:true)
  #h3[Positive integer powers]

  For $f(x)=x^3$ we could expand $(x+h)^3$. For a higher power, a factorisation shows more clearly why the exponent appears in the answer. Recall that
  $ u^3-v^3=(u-v)(u^2+u v+v^2). $
  With $u=x+h$ and $v=x$, the first factor is exactly $h$.

  #example("2.4",title:"Counting the surviving terms",solution:[
    For $h != 0$ the difference of cubes gives
    $ ((x+h)^3-x^3)/h=(x+h)^2+(x+h)x+x^2. $
    Each term approaches $x^2$ as $h -> 0$. Adding the three limits gives $f'(x)=3x^2$. At $x=2$ this gives 12, in agreement with Section 1.
  ])[Find the derivative of the cubic function without expanding the cube.]

  The same cancellation works for every integer $n>=2$. Multiply the right-hand side below by distributing $u$ and $-v$. All the intermediate terms cancel in pairs.
  $ u^n-v^n=(u-v) sum_(k=0)^(n-1) u^(n-1-k) v^k. $
  The sum contains $n$ terms. The first is $u^(n-1)$, the last is $v^(n-1)$, and the total degree of each term is $n-1$. An exponent of zero here simply means that the factor is absent.

  Substituting $u=x+h$ and $v=x$ and cancelling $h$ leaves the sum alone. Every term tends to $x^(n-1)$. The limit law for finite sums therefore gives
  $ f(x)=x^n quad ==> quad f'(x)=n x^(n-1). $
  For $n=1$ the identity function has slope 1 directly. The formula for $n>=2$ also holds at zero, where the quotient is $h^(n-1)$.

  #activity([2.5])[Write the four terms that remain after cancelling $h$ for $f(x)=x^4$. Find $f'(x)$ and $f'(-2)$. Check the sign against a sketch of the original curve.]

  #pagebreak(weak:true)
  #h3[Reciprocals and negative integer powers]

  A derivative formula must come with its domain. For $f(x)=1/x$ fix $x != 0$. Take $0<abs(h)<abs(x)/2$ so that $x+h$ also stays away from zero. Then
  $ (1/(x+h)-1/x)/h
    = (x-(x+h))/(h x(x+h))=-1/(x(x+h)). $
  The limit is $-1/x^2$. Each branch of the reciprocal graph slopes downwards. There is no derivative at zero because the function itself has no value there.

  #example("2.5",title:"A negative exponent",solution:[
    Combine the fractions before taking the limit. For small non-zero $h$,
    $ ((x+h)^(-2)-x^(-2))/h
       &= (x^2-(x+h)^2)/(h x^2(x+h)^2) \
       &= -(2x+h)/(x^2(x+h)^2). $
    Letting $h -> 0$ gives $-2x/x^4=-2/x^3$, valid for $x != 0$.
  ])[Use the definition to find the derivative of $x^(-2)$.]

  More generally, for a positive integer $n$ and $x != 0$, write the quotient as
  $ -1/(x^n (x+h)^n) dot ((x+h)^n-x^n)/h. $
  The first factor tends to $-1/x^(2n)$ and the second tends to $n x^(n-1)$. Their product is $-n x^(-n-1)$, the same pattern as for positive integer powers.

  #h3[The square-root function]

  For $f(x)=sqrt(x)$, fix $x>0$. Multiply by the conjugate to obtain
  $ (sqrt(x+h)-sqrt(x))/h=1/(sqrt(x+h)+sqrt(x)) -> 1/(2sqrt(x)). $
  The domain of $f$ includes zero. The formula for $f'$ requires $x>0$.

  #activity([2.6])[Find the tangent slope of $sqrt(x)$ at $x=1/4$ and $x=4$. At zero examine the quotient for positive $h$. Why can no finite slope be assigned there?]

  #pagebreak(weak:true)
  #h2[Mathematical notation for derivatives]

  Let $y=f(x)=x^2-1$. There are three different objects to keep track of. The operation of differentiation takes a function and produces a new function. That new function can then be evaluated at a particular input.

  #align(center,table(columns:(51mm,37mm,37mm),align:center,stroke:none,inset:5pt,
    fill:(x,y)=>if calc.even(y) {rgb("#E4EFF9")},
    [*Meaning*],[*Notation*],[*Example*],
    [Original function],[$f$],[$x mapsto x^2-1$],
    [Derivative function],[$f'$],[$x mapsto 2x$],
    [Derivative at 3],[$f'(3)$],[$6$]))

  In *prime notation*, $f'$ is read “f prime”. In *Leibniz notation* we write $(dif y)/(dif x)$, read “dee y by dee x”. The denominator names the independent variable. The symbol $dif/(dif x)$ is a *differential operator*. It instructs us to differentiate the expression that follows with respect to $x$.

  #example("2.6",title:"When to substitute",solution:[
    Differentiate first, then evaluate.
    $ (dif y)/(dif x)=dif/(dif x)(x^2-1)=2x, quad
      lr((dif y)/(dif x)|)_(x=3)=2 dot 3=6. $
    The vertical bar means “evaluate at”. Substituting 3 into the original function first gives the constant 8. Differentiating that constant would give zero and answer a different question.
  ])[Use Leibniz notation to express the tangent slope of $y=x^2-1$ at 3.]

  In mechanics, *Newton's dot notation* uses a dot for differentiation with respect to time. If $s(t)$ is a position, $dot(s)(t)=s'(t)=(dif s)/(dif t)$ is velocity. The dot above the letter names a time derivative. A centred dot between numbers indicates multiplication.

  #activity([2.7])[For $s(t)=t^2-6t+9$ metres and time in seconds, write the velocity function in prime, Leibniz and dot notation. Evaluate it at $t=2$. Compare $s(2)$ and $dot(s)(2)$, including units.]

  #pagebreak(weak:true)
  #h2[Differentiability and continuity]

  If you can draw a tangent of finite slope at an interior input, can the curve have a jump there? To answer, compare the change in height with the slope of the secant.

  #definition("Differentiability on an open interval")[
    A function is *differentiable at* an interior point $a$ when the difference quotient has a finite two-sided limit there. It is differentiable on an open interval if this holds at every point of the interval.
  ]

  #h3[Differentiability implies continuity]

  *Proof.* Assume $f$ is differentiable at $a$. When $h != 0$, we can write the change in height as the product of the average rate and the input change.
  $ f(a+h)-f(a) = (f(a+h)-f(a))/h dot h. $
  As $h -> 0$, the first factor approaches the finite number $f'(a)$ and the second approaches zero. The product law gives
  $ lim_(h -> 0)(f(a+h)-f(a))=f'(a) dot 0=0. $
  Hence $f(a+h) -> f(a)$, which is exactly continuity at $a$. The identity was needed only for non-zero increments, so division by $h$ was legitimate.

  #example("2.7",title:"Avoiding an unnecessary calculation",solution:[
    For $x != 1$ the nearby readings follow $x^2$, so the limit at 1 is 1. The reading at 1 is 4. The function is discontinuous there. By the result just proved, it cannot be differentiable there.
  ])[A function equals $x^2$ except that $f(1)=4$. Decide whether $f'(1)$ exists without calculating a difference quotient.]

  This is the contrapositive of the theorem, a form of reasoning used in MATH003. If continuity fails, differentiability must fail too. If continuity holds, we still have to investigate the slopes.

  #activity([2.8])[Let $g(x)=(x^2-4)/(x-2)$ for $x != 2$, with $g(2)=k$. Which value of $k$ is necessary for differentiability at 2? For that choice, use the definition to check that the derivative exists.]

  #pagebreak(weak:true)
  #h3[Three continuous curves with no finite derivative at zero]

  Each of the curves below passes through the origin. All three are continuous there. Compare how the secant slopes behave as you approach the origin from the two sides.

  #failures

  #example("2.8",title:"A cusp and a vertical tangent",solution:[
    Write $u=root(3,h)$, so $h=u^3$. The quotient for the cusp is $u^2/u^3=1/u$. As $h$ approaches zero from the left, this tends to $-infinity$. From the right it tends to $+infinity$.

    For the second curve the quotient is $u/u^3=1/u^2$. It tends to $+infinity$ from both sides. Neither limit is finite. The cusp turns back upwards, whereas the cube-root curve rises through the origin.
  ])[Compare the difference quotients at zero for $f(x)=(root(3,x))^2$ and $g(x)=root(3,x)$.]

  The corner on the left represents $abs(x)$. The slopes approach two different finite numbers, $-1$ and 1. At the cusp the slopes have opposite infinite signs. At the vertical tangent of the cube-root curve both slopes grow in the same direction. The distinction is visible in the quotients even if the drawings are very small.

  #activity([2.9])[For $f(x)=-(root(3,x))^2$, find the two limiting slopes at zero. Sketch the curve. Which of the three cases does it resemble?]

  #pagebreak(weak:true)
  #h3[When the slopes oscillate]

  A graph can be continuous without having a derivative even when its secant slopes stay bounded. Consider two functions with the same rapidly oscillating sine factor. Set both values at zero equal to zero and, for $x != 0$, let
  $ F(x)=x sin(1/x), quad G(x)=x^2 sin(1/x). $
  Their magnitudes are bounded by $abs(x)$ and $x^2$ respectively. Both bounds tend to zero, so both functions are continuous at zero by the Squeeze Theorem.

  #example("2.9",title:"One extra factor changes the answer",solution:[
    Since $F(0)=G(0)=0$, the two difference quotients at zero reduce to
    $ (F(h)-F(0))/h=sin(1/h), quad
      (G(h)-G(0))/h=h sin(1/h). $
    For the first, take positive increments
    $ h_n=1/(pi/2+2n pi), quad k_n=1/(3pi/2+2n pi). $
    Both tend to zero as the integer $n$ grows. The first family gives slopes equal to 1 and the second gives slopes equal to $-1$. Hence $F'(0)$ does not exist.

    In contrast, $abs(h sin(1/h))<=abs(h)$. The second quotient tends to zero, so $G'(0)=0$. Its tangent is horizontal.
  ])[Which of the two functions has a derivative at zero?]

  The decisive question is how much of the small factor remains after dividing by $h$. For $F$, the oscillations in the height shrink, but the oscillations in the slope persist. For $G$, the remaining factor forces the slopes towards zero.

  #activity([2.10])[Let $H(0)=0$ and $H(x)=3x+x^2 cos(1/x)$ for $x != 0$. Find $H'(0)$ using the definition and a bound. Give the equation of the tangent at zero.]

  #pagebreak(weak:true)
  #h2[One-sided derivatives]

  A position recording starts at time zero. There are later readings but no earlier ones. We can still ask for the limiting rate obtained from the right. A similar issue occurs at the end of a recording.

  #definition("Right-hand and left-hand derivatives")[
    When the corresponding finite limits exist, write
    $ f'_+(a)&=lim_(h -> 0^+) (f(a+h)-f(a))/h, \
      f'_-(a)&=lim_(h -> 0^-) (f(a+h)-f(a))/h. $
    The signs indicate the side from which the input approaches $a$. Both formulas use the actual value $f(a)$.
  ]

  At an interior point the ordinary derivative exists precisely when both one-sided derivatives exist and agree. At an included endpoint we state the available side explicitly. When we say a function is differentiable on $[a,b]$, we require differentiability in $(a,b)$ and finite inward derivatives at both endpoints.

  #example("2.10",title:"At the start and finish",solution:[
    At the start, $s(0)=0$. The allowed increments are positive and $h^2/h=h -> 0$, so $s'_+(0)=0$ m/s.

    At the finish, $s(4)=16$. Now $h<0$ and
    $ ((4+h)^2-16)/h=8+h -> 8. $
    Thus $s'_-(4)=8$ m/s. A negative time increment can give a positive velocity because both changes in the quotient are negative.
  ])[A trolley has position $s(t)=t^2$ metres, recorded for $0<=t<=4$ seconds. Determine its endpoint velocities.]

  #activity([2.11])[For $p(t)=sqrt(4-t)$ on $[0,4]$, find the right-hand derivative at 0 using a conjugate. At 4, simplify the quotient for $h<0$. Is there a finite left-hand derivative?]

  #pagebreak(weak:true)
  #h3[Joining two pieces without a corner]

  An engineer joins a curved track to a straight one. The two pieces must meet at the same height and have the same tangent direction. For graphs with finite slopes these are two separate conditions.

  #example("2.11",title:"Designing a smooth join",solution:[
    The actual value is $f(1)=1$. The line on the right approaches $m+b$. Continuity therefore requires $m+b=1$.

    For $h<0$ the quotient is $((1+h)^2-1)/h=2+h$, so the left derivative is 2. For $h>0$ the quotient is
    $ (m(1+h)+b-1)/h=m+(m+b-1)/h. $
    The continuity condition makes the last numerator zero. The right derivative is then $m$. Matching the two slopes gives $m=2$ and therefore $b=-1$.
  ])[Find $m$ and $b$ so that the following function is differentiable at 1.
    $ f(x)=cases(x^2 & "if" x<=1, m x+b & "if" x>1.) $
  ]

  What if we had chosen $m=2$ and $b=0$? The separate formulas would have matching slopes at 1 if extended individually. The joined graph would have a jump. Its right difference quotient would be $2+1/h$, which grows without bound. The value at the join matters in both quotients.

  #activity([2.12])[A function equals $a x+b$ for $x<2$ and $x^2-3x$ for $x>=2$. Find $a$ and $b$ for a differentiable join. Verify the two one-sided quotients using the actual value at 2.]

  #panel([A reliable order of checks])[
    Find the actual value at the join. Compare both one-sided limits with it. If continuity holds, compute both one-sided difference quotients and compare their limits. A finite common value is the derivative.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 2]

  - A derivative graph records the original tangent slopes as heights. The domain of the derivative can be smaller than the original domain.
  - To differentiate from first principles, form the difference quotient at a general input, simplify for non-zero increments and take the limit.
  - Differentiability implies continuity. A corner, cusp, vertical tangent or oscillating quotient can prevent a finite derivative.
  - At a join check the value and both slopes. At an endpoint use the available side.

  #h2(numbered:false)[Exercises for Section 2]

  Use first principles where a derivative calculation is requested.

  #prompt([2.1])[Sketch the derivative of a continuous graph made of straight segments joining $(-2,1)$, $(0,5)$, $(1,5)$ and $(3,1)$. Mark the interior inputs where no derivative exists.]

  #prompt([2.2])[Show directly that $f(x)$ and $f(x)+c$ have the same derivative wherever $f$ is differentiable, for any constant $c$.]

  #prompt([2.3])[Find the derivative function of $p(x)=2x^2-3x+4$. Find the point where its tangent is horizontal.]

  #prompt([2.4])[Use a difference of fifth powers to differentiate $f(x)=x^5$. Evaluate $f'(-1)$.]

  #prompt([2.5])[Find the derivative of $g(x)=1/(x-3)$ and specify its domain. Identify both restrictions on the increment.]

  #prompt([2.6])[Differentiate $r(x)=sqrt(2x+1)$ using a conjugate. Compare the domain of $r$ with the domain of its derivative. Examine the endpoint separately.]

  #prompt([2.7])[Position in metres is $s(t)=4t^2-8t+3$ for time in seconds. Find the velocity function, express it in three notations and evaluate it at two seconds.]

  #prompt([2.8])[Set $f(0)=0$ and $f(x)=x cos(1/x)$ elsewhere. Prove continuity at 0. Use two families of increments to investigate differentiability there.]

  #prompt([2.9])[For $g(x)=abs(x-2)$ on $[0,5]$, find both inward endpoint derivatives and both one-sided derivatives at 2.]

  #prompt([2.10])[A function equals $x^2+1$ for $x<=-1$ and $a x+b$ for $x> -1$. Determine $a$ and $b$ for differentiability at $-1$.]
]
