#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": path, nested

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[The Chain Rule and Composite Functions]
  #h2[Understanding functional dependence]

  A computer draws a square on a screen. At time $t$ seconds its side length in centimetres is $u=2+t^2$. The programmer wants the area to grow at a particular rate. At one second, how fast is the area changing?

  Two rules link the clock to the area. The first produces a length from a time. The second produces an area from a length.

  #path()

  Write $u=g(t)=2+t^2$ and $A=f(u)=u^2$. The side length is an *intermediate variable*. It is the output of $g$ and the input of $f$. Substituting the first rule into the second gives a function of time alone.

  #definition("Composite function")[
    If $g(t)$ belongs to the domain of $f$, the composition $f compose g$ is defined at $t$ by
    $ (f compose g)(t)=f(g(t)). $
    The inner function $g$ acts first. The outer function $f$ acts on its result.
  ]

  #example("4.1",title:"Following the input",solution:[
    At $t=1$ the side is $g(1)=3$ cm and the area is $f(3)=9$ cm². As a function of time the area is $A(t)=(2+t^2)^2$. Expanding gives $4+4t^2+t^4$.
  ])[Find the side and area after one second. Express the area directly in terms of time.]

  #activity([4.1])[Differentiate the expanded polynomial using Section 3. Find the rate at one second, including units. Keep the answer for comparison with a calculation that leaves the square unexpanded.]

  #pagebreak(weak:true)
  #h3[Reading a formula from the inside out]

  Think of each arrow in a dependency diagram as a single operation. For $y=(2+sqrt(x^2+1))^3$ one possible grouping is

  #nested

  Set $u=x^2+1$ and $v=sqrt(u)$. The final rule is $y=(2+v)^3$. This grouping separates the square root from the outer cube. If needed, introduce one more variable $w=2+v$ so the last operation is simply $y=w^3$.

  #example("4.2",title:"Reversing two operations",solution:[
    First take the square root and then subtract 2 to obtain $(f compose g)(x)=sqrt(x)-2$, defined for $x>=0$. Reversing the order gives $(g compose f)(x)=sqrt(x-2)$, defined for $x>=2$. At $x=9$ the first output is 1 and the second is $sqrt(7)$.
  ])[Let $f(u)=u-2$ and $g(x)=sqrt(x)$. Compare both compositions and their domains.]

  The domain is part of the calculation. For example, in $1/sqrt(4-x^2)$ the square root permits $4-x^2>=0$, but the reciprocal also requires a non-zero output from the root. The combined condition is $-2<x<2$.

  #activity([4.2])[Break $y=1/(3-sqrt(x+1))$ into three successive operations. List the intermediate values at $x=3$. Which inputs must be excluded, and at which operation does each exclusion arise?]

  #panel([Recognising the final operation])[
    Compare $(x^2+1)^3$ and $x^2+1^3$. In the first expression the cube acts on the whole sum. In the second it acts only on 1. Mark the scope of the outer operation before choosing a differentiation rule.
  ]

  #pagebreak(weak:true)
  #h2[Changes propagated through functions]

  Return to the square. Advance the clock from 1 to 1.1 seconds. Compute the change at each stage before forming any rate.

  #align(center,table(columns:4,align:center,stroke:none,inset:5pt,
    fill:(x,y)=>if calc.even(y) {rgb("#E6EFF8")},
    [*Quantity*],[*Start*],[*Finish*],[*Change*],
    [Time (s)],[1],[1.1],[0.1],
    [Side (cm)],[3],[3.21],[0.21],
    [Area (cm²)],[9],[10.3041],[1.3041]))

  #example("4.3",title:"Two average rates give a third",solution:[
    The side grows by $0.21/0.1=2.1$ cm per second on average. The area increases by $1.3041/0.21=6.21$ cm² per centimetre of side increase. Multiplying gives $6.21 times 2.1=13.041$ cm²/s. Directly, the average area rate is $1.3041/0.1=13.041$ cm²/s.
  ])[Calculate the average area rate in two ways using the table.]

  This agreement is exact. Provided both $Delta t$ and $Delta u$ are non-zero, ordinary arithmetic gives
  $ (Delta A)/(Delta t)=(Delta A)/(Delta u) dot (Delta u)/(Delta t). $
  The factors must refer to the same change in side length. Their units fit together as well.
  $ "cm"^2/"cm" times "cm"/"s"="cm"^2/"s". $

  #activity([4.3])[Repeat the calculation from 1 to 1.01 seconds. To avoid rounding, use $((u+Delta u)^2-u^2)/(Delta u)=2u+Delta u$. Compare the new average rate with your answer to Activity 4.1.]

  As the time increment shrinks, the two factors approach the rate of area change with respect to length and the rate of length change with respect to time. We need to evaluate each factor at its own input.

  #pagebreak(weak:true)
  #h3[Matching the points of evaluation]

  Freeze the clock at one second. The boxes below show the three values at that instant. The numbers above the arrows give the corresponding local rates.

  #path(rates:true)

  At $t=1$, $g'(1)=2$ cm/s. At the corresponding side length $u=3$, $f'(3)=6$ cm²/cm. An additional hundredth of a second produces approximately 0.02 cm of extra side length. That in turn produces approximately $6 times 0.02=0.12$ cm² of extra area.

  #example("4.4",title:"The rate at one instant",solution:[
    The input to the area rule is 3 cm, so the predicted area rate is
    $ f'(g(1))g'(1)=f'(3)g'(1)=6 times 2=12 $
    square centimetres per second. The expanded polynomial gives the same rate. Using $f'(1)$ would evaluate the area sensitivity at a side length of 1 cm, which this square does not have.
  ])[Predict the instantaneous area rate by multiplying the two local rates. Why would $f'(1)g'(1)$ give the wrong answer?]

  #activity([4.4])[A circular patch has radius $r(t)=5-t$ cm for $0<t<5$ seconds and area $A=pi r^2$. Find its radius at two seconds. What are the two local rates there? Predict the signed area rate and explain its sign.]

  #h3[When the intermediate change is zero]

  Imagine a different display whose side length stays at 3 cm for an entire second. Over any shorter interval inside that second, $Delta u=0$ and $Delta A=0$. The average area rate with respect to time is zero. The intermediate quotient $Delta A/Delta u$, however, is $0/0$.

  We cannot justify a general differentiation rule by cancelling a quantity that may be zero. The proof on the next page will use a formula that still describes the output change in this case.

  #pagebreak(weak:true)
  #h2[The chain rule]

  #definition("Chain rule")[
    Suppose $g$ is differentiable at $a$ and $f$ is differentiable at $b=g(a)$. Assume the composition is defined near $a$. Then $F=f compose g$ is differentiable at $a$ and
    $ F'(a)=f'(g(a))g'(a). $
  ]

  *Proof.* We first express a change in the outer function as a linear term plus an error. For small increments $k$, define
  $ E(k)=cases((f(b+k)-f(b))/k-f'(b) & "if" k != 0, 0 & "if" k=0.) $
  By the definition of $f'(b)$, $E(k) -> 0$ as $k -> 0$. Choosing $E(0)=0$ makes $E$ continuous at zero. Rearranging gives the identity
  $ f(b+k)-f(b)=(f'(b)+E(k))k. $
  When $k=0$ both sides are zero, so the identity holds even then.

  Now let $h != 0$ be the input increment and set $k=g(a+h)-g(a)$. Differentiability of $g$ at $a$ implies continuity there, so $k -> 0$ as $h -> 0$. Substituting into the identity and dividing by $h$ gives
  $ (F(a+h)-F(a))/h
      =(f'(b)+E(k)) (g(a+h)-g(a))/h. $
  The first factor tends to $f'(b)$ because $E$ is continuous at zero. The second tends to $g'(a)$. The product law now gives $F'(a)=f'(b)g'(a)$, as required.

  #example("4.5",title:"Seeing the error term",solution:[
    For $k != 0$ the quotient is $((3+k)^2-9)/k=6+k$. Subtracting $f'(3)=6$ gives $E(k)=k$. At zero this agrees with the assigned value. The identity becomes $(3+k)^2-9=(6+k)k$.
  ])[Find the function $E$ in the proof when $f(u)=u^2$ and $b=3$.]

  #activity([4.5])[Let $g(x)=4$ for all $x$ and $f(u)=u^2$. Determine $k$ for an arbitrary increment $h$. Check the chain rule directly and explain why the proof still works.]

  #pagebreak(weak:true)
  #h3[Using the theorem and checking its assumptions]

  In practice, write the inner function first. Differentiate the outer rule with respect to its own input, evaluate that derivative at the inner output, and multiply by the inner derivative.

  #example("4.6",title:"A square root of a polynomial",solution:[
    Choose $g(x)=x^2+5$ and $f(u)=sqrt(u)$. Every inner output is at least 5, so the square root is differentiable at each required input. Since $f'(u)=1/(2sqrt(u))$ and $g'(x)=2x$,
    $ F'(x)=1/(2sqrt(x^2+5)) dot 2x=x/sqrt(x^2+5). $
    At zero the derivative vanishes. There the inner derivative is zero while the outer derivative is finite.
  ])[Differentiate $F(x)=sqrt(x^2+5)$ and evaluate the slope at zero.]

  #activity([4.6])[Differentiate $P(x)=1/(1+x^2)$ using the chain rule. Check with the reciprocal rule from Section 3. State where the calculation is valid.]

  #h3[What happens if a hypothesis fails?]

  Compare $sqrt(x^2)$ and $sqrt(x^4)$ at zero. For both expressions, the inner function has value zero and the outer square root has no finite derivative at that value. The chain rule cannot settle either case at zero.

  The first expression equals $abs(x)$. Its left and right derivatives at zero are $-1$ and 1, so it has no derivative there. The second equals $x^2$ for every real input. Its derivative at zero is 0.

  #panel([A useful distinction])[
    The hypotheses are sufficient to justify the formula. If a hypothesis fails, investigate the original composition by simplification or by a difference quotient. The two examples above show why a failed hypothesis alone cannot decide differentiability.
  ]

  #pagebreak(weak:true)
  #h2[Understanding Leibniz notation]

  Let $u=g(x)$ and $y=f(u)$. Leibniz notation records the variable with respect to which each rate is measured. For the composition $y=f(g(x))$, the chain rule reads
  $ (dif y)/(dif x)=(dif y)/(dif u) dot (dif u)/(dif x). $
  What does each derivative mean at a particular input? At $x=a$, the fully labelled equation is
  $ lr((dif y)/(dif x)|)_(x=a)
     =lr((dif y)/(dif u)|)_(u=g(a)) dot lr((dif u)/(dif x)|)_(x=a). $
  The vertical bars specify the points of evaluation. Notice the middle label. It is easy to lose that information in the shorter notation.

  #example("4.7",title:"Reading a chain from measurements",solution:[
    At $x=2$ the inner value is $u=5$. The rate of $y$ with respect to $u$ is therefore $f'(5)=-3$. Multiplying by $g'(2)=4$ gives $-12$. The value $f'(2)=7$ describes the outer function at a different input.
  ])[We know $g(2)=5$, $g'(2)=4$, $f'(2)=7$ and $f'(5)=-3$. Find the derivative of $f(g(x))$ at 2 without knowing either formula.]

  #activity([4.7])[Using the same data, can you calculate the derivative of $g(f(x))$ at 2? State which additional information would be sufficient.]

  #h3[The appearance of cancellation]

  For finite changes, $(Delta y)/(Delta u)$ and $(Delta u)/(Delta x)$ are ordinary quotients when both denominators are non-zero. The corresponding derivative symbols stand for limits. The pattern of cancellation is a useful memory aid, and the theorem justifies the multiplication. In particular the derivative identity remains valid when $(dif u)/(dif x)=0$, provided both derivatives exist at the required points.

  #pagebreak(weak:true)
  #h3[When can we divide by a derivative?]

  Once we have established a chain rule identity at a particular point, it is an equation between numbers. If the inner rate is non-zero, ordinary division gives
  $ (dif y)/(dif u)=frac((dif y)/(dif x),(dif u)/(dif x)). $
  Here the derivatives on the right are evaluated at $x=a$, and the one on the left at $u=g(a)$. The dependence $y=f(u)$ and the differentiability assumptions still matter.

  #example("4.8",title:"Recovering a rate",solution:[
    The chain rule gives $-6=f'(g(a)) times 2$, so $f'(g(a))=-3$. If both measured rates were zero, the equation would be $0=f'(g(a)) times 0$. Every finite number satisfies it. The outer rate would remain unknown.
  ])[At the same instant a quantity $u$ is growing at 2 units per second and $y=f(u)$ is falling at 6 units per second. Find the rate of $y$ with respect to $u$. What if both time rates were zero?]

  #activity([4.8])[Take $u=x^2$ and $y=5u+1$. Compute all three derivatives at $x=0$ or the corresponding $u$. What happens if you try to recover the outer derivative by division?]

  #h3[Putting the operator in the right place]

  The expression $dif/(dif x)$ instructs us to differentiate what follows. It is useful to write brackets around the whole expression to which it applies. For example,
  $ dif/(dif x) [x f(g(x))]
     =f(g(x))+x f'(g(x))g'(x). $
  The outermost operation is multiplication, so the product rule gives two terms. Only the second requires differentiating the composition. Writing $x$ outside the operator would omit the first term, since $x$ itself changes.

  #pagebreak(weak:true)
  #h2[Differentiating complex compositions]

  Start with the last operation performed when evaluating the formula. If it is a power of an expression, keep the entire base intact while differentiating the outer power.

  #definition("Generalised power rule")[
    Let $u$ be differentiable at $x$ and let the power function $v mapsto v^r$ be differentiable at $v=u(x)$. Wherever the power formula from Section 3 applies,
    $ dif/(dif x) [u(x)]^r=r [u(x)]^(r-1) u'(x). $
    Here we use rational exponents. Check the real domain of the power and examine any exceptional inputs separately.
  ]

  #example("4.9",title:"A power of a polynomial",solution:[
    With $u=3x^2-2x+5$, the outside derivative is $4u^3$ and the inside derivative is $6x-2$. Hence
    $ F'(x)=4(3x^2-2x+5)^3(6x-2). $
    The formula holds for all real inputs. At $x=1$ the base equals 6 and the inner slope is 4, giving $4 times 6^3 times 4=3456$.
  ])[Differentiate $F(x)=(3x^2-2x+5)^4$ and find $F'(1)$ without expanding the fourth power.]

  #activity([4.9])[Differentiate $(5-2x)^6$ and $(5-2x)^(-2)$. State the domain of each derivative. Explain why the same inner derivative occurs in both.]

  #h3[Several intermediate variables]

  If $u=g(x)$, $v=p(u)$ and $y=f(v)$, apply the chain rule first to $f$ and then to $p$. At the corresponding inputs this gives
  $ (dif y)/(dif x)=(dif y)/(dif v) dot (dif v)/(dif u) dot (dif u)/(dif x). $
  A useful check is to count the arrows in the dependency diagram. Each arrow in a single chain contributes one local rate.

  #pagebreak(weak:true)
  #h3[Working through a nested expression]

  Return to the diagram in Section 4.1. The input enters a quadratic, then a square root, and finally a shifted cube.

  #nested

  #example("4.10",title:"Three local rates",solution:[
    Put $u=x^2+1$ and $v=sqrt(u)$. With $y=(2+v)^3$, the three rates are
    $ (dif y)/(dif v)=3(2+v)^2, quad (dif v)/(dif u)=1/(2sqrt(u)), quad
      (dif u)/(dif x)=2x. $
    Multiplying and substituting gives
    $ (dif y)/(dif x)
       &=3(2+v)^2 dot 1/(2sqrt(u)) dot 2x \
       &=(3x(2+sqrt(x^2+1))^2)/sqrt(x^2+1). $
    Since $x^2+1>=1$, every denominator is non-zero. The derivative exists throughout the real line.
  ])[Differentiate $y=(2+sqrt(x^2+1))^3$.]

  #activity([4.10])[Use intermediate variables to find the derivative of $y=(1+(2x-1)^4)^3$. Evaluate it at $x=1/2$. Which local rate causes the final answer to vanish?]

  #h3[A check using symmetry]

  The function in Example 4.10 takes the same value at $x$ and $-x$. Its graph is symmetric about the vertical axis. At opposite inputs the tangent slopes should therefore have opposite signs. Our formula has one factor $x$ and every other occurrence of $x$ is squared. Replacing $x$ by $-x$ reverses the sign, as expected.

  This check can catch an omitted factor. If we had forgotten the derivative of $x^2+1$, the remaining expression would have the same sign on both sides of the origin.

  #pagebreak(weak:true)
  #h3[Combining the product, quotient and chain rules]

  Two expressions can contain exactly the same pieces but require different first steps. Compare $x(1+x^2)^3$ with $(x(1+x^2))^3$. The first ends with multiplication. The second ends with cubing. In each case the order of evaluation tells us where to begin.

  #example("4.11",title:"A product containing a power",solution:[
    The product rule produces two contributions. Differentiate the power in the second contribution by the chain rule.
    $ P'(x)&=(1+x^2)^3+x dot 3(1+x^2)^2 dot 2x \
          &=(1+x^2)^2(1+7x^2). $
    Factoring leaves the sign easy to read. Both factors are positive for every real input.
  ])[Find the derivative of $P(x)=x(1+x^2)^3$.]

  #example("4.12",title:"A quotient with a changing denominator",solution:[
    The denominator $v=(1+x^2)^2$ has derivative $v'=4x(1+x^2)$. Applying the quotient rule gives
    $ Q'(x)&=((1+x^2)^2-x dot 4x(1+x^2))/(1+x^2)^4 \
          &=(1-3x^2)/(1+x^2)^3. $
    We cancelled a factor $1+x^2$, which is positive for every real $x$. No excluded inputs are lost.
  ])[Find the derivative of $Q(x)=x/(1+x^2)^2$.]

  #activity([4.11])[Rewrite $Q(x)$ as $x(1+x^2)^(-2)$ and differentiate using the product and chain rules. Check that the result agrees with Example 4.12.]

  #pagebreak(weak:true)
  #h3[How much of the expression is being cubed?]

  Compare the two functions
  $ L(x)=(x-1)/(x+1)^3 quad "and" quad R(x)=((x-1)/(x+1))^3. $
  At $x=1$ both are zero. Near that point the denominator in each case is close to 8. The numerators, however, behave quite differently. Write $x=1+h$ and divide each change by $h != 0$.
  $ (L(1+h)-L(1))/h=1/(2+h)^3, quad (R(1+h)-R(1))/h=h^2/(2+h)^3. $
  The first slope tends to $1/8$ and the second to zero. Use this prediction to check your choice of rule.

  #activity([4.12])[For $R(x)=((x-1)/(x+1))^3$, identify the outermost operation. Differentiate and state the domain. Compare the order of the rules with Example 4.12.]

  #h2(numbered:false)[Summary of Section 4]

  #panel([Planning a derivative])[
    + Identify the last operation and the original domain.
    + For a composition, name the intermediate quantities. Evaluate each derivative at the input to its own function.
    + Multiply the rates along a chain. At a product or quotient apply the appropriate rule to combine the contributions.
    + Check signs, units and excluded points after simplification.
  ]

  The identity $f(b+k)-f(b)=(f'(b)+E(k))k$, with $E(0)=0$ and $E(k) -> 0$, explains why the chain rule still works when the intermediate change vanishes.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 4]

  State the domain of each derivative where a formula is given.

  #prompt([4.1])[Let $f(u)=1/u$ and $g(x)=x^2-4$. Find both compositions, their domains and their derivatives.]

  #prompt([4.2])[A disk has radius $r(t)=2+t^2$ cm for $t>0$ seconds. Find its area rate at two seconds. Verify by expanding the area formula.]

  #prompt([4.3])[Suppose $g(1)=4$, $g'(1)=-2$, $f(4)=3$, $f'(4)=5$ and $p'(3)=-1$. Find the derivative of $p(f(g(x)))$ at 1.]

  #prompt([4.4])[A student differentiates $(x^2+3)^5$ and obtains $5(x^2+3)^4$. Find the error. How does the slope at zero reveal it?]

  #prompt([4.5])[Differentiate $sqrt(9-4x^2)$. Give the function domain and check the slopes at its endpoints.]

  #prompt([4.6])[Differentiate $(3+(1-x)^2)^(-3)$ without expanding. Find its horizontal tangent.]

  #prompt([4.7])[Differentiate $(x^2+1)sqrt(2x+3)$. Check the included endpoint separately.]

  #prompt([4.8])[Find the derivative of $(2x+1)/(x^2+4)^3$. Simplify the result.]

  #prompt([4.9])[Let $u=x^3$ and $y=u^2+2u$. At $x=0$ find all three rates. Which rate cannot be recovered by division?]

  #prompt([4.10])[For $F(x)=abs(x^2)$ and $G(x)=abs(x)$, explain why the outer absolute-value rule cannot be differentiated at the inner value at zero. Decide directly whether each composition is differentiable there.]
]
