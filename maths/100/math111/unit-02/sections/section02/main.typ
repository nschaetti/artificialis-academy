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
  #h1(new-page:false)[Integration by Parts]
  #h2[Reversing the product rule]

  In Example 1.8 we found a primitive of $x e^x$ by differentiating $x e^x$ itself. The derivative contained the expression we wanted, together with an extra term. Subtracting a primitive of that extra term finished the calculation. How could we arrange for this to happen with other products?

  Start with two continuously differentiable functions $u$ and $v$ on an interval. Write the product rule and isolate its second term:
  $ (u v)' &= u'v+u v', \
    u v' &= (u v)'-u'v. $
  If we can find a primitive $H$ of $u'v$, the derivative of $u v-H$ is exactly $u v'$. This gives our new method.

  #panel([Integration by parts])[
    $ integral u(x)v'(x) dif x
      = u(x)v(x)-integral u'(x)v(x) dif x. $
    Read the identity as a rule for finding primitives. Choose one primitive for the remaining integral and include an arbitrary constant in the final family.
  ]

  #example("2.1",title:"Recovering the earlier calculation",solution:[
    Choose $u=x$ and $v'=e^x$. Then $u'=1$ and we can take $v=e^x$. The rule gives
    $ integral x e^x dif x=x e^x-integral e^x dif x
      = (x-1)e^x+C. $
    The new integral has lost the factor $x$. That is exactly what made the earlier calculation work.
  ])[Use the identity to recover the result of Example 1.8. Identify the part of the expression that became simpler.]

  #activity([2.1])[Take $u=x$ and $v'=cos x$. Write down $u'$, $v$ and both terms of the formula. Check your answer by differentiating the complete expression.]

  #pagebreak(weak:true)
  #h3[Reading the shorter notation]

  In a textbook you will often see the same identity written as
  $ integral u dif v=u v-integral v dif u. $
  Here $dif v$ stands for $v'(x) dif x$ and $dif u$ stands for $u'(x) dif x$. When you choose $dif v$, include the differential and everything left in the integral after choosing $u$.

  #example("2.2",title:"Keeping track of a scale factor",solution:[
    We want the linear factor to become a constant. Write the choices in two columns.
    #readings(2,[Differentiate],[Integrate],
      [$u=3x+1$],[$dif v=e^(2x) dif x$],
      [$dif u=3 dif x$],[$v=1/2 e^(2x)$])
    The product uses the original $u$ and the new $v$. The remaining integral uses the two entries on the bottom row.
    $ integral (3x+1)e^(2x) dif x
      &= (3x+1)/2 e^(2x)-3/2 integral e^(2x) dif x \
      &= (3x+1)/2 e^(2x)-3/4 e^(2x)+C. $
    Each time we integrate $e^(2x)$ we must divide by 2.
  ])[Evaluate $integral (3x+1)e^(2x) dif x$.]

  #activity([2.2])[For the same integral, replace $v$ by $1/2 e^(2x)+5$. What extra term appears in the product? What extra term is subtracted after integrating $v dif u$? Explain why a single constant at the end is enough.]

  More generally, adding a constant $k$ to $v$ adds $k u$ to the product and subtracts a primitive of $k u'$. These changes cancel up to a constant. We usually choose the simplest possible $v$.

  #pagebreak(weak:true)
  #h2[Indefinite integration by parts]

  There is a decision to make before you calculate. You must be able to integrate the part called $dif v$. After doing so, inspect $v dif u$. Is the new integral easier, or have you simply moved the difficulty?

  #example("2.3",title:"Comparing two choices",solution:[
    First take $u=x$ and $dif v=sin x dif x$. Since $v=-cos x$, the two minus signs give
    $ integral x sin x dif x
       =-x cos x+integral cos x dif x
       =-x cos x+sin x+C. $
    Now take $u=sin x$ and $dif v=x dif x$. The formula instead gives
    $ integral x sin x dif x
       =x^2/2 sin x-1/2 integral x^2 cos x dif x. $
    This identity is valid. However, the polynomial has grown from degree one to degree two. The first choice finishes in a single step.
  ])[Try both ways of assigning the factors in $integral x sin x dif x$. Decide which route to pursue.]

  #activity([2.3])[For $integral x e^(-3x) dif x$, predict the remaining integral for each choice of $u$ before doing the calculation. Complete the shorter route and check your answer.]

  #panel([A first decision rule])[
    When a polynomial multiplies an exponential, sine or cosine of a linear expression, try differentiating the polynomial. Each derivative lowers its degree. The other factor stays within a small family of functions that you already know how to integrate.
  ]

  This advice depends on the argument of the second factor. For $x cos(x^2)$, the derivative of the inner square is already present up to a factor of two. Substitution is the more direct choice.

  #pagebreak(weak:true)
  #h3[Finding a product when only one function is visible]

  The logarithm presents an unusual difficulty. We know how to differentiate $ln x$, but its primitive was absent from the table in Section 1. To create a product, write $ln x=1 dot ln x$. The constant factor gives a particularly easy choice for $dif v$.

  #example("2.4",title:"Integrating a logarithm",solution:[
    On $x>0$ let $u=ln x$ and $dif v=dif x$. Then $dif u=1/x dif x$ and $v=x$. Multiplication by $x$ cancels the denominator:
    $ integral ln x dif x
      &=x ln x-integral x dot 1/x dif x \
      &=x ln x-x+C. $
    Differentiating gives $ln x+1-1=ln x$. The subtraction of $x$ removes the extra 1 introduced by the product rule.
  ])[Find all primitives of $ln x$ on its real domain.]

  #activity([2.4])[Apply the same idea to $integral ln(2x) dif x$ on $x>0$. Check by using $ln(2x)=ln 2+ln x$. Why does the factor 2 disappear from the derivative of the logarithm?]

  #h3[Combining parts with substitution]

  With an inverse tangent, differentiating gives a rational function. Set $u=arctan x$ and $dif v=dif x$. The new integral contains the derivative of its own denominator up to a factor:
  $ integral arctan x dif x
    &= x arctan x-integral x/(1+x^2) dif x \
    &= x arctan x-1/2 ln(1+x^2)+C. $
  This example uses two techniques in sequence. Integration by parts exposes the rational expression. The substitution $w=1+x^2$ completes the calculation.

  #pagebreak(weak:true)
  #h2[Definite integration by parts]

  Suppose $u$ and $v$ have continuous derivatives on $[a,b]$. Integrate the product rule over the interval. By the Fundamental Theorem,
  $ integral_a^b (u v)'(x) dif x=u(b)v(b)-u(a)v(a). $
  The right side is the change in the product. Splitting the integral of the two derivative terms and rearranging gives the definite formula.

  #panel([Integration by parts with limits])[
    $ integral_a^b u(x)v'(x) dif x
       = [u(x)v(x)]_a^b-integral_a^b v(x)u'(x) dif x. $
    The *boundary term* is the upper product minus the lower product. The remaining integral retains the original limits.
  ]

  #example("2.5",title:"A lower endpoint that matters",solution:[
    Choose $u=x$ and $dif v=e^x dif x$. Both limits must be used in each bracket:
    $ integral_1^2 x e^x dif x
      &= [x e^x]_1^2-integral_1^2 e^x dif x \
      &= (2e^2-e)-(e^2-e)=e^2. $
    The lower contribution cancels in the final line because the two lower values agree. Omitting just one of them would leave an error of $e$.
  ])[Evaluate $integral_1^2 x e^x dif x$ directly using the definite formula.]

  #activity([2.5])[Evaluate $integral_0^(pi/2) x cos x dif x$. Which product vanishes at the lower limit? Check that your answer lies between zero and $pi/2$ by comparing the integrand with $(pi/2)cos x$.]

  Another valid route is to find the indefinite integral first and evaluate the resulting primitive at the endpoints. Try this for Example 2.5 using Example 2.1. The arbitrary constant disappears when you subtract.

  #pagebreak(weak:true)
  #h3[Two ways to partition a square]

  The curve $y=x^2$ divides a unit square into two regions. The diagrams show the same square with a typical strip marked in each region. On the left, measure upwards from the horizontal axis. On the right, measure from the vertical axis to the curve.

  #pair("vertical","horizontal",[Vertical strip of height $x^2$],[Horizontal strip of width $sqrt(y)$])

  #example("2.6",title:"The boundary term as a whole area",solution:[
    The blue area is $integral_0^1 x^2 dif x=1/3$. At height $y$ the curve is at $x=sqrt(y)$, so the orange area is $integral_0^1 sqrt(y) dif y$. With $y=x^2$ this becomes $integral_0^1 x dot 2x dif x=2/3$.
    
    Taking $u=x$ and $v=x^2$ in the product rule gives exactly the same decomposition:
    $ integral_0^1 x^2 dif x+integral_0^1 x dot 2x dif x
      =[x dot x^2]_0^1=1. $
    The endpoint product gives the area of the entire square.
  ])[Find both areas. Explain how the two terms in the derivative of $x dot x^2$ account for the square.]

  #activity([2.6])[Replace the curve by $y=x^3$. Find the blue area, then express the orange area as an integral with respect to $y$. Use $y=x^3$ to check that the two areas add to 1.]

  This picture uses an increasing curve from $(0,0)$ to $(1,1)$. The algebraic identity also works for signed contributions where such a picture would need modification.

  #pagebreak(weak:true)
  #h2[Repeated integration by parts]

  When the polynomial has degree two or higher, differentiating once may leave another product. Instead of starting over, keep the same roles and watch the degree fall.

  #example("2.7",title:"Reducing a quadratic to a constant",solution:[
    Let $u=x^2$ and $dif v=e^(2x) dif x$. The derivative $2x$ combines with the factor $1/2$ in $v$. Thus
    $ integral x^2 e^(2x) dif x
      =x^2/2 e^(2x)-integral x e^(2x) dif x. $
    Work on the smaller integral separately:
    $ integral x e^(2x) dif x
      =x/2 e^(2x)-1/2 integral e^(2x) dif x
      =x/2 e^(2x)-1/4 e^(2x)+C. $
    Subtract the entire expression, including its second term. Absorb the constant into a new constant to obtain
    $ integral x^2 e^(2x) dif x
      =e^(2x)(x^2/2-x/2+1/4)+C. $
  ])[Find the family of primitives of $x^2 e^(2x)$.]

  #activity([2.7])[Write the answer as $e^(2x)P(x)+C$. Check that $2P(x)+P'(x)=x^2$. Then use the same method to find a primitive of $x^2 e^x$.]

  #h3[Keeping a record of the steps]

  For a polynomial times $e^(2x)$, the successive derivatives of the polynomial are $x^2,2x,2,0$. The successive primitives of the exponential are $e^(2x)/2,e^(2x)/4,e^(2x)/8$. Multiply corresponding entries with alternating signs to recover the three terms above. The zero derivative explains why there is no further integral.

  #pagebreak(weak:true)
  #h3[Repeated steps with sine and cosine]

  A trigonometric factor needs extra care. Its successive primitives carry signs of their own. Keep these signs separate from the minus sign in the integration-by-parts formula.

  #example("2.8",title:"Keeping two kinds of sign separate",solution:[
    The first primitive of $sin x$ is $-cos x$. Therefore
    $ integral x^2 sin x dif x
      =-x^2 cos x+2 integral x cos x dif x. $
    From Activity 2.1 the remaining primitive is $x sin x+cos x$. We obtain
    $ -x^2 cos x+2x sin x+2cos x+C. $
    Differentiating the first term gives $-2x cos x+x^2 sin x$. The next two terms together contribute $2x cos x$, cancelling the extra term.
  ])[Find $integral x^2 sin x dif x$ and verify it by differentiation.]

  #activity([2.8])[Evaluate $integral_0^pi x^2 sin x dif x$ using Example 2.8. Compare with the upper bound obtained from $x^2<=pi^2$ and $sin x>=0$ on this interval.]

  #h3[When a logarithm supplies the decreasing power]

  The same strategy applies to powers of a logarithm. On $x>0$ choose $u=(ln x)^2$ and $dif v=dif x$. In the remaining integral, $v=x$ cancels the denominator from differentiating the logarithm:
  $ integral (ln x)^2 dif x
     &= x(ln x)^2-2 integral ln x dif x \
     &=x(ln x)^2-2x ln x+2x+C. $
  Example 2.4 supplied the second step. The feature that made the procedure terminate was the decreasing power of $ln x$.


  #pagebreak(weak:true)
  #h3[An inverse function and a rational remainder]

  Consider $integral_0^1 x arctan x dif x$. Differentiating the inverse tangent will introduce $1+x^2$ in the denominator. Integrating the factor $x$ will put $x^2/2$ in the numerator. This lets us predict the next move before we calculate.

  #example("2.9",title:"Using algebra after integration by parts",solution:[
    Put $u=arctan x$ and $dif v=x dif x$. Then
    $ integral_0^1 x arctan x dif x
      = [x^2/2 arctan x]_0^1
       -1/2 integral_0^1 x^2/(1+x^2) dif x. $
    The boundary term is $pi/8$. For the remainder, write the numerator as $(1+x^2)-1$. This gives
    $ integral_0^1 x^2/(1+x^2) dif x
      = [x-arctan x]_0^1=1-pi/4. $
    Combining the two calculations gives $pi/8-1/2(1-pi/4)=pi/4-1/2$.
  ])[Evaluate the integral and identify the step that uses polynomial division.]

  #activity([2.9])[For $0<=x<=1$ we have $0<=arctan x<=pi/4$. Use this inequality to bound the integral in Example 2.9 and check the result numerically. Then evaluate $integral_0^1 arctan x dif x$ using the primitive in Section 2.2.]

  #panel([Decide again after each step])[
    Repeating the same assignment works when a power decreases. In Example 2.9 a single application produced a rational function. Division then gave two familiar terms. Inspect the new integrand before applying the rule again.
  ]

  #pagebreak(weak:true)
  #h2[Recurring integrals and reduction formulas]

  What if neither factor disappears? Differentiating $e^x$ returns $e^x$, while integrating cosine twice returns the negative of cosine. After two steps the original integral may reappear. If its coefficient has changed, we can solve an equation.

  #example("2.10",title:"An integral on both sides",solution:[
    Define $I(x)=integral_0^x e^t cos t dif t$ and $J(x)=integral_0^x e^t sin t dif t$. Using fixed lower limits makes these particular functions, so we can work without arbitrary constants.

    Differentiate the exponential and integrate the cosine:
    $ I(x)=[e^t sin t]_0^x-J(x)=e^x sin x-J(x). $
    Keep the same roles for $J$. The primitive of sine is negative cosine, and the lower endpoint now matters:
    $ J(x)=[-e^t cos t]_0^x+I(x)=1-e^x cos x+I(x). $
    Substitute the second equation into the first:
    $ I(x)=e^x(sin x+cos x)-1-I(x). $
    Add $I(x)$ to both sides and divide by 2. We obtain
    $ I(x)=(e^x(sin x+cos x)-1)/2. $
    At $x=0$ this is zero, as the original integral requires.
  ])[Find a formula for the accumulation of $e^t cos t$ from 0 to $x$ by using integration by parts twice.]

  #activity([2.10])[Recover $J(x)$ from the two equations. Check $J(0)$ and $J'(x)$. Then write the full family of primitives of $e^x sin x$.]

  Had we obtained $I(x)=I(x)$, the two steps would have supplied no information. Here the minus sign on the returning integral is exactly what makes the equation useful.

  #pagebreak(weak:true)
  #h3[Reducing the exponent by two]

  Define a sequence of numbers $S_n=integral_0^(pi/2) sin^n x dif x$ for positive integers $n$, and set $S_0=integral_0^(pi/2) 1 dif x=pi/2$. We already know $S_1=1$. The graphs suggest that higher powers have smaller integrals.

  #pair("square","sixth",[$S_2$],[$S_6$])

  For $n>=2$ keep one sine for $dif v$ and differentiate the remaining power:
  $ u=sin^(n-1) x, quad dif v=sin x dif x, \
    dif u=(n-1)sin^(n-2) x cos x dif x, quad v=-cos x. $
  The boundary product $-sin^(n-1) x cos x$ vanishes at both ends. The sine power vanishes at zero because $n-1>=1$. At the other end the cosine vanishes. Therefore
  $ S_n &=(n-1) integral_0^(pi/2) sin^(n-2) x cos^2 x dif x \
        &=(n-1)(S_(n-2)-S_n), $
  where the second line uses $cos^2 x=1-sin^2 x$. Collecting terms gives $n S_n=(n-1)S_(n-2)$.

  #panel([A reduction formula])[
    $ S_n=(n-1)/n S_(n-2) quad (n>=2). $
    This is a recurrence. It gives the value at one index from a smaller index. Even powers eventually reach $S_0$, odd powers reach $S_1$.
  ]

  #pagebreak(weak:true)
  #h3[Choosing the correct starting value]

  A reduction formula is useful only if you know where to stop. Write the successive indices first, especially when there are two possible starting values.

  #example("2.11",title:"Two chains of calculations",solution:[
    For the even powers start with $S_0=pi/2$. Then
    $ S_2=1/2 dot pi/2=pi/4, quad
      S_4=3/4 dot pi/4=(3pi)/16, $
    $ S_6=5/6 dot (3pi)/16=(5pi)/32. $
    For the odd powers start instead with $S_1=1$. Thus
    $ S_3=2/3, quad S_5=4/5 dot 2/3=8/15. $
    The answers are approximately 0.491 and 0.533 respectively. Since $0<=sin x<=1$ over the interval, $sin^6 x<=sin^5 x$. The ordering agrees with the calculation.
  ])[Calculate $S_6$ and $S_5$. Check their relative sizes using the integrands.]

  #activity([2.11])[Calculate $S_7$ and $S_8$. Explain why substituting $n=1$ into the derivation would invalidate the boundary calculation. Evaluate the actual boundary term for $u=1$ and $v=-cos x$.]

  #h3[Another recurrence to try]

  For $E_n=integral_0^1 x^n e^x dif x$, the choice $u=x^n$ and $dif v=e^x dif x$ reduces the exponent by one. For positive integers $n$, the upper boundary contribution is $e$ and the lower one is zero. Hence
  $ E_n=e-n E_(n-1), quad E_0=e-1. $
  Exercise 2.10 uses this formula to show how a boundary term can survive at every step.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 2]

  Integration by parts is the product rule read backwards. For continuously differentiable $u$ and $v$ on the interval of calculation,
  $ integral u dif v=u v-integral v dif u, $
  $ integral_a^b u(x)v'(x) dif x
      =[u(x)v(x)]_a^b-integral_a^b v(x)u'(x) dif x. $

  #panel([Choosing the parts])[
    + Select a factor $u$ that becomes simpler or more useful when differentiated.
    + Check that the rest, $dif v$, has a primitive you can find.
    + Write down $v dif u$ before committing to the full calculation. Look for a lower power, a cancellation or a familiar integral.
    + For a definite integral, evaluate the boundary product at both endpoints. For an indefinite integral, include a constant in the final answer.
  ]

  *What if one step is insufficient?*

  A polynomial times an exponential or a trigonometric function may require several applications. Each derivative of the polynomial lowers the degree. Powers of logarithms can also fall one step at a time.

  When the original integral returns, collect its terms on the same side. If the resulting coefficient is non-zero, solve the equation. When the new integral belongs to the same family with a smaller index, record a reduction formula together with its range of validity and starting values.

  *Checking your result*

  Differentiate a proposed primitive and watch the extra product terms cancel. For definite integrals, check the sign, estimate the size and review the lower endpoint.

  In Section 3 we shall examine rational functions systematically. In Example 2.9 polynomial division gave a short answer. Other denominators need to be factored and the fraction decomposed before integration.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 2]

  State your choices of $u$ and $dif v$ where appropriate. Check each indefinite result by differentiation.

  #prompt([2.1])[Evaluate $integral (2x-1)e^(3x) dif x$. Explain the source of each factor of $1/3$.]

  #prompt([2.2])[Find $integral x cos(2x) dif x$. A student gives $x sin(2x)/2-cos(2x)/4$. Differentiate this proposal and identify the error.]

  #prompt([2.3])[Find a primitive of $ln(1+x)$ on $x>-1$ by treating the logarithm as a product with 1. Simplify $x/(1+x)$ before completing the calculation.]

  #prompt([2.4])[Evaluate $integral_1^e x ln x dif x$. Show the boundary term and the remaining integral separately. Check that your answer is between 0 and $integral_1^e x dif x$.]

  #prompt([2.5])[Let $Q(t)$ be the total volume delivered since time zero, with $Q(0)=0$ and continuous rate $r(t)=Q'(t)$. Use integration by parts to express $integral_0^T t r(t) dif t$ in terms of $Q$. For $Q(t)=t^2$ litres and $T=3$ minutes, evaluate the expression and divide by the total delivery to find the volume-weighted mean delivery time.]

  #prompt([2.6])[Find $integral x^2 cos x dif x$ by repeated integration by parts. Check that the two terms involving $x sin x$ cancel upon differentiation.]

  #prompt([2.7])[Evaluate $integral_1^e (ln x)^2 dif x$. Check the answer by bounding the integrand between 0 and 1.]

  #prompt([2.8])[Evaluate $integral_0^1 x^2 arctan x dif x$. After integrating by parts, use the identity $x^3/(1+x^2)=x-x/(1+x^2)$.]

  #prompt([2.9])[Set $I=integral_0^pi e^x sin x dif x$ and $J=integral_0^pi e^x cos x dif x$. Integrate the trigonometric factors to obtain two equations. Solve for $I$ and $J$ and check the sign of $I$.]

  #prompt([2.10])[Derive $E_n=e-n E_(n-1)$ for $E_n=integral_0^1 x^n e^x dif x$ and $n>=1$. Find $E_1$, $E_2$ and $E_3$. Justify their ordering directly from the integrands.]
]

