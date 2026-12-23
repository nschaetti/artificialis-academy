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
  #h1(new-page:false)[Systematic Integration Strategies]
  #h2[Reviewing fundamental antiderivatives]

  If you are given $x^2 e^x$ and asked to differentiate, the product rule tells you how to begin. If you are given a product to integrate, several first steps may look reasonable. Begin by asking whether you recognise a derivative, possibly after a small adjustment.

  Cover the middle column of the table. For each entry in the first column, try to recover one primitive and then check it by differentiation.

  #readings(3,[Integrand],[One primitive],[Condition],
    [$x^p$],[$x^(p+1)/(p+1)$],[$p != -1$, here $x>0$],
    [$1/x$],[$ln abs(x)$],[Interval avoiding 0],
    [$a^x$],[$a^x/(ln a)$],[$a>0$, $a!=1$],
    [$cos x$],[$sin x$],[All real $x$],
    [$sin x$],[$-cos x$],[All real $x$],
    [$1/(1+x^2)$],[$arctan x$],[All real $x$],
    [$1/sqrt(1-x^2)$],[$arcsin x$],[$-1<x<1$])

  #example("1.1",title:"Reconstructing a sum",solution:[
    Work term by term. Since $sqrt(x)=x^(1/2)$, the first primitive is $2x^(3/2)$. On the positive half-line $ln abs(x)=ln x$. Hence
    $ integral (3sqrt(x)-2/x+cos x) dif x
      =2x^(3/2)-2ln x+sin x+C. $
    Its derivative is $2 dot 3/2 x^(1/2)-2/x+cos x$. The coefficient simplifies to 3, as required.
  ])[Find all primitives of $3sqrt(x)-2/x+cos x$ on $x>0$.]

  #activity([1.1])[Find the family for $4x^3+2^x-3sin x$. Check the sign of the cosine term and the coefficient of the exponential by differentiation.]

  #pagebreak(weak:true)
  #h3[Detecting a wrong coefficient]

  Often a proposed answer looks familiar but has the wrong scale. A derivative check can tell us how to repair it. Suppose $F'(x)=k f(x)$ for a non-zero constant $k$. Then $F(x)/k$ has derivative $f(x)$. This correction works because the factor is constant.

  #example("1.2",title:"A scaled inverse tangent",solution:[
    Differentiating the proposal gives
    $ dif/(dif x) arctan(x/3)
      = (1/3)/(1+(x/3)^2) = 3/(9+x^2). $
    The derivative is three times the required function. Divide the proposal by 3 to get
    $ integral 1/(9+x^2) dif x=1/3 arctan(x/3)+C. $
    The denominator is positive on the whole real line, so one constant describes the full family.
  ])[A student proposes $arctan(x/3)$ as a primitive of $1/(9+x^2)$. Check and repair the proposal.]

  #activity([1.2])[Check the proposal $arcsin(x/3)$ for $1/sqrt(9-x^2)$. Do you need the same factor of $1/3$ as in Example 1.2? Give the interval of validity.]

  #h3[What a derivative check cannot tell you]

  The function $ln abs(x)$ differentiates to $1/x$ on each side of zero. A correct derivative at every point where the formula is defined does not make the expression $[ln abs(x)]_(-1)^1$ a valid calculation of the ordinary integral across zero.

  Before applying the Fundamental Theorem, check the entire interval. In particular, mark zeros of denominators and boundaries imposed by square roots or logarithms. A later simplification can hide these restrictions.

  #pagebreak(weak:true)
  #h2[Algebraic preparation]

  A useful first step can be an algebraic identity you learnt long before calculus. The question is which form makes the next operation easier. Compare
  $ integral x(x+1)^2 dif x quad "and" quad integral 2x(x^2+1)^8 dif x. $
  Expanding the first produces three powers. Expanding the second produces nine terms and hides an exact match between the inner derivative and the outside factor.

  #example("1.3",title:"Choosing when to expand",solution:[
    For the first integral, expand and distribute:
    $ integral (x^3+2x^2+x) dif x
      = x^4/4+2/3 x^3+x^2/2+C. $
    For the second, keep the eighth power intact. Set $u=x^2+1$, so $dif u=2x dif x$. The result is
    $ integral u^8 dif u=u^9/9+C=(x^2+1)^9/9+C. $
    Differentiating the final power restores the factor $2x$.
  ])[Evaluate both integrals above. Explain why different first steps save work.]

  #activity([1.3])[Evaluate $integral (x-2)(x+2) dif x$ and $integral x(x^2-4)^6 dif x$. For each one, state which algebraic structure you chose to preserve or remove.]

  #h3[Factor before cancelling]

  If you see $x^2-4$ above a denominator $x-2$, write $(x-2)(x+2)$ before cancelling. The quotient then equals $x+2$ for $x!=2$. This equality tells you what to integrate and where the simplification is valid.

  A common error is to cancel a term of a sum. For example, $(x^2+4)/x=x+4/x$ when $x!=0$. The denominator divides both terms. It cannot simply disappear from the second one.

  #pagebreak(weak:true)
  #h3[Polynomial division and the remainder]

  When the numerator has degree at least as large as the denominator, division separates a polynomial from a fraction with a smaller numerator. The remainder often tells us which familiar derivative to look for.

  #example("1.4",title:"Creating a reciprocal",solution:[
    Start by matching $x^2$ with $x(x+1)$. Subtracting leaves $2x+4$. Match its leading term with $2(x+1)$, leaving 2. Thus
    $ x^2+3x+4=(x+1)(x+2)+2. $
    Dividing both sides by $x+1$ gives
    $ (x^2+3x+4)/(x+1)=x+2+2/(x+1). $
    The primitive on either side of $-1$ is
    $ x^2/2+2x+2ln abs(x+1)+C. $
    Multiply the simplified integrand by $x+1$ to check the division before differentiating the result.
  ])[Evaluate $integral (x^2+3x+4)/(x+1) dif x$. Identify the excluded point.]

  #activity([1.4])[Divide $x^2+3x+2$ by $x+1$ and compare the remainder with Example 1.4. Find all primitives on the original domain. Could the two branches use different constants even though the quotient simplifies to a polynomial?]

  #panel([What remains after division?])[
    A zero remainder leaves only a polynomial, subject to the original domain. A non-zero constant over a linear denominator leads to a logarithm. A more complicated remainder may need the partial fraction methods of Section 3.
  ]

  #pagebreak(weak:true)
  #h3[Completing the square]

  A quadratic denominator with no real zeros can conceal an inverse tangent. The useful form is a positive constant plus a square. To get there, halve the coefficient of the linear term in a monic quadratic and compensate for the constant introduced by squaring.

  #example("1.5",title:"Two derivatives in one fraction",solution:[
    Let $D=x^2+4x+13$. Its derivative is $2x+4$. Split the numerator as $2x+7=(2x+4)+3$. This gives
    $ integral (2x+7)/D dif x
       = integral (2x+4)/D dif x+3 integral 1/D dif x. $
    The first term gives $ln D$ because $D=(x+2)^2+9>0$. The second now has the form of Example 1.2, shifted by two units. Its factor 3 cancels the factor $1/3$ in the primitive. The result is
    $ ln(x^2+4x+13)+arctan((x+2)/3)+C. $
    The two derivatives contribute $(2x+4)/D$ and $3/D$ respectively.
  ])[Find $integral (2x+7)/(x^2+4x+13) dif x$ by separating the part of the numerator that matches the derivative of the denominator.]

  #activity([1.5])[Evaluate $integral (x+1)/(x^2-4x+8) dif x$. Begin by writing $x+1$ as a multiple of the derivative of the denominator plus a constant. Check the coefficient multiplying the inverse tangent.]

  Notice how two different descriptions of the same denominator helped. The expanded form made the derivative easy to see. The completed square revealed the second primitive and established positivity.

  #pagebreak(weak:true)
  #h2[Advanced substitution practice]

  In a nested expression, several quantities change together. Work from the outside in to identify a possible intermediate variable. Then differentiate it and work from the inside out to check that every factor is present.

  #example("1.6",title:"A logarithm inside an inverse tangent",solution:[
    The denominator is one plus a square. Choose the quantity being squared:
    $ u=ln(1+x^2), quad dif u=(2x)/(1+x^2) dif x. $
    The differential accounts for both the numerator and one factor of the denominator. The whole integral becomes
    $ integral 1/(1+u^2) dif u
       =arctan(ln(1+x^2))+C. $
    To verify the result, differentiate the inverse tangent first. Multiply by the derivative of the logarithm, including the inner derivative $2x$.
  ])[Evaluate
    $ integral (2x)/((1+x^2)(1+(ln(1+x^2))^2)) dif x. $
  ]

  #activity([1.6])[On $x>0$, find $integral (cos(ln x))/(x(2+sin(ln x))) dif x$. Identify the roles of $1/x$ and $cos(ln x)$. Explain why the final logarithm can be written without absolute value signs.]

  #h3[One substitution or two?]

  In Example 1.6 we could instead start with $v=1+x^2$. This produces
  $ integral 1/(v(1+(ln v)^2)) dif v. $
  A second substitution $u=ln v$ finishes the calculation. The two-step approach is useful when you can see the innermost derivative but have not yet recognised the outer pattern. Both routes give the same composite function.

  #pagebreak(weak:true)
  #h3[Comparing two viable routes]

  A radical often suggests naming the expression under the root. Naming the root itself may remove more of the algebra. Compare both approaches before reading the solution.

  #example("1.7",title:"Choosing the root as the variable",solution:[
    With $v=1+x$ the integral becomes $integral (v-1)/sqrt(v) dif v$. Split the fraction into powers to obtain
    $ integral (v^(1/2)-v^(-1/2)) dif v
       =2/3 v^(3/2)-2sqrt(v)+C. $
    Alternatively, choose $u=sqrt(1+x)$. Then $x=u^2-1$ and $dif x=2u dif u$. Since $u>0$, cancellation gives
    $ integral (u^2-1)/u 2u dif u
      =2 integral (u^2-1) dif u=2/3 u^3-2u+C. $
    Both answers reduce to
    $ 2/3 (1+x)^(3/2)-2sqrt(1+x)+C. $
  ])[Evaluate $integral x/sqrt(1+x) dif x$ on $x>-1$ in two ways. Which route leaves a polynomial?]

  #activity([1.7])[Evaluate $integral_0^3 x/sqrt(1+x) dif x$ using the root substitution. Write the transformed endpoints and check the sign against the original graph.]

  #panel([Compare the work left to do])[
    Count the steps still needed after substitution. Check whether the old variable disappears, whether the new integrand is familiar and whether solving for the old variable requires a choice of sign. The shortest written substitution need not produce the shortest calculation.
  ]


  #pagebreak(weak:true)
  #h2[Recognising integration structures]

  Consider three products of a polynomial and an exponential:
  $ 2x e^(x^2), quad x e^x, quad (1+x)e^x. $
  The first contains an exact chain rule match. In the second, replacing $x$ by the exponent simply renames the variable. In the third, expanding the bracket uncovers a familiar product derivative.

  #example("1.8",title:"Finding the missing term",solution:[
    From the product rule,
    $ dif/(dif x)(x e^x)=e^x+x e^x=(1+x)e^x. $
    This solves the third problem. For the second we need to remove the extra $e^x$. Since $e^x$ is its own derivative, subtract it from the proposed primitive:
    $ dif/(dif x)(x e^x-e^x)=e^x+x e^x-e^x=x e^x. $
    Thus $integral x e^x dif x=(x-1)e^x+C$. The first integral in the list is simply $e^(x^2)+C$ by substitution.
  ])[Differentiate $x e^x$. Use the result to find primitives for the second and third expressions above.]

  #activity([1.8])[Differentiate $x sin x$. Which extra term appears alongside $x cos x$? Find a primitive of $x cos x$ by compensating for that term. Check the sign by differentiation.]

  We have just used a small instance of a general method. In Section 2 we shall rearrange the product rule to turn one integral into another. The important observation here is that differentiating one factor, $x$, made it simpler while the exponential remained familiar.

  #pagebreak(weak:true)
  #h3[Trigonometric powers and radicals]

  When the direct substitution test fails, look for an identity that will expose the missing factor. In a power of sine or cosine, a single odd factor can supply a differential. An even power may instead benefit from a double-angle identity.

  #example("1.9",title:"One factor changes the method",solution:[
    For the cube reserve one cosine and use $cos^2 x=1-sin^2 x$. Then $u=sin x$ gives
    $ integral cos^3 x dif x
      &=integral (1-sin^2 x)cos x dif x \
      &=integral (1-u^2) dif u
       =sin x-(sin^3 x)/3+C. $
    For the square, use $cos^2 x=(1+cos(2x))/2$. Thus
    $ integral cos^2 x dif x=x/2+sin(2x)/4+C. $
    Differentiating the last sine introduces a factor of 2. This explains the denominator 4.
  ])[Compare the two integrals of $cos^3 x$ and $cos^2 x$. Why is $u=sin x$ more convenient for the first?]

  #activity([1.9])[Use a spare sine factor to integrate $sin^3 x$. Then use a double-angle identity to integrate $sin^2 x$. Check both answers.]

  #h3[Inspect the radical as well as its derivative]

  Compare $x/sqrt(1-x^2)$ with $1/sqrt(1-x^2)$ on $(-1,1)$. For the first expression, $u=1-x^2$ absorbs the numerator and yields $-sqrt(1-x^2)+C$. The second is the derivative of $arcsin x$. Reaching for the same substitution in both cases would hide the simpler second answer.

  #pagebreak(weak:true)
  #h2[Limits of elementary integration]

  Return to the pump programmes from the introduction. Both rates are continuous on every finite interval. By the Fundamental Theorem, each has an antiderivative. Can we express both using the functions in our usual calculus toolkit?

  #example("1.10",title:"Two nearly identical flow rates",solution:[
    The factor $2t$ matches the derivative of $t^2$. For the second programme, put $u=t^2$ to obtain the delivery in litres:
    $ integral_0^1 2t e^(-t^2) dif t
      =integral_0^1 e^(-u) dif u
      =[-e^(-u)]_0^1=1-e^(-1). $
    In the first programme, differentiating $-e^(-t^2)$ gives $2t e^(-t^2)$. The unwanted factor depends on time. Dividing the candidate by $2t$ introduces another derivative through the product rule and is undefined at zero.
  ])[Find the exact delivery for $s(t)=2t e^(-t^2)$ during the first minute. Why does the same primitive fail for $r(t)=e^(-t^2)$?]

  #activity([1.10])[Define $G(x)=integral_0^x e^(-t^2) dif t$. Find $G(0)$, $G'(x)$ and $G''(x)$. Is the graph increasing or decreasing on the positive half-line? Does its slope increase or decrease?]

  An *elementary function* is built in finitely many steps from constants and the variable using arithmetic, algebraic functions, exponentials, logarithms and composition. Familiar trigonometric and inverse trigonometric functions also belong to this class.

  A classical result from the theory of elementary integration states that the Gaussian $e^(-x^2)$ has no elementary antiderivative. We use that result without proof here. A failed substitution alone could never establish such a conclusion. The function $G$ in Activity 1.10 is already an exact antiderivative.

  #pagebreak(weak:true)
  #h3[What can we calculate without an elementary formula?]

  The first pump still needs a numerical setting on the technician's report. We can bound its delivery directly. The rate $r(t)=e^(-t^2)$ decreases on $[0,1]$, so right rectangles give a lower estimate and left rectangles give an upper estimate.

  #pair("lower","upper",[Lower estimate],[Upper estimate])

  #example("1.11",title:"A decision from four strips",solution:[
    Each width is $1/4$ minute. Use the four right heights for the lower sum and replace the last one by the initial height for the upper sum. In litres,
    $ L_4 &= 1/4 (e^(-1/16)+e^(-1/4)+e^(-9/16)+e^(-1))
        approx 0.66397, \
      U_4 &= L_4+1/4(1-e^(-1)) approx 0.82200. $
    The first pump delivers more than 0.663 litres. The second delivers $1-e^(-1) approx 0.63212$ litres. Even the lower estimate for the first exceeds the exact delivery of the second.
  ])[Which programme delivers more water in the first minute? Establish the comparison without evaluating $G(1)$ exactly.]

  #activity([1.11])[For $n$ equal strips, show that the gap is $(1-e^(-1))/n$. Find the least integer $n$ giving a gap strictly below 0.01 litre. How large can the error be if you use the midpoint of the two bounds?]

  The same accumulation is often expressed using the *error function*, defined by $op("erf")(x)=2/sqrt(pi) G(x)$. This gives a standard name to the exact function. In Section 6 we shall examine how numerical methods approximate its values efficiently.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 1]

  A useful integration strategy begins with a feature of the integrand that you can explain. Your first transformation should make a familiar derivative easier to recognise or leave a simpler problem.

  #panel([Questions to ask before integrating])[
    + *Where is the expression defined?* Mark forbidden inputs and inspect the whole interval of a definite integral.
    + *Do I recognise a derivative?* Check coefficients, signs and the derivative of any inner expression.
    + *Would algebra help?* Expand a short product, factor a common term, divide polynomials or complete a square.
    + *What remains after substitution?* Rewrite every factor in the new variable. Compare alternative choices if the result is still complicated.
    + *What does the problem require?* A family of primitives, an exact definite integral, a numerical estimate and a comparison are different requests.
  ]

  #h3(numbered:false)[Checking the result]

  Differentiate a proposed primitive on its stated interval. For definite integrals, use a sign check, symmetry or rectangle bounds. A correct derivative on two separate intervals does not justify evaluating across a singularity.

  The Fundamental Theorem guarantees primitives for continuous functions. An elementary expression for the integrand does not guarantee an elementary expression for its primitive. In the pump problem we answered a practical question by bounding a definite integral.

  #h3(numbered:false)[Looking ahead]

  Example 1.8 found a primitive of $x e^x$ by compensating for one extra term. Section 2 develops this observation into integration by parts. Keep the identity $(u v)'=u'v+u v'$ in mind.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 1]

  For each calculation, state the feature that suggested your first step. Check indefinite integrals by differentiation on their stated domains.

  #prompt([1.1])[Find the family of primitives of $6sqrt(x)-5/x+4^x$ on $x>0$.]

  #prompt([1.2])[A student proposes $1/4 arctan(x/2)$ for $1/(4+x^2)$. Check the derivative and correct the coefficient.]

  #prompt([1.3])[Integrate $(x^2+5x+7)/(x+2)$ by polynomial division. State the intervals of validity and explain whether one constant describes all primitives on the full domain.]

  #prompt([1.4])[Complete the square and evaluate $integral (2x+1)/(x^2-6x+13) dif x$. Explain why its denominator never vanishes.]

  #prompt([1.5])[Find $integral (e^x sin(e^x))/(3+cos(e^x)) dif x$. Show how the two inner derivatives determine the sign.]

  #prompt([1.6])[Calculate $integral_0^8 x/sqrt(1+x) dif x$ using $u=sqrt(1+x)$. Check by finding a primitive in $x$ first.]

  #prompt([1.7])[Differentiate $x cos x$ and use the result to integrate $x sin x$. Compare the method with the substitution appropriate for $x sin(x^2)$.]

  #prompt([1.8])[Find $integral_0^(pi/2) sin^3 x dif x$. Use $0<=sin^3 x<=sin x$ on this interval to check the result.]

  #prompt([1.9])[For $H(x)=integral_0^(x^2) e^(-t^2) dif t$, calculate $H'(x)$. Is $H$ even or odd? Find its minimum on the real line and justify your answer.]

  #prompt([1.10])[The first programme delivers $G(1)$ litres in one minute. Use eight uniform strips to bound this value. Can you certify that the delivery exceeds 0.70 litre? Can the same bounds certify that it exceeds 0.75 litre? Give reasons.]
]

