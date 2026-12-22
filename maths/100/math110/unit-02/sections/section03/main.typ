#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": area-change

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Fundamental Differentiation Rules]
  #h2[Linearity of differentiation]

  Two trolleys travel along the same straight rail. Their positions in metres at time $t$ seconds are $p(t)=t^2$ and $q(t)=3t+4$. At two seconds the second trolley is six metres ahead. Is the gap growing or shrinking?

  Write the signed gap as $G(t)=q(t)-p(t)$. Over a time step $h$ the change in this gap is the change in $q$ minus the change in $p$. Dividing by $h != 0$ gives
  $ (G(t+h)-G(t))/h
    =(q(t+h)-q(t))/h-(p(t+h)-p(t))/h. $
  As $h -> 0$, the difference law for limits gives $G'(t)=q'(t)-p'(t)$. This calculation works wherever both velocities exist.

  #example("3.1",title:"Closing the gap",solution:[
    From Section 2, $p'(t)=2t$ and $q'(t)=3$. Thus $G'(2)=3-4=-1$ m/s. Although both trolleys move to the right, the one behind is moving faster. The gap is shrinking at one metre per second at this instant.
  ])[How quickly is the gap changing at $t=2$?]

  #definition("Linearity")[
    If $f$ and $g$ are differentiable at $x$ and $a,b$ are real constants, then
    $ (a f+b g)'(x)=a f'(x)+b g'(x). $
    Choosing $a=b=1$ gives the sum rule. Choosing $b=-1$ and $a=1$ gives the difference rule.
  ]

  #activity([3.1])[The midpoint of the two trolley positions is $M(t)=(p(t)+q(t))/2$. Find its velocity at two seconds. At what time do the two trolleys have the same velocity? Are they together then?]

  #pagebreak(weak:true)
  #h3[Why constants pass through the derivative]

  Let $F(x)=a f(x)+b g(x)$ and keep the coefficients fixed as $x$ changes. Write $Delta f=f(x+h)-f(x)$ and $Delta g=g(x+h)-g(x)$. Expanding the change in $F$ and collecting terms gives
  $ Delta F &= a f(x+h)+b g(x+h)-a f(x)-b g(x) \
            &= a Delta f + b Delta g. $
  For $h != 0$, divide the entire identity by $h$. Then
  $ lim_(h -> 0) (Delta F)/h
    =a lim_(h -> 0) (Delta f)/h+b lim_(h -> 0) (Delta g)/h. $
  Both limits on the right exist by hypothesis. This proves linearity using only the sum and constant multiple laws for limits.

  #h3[Polynomials term by term]

  Apply linearity repeatedly to a finite sum. Section 2 supplied the derivative of each positive integer power. Combining the two results lets us differentiate a polynomial without expanding powers of $x+h$ each time.

  #example("3.2",title:"A polynomial with missing powers",solution:[
    The derivatives of $x^5$, $x^3$ and $x$ are $5x^4$, $3x^2$ and 1. The constant term contributes zero. Keeping each coefficient with its term gives
    $ P'(x)&=2(5x^4)-4(3x^2)+7(1)-0 \
          &=10x^4-12x^2+7. $
    In particular, $P'(1)=10-12+7=5$.
  ])[Find the derivative of $P(x)=2x^5-4x^3+7x-9$ and its tangent slope at 1.]

  #activity([3.2])[Let $R(x)=3-2x+5x^2-x^4$. Find $R'(x)$ and the tangent line at $x=-1$. Which part of your answer would change if the constant 3 were replaced by 30?]

  Linearity applies to a constant multiple such as $5f(x)$. If the multiplier is itself changing, the difference calculation needs an extra term. A changing rectangle makes that term visible.

  #pagebreak(weak:true)
  #h2[The product rule]

  A rectangular display expands as its width $u$ and height $v$ increase. Its original area is $A=u v$. During a short time interval the width increases by $Delta u$ and the height by $Delta v$. Trace the outline of the original display in the diagram.

  #area-change

  The two green strips have areas $v Delta u$ and $u Delta v$. The small orange corner has area $Delta u Delta v$. The exact change is
  $ Delta A=(u+Delta u)(v+Delta v)-u v
     =v Delta u+u Delta v+Delta u Delta v. $

  #example("3.3",title:"Accounting for the corner",solution:[
    The strips contribute $3(0.2)=0.6$ and $5(0.1)=0.5$ square centimetres. The corner contributes $0.2(0.1)=0.02$. The increase is $1.12$ square centimetres. Direct multiplication confirms that $5.2 times 3.1-5 times 3=1.12$.
  ])[A rectangle 5 cm wide and 3 cm high gains 0.2 cm in width and 0.1 cm in height. Find the exact increase in area.]

  #activity([3.3])[Repeat the calculation from the original dimensions with both increases halved. By what factor does the area of each strip change? What about the corner?]

  The picture uses positive changes. The algebraic identity is also valid for signed changes. To turn it into a statement about rates we need to divide by elapsed time and account for all three terms.

  #pagebreak(weak:true)
  #h3[From the area identity to a proof]

  Suppose $u$ and $v$ are differentiable functions of $x$. In the identity on the previous page, use $u=u(x)$, $v=v(x)$ and increments caused by changing the input from $x$ to $x+h$. For $h != 0$,
  $ (Delta (u v))/h
    =v(x) (Delta u)/h+u(x) (Delta v)/h
       +(Delta u)/h Delta v. $

  The first two difference quotients tend to $u'(x)$ and $v'(x)$. The last term is a product. Its first factor tends to the finite number $u'(x)$. Its second factor $Delta v$ tends to zero because differentiability implies continuity. The corner therefore contributes zero to the limiting rate, although its area mattered for the finite change.

  #definition("Product rule")[
    If $u$ and $v$ are differentiable at $x$, then
    $ (u v)'(x)=u'(x)v(x)+u(x)v'(x). $
    Differentiate one factor at a time and keep the other factor unchanged. Add the two contributions.
  ]

  #example("3.4",title:"Two contributions to a rate",solution:[
    The changing width contributes $0.2 times 3=0.6$ square centimetres per second. The changing height contributes $5 times 0.1=0.5$ in the same units. Hence
    $ A'=u'v+u v'=0.6+0.5=1.1 $
    square centimetres per second. The product $u'v'$ alone would have units of square centimetres per second squared.
  ])[At one instant the display measures 5 cm by 3 cm. Its width and height grow at 0.2 cm/s and 0.1 cm/s respectively. How fast is its area increasing?]

  #activity([3.4])[The width of a 6 cm by 4 cm rectangle grows at 0.3 cm/s. At what rate must its height change for the instantaneous area rate to be zero? Does this force the area to remain constant afterwards?]

  #pagebreak(weak:true)
  #h3[Products of several functions]

  As a quick check, differentiate $x dot x$. The product rule gives $1 dot x+x dot 1=2x$, in agreement with the derivative of $x^2$. Multiplying the two derivatives would give 1, which fails this simple check.

  For three differentiable functions, treat the first two as a single factor and apply the rule twice.
  $ (u v w)' &= (u v)'w+(u v)w' \
              &= (u'v+u v')w+u v w' \
              &= u'v w+u v'w+u v w'. $
  There is one term for each choice of the factor to differentiate. This pattern extends to any finite number of differentiable factors by adding one factor at a time.

  #example("3.5",title:"Using a zero to simplify a product",solution:[
    With $F(x)=(x-1)(x+2)(x^2+1)$, we obtain
    $ F'(x)&=(x+2)(x^2+1) \
      &quad +(x-1)(x^2+1) \
      &quad +(x-1)(x+2)(2x). $
    At 1 the last two terms vanish. The first gives $F'(1)=3 times 2=6$. Although $F(1)=0$, its graph has a non-zero slope there.
  ])[Find the slope of $F(x)=(x-1)(x+2)(x^2+1)$ at 1 without expanding the polynomial.]

  #activity([3.5])[Find the slope at 1 of $G(x)=(x-1)(x-1)(x+2)$. Explain why every term in the derivative vanishes there. What is the tangent line?]

  #panel([Choosing a form])[
    When one factor vanishes at a point of interest, a factored expression often saves work. When several terms cancel on expansion, a shorter polynomial may be easier. For instance, $(x+1)(x-1)=x^2-1$ immediately gives the derivative $2x$.
  ]

  #pagebreak(weak:true)
  #h2[The reciprocal rule]

  The reciprocal function from Section 2 was $1/x$. What changes when the denominator is a function $v(x)$? Start with the domain. At the point of interest $v(x)$ must be non-zero. Assume also that $v$ is differentiable there.

  Since $v$ is continuous at $x$, for sufficiently small $h$ we have $abs(v(x+h)-v(x))<abs(v(x))/2$. Thus $v(x+h)$ stays away from zero as well. We may now combine the two fractions in the difference quotient.
  $ (1/v(x+h)-1/v(x))/h
     &= (v(x)-v(x+h))/(h v(x+h)v(x)) \
     &= -1/(v(x+h)v(x)) dot (v(x+h)-v(x))/h. $
  The first factor tends to $-1/v(x)^2$ by continuity and the second tends to $v'(x)$. Taking the limit gives the following rule.

  #definition("Reciprocal rule")[
    If $v$ is differentiable at $x$ and $v(x) != 0$, then
    $ dif/(dif x) (1/v(x)) = -(v'(x))/(v(x)^2). $
  ]

  #example("3.6",title:"A denominator with two zeros",solution:[
    Put $v(x)=x^2-4$. The excluded inputs are $-2$ and 2. Since $v'(x)=2x$, the derivative is
    $ F'(x)=-(2x)/(x^2-4)^2 quad (x != plus.minus 2). $
    At 1 the slope is $-2/9$. The squared denominator is positive wherever defined, so the sign of the slope here comes from $-2x$.
  ])[Differentiate $F(x)=1/(x^2-4)$ and find the slope at 1. State the domain.]

  #activity([3.6])[Apply the reciprocal rule to $1/x^4$. Simplify to a single negative power and compare with Section 2. Then differentiate $1/(x^4+1)$ and explain the difference in domains.]

  #pagebreak(weak:true)
  #h2[The quotient rule]

  A quotient can be treated as a product with a reciprocal. Suppose $u$ and $v$ are differentiable at $x$ and $v(x) != 0$. To make the calculation easier to read, write $u$ for $u(x)$ and $v$ for $v(x)$. Use the product rule first and the reciprocal rule second.
  $ (u/v)' &= (u dot 1/v)' \
           &= u' dot 1/v + u dot (-v'/v^2) \
           &= (u'v-u v')/v^2. $

  #definition("Quotient rule")[
    At every input where both derivatives exist and $v(x) != 0$,
    $ (u/v)'(x)=(u'(x)v(x)-u(x)v'(x))/(v(x)^2). $
    The term containing the derivative of the numerator comes first. Reversing the subtraction changes the sign.
  ]

  #example("3.7",title:"Keeping the signs under control",solution:[
    The numerator $u=x^2+1$ gives $u'=2x$. The denominator $v=x-2$ gives $v'=1$. Therefore
    $ F'(x)&=((2x)(x-2)-(x^2+1)(1))/(x-2)^2 \
            &=(x^2-4x-1)/(x-2)^2. $
    At zero we obtain $F'(0)=-1/4$. Keep the brackets around $x^2+1$ until the minus sign has been distributed.
  ])[Differentiate $F(x)=(x^2+1)/(x-2)$ for $x != 2$ and find $F'(0)$.]

  #activity([3.7])[Find the derivative of $(3x-1)/(x+2)$ and its domain. Is the derivative ever negative? Check your result by rewriting the original function as $3-7/(x+2)$.]

  #pagebreak(weak:true)
  #h3[Choosing an efficient calculation]

  A useful check is to put $u=v$ in the rule. Wherever the ratio is defined it equals 1, so the derivative should be zero. The two terms in the numerator cancel exactly.

  Before differentiating a rational expression, look for a common factor or a useful division. These operations can reduce the number of terms and give an independent check on a longer calculation.

  #example("3.8",title:"A shorter route to the derivative",solution:[
    Polynomial division gives
    $ (x^2+1)/(x-2)=x+2+5/(x-2) quad (x != 2). $
    The first two terms have combined derivative 1. The reciprocal rule gives
    $ F'(x)=1-5/(x-2)^2. $
    With a common denominator the numerator becomes $(x-2)^2-5=x^2-4x-1$, agreeing with Example 3.7. At zero the shorter expression gives $1-5/4=-1/4$.
  ])[Check Example 3.7 using polynomial division.]

  #h3[What survives cancellation?]

  Consider $H(x)=(x^2-1)/(x-1)$. For $x != 1$ the rule simplifies to $x+1$. Thus $H'(x)=1$ at every point of the original domain. At 1 there is no $H(1)$ from which to construct a difference quotient.

  The continuous extension $K(x)=x+1$ for every real $x$ does have $K'(1)=1$. The distinction matters whenever an algebraic simplification makes an excluded input look available again.

  #activity([3.8])[Simplify $R(x)=(x^3-4x)/x$ and differentiate on its original domain. What value would extend $R$ continuously at zero? Does the extended function have a derivative there?]

  #panel([An independent check])[
    If two answers look different, compare their domains and put them over a common denominator. A mismatch at one input disproves an identity. A single match cannot establish it.
  ]

  #pagebreak(weak:true)
  #h2[The power rule]

  Section 2 derived the formula for positive integer powers by factoring a difference of powers. The product rule now gives another proof and explains the coefficient in terms of the number of factors.

  #h3[Positive and negative integer exponents]

  For $n=1$ the derivative of $x$ is 1. Suppose the derivative of $x^n$ is $n x^(n-1)$ for a positive integer $n$. Applying the product rule to $x^n dot x$ gives
  $ dif/(dif x) x^(n+1)
     =n x^(n-1) dot x+x^n dot 1=(n+1)x^n. $
  This proves the rule for all positive integers by induction. Equivalently, in a product of $n$ copies of $x$, each term of the derivative contains one factor 1 and $n-1$ unchanged copies of $x$.

  For negative powers write $x^(-n)=1/x^n$ with $n$ a positive integer. On $x != 0$, the reciprocal rule yields
  $ dif/(dif x) x^(-n)=-(n x^(n-1))/(x^(2n))=-n x^(-n-1). $
  The exponent zero is covered by the constant function 1 wherever $x^0$ is defined. There is no need to evaluate a negative power at zero to differentiate a constant.

  #example("3.9",title:"Several powers in one expression",solution:[
    First write $P(x)=2x^3-5x^(-2)+7x^(-1)$. Applying the rule term by term,
    $ P'(x)=6x^2+10x^(-3)-7x^(-2). $
    At $x=-1$ this gives $6-10-7=-11$. Negative integer powers allow negative inputs, but zero remains excluded.
  ])[Differentiate $P(x)=2x^3-5/x^2+7/x$ and evaluate its derivative at $-1$.]

  #activity([3.9])[For $x != 0$ differentiate $(x^5-2x^2+1)/x^3$ by splitting it into powers. Check your answer using the quotient rule.]

  #pagebreak(weak:true)
  #h3[Why the rule extends to rational powers]

  Start with the cube root. Fix $x != 0$ and write $u=root(3,x+h)$ and $v=root(3,x)$. Then $h=u^3-v^3$. Factoring this difference gives
  $ (u-v)/h=(u-v)/((u-v)(u^2+u v+v^2))
       =1/(u^2+u v+v^2). $
  As $h -> 0$, continuity of the cube root gives $u -> v$. The quotient therefore approaches $1/(3v^2)=1/(3x^(2/3))$. The factor 3 comes from three equal terms in the limiting denominator.

  #example("3.10",title:"A fractional exponent",solution:[
    Keep the same $u$ and $v$. Now the numerator is $u^2-v^2$, so
    $ (u^2-v^2)/(u^3-v^3)
      =((u-v)(u+v))/((u-v)(u^2+u v+v^2))
      =(u+v)/(u^2+u v+v^2). $
    The limit is $2v/(3v^2)=2/(3v)=2/3 x^(-1/3)$. At $x=-8$ the cube root is $-2$, giving slope $-1/3$.
  ])[Find the derivative of $x^(2/3)$ for $x != 0$ and evaluate it at $-8$.]

  #h3[The general calculation]

  Let $r=p/q$ be in lowest terms with $p$ a non-zero integer and $q$ a positive integer. First take $x>0$. Write $u=root(q,x+h)$ and $v=root(q,x)$. Since $h != 0$ we have $u != v$. Dividing both differences by $u-v$ gives
  $ ((x+h)^r-x^r)/h=(u^p-v^p)/(u^q-v^q)
      = ((u^p-v^p)/(u-v))/((u^q-v^q)/(u-v)). $
  As $u -> v$, the two inner quotients approach the integer-power derivatives at $v$. Since $v != 0$, the denominator limit is non-zero. We obtain
  $ (p v^(p-1))/(q v^(q-1))=p/q v^(p-q)=r x^(r-1). $
  For odd $q$ the argument also works at negative $x$, using real odd roots.

  #pagebreak(weak:true)
  #h3[Deciding where a formula applies]

  Write each exponent in lowest terms first. For example, $2/6=1/3$. Using a sixth root prematurely would lose negative inputs where the real cube root exists. Throughout this section $x^(p/q)$ means $(root(q,x))^p$ for the reduced fraction.

  #definition("Power rule for non-zero rational exponents")[
    For $r=p/q$ in lowest terms, $q>0$,
    $ dif/(dif x) x^r=r x^(r-1) $
    at every positive input. For odd $q$ this also holds for negative inputs. Examine zero separately using the definition.
  ]

  At zero, negative powers are undefined. For $r>0$ the function has value zero, so the difference quotient is $h^r/h$. Its magnitude is $abs(h)^(r-1)$ for allowed non-zero increments.

  - If $r>1$, this magnitude tends to zero.
  - If $r=1$, the quotient is 1.
  - If $0<r<1$, the magnitude grows without bound.

  When $q$ is even, zero is an endpoint for positive $r$. Only a right-hand derivative can be considered there.

  #example("3.11",title:"Three behaviours at zero",solution:[
    For $x^(4/3)$ both signs of $h$ are allowed. The quotient has magnitude $abs(h)^(1/3)$, so the derivative at zero is 0. For $x^(2/3)$ the magnitude is $abs(h)^(-1/3)$, so there is no finite derivative. For $x^(3/2)$ only positive $h$ are allowed and $h^(1/2) -> 0$. The right-hand derivative is 0.
  ])[Compare $x^(4/3)$, $x^(2/3)$ and $x^(3/2)$ at zero.]

  #activity([3.10])[Differentiate $x^(5/3)$, $x^(-1/2)$ and $x^(5/2)$ at positive inputs. For each, decide what happens at negative inputs and at zero. Distinguish a right-hand derivative from a two-sided derivative.]

  The proof used integer powers to represent a rational exponent. A general real exponent such as $sqrt(2)$ requires another argument. Later we will use the representation $x^r=exp(r ln x)$ for $x>0$.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 3]

  For differentiable functions $u,v$ and constants $a,b$, the following rules apply at inputs where the expressions are defined.

  #align(center,table(columns:(40mm,85mm),stroke:none,inset:5pt,
    fill:(x,y)=>if calc.even(y) {rgb("#E4EFF9")},
    [Linearity],[$(a u+b v)'=a u'+b v'$],
    [Product],[$(u v)'=u'v+u v'$],
    [Reciprocal],[$(1/v)'=-v'/v^2$, with $v != 0$],
    [Quotient],[$(u/v)'=(u'v-u v')/v^2$, with $v != 0$],
    [Rational power],[$(x^r)'=r x^(r-1)$ on the domains discussed in Section 3.5.]))

  #h2(numbered:false)[Exercises for Section 3]

  State the domain of each derivative. Keep excluded inputs visible when simplifying.

  #prompt([3.1])[Differentiate $P(x)=4x^5-3x^2+2x-7$ and find its tangent line at $x=1$.]

  #prompt([3.2])[Differentiate $(x^2+2)(3x-1)$ by the product rule and by expansion. Reconcile your answers.]

  #prompt([3.3])[A rectangle is 8 m long and 5 m wide. Its length increases at 0.4 m/s and its width decreases at 0.3 m/s. Find the instantaneous rate of change of its area.]

  #prompt([3.4])[For $F(x)=(x-2)(x+1)(x^2+4)$, find $F'(2)$ without expanding. Explain which terms vanish.]

  #prompt([3.5])[Find the derivative of $1/(x^2-3x)$ and identify every input where the tangent is horizontal.]

  #prompt([3.6])[Differentiate $(2x^2+3)/(x-1)$ using the quotient rule. Check by polynomial division.]

  #prompt([3.7])[Let $H(x)=(x^2-9)/(x-3)$. Does $H'(3)$ exist? Find the derivative of the continuous extension at 3.]

  #prompt([3.8])[Differentiate $2/x^3-5/x+sqrt(x)$ and evaluate the result at 1.]

  #prompt([3.9])[For $y=x^(5/3)$, find the tangent at $x=-8$. Determine the derivative at zero directly.]

  #prompt([3.10])[A student writes $(u v)'=u'v'$. Use $u(x)=x^2$ and $v(x)=1/x$ to test the claim. Explain why a single matching slope, if found, would be inconclusive.]
]
