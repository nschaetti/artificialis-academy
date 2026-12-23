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
  #h1(new-page:false)[Antiderivatives and Indefinite~Integrals]
  #h2[Reversing differentiation]

  The trolley in Section 3 had velocity $v(t)=3-t$ metres per second. We drew two triangles to find its displacement over five seconds. Now imagine that a camera has lost every frame of the journey. Could we reconstruct the position of the trolley at *any* time from the velocity record?

  In MATH110 you started with a position function $s$ and calculated its derivative $s'$. Here the known function is $s'$. We seek a function whose derivative is $3-t$. Try the two terms separately. Which function has derivative 3? Which has derivative $-t$?

  #example("4.1",title:"A first reconstruction",solution:[
    The derivative of $3t$ is 3. The derivative of $-t^2$ is $-2t$, twice the term we want. Halving that term gives the candidate
    $ s(t)=3t-t^2/2. $
    Check by differentiating the whole expression:
    $ s'(t)=3-1/2(2t)=3-t. $
    At five seconds this particular function gives $15-25/2=2.5$ metres. Notice the starting position it assumes, $s(0)=0$.
  ])[Find one possible position function for the trolley. Check it against the velocity record.]

  #panel([Antiderivative])[
    A function $F$ is an *antiderivative* of $f$ on an open interval $I$ if $F$ is differentiable there and $F'(x)=f(x)$ for every $x$ in $I$.
  ]

  #activity([4.1])[A second camera records a trolley with position $q(t)=12+3t-t^2/2$. Compare the two velocities, the two positions at five seconds and the two displacements from time zero. Which information is lost on differentiation?]

  #pagebreak(weak:true)
  #h3[Building a polynomial one term at a time]

  Suppose the derivative you need is $6x^2$. Differentiation lowers a positive integer power by one, so try a cubic. Write the unknown coefficient as $A$. Differentiating $A x^3$ gives $3A x^2$. Matching coefficients gives $3A=6$, hence $A=2$.

  #example("4.2",title:"Matching powers and coefficients",solution:[
    Prepare a separate candidate for each term. The last column checks the choice.
    #readings(3,[Required term],[Candidate],[Derivative],
      [$6x^2$],[$2x^3$],[$6x^2$],
      [$-4x$],[$-2x^2$],[$-4x$],
      [$5$],[$5x$],[$5$])
    Differentiation distributes over addition. We can therefore add the candidates to obtain
    $ F(x)=2x^3-2x^2+5x. $
    In particular, a constant term in the derivative requires a linear term in the original function.
  ])[Find one antiderivative of $f(x)=6x^2-4x+5$.]

  #activity([4.2])[A student proposes $G(x)=3x^4-2x^3+7$ for the derivative $12x^3-6x^2+7$. Differentiate the proposal, identify the missing contribution and repair it. Can you keep the final 7 as well?]

  #h3[What counts as a check?]

  Suppose you test a proposed derivative at $x=0$ and $x=1$. The expressions $x$ and $x^2$ agree at both points, yet at $x=2$ one gives 2 and the other gives 4. A single mismatch disproves a candidate. To establish that a candidate works, simplify its derivative to the required expression throughout the stated interval.

  #pagebreak(weak:true)
  #h2[Families of antiderivatives]

  Sketch a curve whose slope at $x$ is $2x$. If you move the whole curve vertically by two units, what happens to the slope of each tangent?

  #pair("rate","family",[One slope at each input],[Three possible graphs])

  Each graph on the right has a horizontal tangent at zero. At $x=1$ each has slope 2. A vertical shift changes the height of the graph at every point while leaving every tangent slope unchanged.

  #example("4.3",title:"Selecting a graph by one point",solution:[
    Since $(x^2+C)'=2x$, every constant $C$ gives a candidate. At $x=1$ the required height is 3. Solve $1+C=3$ to get $C=2$. The upper curve, $F(x)=x^2+2$, passes through the given point.
  ])[Which graph in the family $F(x)=x^2+C$ passes through $(1,3)$?]

  #activity([4.3])[Find the member passing through $(-2,2)$. Does it also pass through $(2,3)$? Could any member of this family pass through both points?]

  We have shown that adding a constant always works. There is a more demanding question. Could a curve change its distance from $y=x^2$ as we move along the horizontal axis and still have exactly the same derivative everywhere? To rule this out we need a result from differential calculus.

  #pagebreak(weak:true)
  #h3[Why the constant gives every solution]

  Suppose $F$ and $G$ are antiderivatives of the same function $f$ on an open interval $I$. Measure their vertical separation by $H(x)=G(x)-F(x)$. Then
  $ H'(x)=G'(x)-F'(x)=f(x)-f(x)=0. $

  Choose any two points $u<v$ in $I$. Because $I$ is an interval, it contains the whole segment $[u,v]$. The function $H$ is continuous on that segment and differentiable in its interior. By the Mean Value Theorem there is a point $c$ between $u$ and $v$ for which
  $ H(v)-H(u)=H'(c)(v-u)=0. $
  Thus $H(v)=H(u)$. Fixing one point and letting the other vary shows that $H$ has one constant value $C$ throughout $I$.

  #panel([The complete family])[
    If $F$ is one antiderivative of $f$ on an interval, every antiderivative there has the form $F+C$, where $C$ is a real number. Conversely, every such function has derivative $f$.
  ]

  #example("4.4",title:"Recovering an unknown difference",solution:[
    The difference $G-F$ is constant on the interval. At 2 it equals $-1-6=-7$. Hence $G(x)=F(x)-7$ everywhere on the interval, including at 9. We obtain $G(9)=15-7=8$.
  ])[Two functions have the same derivative on $(0,10)$. Given $F(2)=6$, $G(2)=-1$ and $F(9)=15$, find $G(9)$.]

  #activity([4.4])[Two differentiable functions on the real line agree at $x=0$ and have the same derivative everywhere. Prove that they agree everywhere. Would agreement of the derivatives at zero alone suffice? Find a counterexample.]

  #pagebreak(weak:true)
  #h3[What if the domain has a gap?]

  Remove zero from the real line. You are left with two intervals, $(-infinity,0)$ and $(0,infinity)$. Take one point in each. The segment joining them passes through the missing point, so we cannot apply the preceding Mean Value Theorem argument across the gap.

  #example("4.5",title:"Two independent shifts",solution:[
    On either side of zero the derivative of $x^2$ is $2x$. We may shift the left graph by 1 and the right graph by 4:
    $ G(x)=cases(x^2+1 & "if " x<0, x^2+4 & "if " x>0). $
    At every point of its domain $G'(x)=2x$. However, $G(-1)-(-1)^2=1$ and $G(1)-1^2=4$. A single constant cannot equal both values.
  ])[Construct an antiderivative of $2x$ on the non-zero real numbers that cannot be written as $x^2+C$ with one constant throughout the domain.]

  #activity([4.5])[On the same domain find an antiderivative $H$ of $2x$ satisfying $H(-2)=7$ and $H(2)=1$. Could you define $H(0)$ so that the resulting function is continuous at zero? Compare the one-sided limits.]

  #h3[Which data determine a whole function?]

  One known height fixes the constant on the interval containing that height. If a domain consists of two separate intervals, a height on the first leaves the second free. The complete family for Example 4.5 is
  $ G(x)=cases(x^2+C_1 & "if " x<0, x^2+C_2 & "if " x>0). $
  You will meet this distinction again when you look for a function with derivative $1/x$. The gap at zero is then forced by the formula itself.

  #pagebreak(weak:true)
  #h2[Indefinite integral notation]

  We use the expression *indefinite integral* for a family of antiderivatives. On an interval where $F'=f$, write
  $ integral f(x) dif x = F(x)+C. $
  Read this as “the indefinite integral of $f(x)$ with respect to $x$”. The integrand $f(x)$ gives the derivative we want. The differential $dif x$ specifies the variable with respect to which the answer must be differentiated. The *constant of integration* $C$ can take any real value.

  #example("4.6",title:"Similar symbols, different answers",solution:[
    With no limits we seek all functions whose derivative is $2x$. They are $x^2+C$. With limits 0 and 3 we seek a number. The graph of $2x$ forms a triangle of base 3 and height 6, so its area is 9. Thus
    $ integral 2x dif x = x^2+C, quad integral_0^3 2x dif x=9. $
    There is no free constant in the area of a fixed triangle.
  ])[Interpret and evaluate $integral 2x dif x$ and $integral_0^3 2x dif x$. Use geometry for the second calculation.]

  #activity([4.6])[Write down the family $integral 4 dif x$ and the number $integral_1^5 4 dif x$. Now find $integral 4x dif t$, treating $x$ as a fixed parameter. Which derivative checks your last answer?]

  #panel([How many constants?])[
    Integrating $2x+3$ term by term gives $(x^2+C_1)+(3x+C_2)$. On one interval, $C_1+C_2$ ranges over all real numbers. Write the result as $x^2+3x+C$. Both terms describe the same input interval, unlike the separate branches in Example 4.5.
  ]

  #pagebreak(weak:true)
  #h2[Elementary antiderivative formulas]

  The most efficient way to build a table of primitives is to read familiar differentiation rules backwards. Begin with the power rule. Differentiating $x^(p+1)$ gives $(p+1)x^p$. When $p+1!=0$, divide by the extra factor:
  $ integral x^p dif x = x^(p+1)/(p+1)+C, quad p != -1. $
  For arbitrary real $p$ we can use this formula on $x>0$. It also applies on other intervals wherever the powers are defined and the differentiation rule holds. For a non-negative integer power it works on the entire real line. The case $p=0$ gives $integral 1 dif x=x+C$.

  #example("4.7",title:"Rewriting roots and fractions",solution:[
    Write $sqrt(x)=x^(1/2)$ and $1/x^3=x^(-3)$. Increase each exponent by 1 and divide by the new exponent:
    $ integral (3sqrt(x)-4/x^3+5) dif x
      &= 3 x^(3/2)/(3/2)-4 x^(-2)/(-2)+5x+C \
      &= 2x^(3/2)+2/x^2+5x+C. $
    For the middle term, differentiation gives $2(-2)x^(-3)=-4/x^3$. This check is worth doing whenever a negative exponent changes the sign.
  ])[Find all antiderivatives of $3sqrt(x)-4/x^3+5$ on $x>0$.]

  #activity([4.7])[Find $integral (6x^5+2/sqrt(x)-3/x^2) dif x$ for $x>0$. Differentiate your result. Which terms prevent you from using the original integrand at zero?]

  At $p=-1$ the proposed new exponent is zero. The derivative of $x^0=1$ is zero and the proposed coefficient involves division by zero. We need a different differentiation rule.


  #pagebreak(weak:true)
  #h3[Reciprocals and exponentials]

  On $x>0$, the derivative of $ln x$ is $1/x$. What can we use when $x<0$? There $-x$ is positive. The chain rule gives
  $ dif/(dif x) ln(-x)=1/(-x) dot (-1)=1/x. $
  Since $abs(x)$ equals $x$ on the positive side and $-x$ on the negative side, the single expression $ln abs(x)$ works on either interval:
  $ integral 1/x dif x = ln abs(x)+C. $
  As in Example 4.5, the two constants may be chosen independently if both sides are under consideration.

  #example("4.8",title:"A condition on the negative side",solution:[
    On $x<0$ we have $F(x)=3ln(-x)+C$. At $x=-1$, the logarithm is $ln 1=0$. Thus $C=2$ and $F(x)=3ln(-x)+2$. Differentiating gives $3/x$, which is negative throughout this interval.
  ])[Find $F$ on $(-infinity,0)$ given $F'(x)=3/x$ and $F(-1)=2$.]

  #h3[The base matters]

  Differentiating $e^x$ returns $e^x$. Differentiating $a^x$ for a positive constant $a$ returns $(ln a)a^x$. Compensate for the factor just as in the power rule:
  $ integral e^x dif x=e^x+C, quad
    integral a^x dif x = a^x/(ln a)+C quad (a>0, a!=1). $

  For example, $integral 2^x dif x=2^x/(ln 2)+C$. With base 1 the integrand is the constant 1, so the family is $x+C$.

  #activity([4.8])[On $x<0$ find an antiderivative of $2/x+3^x$. Check both terms. Can you use the same formula on $x>0$ if you write the logarithm with an absolute value?]

  #pagebreak(weak:true)
  #h3[Trigonometric and inverse trigonometric forms]

  Work in radians. In the table each entry on the right is one antiderivative. To recover the whole family add $C$ on the interval of interest.

  #readings(3,[Integrand],[One antiderivative],[Where to use it],
    [$cos x$],[$sin x$],[All real $x$],
    [$sin x$],[$-cos x$],[All real $x$],
    [$1/cos^2 x$],[$tan x$],[$cos x != 0$],
    [$1/sin^2 x$],[$-cot x$],[$sin x != 0$],
    [$1/(1+x^2)$],[$arctan x$],[All real $x$],
    [$1/sqrt(1-x^2)$],[$arcsin x$],[$-1<x<1$])

  The last two rows come from derivatives of inverse functions. For instance, if $y=arctan x$, then $tan y=x$. Differentiating gives $(1+tan^2 y)y'=1$, so $y'=1/(1+x^2)$. This is the integrand we bounded in Example 3.9.

  #example("4.9",title:"Checking a sign",solution:[
    The derivative of $cos x$ is $-sin x$, so a positive sine term requires a negative cosine. Reading the final term from the table gives
    $ integral (2sin x + 3/(1+x^2)) dif x
       = -2cos x + 3 arctan x+C. $
    Differentiation recovers both terms, with the required positive signs.
  ])[Find the indefinite integral of $2sin x+3/(1+x^2)$.]

  #activity([4.9])[Find the family for $cos x-2/sqrt(1-x^2)$ and state its interval. A colleague replaces your inverse sine term by $2 arccos x$. Use the identity $arcsin x+arccos x=pi/2$ to decide whether the families agree.]

  #pagebreak(weak:true)
  #h2[Initial-value problems]

  An equation such as $y'=f(x)$ specifies a slope at each input. A condition such as $y(x_0)=y_0$ specifies a point through which the graph must pass. Together they form an *initial-value problem*. The input $x_0$ need not be zero.

  If we know one antiderivative $F$ on an interval containing $x_0$, write $y(x)=F(x)+C$. Substitution gives $y_0=F(x_0)+C$. Solving for $C$ gives a convenient form:
  $ y(x)=y_0+F(x)-F(x_0). $
  Any constant already included in $F$ cancels in the difference. At $x=x_0$ the two copies of $F(x_0)$ cancel as well.

  #example("4.10",title:"A reading taken after the pump starts",solution:[
    The rate in litres per minute is $V'(t)=t^2$. An antiderivative is $t^3/3$. The reading at two minutes gives
    $ 10=8/3+C, quad C=22/3. $
    Hence $V(t)=t^3/3+22/3$ litres. At four minutes the tank contains $(64+22)/3=86/3$ litres. Check the model by differentiating and by evaluating $V(2)$.
  ])[Return to the pump in Section 1. It runs for four minutes with no outflow. The tank holds 10 litres at $t=2$. Find the volume at any time during the run and at the end.]

  #activity([4.10])[How much water was in the tank when pumping began? Find $V(4)-V(0)$ and compare it with Example 1.11. A student sets $C=10$. Which measurement would that choice describe?]

  The two methods have given the same change in volume. One used bounds on sums of rectangles. The other used a function with the prescribed derivative. Section 5 will establish the connection.

  #pagebreak(weak:true)
  #h3[Reconstructing the motion of the trolley]

  Return to the lost camera recording. Suppose a single frame survives, showing the trolley at the 12 m mark at time zero. In Example 4.1 we found one candidate. We can now say exactly how much freedom remains.

  #pair("velocity","position",[The recorded velocity],[Two possible journeys])

  #example("4.11",title:"A velocity record and one frame",solution:[
    Every position function has the form $s(t)=3t-t^2/2+C$. Substitution of $t=0$ gives $C=12$. Thus
    $ s(t)=12+3t-t^2/2. $
    The velocity is positive before 3 s and negative afterwards. The greatest position is $s(3)=16.5$ m. At 5 s the position is $s(5)=14.5$ m, giving displacement $14.5-12=2.5$ m. These values agree with the triangle calculations of Section 3.
  ])[Recover the position, the furthest point to the right and the displacement over the first five seconds.]

  #activity([4.11])[The lower journey starts at 4 m. Find its position at 3 s and at 5 s. How far apart are the trolleys at time $t$? If the only surviving frame instead showed a trolley at 11 m at 2 s, where did that trolley start?]

  #panel([Two checks for a proposed solution])[
    Differentiate to check the motion. Substitute the recorded time to check the position. Both curves in the figure pass the first check. Only one passes the check against the original frame.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 4]

  An antiderivative $F$ of $f$ satisfies $F'=f$. On an interval, the Mean Value Theorem tells us that two such functions differ by a constant. Separate intervals may carry independent constants.

  #panel([Three questions that use the same function])[
    - *Find one antiderivative of* $2x$. One answer is $x^2$.
    - *Find the indefinite integral of* $2x$. Give the family $x^2+C$.
    - *Solve* $y'=2x$ *with* $y(1)=4$. The condition selects $y=x^2+3$.
  ]

  The definite integral $integral_0^3 2x dif x$ asks for a number. Its value is 9, obtained here from the area of a triangle. In the next section we shall see why the difference $3^2-0^2$ produces the same answer.

  *Choosing a formula*

  + Rewrite roots and reciprocals as powers when useful. For $x^p$ increase the exponent by one and divide by the new exponent, provided $p!=-1$.
  + For $1/x$ use $ln abs(x)$ on an interval avoiding zero.
  + For $a^x$ with $a>0$ and $a!=1$, divide by $ln a$.
  + Recognise trigonometric and inverse trigonometric derivatives. Check the sign, the coefficient and the interval.

  *Checking a result*

  Differentiate the entire proposed expression. Terms independent of the integration variable disappear. If an initial value is given, substitute it into the original function as a separate check. A correct derivative alone cannot detect an incorrect constant.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 4]

  #prompt([4.1])[Find one antiderivative of $9x^2-8x+6$ and then the complete family. Which member takes the value 4 at $x=1$?]

  #prompt([4.2])[Two functions satisfy $F'=G'$ on $(-3,6)$. You know $F(-1)=8$, $G(-1)=3$ and $G(4)=10$. Find $F(4)$ and name the theorem that justifies your reasoning.]

  #prompt([4.3])[Find all functions with derivative $1/x$ on the non-zero real numbers and with $F(1)=5$. What additional information does $F(-1)=2$ supply?]

  #prompt([4.4])[Evaluate $integral 3t^2 dif t$, $integral 3t^2 dif x$ and $integral_0^2 3t^2 dif t$. For the last calculation use the area under $1+t^2$ found in Section 2 and linearity.]

  #prompt([4.5])[On $x>0$ find the indefinite integral of $4x^(3/2)-6/x^4+2/x$. Verify each coefficient by differentiation.]

  #prompt([4.6])[A student writes $integral (5^x+sin x) dif x=5^x+cos x+C$. Identify both errors and give the corrected family.]

  #prompt([4.7])[Find a function $F$ with $F'(x)=2/(1+x^2)+1/sqrt(1-x^2)$ and $F(0)=-1$. State the largest open interval containing zero on which the equation holds.]

  #prompt([4.8])[A tank receives water at $4+2t$ litres per minute for $0<=t<=5$. No water leaves. At minute 3 the tank holds 35 litres. Find its initial and final volumes and check the change geometrically.]

  #prompt([4.9])[A cart has velocity $6-2t$ m/s for $0<=t<=5$ and position 9 m at 1 s. Recover its position function. Find its displacement and total distance over the five seconds.]

  #prompt([4.10])[A colleague asks for a differentiable function on the real line satisfying $F'(x)=2x$, $F(-1)=0$ and $F(1)=2$. Decide whether this is possible. What changes if zero is removed from the domain?]
]

