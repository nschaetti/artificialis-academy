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
  #h1(new-page:false)[Integration of Rational Functions]
  #h2[Understanding rational integrands]

  In the last section, integrating $x arctan x$ by parts left us with $x^2/(1+x^2)$. A short division turned that fraction into $1-1/(1+x^2)$. What can we do when the fraction left after division still has a complicated denominator?

  A *rational function* has the form $P(x)/Q(x)$, where $P$ and $Q$ are polynomials and $Q$ is not the zero polynomial. Start by marking every real zero of $Q$. Then compare the degrees, the highest powers with non-zero coefficients.

  #readings(3,[Fraction],[Classification],[First step],
    [$(3x+5)/(x^2-1)$],[Proper],[Factor the denominator],
    [$x^2/(1+x^2)$],[Improper],[Divide],
    [$(x^3+1)/(x-2)$],[Improper],[Divide])

  A proper fraction has numerator degree strictly less than denominator degree. Equality already calls for division. Here “improper” describes the degrees. Improper *integrals*, studied in Section 5, concern unbounded intervals or singularities.

  #example("3.1",title:"Separating the polynomial part",solution:[
    The first quotient term is $x$. Subtracting $x(x^2-1)$ leaves $2x^2+3x+3$. Subtract $2(x^2-1)$ to leave $3x+5$. Thus
    $ (x^3+2x^2+2x+3)/(x^2-1)=x+2+(3x+5)/(x^2-1). $
    We stop because the remainder has degree 1. The excluded inputs are $-1$ and 1.
  ])[Divide $x^3+2x^2+2x+3$ by $x^2-1$ and state the original domain.]

  #activity([3.1])[Divide $2x^3-x^2+3$ by $x^2+1$. Check by multiplying back. Is there any excluded real input?]

  #pagebreak(weak:true)
  #h3[Recording the domain before cancellation]

  A factor can disappear from the formula during simplification. The original restriction remains part of the question. This matters for both families of primitives and definite integrals.

  #example("3.2",title:"A missing point and a vertical asymptote",solution:[
    The denominator factors as $(x-1)(x+2)$, so exclude 1 and $-2$. Now cancel the common factor:
    $ (x^2-1)/(x^2+x-2)
      =((x-1)(x+1))/((x-1)(x+2))
      =(x+1)/(x+2)=1-1/(x+2). $
    At 1 the simplified expression gives $2/3$, the limiting value at the hole. Near $-2$ the reciprocal is unbounded. On each interval of the original domain the family is
    $ x-ln abs(x+2)+C. $
    The intervals are $(-infinity,-2)$, $(-2,1)$ and $(1,infinity)$. Each can have its own constant.
  ])[Find all primitives of $(x^2-1)/(x^2+x-2)$. What is different about the two excluded inputs?]

  #activity([3.2])[Fill the hole at 1 with the limiting value. How many independent constants remain for the extended function? Evaluate its integral over $[0,2]$. Why would filling a single point at $-2$ fail to remove the other difficulty?]

  #panel([Preparing a rational integral])[
    Mark the original exclusions. Cancel common factors where allowed. Divide if necessary. The division identity $P=S Q+R$ gives a polynomial $S$ and a remainder $R$ of degree below that of $Q$, or zero. Integrate $S$ term by term, then inspect the remaining fraction.
  ]

  #pagebreak(weak:true)
  #h2[Partial fraction decomposition]

  Return to the remainder in Example 3.1. Its denominator is $(x-1)(x+1)$. Imagine that someone obtained this fraction by adding two simpler ones. What numerators could they have started with?

  #example("3.3",title:"Undoing addition of fractions",solution:[
    Try constants $A$ and $B$ and combine the fractions:
    $ A/(x-1)+B/(x+1)
      =(A(x+1)+B(x-1))/(x^2-1). $
    The numerator is $(A+B)x+(A-B)$. Matching it with $3x+5$ gives
    $ A+B=3, quad A-B=5. $
    Adding gives $2A=8$, hence $A=4$ and $B=-1$. We have found
    $ (3x+5)/(x^2-1)=4/(x-1)-1/(x+1). $
    Recombining gives $4(x+1)-(x-1)=3x+5$, as required.
  ])[Express $(3x+5)/(x^2-1)$ as a sum of fractions with linear denominators.]

  This is a *partial fraction decomposition*. For the same denominator and any numerator $m x+n$, the equations become $A+B=m$ and $A-B=n$. They always have the unique solution $A=(m+n)/2$, $B=(m-n)/2$. This explains why the proposed form works for every proper numerator in this case.

  #activity([3.3])[Decompose $(5x-1)/(x^2-1)$ by comparing coefficients. Then predict which numerator would make the term with denominator $x+1$ disappear. What would that tell you about the original fraction?]

  #pagebreak(weak:true)
  #h3[Why can we substitute an excluded input?]

  In Example 3.3 the original fraction is undefined at 1. Yet a quick way to find $A$ is to set $x=1$ after clearing denominators. The distinction is between a rational expression and a polynomial identity.

  On the original domain, multiplying by $x^2-1$ gives
  $ 3x+5=A(x+1)+B(x-1). $
  Both sides are polynomials. Their difference vanishes at infinitely many inputs. A non-zero polynomial of degree at most one has at most one root, so the difference must be the zero polynomial. The identity therefore holds at 1 and $-1$ too.

  #example("3.4",title:"Isolating one unknown at a time",solution:[
    Write the proposed decomposition with denominators $x$, $x+1$ and $x+2$, in that order. Clearing denominators gives
    $ 1=A(x+1)(x+2)+B x(x+2)+C x(x+1). $
    At each root two terms vanish.
    #readings(3,[Input],[Equation],[Coefficient],
      [$0$],[$1=2A$],[$A=1/2$],
      [$-1$],[$1=-B$],[$B=-1$],
      [$-2$],[$1=2C$],[$C=1/2$])
    The difference of the two sides has degree at most two. It vanishes at three distinct points, proving the identity for every $x$.
  ])[Find the partial fractions of $1/(x(x+1)(x+2))$ using substitution.]

  #activity([3.4])[Replace the numerator 1 by $2x+3$. Find the three coefficients using the same inputs. Verify the result at $x=1$. Why would checking just that one input be insufficient on its own?]

  #pagebreak(weak:true)
  #h2[Distinct linear factors]

  With separate linear factors, every term integrates to a logarithm. The slope of the factor controls its coefficient. For constants $a!=0$ and $b$,
  $ integral A/(a x+b) dif x = A/a ln abs(a x+b)+C. $
  Differentiate the answer. The chain rule restores the factor $a$ that we divided out.

  #example("3.5",title:"A factor whose slope is two",solution:[
    Set the partial fractions equal to $A/(2x-1)+B/(x+2)$. Their numerator identity is
    $ 7x+4=A(x+2)+B(2x-1). $
    Substituting $x=1/2$ gives $15/2=(5/2)A$, so $A=3$. At $x=-2$ we get $-10=-5B$, so $B=2$. Thus
    $ integral (7x+4)/((2x-1)(x+2)) dif x
      =3/2 ln abs(2x-1)+2ln abs(x+2)+C. $
    The coefficient of the first logarithm is $3/2$, even though its partial fraction numerator is 3.
  ])[Integrate $(7x+4)/((2x-1)(x+2))$ and state where your calculation applies.]

  The formula applies separately between the excluded inputs $-2$ and $1/2$ and on either outside interval. For example, at $x=0$ the first linear factor is negative. Dropping the absolute value around it would discard a whole interval where the rational function is well defined.

  #activity([3.5])[Evaluate the integral in Example 3.5 from 1 to 2. Simplify the difference of logarithms. Would substituting the endpoints 0 and 2 into the same primitive give a valid ordinary integral? Explain.]

  #pagebreak(weak:true)
  #h3[Finishing the problem we started]

  We can now put the polynomial part from Example 3.1 together with the decomposition from Example 3.3. Write the full integrand on one line before integrating.

  #example("3.6",title:"From division to a definite value",solution:[
    The interval $[2,3]$ avoids both zeros of the denominator. On this interval the two linear factors are positive, so
    $ integral_2^3 (x^3+2x^2+2x+3)/(x^2-1) dif x
       &= integral_2^3 (x+2+4/(x-1)-1/(x+1)) dif x \
       &= [x^2/2+2x+4ln(x-1)-ln(x+1)]_2^3. $
    The polynomial contributes $9/2$. The remaining contribution is $4ln 2-ln 4+ln 3=ln 12$. The result is $9/2+ln 12$, approximately 6.985.
  ])[Evaluate the integral of the rational function from Example 3.1 between 2 and 3.]

  #activity([3.6])[Find the corresponding indefinite integral on $(-1,1)$. Write the answer using logarithms of positive arguments without absolute value signs. Differentiate carefully, especially the term involving $1-x$.]

  #h3[When can the logarithms be combined?]

  In Example 3.6 we combined the logarithms after checking their arguments. On the full domain the expression
  $ 4 ln abs(x-1)-ln abs(x+1)
     =ln ((x-1)^4/abs(x+1)) $
  also works. Keeping the two terms separate makes the derivative easy to check. Combining them can be useful when evaluating endpoints. Choose the form that helps with the next calculation.

  #pagebreak(weak:true)
  #h2[Repeated linear factors]

  Look at the two graphs. Both functions become unbounded near zero, but only one changes sign across it. Their primitives are also different.

  #pair("simple","double",[A simple factor],[A repeated factor])

  For a denominator $(x-a)^2$ the correct form is
  $ A/(x-a)+B/(x-a)^2. $
  Clearing denominators produces $A(x-a)+B$. This can represent every linear numerator. Keeping only the term with the squared denominator could represent only a constant numerator.

  #example("3.7",title:"Writing the numerator in powers of the factor",solution:[
    Rewrite $3x+1=3(x-2)+7$. Dividing by $(x-2)^2$ now gives
    $ (3x+1)/(x-2)^2=3/(x-2)+7/(x-2)^2. $
    The first term integrates by the logarithmic rule and the second by the power rule. The result is
    $ 3ln abs(x-2)-7/(x-2)+C. $
    The minus sign is needed because differentiating $(x-2)^(-1)$ gives $-(x-2)^(-2)$.
  ])[Find the family of primitives of $(3x+1)/(x-2)^2$ on either side of 2.]

  #activity([3.7])[Decompose $(2x-5)/(x-1)^2$ by rewriting the numerator. Integrate the two terms and check their signs by differentiation.]

  #pagebreak(weak:true)
  #h3[When substitution leaves a coefficient unknown]

  A factor $(x-a)^m$ requires a term for every power from 1 to $m$. Substitution at $x=a$ isolates the numerator of the highest reciprocal power. The other coefficients still need to be found.

  #example("3.8",title:"One repeated and one simple factor",solution:[
    Write
    $ (2x^2+x+3)/(x(x-1)^2)=A/x+B/(x-1)+D/(x-1)^2. $
    Clearing denominators gives
    $ 2x^2+x+3=A(x-1)^2+B x(x-1)+D x. $
    At zero we get $A=3$. At 1 we get $D=6$. Compare the coefficients of $x^2$ to obtain $2=A+B$, so $B=-1$. As a check, the coefficient of $x$ is $-2A-B+D=-6+1+6=1$.
    
    Integrating the three terms gives
    $ 3ln abs(x)-ln abs(x-1)-6/(x-1)+C. $
    Use a separate constant on each of the intervals cut out by 0 and 1.
  ])[Find all primitives of $(2x^2+x+3)/(x(x-1)^2)$.]

  #activity([3.8])[Recover $B$ in Example 3.8 by substituting $x=2$ into the cleared identity. Then write the full partial fraction form for a proper fraction with denominator $x^2(x+1)^3$. How many coefficients must be found?]

  #panel([Higher reciprocal powers])[
    For an integer $k>=2$,
    $ integral A/(x-a)^k dif x=A/(1-k) (x-a)^(1-k)+C. $
    Only the first power produces a logarithm. Check which power you are integrating before choosing a rule.
  ]


  #pagebreak(weak:true)
  #h2[Irreducible quadratic factors]

  A quadratic $a x^2+b x+c$ with real coefficients and $a!=0$ is *irreducible over the reals* when it cannot be factored into real linear factors. Its discriminant $b^2-4a c$ is then negative. A proper fraction with this denominator may have a linear numerator, so we reserve both coefficients and write $(B x+D)/(a x^2+b x+c)$.

  #example("3.9",title:"Separating two kinds of primitive",solution:[
    Complete the square and differentiate the denominator:
    $ Q=x^2-4x+13=(x-2)^2+9, quad Q'=2x-4. $
    To match the leading term of $3x-1$ use $3/2 Q'$. This gives $3x-6$, leaving 5. Therefore
    $ integral (3x-1)/Q dif x
       &=3/2 integral Q'/Q dif x+5 integral 1/((x-2)^2+9) dif x \
       &=3/2 ln Q+5/3 arctan((x-2)/3)+C. $
    The denominator is at least 9, so the logarithm is defined for all real inputs. Differentiating the inverse tangent term gives $5/Q$.
  ])[Integrate $(3x-1)/(x^2-4x+13)$ and explain why the answer contains two different types of function.]

  #activity([3.9])[Keep the same denominator but replace the numerator first by $4x-8$ and then by 6. Predict which primitive will disappear in each case. Evaluate both integrals.]

  #h3[Why a linear numerator?]

  A quadratic factor contributes two independent possibilities. One is a multiple of its derivative and the other is a constant. Omitting the linear term would lose the first possibility. A quadratic numerator would already require division.

  #pagebreak(weak:true)
  #h3[When a quadratic factor repeats]

  For $Q=1+x^2$, the denominator $Q^2$ calls for both $(A x+B)/Q$ and $(D x+E)/Q^2$. The two graphs show why the second reciprocal deserves separate treatment.

  #pair("quad","square",[The inverse tangent derivative],[A narrower peak])

  #example("3.10",title:"Reducing a squared quadratic",solution:[
    Differentiate the suggested quotient:
    $ dif/(dif x) (x/(1+x^2))=(1-x^2)/(1+x^2)^2. $
    Over the common denominator, $1/(1+x^2)$ has numerator $1+x^2$. Adding the two numerators cancels the squares and leaves 2. Divide by 2:
    $ 1/(1+x^2)^2
       =1/2 (1/(1+x^2)+dif/(dif x) (x/(1+x^2))). $
    Hence a primitive is
    $ 1/2 arctan x + x/(2(1+x^2)). $
  ])[Use the derivative of $x/(1+x^2)$ to find a primitive of $1/(1+x^2)^2$.]

  #activity([3.10])[Use $u=1+x^2$ to integrate $2x/(1+x^2)^2$. Combine your result with Example 3.10 to integrate $(2x+1)/(1+x^2)^2$. Check the derivative.]

  For the linear part of the numerator the substitution reduces the power immediately. For the constant part we used a derivative identity. The same separation of roles guided Example 3.9.

  #pagebreak(weak:true)
  #h2[Combining rational integration techniques]

  When several factors occur together, draw up the decomposition before calculating any coefficient. A real polynomial factors into linear and irreducible quadratic factors, apart from a constant multiplier. The partial fraction theorem guarantees a unique decomposition of the proper part using the terms below.

  #readings(2,[Denominator factor],[Terms to include],
    [$x-a$],[$A/(x-a)$],
    [$(x-a)^2$],[$A/(x-a)+B/(x-a)^2$],
    [Irreducible $Q$],[$(A x+B)/Q$],
    [$Q^2$],[$(A x+B)/Q+(D x+E)/Q^2$])

  Use fresh letters for each factor. Higher powers continue the pattern. The total number of unknowns should equal the degree of the denominator after cancellation. This is a useful check on the proposed form.

  #example("3.11",title:"A polynomial, a logarithm and an inverse tangent",solution:[
    The denominator is $x(x^2+1)$. Division gives quotient 1 and remainder $3x^2+3x+1$. Write the proper part as $A/x+(B x+D)/(x^2+1)$. The cleared identity is
    $ 3x^2+3x+1=A(x^2+1)+(B x+D)x. $
    Comparing coefficients gives $A=1$, $D=3$ and $A+B=3$, hence $B=2$. Integrate the resulting terms to get
    $ x+ln abs(x)+ln(1+x^2)+3arctan x+C. $
    Differentiating gives $1+1/x+(2x+3)/(x^2+1)$. Recombination recovers the original numerator.
  ])[Find all primitives of $(x^3+3x^2+4x+1)/(x^3+x)$ on the original domain.]

  #activity([3.11])[Evaluate the integral in Example 3.11 from 1 to 2. Combine the logarithms and check the sign from the original integrand.]

  #pagebreak(weak:true)
  #h3[Substitution can shorten the decomposition]

  A denominator of degree four suggests a substantial calculation. Look at the powers in the numerator and denominator together before you begin. Can a change of variable reduce the degree?

  #example("3.12",title:"A quadratic hidden inside a quartic",solution:[
    Set $u=x^2$. Then $dif u=2x dif x$ and the endpoints become 0 and 1. The denominator becomes $u^2+5u+4=(u+1)(u+4)$. Thus
    $ integral_0^1 (2x)/(x^4+5x^2+4) dif x
      =integral_0^1 1/((u+1)(u+4)) dif u. $
    To create a constant numerator, subtract the two reciprocals. Their numerator is $(u+4)-(u+1)=3$, so divide by 3:
    $ 1/3 [ln(u+1)-ln(u+4)]_0^1
      =1/3 ln(8/5). $
    The value is about 0.157. Since the original denominator is at least 4, the integral cannot exceed $integral_0^1 x/2 dif x=1/4$.
  ])[Evaluate the integral of $(2x)/(x^4+5x^2+4)$ from 0 to 1. Find an independent upper bound.]

  #activity([3.12])[Use the same substitution with numerator $2x^3$ instead of $2x$. Find the new partial fractions and evaluate the integral from 0 to 1. Before using a calculator, decide which of the two answers should be smaller.]

  #panel([Check the whole solution])[
    Check the polynomial division by multiplication. Recombine the fractions over their common denominator. Differentiate the final primitive. For a definite integral check the domain and compare your result with a sign or size estimate.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 3]

  A rational integrand can be reduced to a polynomial and simpler fractions. The denominator determines the form of the decomposition. The numerator determines the coefficients.

  #panel([A reliable order of work])[
    + Record the original domain. Cancel common factors while retaining any excluded inputs.
    + Look for a substitution or an immediate logarithmic derivative. If the numerator degree is at least the denominator degree, divide before decomposing.
    + Factor the remaining denominator over the real numbers. Include every power of each factor. Use constant numerators for linear factors and linear numerators for quadratic factors.
    + Clear denominators. Substitute convenient inputs, then compare coefficients to find any remaining unknowns.
    + Integrate each term and verify the complete answer.
  ]

  *Where the familiar functions enter*

  A simple linear denominator gives a logarithm. Higher powers of a linear factor give reciprocal powers. For an irreducible quadratic $Q$, separate a multiple of $Q'$ from the remaining constant. The two basic integrals are
  $ integral Q'/Q dif x=ln abs(Q)+C, quad
    integral 1/(x^2+a^2) dif x=1/a arctan(x/a)+C $
  for $a>0$ in the second formula. Complete the square and account for any scale factor before using it.

  *Two different uses of an excluded input*

  You may substitute a root into a polynomial identity after clearing denominators. You cannot use the original rational expression at that root. In particular, check for singularities between the endpoints before applying the Fundamental Theorem.

  In Section 4 we shall see how trigonometric identities and changes of variable can bring other integrals back to rational forms.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 3]

  State the original domain of each indefinite integrand. Verify partial fractions by recombination and check primitives by differentiation.

  #prompt([3.1])[Divide $(x^3+2x^2+1)/(x^2+1)$ into a polynomial and a proper fraction. Integrate the result.]

  #prompt([3.2])[Simplify $(x^2-4)/(x^2-x-2)$. Identify the removable discontinuity and the vertical asymptote. Find the family of primitives on the original domain.]

  #prompt([3.3])[Decompose $(4x+7)/((x-1)(x+2))$ twice, first by comparing coefficients and then by substitution. Integrate the result.]

  #prompt([3.4])[Evaluate $integral_0^1 1/((x+1)(x+3)) dif x$. Combine the logarithms and check the answer using bounds on the integrand.]

  #prompt([3.5])[Find $integral 1/((2x+1)(x+2)) dif x$. Account for the slope of the first factor.]

  #prompt([3.6])[Write $x^2+1$ in powers of $x-1$. Use this to integrate $(x^2+1)/(x-1)^3$.]

  #prompt([3.7])[Find the partial fractions of $1/(x(x+1)^2)$ and use them to evaluate the integral from 1 to 2.]

  #prompt([3.8])[Complete the square and integrate $(4x+1)/(x^2+2x+5)$. Identify the part of the numerator that produces the logarithm.]

  #prompt([3.9])[Decompose and integrate $(2x^2+x+3)/(x(x^2+1))$. Explain why the quadratic term needs a linear numerator.]

  #prompt([3.10])[Evaluate $integral_0^1 1/(1+x^2)^2 dif x$ using Example 3.10. Compare with the area under $1/(1+x^2)$ over the same interval.]

  #prompt([3.11])[Evaluate $integral_0^1 (2x)/(x^4+3x^2+2) dif x$ by substituting before decomposing. Check the transformed limits.]

  #prompt([3.12])[A proposed calculation gives $integral_0^2 1/(x^2-1) dif x=-(ln 3)/2$ by evaluating a logarithmic primitive at the endpoints. Verify the primitive and explain precisely why this calculation fails.]
]

