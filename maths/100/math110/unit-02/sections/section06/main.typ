#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": branches

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Implicit and Logarithmic Differentiation]
  #h2[Explicit and implicit relationships]

  A pen moves along a circular guide of radius 5 cm. Its horizontal coordinate is 3 cm and is increasing. Is the pen moving up or down?

  With the origin at the centre, the coordinates satisfy $x^2+y^2=25$. Substitution gives $y^2=16$. The pen could be above or below the horizontal diameter. Follow each red tangent from left to right.

  #branches

  #example("6.1",title:"Two predictions from one measurement",solution:[
    Above the diameter, increasing $x$ reduces $sqrt(25-x^2)$, so the pen descends. Below the diameter the negative of that square root increases, so the pen rises. The sign of the height settles the question.
  ])[What extra observation would tell us the direction of vertical motion?]

  #activity([6.1])[Move the pen to the left half of the guide, with $x=-3$ and increasing. Find the two possible heights. Predict the sign of the slope at each point before doing any differentiation.]

  #pagebreak(weak:true)
  #h3[Choosing a branch near a point]

  #definition("Explicit and implicit descriptions")[
    An *explicit* rule $y=f(x)$ assigns a single output to each input in its domain. An *implicit* equation such as $x^2+y^2=25$ specifies a condition on a pair of coordinates. A *branch* is a part of the curve selected for study.
  ]

  A vertical line at $x=3$ meets the circle twice. Yet a small window around $(3,4)$ contains only points with $y>0$. In this window the equation determines a unique function of $x$. We say that $y$ is *locally* a function of $x$ there.

  #example("6.2",title:"Checking the two slopes",solution:[
    On $-5<x<5$ the upper branch has derivative
    $ (dif)/(dif x) sqrt(25-x^2)=(-2x)/(2sqrt(25-x^2))=-x/sqrt(25-x^2). $
    At 3 this is $-3/4$. The lower branch has the opposite derivative, giving $3/4$. On both branches the slope can be written $-x/y$ if we use the signed height of the point.
  ])[Verify the slopes shown in the diagram by differentiating each branch.]

  At $(5,0)$ the situation changes. Every small window around the point contains pairs with the same $x$ and opposite small heights. We can still write $x=sqrt(25-y^2)$ nearby. The choice of independent variable matters.

  #activity([6.2])[Consider $y^2=x+4$. Give both explicit branches. Which is appropriate near $(5,-3)$? Can the whole curve near $(-4,0)$ be described by a single $y$ for each $x$? Write $x$ as a function of $y$.]

  #pagebreak(weak:true)
  #h2[Implicit differentiation]

  Solving for both branches made us differentiate almost the same expression twice. Can we work directly with the equation? On a differentiable branch, write the dependence in full.
  $ x^2+(y(x))^2=25. $
  The equation holds throughout an interval. Differentiating two equal functions there must give equal derivatives. The outer square has rate $2y$ with respect to $y$. Its input has rate $y'$ with respect to $x$. The chain rule therefore gives
  $ 2x+2y y'=0. $
  When $y!=0$ we can isolate $y'$ and recover $-x/y$ at once. The two different answers at $x=3$ now come from inserting the two different values of $y$.

  #definition("Implicit differentiation")[
    On a differentiable branch $y=y(x)$, differentiate both sides with respect to $x$, keeping every dependence on $x$. Collect the terms in $y'$ and check its coefficient before dividing.
  ]

  #example("6.3",title:"A changing quantity inside a power",solution:[
    The point lies on the curve since $1+2^3=9$. Differentiating gives $2x+3y^2 y'=0$, so $y'=-2x/(3y^2)$ for $y!=0$. At $(1,2)$ the slope is $-1/6$.
  ])[Find the slope of $x^2+y^3=9$ at $(1,2)$.]

  #activity([6.3])[Differentiate $4x^2+9y^2=36$. Find the slope at $(0,2)$ and interpret it. At which two points does division fail?]

  #pagebreak(weak:true)
  #h3[When both factors change]

  In the product $x y(x)$, changing $x$ changes both factors. The product rule gives $y+x y'$. Keeping only $x y'$ would predict zero for the derivative of $x y$ when $y$ is a non-zero constant.

  #example("6.4",title:"Collecting the unknown rate",solution:[
    Differentiating term by term gives
    $ 2x+y+x y'+2y y'=0. $
    Move all terms without $y'$ to the right and factor the left.
    $ (x+2y)y'=-(2x+y), quad y'=-(2x+y)/(x+2y). $
    The fraction requires $x+2y!=0$. At $(1,2)$ the original sum is 7 and the coefficient is 5. The slope is $-4/5$.
  ])[Find the slope of $x^2+x y+y^2=7$ at $(1,2)$.]

  #activity([6.4])[The point $(2,1)$ also lies on this curve. Compute the slope there. Reflect the curve in $y=x$ to explain the relationship between your answer and the preceding one.]

  #h3[An unknown rate inside another function]

  #example("6.5",title:"A trigonometric constraint",solution:[
    The chain rule gives $y'+cos(y)y'=2x$, so $y'=2x/(1+cos y)$ wherever the denominator is non-zero. At $(0,0)$ this gives zero.
  ])[Differentiate $y+sin y=x^2$ and evaluate the slope at the origin.]

  #activity([6.5])[Find the slope of $e^y+x y=1+x$ at $(0,0)$. Show the term produced by each factor in the product.]

  #pagebreak(weak:true)
  #h2[Geometric applications]

  A point and a finite slope determine the tangent line. Use $X,Y$ for coordinates along that line so that the contact point $(a,b)$ stays fixed. For the circle $x^2+y^2=25$ and $b!=0$,
  $ Y-b=-a/b (X-a) quad ==> quad a X+b Y=25. $
  The last step uses $a^2+b^2=25$. This form has a geometric advantage. The line is perpendicular to the radius from the origin, as a circle tangent must be.

  #example("6.6",title:"A tangent without a finite slope",solution:[
    At $(3,4)$ the line is $3X+4Y=25$. At $(5,0)$ the original derivative equation would read $10+0 dot y'=0$, impossible for a finite $y'$. Reverse the roles of the variables. Near this point $x=sqrt(25-y^2)$ and
    $ (dif x)/(dif y)=-y/x=0 quad "at" quad (5,0). $
    The tangent is vertical, $X=5$. The radius is horizontal, so the same perpendicularity argument confirms the line. The formula $a X+b Y=25$ works here too.
  ])[Find the tangents at $(3,4)$ and $(5,0)$. Justify the second without dividing by zero.]

  #activity([6.6])[Find the tangents to $x^2+x y+y^2=7$ at $(1,2)$ and $(2,1)$. Where do the two lines intersect? Explain the position of this intersection using symmetry.]

  #panel([Before writing a tangent equation])[
    Substitute the proposed point in the original equation first. The expression $-x/y$ gives a number at $(1,1)$, but there is no tangent to this circle there.
  ]

  #pagebreak(weak:true)
  #h3[What if the equation reduces to zero equals zero?]

  Consider $y^2=x^2$. Differentiation gives $2y y'=2x$. At the origin this says $0=0$, which leaves every possible slope in play. Factoring the original equation tells us more.
  $ (y-x)(y+x)=0. $
  Two straight branches pass through the origin with slopes 1 and $-1$. Neither is vertical. This crossing is a *singular point* of the curve.

  #example("6.7",title:"Two branches with a shared tangent",solution:[
    The derivative equation $2y y'=4x^3$ again reduces to $0=0$. Factoring gives $(y-x^2)(y+x^2)=0$. The two branches have slopes $2x$ and $-2x$. Both give zero at the origin. There are two branches but just one tangent line, $Y=0$.
  ])[How many tangent lines does $y^2=x^4$ have at the origin?]

  #activity([6.7])[Compare $x^2+y^2=0$ and $(y-x)^2=0$ over the reals. Differentiate each equation at the origin, then use the original equations to determine what is actually present there.]

  #panel([What the calculation can establish])[
    Suppose we obtain $A y'=B$ at a point on the curve.
    - For $A!=0$, any differentiable branch there must have slope $B/A$.
    - For $A=0$ and $B!=0$ no finite slope satisfies the equation. Check for a vertical tangent by changing variables.
    - For $A=B=0$ inspect the original relation. Even squaring a simple equation can erase the slope information.
  ]

  Implicit differentiation assumes a differentiable branch. Establishing when such a branch exists in general is a separate theorem in multivariable calculus.

  #pagebreak(weak:true)
  #h2[Logarithmic differentiation]

  A rectangular display has width $w$ and height $h$, both changing with time. Its area is $A=w h$. Divide the product rule by the current area, assuming both lengths are positive.
  $ A'/A=(w'h+w h')/(w h)=w'/w+h'/h. $
  The *relative rate* of the product is the sum of the relative rates. Section 5 showed that $A'/A$ is precisely the derivative of $ln A$. We could have started with $ln A=ln w+ln h$ and differentiated the sum directly. Here the lengths and area denote numerical values in fixed units.

  #example("6.8",title:"A growing display",solution:[
    The relative rates are $0.6/30=0.02$ and $-0.2/20=-0.01$ per second. Hence $A'/A=0.01$ per second. The current area is $600$ cm², so $A'=6$ cm²/s. The product rule confirms $0.6 dot 20-30 dot 0.2=6$.
  ])[A display is 30 cm wide and 20 cm high. Its width increases at 0.6 cm/s and its height decreases at 0.2 cm/s. How fast is its area changing at that instant?]

  #activity([6.8])[At the same dimensions and width rate, what height rate would keep the instantaneous area rate at zero? Would keeping both rates constant preserve the area for the next ten seconds?]

  #definition("Logarithmic differentiation")[
    For a differentiable function $y$ on an interval where $y!=0$, write $ln abs(y)$ in a simpler form. Differentiate to find $y'/y$, then multiply by the original $y$ to obtain $y'$.
  ]

  #pagebreak(weak:true)
  #h3[Products, quotients and signs]

  Logarithms turn products into sums, quotients into differences and fixed powers of positive factors into multipliers. This can save several applications of the product and quotient rules. A factored derivative also shows which pieces contribute to the rate.

  #example("6.9",title:"Combining three factors",solution:[
    On $x>0$ all factors are positive. Write
    $ ln y=3 ln x+1/2 ln(1+x^2)-4ln(1+x). $
    The chain rule gives
    $ y'/y=3/x+x/(1+x^2)-4/(1+x). $
    Restore the original factor to obtain
    $ y'= (x^3 sqrt(1+x^2))/(1+x)^4 (3/x+x/(1+x^2)-4/(1+x)). $
    At 1 the relative rate is $3+1/2-2=3/2$, whereas the slope is $(sqrt(2)/16)(3/2)=3sqrt(2)/32$.
  ])[Find the derivative of $y=(x^3 sqrt(1+x^2))/(1+x)^4$ for $x>0$ and evaluate it at 1.]

  #activity([6.9])[Use logarithms to differentiate $y=(x+2)^5/((x+1)^2 sqrt(x))$ for $x>0$. At 1 calculate $y'/y$ and $y'$ separately.]

  #panel([When a factor is negative])[
    For $p q!=0$ the identity $ln abs(p q)=ln abs(p)+ln abs(q)$ follows from $abs(p q)=abs(p)abs(q)$. Each derivative is still of the form $p'/p$ or $q'/q$. Multiply the final sum by the signed value of $y$, even where $y<0$.
  ]

  #pagebreak(weak:true)
  #h3[Recovering points lost by taking logarithms]

  The function $y=(x-2)e^x$ is differentiable for every real $x$. To take a logarithm we must set aside $x=2$. To the left of 2 the function is negative, so we need the absolute value.

  #example("6.10",title:"A zero of the original function",solution:[
    For $x!=2$,
    $ ln abs(y)=ln abs(x-2)+x, quad y'/y=1/(x-2)+1. $
    Multiplication gives $y'=e^x(x-1)$ away from 2. The simplified expression suggests a slope of $e^2$ at 2. To verify this directly, use $y(2)=0$.
    $ (y(2+h)-y(2))/h=(h e^(2+h))/h=e^(2+h) -> e^2. $
    Thus the formula holds everywhere. The product rule gives the same result without any exclusions.
  ])[Find the derivative of $(x-2)e^x$, including the point where the function vanishes.]

  #activity([6.10])[For $y=(x-2)^2 e^x$, find the derivative away from 2 using logarithms. Check the slope at 2 using a difference quotient. Compare the tangent there with that in Example 6.10.]

  #panel([A zero can also conceal a corner])[
    The two functions $x$ and $abs(x)$ have the same logarithm of their absolute value for every $x!=0$. At zero the first has slope 1 and the second has no derivative. Information about the sign and the behaviour at the excluded point must come from the original function.
  ]

  #pagebreak(weak:true)
  #h2[General power functions]

  Section 3 developed the power rule using algebra. What should $x^sqrt(2)$ mean when the exponent cannot be written as a fraction? For a positive base we can use the exponential and logarithm from Section 5.

  #definition("Real powers of a positive base")[
    For $x>0$ and any fixed real $r$, define $x^r=e^(r ln x)$. This agrees with the familiar integer and rational powers. For example, raising $e^((m/n) ln x)$ to a positive integer power $n$ gives $x^m$, and the exponential selects the positive root.
  ]

  Differentiation now works for every real exponent on the same interval.
  $ (dif)/(dif x) x^r=e^(r ln x) dot r/x=r x^(r-1). $
  For a positive differentiable base $u(x)$ the chain rule supplies one further factor $u'(x)$.

  #example("6.11",title:"An irrational exponent",solution:[
    Since $1+x^2>=1$, the definition applies on the entire real line. The slope is
    $ 2sqrt(2)x(1+x^2)^(sqrt(2)-1). $
    At zero this gives zero. The horizontal tangent is consistent with the symmetry of the function.
  ])[Differentiate $(1+x^2)^sqrt(2)$ and state the domain.]

  #activity([6.11])[Differentiate $(3-x)^pi$ on the interval where the base is positive. If we assign value zero at $x=3$, find the left-hand slope from the definition.]

  #panel([Other real domains])[
    Integer powers and some rational powers have wider domains. For instance $x^(1/3)$ is real for negative $x$ as a cube root. The representation $e^((ln x)/3)$ only covers $x>0$. A negative base or a zero base requires a separate check.
  ]

  #pagebreak(weak:true)
  #h3[When the exponent changes too]

  In $x^3$ only the base changes. In $3^x$ only the exponent changes. Both change in $x^x$. To keep track of the two contributions, let $y=u(x)^(v(x))$ with $u>0$ and both functions differentiable. Taking logarithms gives a product.
  $ ln y=v ln u, quad y'/y=v' ln u+v u'/u. $

  #definition("Variable base and variable exponent")[
    $ (dif)/(dif x) u^v=u^v (v' ln u+v u'/u). $
    The first term inside the brackets comes from the exponent and the second from the base.
  ]

  #example("6.12",title:"A power of itself",solution:[
    On $x>0$, $ln y=x ln x$. The product rule gives $y'/y=ln x+1$, so $y'=x^x(ln x+1)$. Since $x^x$ is positive, the tangent is horizontal exactly when $ln x=-1$, at $x=1/e$.
  ])[Differentiate $x^x$ for positive $x$ and find where the tangent is horizontal.]

  #activity([6.12])[Differentiate $(1+x^2)^(sin x)$. Evaluate at zero and at $pi/2$. Identify the contribution that vanishes at $pi/2$ and explain why.]

  #panel([Two checks on the formula])[
    If $v=r$ is constant, $v'=0$ and only $r u^(r-1)u'$ remains. If $u=a>0$ is constant, $u'=0$ and the derivative becomes $a^v ln(a) v'$. These are the familiar power and exponential rules.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 6]

  #panel([Choosing a method])[
    - Given an equation involving $x$ and $y$, check the point and select a local branch. Differentiate with $y=y(x)$ and collect the terms containing $y'$.
    - Given a product of many factors, consider $ln abs(y)$. Restore the factor $y$ and check every excluded zero separately.
    - Given a positive base with a changing exponent, differentiate $v ln u$ as a product. Both factors can contribute.
  ]

  #h2(numbered:false)[Exercises for Section 6]

  Give the conditions under which each derivative formula applies.

  #prompt([6.1])[For $x^2+4y^2=20$ find both branches and their slopes at $x=2$. Verify your results by implicit differentiation.]

  #prompt([6.2])[Find the tangent to $x^3+y^3=3x y$ at $(3/2,3/2)$. What does the derivative equation give at the origin?]

  #prompt([6.3])[For $x y+ln y=2$ find the slope at $(2,1)$. State the restriction introduced by the logarithm.]

  #prompt([6.4])[Find the horizontal and vertical tangents of $x^2+4y^2=20$. Justify the vertical ones by reversing the variables.]

  #prompt([6.5])[Find the tangent lines at the origin for $y^2=x^2(1+x)$ by writing two differentiable branches near zero.]

  #prompt([6.6])[Differentiate $y=(x-1)^3(x+2)^2$ by logarithms. Verify the derivative at both zeros by another method.]

  #prompt([6.7])[Find the relative rate and the slope of $y=e^(2x)/sqrt(1+x^2)$ at $x=1$.]

  #prompt([6.8])[Differentiate $(2x+1)^(-sqrt(3))$ on its positive-base domain. Determine the sign of its slope.]

  #prompt([6.9])[Differentiate $x^(1/x)$ for $x>0$. Where is the tangent horizontal?]

  #prompt([6.10])[For $y=(2+sin x)^x$, find the slopes at 0 and $pi$. Explain why equal base values need not give equal slopes.]
]
