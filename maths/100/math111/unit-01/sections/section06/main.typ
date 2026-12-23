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
  #h1(new-page:false)[Integration by Substitution]
  #h2[Reversing the chain rule]

  Imagine that a colleague has written down the derivative $2x cos(x^2)$ but erased the original function. The cosine suggests that a sine was involved. The square tells us what went inside the sine. What role does the factor $2x$ play?

  Give the intermediate quantity a name. Set $u=x^2$ and $y=sin u$. The value of $y$ depends on $x$ through $u$. The chain rule from MATH110 gives
  $ (dif y)/(dif x)=(dif y)/(dif u) (dif u)/(dif x)=cos u dot 2x. $
  Substituting $x^2$ for $u$ recovers the entire expression. We have therefore found the family
  $ integral 2x cos(x^2) dif x=sin(x^2)+C. $

  #example("6.1",title:"Recognising the inner derivative",solution:[
    The expression raised to the fourth power is $u=1+x^3$. Its derivative is $3x^2$, exactly the factor outside the power. We need a function of $u$ whose derivative is $u^4$. Choose $u^5/5$ and restore the original input:
    $ F(x)=(1+x^3)^5/5. $
    Differentiation gives $1/5 dot 5(1+x^3)^4 dot 3x^2$. The last factor comes from differentiating the inside.
  ])[Find one antiderivative of $3x^2(1+x^3)^4$ without expanding the fourth power.]

  #activity([6.1])[Find one antiderivative of $4x^3 cos(2+x^4)$. Identify the intermediate variable and check your result. What would go wrong if the factor $4x^3$ were missing from the question?]

  This technique is called *integration by substitution*. Naming an intermediate quantity helps us recognise a familiar derivative even when its argument is complicated.

  #pagebreak(weak:true)
  #h3[Where does the scale factor go?]

  Compare the two shaded regions below. Each point on the first horizontal axis is paired with a point on the second by $u=2x$. Trace the two orange strips. How have their widths and heights changed?

  #pair("original","scaled",[Original coordinate],[New coordinate])

  #example("6.2",title:"One strip in two coordinate systems",solution:[
    The original strip extends from 0.25 to 0.5. Its end heights are 3 and 4. The new strip extends from 0.5 to 1 with heights 1.5 and 2. The trapezium areas are
    $ 0.25 (3+4)/2=0.875, quad 0.5 (1.5+2)/2=0.875. $
    The width doubles and each height halves. These changes compensate on every strip, so the complete regions have equal areas.
  ])[Calculate the orange area in each diagram. Why does the same reasoning apply to all four strips?]

  #activity([6.2])[Find the area of each whole trapezium. Now imagine using the height $1+2x$ on the original interval instead. By what factor would you need to multiply the area on the right to recover this new area on the left?]

  For $u=2x$ the width relation $Delta u=2 Delta x$ is exact. With $u=x^2$, a step $h$ gives $Delta u=2x h+h^2$. The derivative describes the local scale as $h$ tends to zero. To justify the general method we turn to the chain rule.

  #pagebreak(weak:true)
  #h2[Mathematical justification of substitution]

  Suppose $g$ is differentiable on an open interval $I$ and its values lie in an open interval $J$. Let $F$ be an antiderivative of $f$ on $J$. At any $x$ in $I$, the chain rule gives
  $ dif/(dif x) F(g(x))=F'(g(x))g'(x)=f(g(x))g'(x). $
  This calculation proves that $F(g(x))$ is one antiderivative. The result of Section 4 tells us that adding a constant gives every antiderivative on $I$.

  #panel([Substitution for an indefinite integral])[
    If $F'=f$ and $u=g(x)$ under the conditions above, then
    $ integral f(g(x))g'(x) dif x=F(g(x))+C. $
    You may first find $integral f(u) dif u=F(u)+C$ and then replace $u$ by $g(x)$.
  ]

  #example("6.3",title:"A derivative that vanishes",solution:[
    Take $g(x)=x^2$ and $f(u)=e^u$. Since $F(u)=e^u$ is a primitive, the formula gives
    $ integral 2x e^(x^2) dif x=e^(x^2)+C. $
    At $x=0$ the chain rule gives $e^0 dot 0=0$, exactly the value of the integrand. The proof required no division by $2x$.
  ])[Does the substitution $u=x^2$ work for $2x e^(x^2)$ on the whole real line, including zero?]

  #activity([6.3])[Use $g(x)=x^3$ and $f(u)=1/(1+u^2)$ to construct a composite integrand and its antiderivative. Check the derivative at zero. Which formula from Section 4 did you use?]

  Notice that the proof never asked us to solve $u=g(x)$ for $x$. Different inputs may give the same value of $u$.

  #pagebreak(weak:true)
  #h3[What the differentials mean]

  The notation $dif u=g'(x) dif x$ records how the differential of the intermediate variable depends on the input. In an integral it is a convenient instruction to replace the entire product $g'(x) dif x$ by $dif u$. The identity we just proved explains why this works.

  #example("6.4",title:"A missing constant",solution:[
    Set $u=1+x^2$. Then $dif u=2x dif x$. Write the existing factor as $x dif x=1/2(2x dif x)$. Hence
    $ integral x sqrt(1+x^2) dif x
      &= 1/2 integral u^(1/2) dif u \
      &= 1/2 dot 2/3 u^(3/2)+C \
      &= 1/3 (1+x^2)^(3/2)+C. $
    The derivative contains the coefficient $1/3 dot 3/2 dot 2=1$, as required.
  ])[Find $integral x sqrt(1+x^2) dif x$. Account for the factor of two.]

  #activity([6.4])[A student writes $u=x^2$, then $dif x=(dif u)/(2x)$, and finally $integral e^(x^2) dif x=1/(2x) integral e^u dif u$. Identify two difficulties. Differentiate the proposed answer $e^(x^2)/(2x)$ for $x>0$ to see the error.]

  The symbols in a derivative often suggest useful algebra. Treating them as ordinary numbers can hide a division by zero or a dependence between variables. Here $x$ changes as $u$ changes. Even on the positive half-line the factor $1/(2x)$ cannot be pulled outside as a constant.

  #panel([A practical test])[
    After the change, read your new integral aloud. Can you specify every varying quantity using the new variable alone? If an unexplained $x$ remains in an integral with respect to $u$, pause before integrating.
  ]

  #pagebreak(weak:true)
  #h2[Indefinite integration by substitution]

  A useful choice of $u$ turns the original problem into one you already know how to solve. Start by circling a repeated expression, a denominator or the input to a familiar function. Write its derivative beside it. Compare that derivative with the factors still available.

  #example("6.5",title:"A logarithm in disguise",solution:[
    The denominator suggests $u=x^2+4x+5$. Its derivative is $2x+4$, twice the numerator. Hence
    $ integral (x+2)/(x^2+4x+5) dif x
      &= 1/2 integral 1/u dif u \
      &= 1/2 ln abs(u)+C. $
    Completing the square gives $u=(x+2)^2+1>0$. We may therefore write the answer on the whole real line as
    $ 1/2 ln(x^2+4x+5)+C. $
    Differentiating the logarithm returns the derivative of its argument divided by the argument. The factor $1/2$ restores the original numerator.
  ])[Find the family of antiderivatives of $(x+2)/(x^2+4x+5)$. Decide whether absolute value signs are needed in the final answer.]

  #activity([6.5])[Find $integral (3x^2)/(x^3-8) dif x$. Identify the intervals on which your answer applies. Why would writing $ln(x^3-8)$ alone lose part of the domain?]

  #h3[The reciprocal exception returns]

  The power rule for $u^p$ needs $p!=-1$. In this example the new power was exactly $-1$, so the logarithmic rule was essential. When an answer contains a logarithm, check both its domain and the coefficient of its derivative.

  #pagebreak(weak:true)
  #h3[Rewriting a leftover factor]

  Sometimes the factor beside the inner function looks almost right. Before abandoning a promising substitution, check whether a remaining power of $x$ can be expressed in terms of $u$.

  #example("6.6",title:"Saving part of a power for the differential",solution:[
    Choose $u=1+x^2$. Since $dif u=2x dif x$, reserve one factor $x$ for the differential. Split $x^3 dif x$ into $x^2(x dif x)$. The first factor is $u-1$ and the second is $1/2 dif u$. Thus
    $ integral x^3 sqrt(1+x^2) dif x
      &= 1/2 integral (u-1)u^(1/2) dif u \
      &= 1/2 integral (u^(3/2)-u^(1/2)) dif u \
      &= 1/5 u^(5/2)-1/3 u^(3/2)+C. $
    Restore the original variable to obtain
    $ 1/5 (1+x^2)^(5/2)-1/3 (1+x^2)^(3/2)+C. $
  ])[Find $integral x^3 sqrt(1+x^2) dif x$. What becomes of the two extra factors of $x$?]

  Check the answer by differentiation. Both terms have a common factor:
  $ x(1+x^2)^(3/2)-x(1+x^2)^(1/2)
    = x sqrt(1+x^2)((1+x^2)-1). $
  The last bracket is $x^2$, giving back the original integrand.

  #activity([6.6])[Use the same substitution to evaluate $integral x^3/(1+x^2) dif x$. Simplify $(u-1)/u$ before integrating. A colleague obtains $x^2/2-1/2 ln(1+x^2)+C$. Explain any apparent difference between the two answers.]

  #pagebreak(weak:true)
  #h2[Definite integration by substitution]

  With a definite integral, each limit is a value of the variable of integration. If the variable changes, the labels on the endpoints must change with it.

  #panel([Substitution with limits])[
    Suppose $g$ is continuously differentiable on $[a,b]$ and $f$ is continuous on an interval containing every value taken by $g$. Then
    $ integral_a^b f(g(x))g'(x) dif x
        = integral_(g(a))^(g(b)) f(u) dif u. $
  ]

  To prove this identity, choose a primitive $F$ of $f$, which exists by Part 1 of the Fundamental Theorem. The chain rule makes $F(g(x))$ a primitive of the original integrand. By Part 2 the left side is $F(g(b))-F(g(a))$. Applying Part 2 to the right side gives precisely the same difference.

  #example("6.7",title:"Changing the labels on the endpoints",solution:[
    Let $u=1+x^2$, so $dif u=2x dif x$. At $x=0$ the new coordinate is 1. At $x=2$ it is 5. Hence
    $ integral_0^2 2x/(1+x^2) dif x
      = integral_1^5 1/u dif u=[ln u]_1^5=ln 5. $
    Alternatively, first find the primitive $ln(1+x^2)$ in the original variable. Then use the original limits 0 and 2. Both routes give $ln 5-ln 1$.
  ])[Evaluate $integral_0^2 2x/(1+x^2) dif x$ by changing the limits. Check by returning to $x$ before evaluation.]

  #activity([6.7])[Evaluate $integral_1^2 2x(1+x^2)^2 dif x$ by both routes. A student writes $integral_1^2 u^2 dif u$. Which two original positions do these new limits actually represent on the non-negative half-line?]

  #pagebreak(weak:true)
  #h3[When the new coordinate runs backwards]

  Suppose $u=5-2x$. As $x$ runs from 0 to 2, the value of $u$ falls from 5 to 1. Write these limits in the order in which you reach them. A negative sign also enters through the derivative. Keep track of the two changes separately.

  #example("6.8",title:"Two signs with different origins",solution:[
    Put $u=5-2x$. Since $dif u=-2 dif x$, we have
    $ integral_0^2 sqrt(5-2x) dif x
      &= -1/2 integral_5^1 sqrt(u) dif u \
      &= 1/2 integral_1^5 sqrt(u) dif u \
      &= 1/3 (5sqrt(5)-1). $
    The first minus sign comes from the derivative. Reversing the new limits supplies a second minus sign. The result is about 3.39, between the rectangle bounds 2 and $2sqrt(5)$.
  ])[Evaluate the integral of $sqrt(5-2x)$ from 0 to 2. Check the sign and size of the result.]

  #activity([6.8])[Use $u=cos x$ to evaluate $integral_0^(pi/2) sin x e^(cos x) dif x$. Write the new limits before rearranging them. Check the answer by comparing the integrand with $sin x$ and $e sin x$.]

  #panel([Choose one route])[
    With transformed limits, finish in $u$. With the original limits, first return to an antiderivative in $x$. A definite integral gives a number here. Any constant in the primitive cancels on subtraction.
  ]

  #pagebreak(weak:true)
  #h3[What if the direction changes halfway?]

  Take $u=x^2$ on $[-1,1]$. The new coordinate starts at 1, falls to 0 and rises to 1 again. Should equal transformed limits worry us?

  #pair("turn","signed",[The path of the new coordinate],[The original signed contributions])

  #example("6.9",title:"Returning to the same endpoint",solution:[
    With $u=x^2$ and $dif u=2x dif x$, the integral becomes $integral_1^1 (1+u) dif u=0$. To see what happened, split at $x=0$:
    $ integral_1^0 (1+u) dif u=-3/2, quad
      integral_0^1 (1+u) dif u=3/2. $
    The left half contributes negatively because $2x<0$ there. The right half restores exactly the same amount. The original integrand is odd, confirming the result independently.
  ])[Evaluate $integral_(-1)^1 2x(1+x^2) dif x$ and explain the answer graphically.]

  #activity([6.9])[Replace $2x$ by $2abs(x)$ in Example 6.9. Evaluate by splitting at zero. Why does using the same transformed limits 1 and 1 in a single integral of $1+u$ now give the wrong answer?]

  The substitution formula proved in Section 6.4 does not require $g$ to be one-to-one. It requires the signed factor $g'(x)$ in the product. When you solve for $x$ in terms of $u$ instead, a choice between branches such as $x=sqrt(u)$ and $x=-sqrt(u)$ may become necessary.


  #pagebreak(weak:true)
  #h2[Recognising substitution patterns]

  The same inner expression can lead to very different primitives. Cover the last column of the table and try to predict each answer by setting $u=g(x)$. Each entry gives one primitive on an interval where the expressions are defined.

  #readings(3,[Original integrand],[In $u$, with $dif u$],[Primitive in $x$],
    [$g'(x)(g(x))^4$],[$u^4$],[$(g(x))^5/5$],
    [$g'(x)e^(g(x))$],[$e^u$],[$e^(g(x))$],
    [$g'(x)/g(x)$],[$1/u$],[$ln abs(g(x))$],
    [$g'(x)cos(g(x))$],[$cos u$],[$sin(g(x))$],
    [$g'(x)/(1+(g(x))^2)$],[$1/(1+u^2)$],[$arctan(g(x))$])

  #example("6.10",title:"A trigonometric input to an exponential",solution:[
    The exponent $sin x$ has derivative $cos x$, which appears outside the exponential. Set $u=sin x$. Then
    $ integral 3cos x e^(sin x) dif x
      =3 integral e^u dif u=3e^(sin x)+C. $
    Choosing $u=cos x$ would introduce $-sin x dif x$, leaving the original exponential and an unmatched factor. Inspecting the derivative first saves work.
  ])[Which of $sin x$ and $cos x$ makes a more useful intermediate variable in $integral 3cos x e^(sin x) dif x$? Evaluate the integral.]

  #activity([6.10])[Use $u=sin x$ in each of these integrals:
    $ integral (cos x)/(2+sin x) dif x, quad
      integral (cos x)/(1+sin^2 x) dif x. $
    Explain why the first leads to a logarithm and the second to an inverse tangent. Check both derivatives.]

  #pagebreak(weak:true)
  #h3[Choosing between two plausible routes]

  Sometimes two substitutions work. A good way to compare them is to write just the first transformed line for each. Which gives a familiar integral with fewer further steps?

  #example("6.11",title:"A logarithm inside another logarithm",solution:[
    First try $u=ln x$. Since $dif u=1/x dif x$, we obtain
    $ integral 1/(x(1+ln x)) dif x=integral 1/(1+u) dif u. $
    This is already simpler. If instead we choose $v=1+ln x$, the derivative is unchanged and the integral immediately becomes
    $ integral 1/v dif v=ln abs(v)+C=ln abs(1+ln x)+C. $
    Both routes work. The original logarithm needs $x>0$ and the denominator vanishes when $ln x=-1$. The answer holds separately on $(0,e^(-1))$ and $(e^(-1),infinity)$.
  ])[Compare two substitutions for $integral 1/(x(1+ln x)) dif x$. Find the family and specify its intervals.]

  #activity([6.11])[For $integral x/(1+x^4) dif x$, compare $u=1+x^4$ with $v=x^2$. Write the differential of each, choose the more efficient route and verify your result by differentiation.]

  #h3[When the pattern fails]

  Compare $2x cos(x^2)$ with $cos(x^2)$. The same inner expression is visible in both, but only the first supplies its derivative. Differentiating $sin(x^2)$ checks this immediately. A failed choice tells you that this particular shortcut has failed. It does not decide whether some other method will succeed.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 6]

  Substitution reverses the chain rule. Once you can identify a function $g$ and its derivative in the same product, you can often replace a complicated integral by a familiar one.

  #panel([The two forms])[
    If $F'=f$, the chain rule gives
    $ integral f(g(x))g'(x) dif x=F(g(x))+C. $
    For continuous $f$ on the range of a continuously differentiable $g$ on $[a,b]$, the Fundamental Theorem gives
    $ integral_a^b f(g(x))g'(x) dif x
       =integral_(g(a))^(g(b)) f(u) dif u. $
  ]

  *Working through a substitution*

  + Identify an inner expression and calculate its derivative before committing to the choice.
  + Group the factors supplying $dif u$. Keep track of constants and signs. Rewrite any remaining variable factors in terms of $u$.
  + For an indefinite integral, return to the original variable and include the constant on each relevant interval.
  + For a definite integral, transform both limits in their original order or return to the original variable before applying the original limits.

  *Checking the answer*

  Differentiate a proposed primitive. For definite integrals check the sign, estimate the size or use symmetry. Repeated endpoint values can be correct when the new coordinate changes direction and the signed contributions cancel.

  *Looking ahead*

  In Section 7 we shall use these integration tools to distinguish geometric area from net change, calculate average values and connect those averages to individual values of a continuous function.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 6]

  #prompt([6.1])[Differentiate $(2+x^3)^6$ and use the result to evaluate $integral x^2(2+x^3)^5 dif x$. Explain the numerical factor in your answer.]

  #prompt([6.2])[Evaluate $integral (4x-2)e^(x^2-x) dif x$. A student proposes $(4x-2)e^(x^2-x)/(2x-1)$ as a primitive. Simplify the expression and explain what happens at $x=1/2$.]

  #prompt([6.3])[Find the family of antiderivatives of $(2x+1)/(x^2+x-2)$. State the intervals on which your answer holds. How many independent constants are possible on the full domain?]

  #prompt([6.4])[For $x>0$, evaluate $integral 1/(sqrt(x)(1+x)) dif x$ by setting $u=sqrt(x)$. Verify your answer by differentiation.]

  #prompt([6.5])[Use $u=1+x^2$ to evaluate $integral_0^1 x^3/(1+x^2) dif x$. Check the result against the integral of $x^3$ over the same interval.]

  #prompt([6.6])[Evaluate $integral_0^(pi/2) sin x cos^4 x dif x$. Show where each change of sign occurs.]

  #prompt([6.7])[The function $f$ is continuous on $[1,5]$ and $integral_1^5 f(u) dif u=12$. Find $integral_0^2 x f(1+x^2) dif x$ and $integral_2^0 x f(1+x^2) dif x$ without finding $f$.]

  #prompt([6.8])[Calculate $integral_(-2)^1 2x e^(x^2) dif x$ twice, first in one step and then by splitting at zero. Explain why the answer is negative even though the exponential is positive.]

  #prompt([6.9])[A sensor reports a flow of $r(t)=6t/(1+t^2)$ L/min, where $t$ is the numerical time in minutes. Find the volume delivered from minute 0 to minute 2. If the tank initially holds 10 litres and there is no outflow, find the final volume.]

  #prompt([6.10])[A student writes $integral_(-1)^1 sqrt(x^2) dif x=integral_(-1)^1 x dif x=0$. Correct the first equality and evaluate the integral. Then explain how the same sign issue affects solving $u=x^2$ for $x$.]
]

