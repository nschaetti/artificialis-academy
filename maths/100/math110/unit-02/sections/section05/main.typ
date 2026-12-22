#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": reflection, cable

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Derivatives of Elementary Transcendental Functions]
  #h2[Trigonometric derivatives]

  A marker travels anticlockwise around a circle of radius one metre at one radian per second. Starting at the rightmost point, it has height $sin t$ above the horizontal diameter after $t$ seconds. Where is it rising fastest? At the top it changes direction, so we expect its vertical velocity there to be zero.

  The addition formula separates the starting angle $x$ from the small increment $h$. For $h!=0$,
  $ (sin(x+h)-sin x)/h
     =sin x (cos h-1)/h + cos x (sin h)/h. $
  Unit 1 gave $(sin h)/h -> 1$ in radians. The other quotient tends to zero, since near zero
  $ (cos h-1)/h = -(sin h)/h (sin h)/(1+cos h). $
  The first factor stays bounded and the second tends to zero. Only the term containing $cos x$ survives in the limit.

  #definition("Derivative of sine")[
    For every real angle $x$ measured in radians,
    $ (dif)/(dif x) sin x = cos x. $
  ]

  #example("5.1",title:"The height and the velocity",solution:[
    The vertical velocity is $cos t$ metres per second. It is greatest at $t=0$ and again after each full turn. At $t=pi/2$ the marker is one metre above the diameter and the vertical velocity is zero. It is still moving horizontally.
  ])[When is the marker rising fastest? What happens at the top?]

  #activity([5.1])[Compare the heights and vertical velocities at $t=pi/6$ and $t=5pi/6$. Why does a photograph showing only the height fail to tell you the direction of motion?]

  #pagebreak(weak:true)
  #h3[The horizontal component and the choice of unit]

  The horizontal coordinate of the same marker is $cos t$. The cosine addition formula gives
  $ (cos(x+h)-cos x)/h
     =cos x (cos h-1)/h - sin x (sin h)/h. $
  The same two limits now give $(dif)/(dif x) cos x=-sin x$. At the top the horizontal velocity is $-1$ m/s. The minus sign records motion to the left.

  Why did the unit of angle matter? On a unit circle the arc swept out by an angle of $h$ radians has length $abs(h)$. This is the comparison used to obtain the sine limit. A step of one degree sweeps out only $pi/180$ units of arc.

  #example("5.2",title:"A sensor calibrated in degrees",solution:[
    If the reading is $d$ degrees, the height is $H(d)=sin(pi d/180)$. By the chain rule
    $ H'(d)=pi/180 cos(pi d/180). $
    At zero the rate is about $0.01745$ metres per degree. A change of one radian would require about $57.3$ degrees.
  ])[What is the sensitivity of the height to a small change in the degree reading at zero?]

  #activity([5.2])[A motor turns the marker at 90 degrees per second, starting at the rightmost point. Write its horizontal coordinate as a function of time in seconds. Find the horizontal velocity after one second.]

  #panel([A check on both signs])[
    The squared distance from the centre stays equal to one. Differentiating $cos^2 t+sin^2 t$ gives
    $ 2cos t (-sin t)+2sin t cos t=0. $
    A missing minus sign would make the calculation predict a changing distance.
  ]

  #pagebreak(weak:true)
  #h3[Quotients and reciprocals]

  On any interval where $cos x!=0$, use $tan x=sin x/cos x$. The quotient rule gives
  $ (dif)/(dif x) tan x=(cos^2 x+sin^2 x)/cos^2 x=sec^2 x. $
  On the same interval $sec x=1/cos x$, so its derivative is $sin x/cos^2 x=sec x tan x$. Exchanging sine and cosine changes the signs because the derivative of cosine carries a minus sign.

  #align(center,table(columns:3,align:center,inset:5pt,stroke:none,
    fill:(i,j)=>if calc.even(j){rgb("#E8F1FA")},
    [Function],[Derivative],[Condition],
    [$tan x$],[$sec^2 x$],[$cos x!=0$],
    [$sec x$],[$sec x tan x$],[$cos x!=0$],
    [$cot x$],[$-csc^2 x$],[$sin x!=0$],
    [$csc x$],[$-csc x cot x$],[$sin x!=0$]))

  #example("5.3",title:"A rotating beam",solution:[
    The spot lies at $s=4tan theta$ metres along the wall. Its rate is
    $ (dif s)/(dif t)=4sec^2 theta dot 0.2. $
    At $theta=pi/4$ this is $1.6$ m/s. At zero it is only $0.8$ m/s. Equal turns of the beam sweep out longer distances as it approaches a direction parallel to the wall.
  ])[A lamp is 4 m from a straight wall. Its beam turns at 0.2 rad/s. The angle $theta$ is measured from the perpendicular, with $abs(theta)<pi/2$. Compare the spot speeds at zero and $pi/4$.]

  #activity([5.3])[Derive the last two rows from $cot x=cos x/sin x$ and $csc x=1/sin x$. Then differentiate $cot(3x)$, including the restrictions on $x$.]

  #pagebreak(weak:true)
  #h2[Exponential derivatives]

  Suppose a signal doubles every second. Its strength is $2^t$ when it starts at 1. Over a time step $h$ the strength is multiplied by $2^h$, wherever the step starts. Consequently
  $ (2^(t+h)-2^t)/h=2^t q(h), quad q(h)=(2^h-1)/h. $
  A single limit at zero will therefore settle the question at every time.

  #align(center,table(columns:3,align:center,inset:5pt,stroke:none,
    fill:(i,j)=>if calc.even(j){rgb("#E8F1FA")},
    [$h>0$],[$q(-h)$],[$q(h)$],
    [1],[0.500000],[1.000000],
    [0.1],[0.669670],[0.717735],
    [0.01],[0.690750],[0.695555],
    [0.001],[0.692907],[0.693387]))

  The values suggest a common limit near $0.693$. To prove that it exists we use the continuity and exponential laws from Unit 1, together with a comparison of two means.

  #example("5.4",title:"Halving the time step",solution:[
    The identity $2^h-1=(2^(h/2)-1)(2^(h/2)+1)$ gives
    $ q(h)=q(h/2)(2^(h/2)+1)/2. $
    Both factors are positive and the second exceeds 1. Thus $q(h/2)<q(h)$. For example $q(1/2)=2(sqrt(2)-1)$ lies below $q(1)=1$.
  ])[Show that halving a positive step decreases the secant slope.]

  #activity([5.4])[Show that $q(-h)=q(h)/2^h$. Explain why the two columns must have the same limit if the right-hand limit exists and is finite. Does comparing successive halvings alone cover all possible steps?]

  #pagebreak(weak:true)
  #h3[Why the limit exists]

  For $F(x)=2^x$, the height halfway between two inputs is the geometric mean of the two heights. Since $(sqrt(A)-sqrt(B))^2>=0$ for positive $A,B$,
  $ F((a+b)/2)=sqrt(F(a)F(b)) <= (F(a)+F(b))/2. $
  Thus the midpoint of the graph lies on or below the line joining the endpoints. Apply the same argument to each half. The quarter points also lie below the original line. Repeating gives the comparison at every fraction $m/2^n$ of the interval.

  Every point is a limit of such subdivision points, since the mesh width tends to zero. Continuity gives the comparison everywhere. On the interval from 0 to $k$, the line has height $1+h q(k)$ at $h$. Hence
  $ 0<h<k quad ==> quad 2^h<=1+h q(k) quad ==> quad q(h)<=q(k). $

  The set of slopes for $h>0$ has a greatest lower bound $c$ by completeness of the real numbers. For any $epsilon>0$ choose $k>0$ with $q(k)<c+epsilon$. Then $c<=q(h)<c+epsilon$ whenever $0<h<k$. This proves the right-hand limit. Activity 5.4 gives the left-hand limit.

  #example("5.5",title:"Keeping the limit away from zero",solution:[
    Comparing only opposite steps yields
    $ q(h)>=q(-h)=q(h)/2^h. $
    This alone gives no fixed positive lower bound. Instead, join $(-1,1/2)$ to $(h,2^h)$. At zero the chord is at least as high as the graph. Interpolating gives
    $ 1 <= (h/2+2^h)/(1+h). $
    Rearranging gives $q(h)>=1/2$ for every $h>0$.
  ])[Could the positive slopes approach zero?]

  #activity([5.5])[Use the chord from $-k$ to $h$ for positive $k,h$ to show $q(-k)<=q(h)$. Use the row for $0.01$ to bound $c$ to within $0.005$, allowing for rounding.]

  #pagebreak(weak:true)
  #h3[Choosing the natural base]

  We have proved $1/2<=c<=1$. Define $e=2^(1/c)$. Rescaling the exponent gives
  $ (e^h-1)/h = 1/c q(h/c) -> 1. $
  This characterises the natural base. Indeed, writing any $a>0$ as $2^r$ gives limit $r c$ by the same substitution for $r!=0$, and zero for $r=0$. Only $r=1/c$ gives 1.

  #definition("Exponential rates")[
    For $a>0$ and all real $x$,
    $ (dif)/(dif x) e^x=e^x, quad (dif)/(dif x) a^x=a^x ln a. $
    Here $ln a$ is the exponent to which $e$ must be raised to obtain $a$.
  ]

  For the first formula, factor $e^x$ out of the difference quotient and use the limit just proved. For the second, differentiate $e^(x ln a)$ by the chain rule. In particular $ln 2=c$ because $e^c=2$.

  #example("5.6",title:"A half-life",solution:[
    The mass is $M(t)=80(1/2)^(t/6)$ grams. Thus
    $ M'(t)=- (ln 2)/6 M(t). $
    At six hours the mass is 40 g and its rate is approximately $-4.62$ g/h. The mass lost per hour falls as the remaining mass falls.
  ])[A sample initially weighs 80 g and its mass halves every six hours. Find its instantaneous rate of change at six hours.]

  #activity([5.6])[A culture starts with 300 cells and doubles every four hours in a continuous model. Find the predicted rate at eight hours. Compare it with the average rate from hour 8 to hour 12. Explain the difference.]

  #pagebreak(weak:true)
  #h2[Derivatives of inverse functions]

  A square has area $A=s^2$. If a measurement of area changes slightly, how much does the inferred side length change? The inverse rule $s=sqrt(A)$ takes us back along the same relationship. We restrict $s$ to non-negative values so each area gives just one answer.

  #reflection

  Interchanging the coordinates reflects the graph in the line $y=x$. A horizontal step $h$ and vertical change $k$ on the original graph become a horizontal step $k$ and vertical change $h$ on the reflected graph. The two secant slopes are reciprocals whenever both changes are non-zero.

  #example("5.7",title:"Matching points on reflected graphs",solution:[
    The original input is $sqrt(9/4)=3/2$. The slope of the square function there is $2(3/2)=3$. The reflected tangent has slope $1/3$. This agrees with $1/(2sqrt(9/4))$.
  ])[Use reflection to find the slope of the square root at $9/4$.]

  #activity([5.7])[Restrict the square function to $x<=0$ instead. Find its inverse, the point corresponding to an area value of 4 and the slope of the reflected graph there. What changes in the picture?]

  #pagebreak(weak:true)
  #h3[When does the reciprocal rule apply?]

  We need only a short interval around the point of interest on which the function can be reversed. For example, $x^2$ can be reversed near 2 even though the entire parabola fails the horizontal line test.

  #definition("Inverse derivative rule")[
    Suppose $f$ is continuous and strictly monotone on an open interval containing $a$, and differentiable at $a$ with $f'(a)!=0$. If $b=f(a)$ and $g$ is the inverse on this branch, then
    $ g'(b)=1/(f'(a))=1/(f'(g(b))). $
  ]

  To see why, put $x=g(y)$. As $y -> b$, we have $x -> a$. Indeed, choose two inputs arbitrarily close to $a$ on opposite sides. Their outputs bracket $b$, and monotonicity keeps inverse images of all intervening values between those inputs. For $y!=b$,
  $ (g(y)-g(b))/(y-b)=(x-a)/(f(x)-f(a)) -> 1/(f'(a)). $
  The non-zero limit in the denominator justifies taking the reciprocal. We can now check the formula by differentiating $f(g(y))=y$ to get $f'(g(y))g'(y)=1$.

  #example("5.8",title:"A vertical tangent",solution:[
    The cube function is strictly increasing, but its slope at zero is zero. The inverse quotient at zero is $root(3,h)/h=1/(root(3,h))^2$. It grows without bound from either side. The reflected tangent is vertical.
  ])[Does the inverse of $x^3$ have a finite derivative at zero?]

  #activity([5.8])[Let $f(x)=x^3+x$. Show it is strictly increasing by factoring $f(v)-f(u)$ for $v>u$. Find $(f^(-1))'(10)$ without solving a general cubic equation.]

  #pagebreak(weak:true)
  #h2[Logarithmic derivatives]

  How much time must pass before a growing signal reaches a specified strength? If the signal is $e^t$, the waiting time for level $x$ is $ln x$. The exponential is continuous and strictly increasing, with positive derivative at every input. Its inverse exists for $x>0$.

  Put $t=ln x$. The exponential slope at $t$ is $e^t=x$. The reciprocal rule immediately gives
  $ (dif)/(dif x) ln x=1/x quad (x>0). $
  A unit increase in a large target level costs less extra time than the same increase in a small target.

  #example("5.9",title:"Time to reach a target",solution:[
    Solving $x=5e^(2t)$ gives $T(x)=1/2 ln(x/5)$. By the chain rule,
    $ T'(x)=1/2 dot 1/(x/5) dot 1/5=1/(2x). $
    At level 20 the rate is $1/40$ seconds per unit of signal. The same result follows by inverting the signal rate $2x$ at that level.
  ])[A signal is $5e^(2t)$ at time $t$ seconds. How sensitive is the time of arrival to a change in the target near 20?]

  #activity([5.9])[Find the time sensitivity at level 100 in Example 5.9. Compare the exact extra times required to go from 20 to 22 and from 100 to 110. Explain why the two answers agree.]

  #panel([Absolute and relative changes])[
    When $u>0$ is differentiable, $(ln u)'=u'/u$. This is the instantaneous rate per unit of the current value. For $u=5e^(2t)$ it stays at 2 per second even while the absolute rate increases.
  ]

  #pagebreak(weak:true)
  #h3[Changing the base and checking the input]

  If $a>0$ and $a!=1$, then $log_a x=(ln x)/(ln a)$. The denominator is a non-zero constant. For $u>0$ differentiable,
  $ (dif)/(dif x) log_a u=(u')/(u ln a). $
  For $0<a<1$ the negative denominator reverses the sign of the inner rate.

  #example("5.10",title:"A logarithm of a quadratic",solution:[
    For $x< -2$ or $x>2$, the argument is positive and $F'(x)=(2x)/((x^2-4)ln 2).$
    This formula has a value at zero, but $F(0)$ does not.
  ])[Differentiate $F(x)=log_2 (x^2-4)$ and state where your result holds.]

  #activity([5.10])[Differentiate $log_(1/2) (1+x^2)$. Decide where its slope is positive and explain how this agrees with the base and the inner function.]


  On an interval where $u<0$, write $ln abs(u)=ln(-u)$. The derivative is $(-u')/(-u)=u'/u$. Where $u>0$ the ordinary rule gives the same formula.

  #example("5.11",title:"Two branches",solution:[
    We obtain $2/(2x-1)$ on both sides of $1/2$. At zero the slope is $-2$. At $1/2$ the logarithm is undefined.
  ])[Find the slope of $ln abs(2x-1)$ at zero.]

  #activity([5.11])[Compare $ln(x^2)$ and $2ln x$ and their derivatives. How does using $2ln abs(x)$ change the domain?]

  #pagebreak(weak:true)
  #h2[Inverse trigonometric derivatives]

  A point on a unit circle has height $x$. Which angle produced it? Restricting the angle to $[-pi/2,pi/2]$ selects the right semicircle. On this branch $y=arcsin x$ means $sin y=x$, and $cos y$ is the non-negative horizontal coordinate.

  For $-1<x<1$, that coordinate is $sqrt(1-x^2)>0$. The sine slope is non-zero, so the inverse derivative rule gives
  $ (dif)/(dif x) arcsin x=1/(cos y)=1/sqrt(1-x^2). $
  For $arccos x$ choose the upper semicircle, with angles in $[0,pi]$. Now $cos y=x$ and $sin y=sqrt(1-x^2)$, so the slope is $-1/sqrt(1-x^2)$.

  #example("5.12",title:"Recovering an angle from a height",solution:[
    At height 0 the horizontal coordinate is 1 and the inverse slope is 1. At height $sqrt(3)/2$ the horizontal coordinate is $1/2$ and the slope is 2. Near the top a small change of height corresponds to a larger angular change.
  ])[Compare the sensitivity of $arcsin x$ at 0 and $sqrt(3)/2$. Give the angular rates in radians per unit of height.]

  #activity([5.12])[Find the derivative of $arccos(2x)$ and state the domains of the function and its derivative. Explain its sign from the upper semicircle.]

  #panel([At the ends of the branch])[
    Both inverse functions have values at $-1$ and 1. At each end the corresponding direct function has slope zero. The one-sided inverse secant slopes are reciprocals of non-zero slopes tending to zero. They become unbounded, positive for arcsine and negative for arccosine.
  ]

  #pagebreak(weak:true)
  #h3[Recovering an angle from a slope]

  On $(-pi/2,pi/2)$ the tangent increases continuously from arbitrarily large negative values to arbitrarily large positive values. If $y=arctan x$, then $tan y=x$ and $sec^2 y=1+tan^2 y=1+x^2$. Thus
  $ (dif)/(dif x) arctan x=1/(1+x^2) quad (x in RR). $

  Imagine a camera aimed at a trolley travelling along a straight rail. The camera is 5 m from the rail. If $s$ is signed distance along the rail from the point nearest the camera, the aiming angle from the perpendicular is $theta=arctan(s/5)$.

  #example("5.13",title:"Tracking the trolley",solution:[
    Differentiating with respect to time gives
    $ (dif theta)/(dif t)=1/(1+(s/5)^2) dot 2/5=10/(25+s^2). $
    The camera turns at $0.4$ rad/s when $s=0$ and at $0.2$ rad/s when $s=5$. The same distance along the rail occupies less of the field of view as the trolley moves away.
  ])[The trolley moves in the positive direction at 2 m/s. Compare the angular rates at $s=0$ and $s=5$ m.]

  #activity([5.13])[Replace 5 m by a distance $d>0$. Find the angular rate at position $s$ for a constant speed $v>0$. At which two positions is it half the rate at the nearest point?]

  #panel([Which inverse?])[
    The expression $arctan x$ returns an angle. The expression $1/(tan x)$ returns a reciprocal where defined. At zero the former is zero and the latter is undefined. Writing $arctan$ avoids an ambiguity in the notation $tan^(-1)$.
  ]

  #pagebreak(weak:true)
  #h2[Hyperbolic functions]

  A circular path satisfies $X^2+Y^2=1$. What pair of functions traces the right branch of $X^2-Y^2=1$? Factor the left side as $(X+Y)(X-Y)$. The two positive numbers $e^t$ and $e^(-t)$ have product one. Setting $X+Y=e^t$ and $X-Y=e^(-t)$ and solving gives the following definitions.

  #definition("Hyperbolic cosine, sine and tangent")[
    $ cosh t=(e^t+e^(-t))/2, quad sinh t=(e^t-e^(-t))/2, $
    $ tanh t=(sinh t)/(cosh t), quad t in RR. $
    The denominator is always positive. The construction gives $cosh^2 t-sinh^2 t=1$.
  ]

  Since $(e^(-t))'=-e^(-t)$, differentiating the sum produces the difference and conversely. In particular,
  $ (cosh t)'=sinh t, quad (sinh t)'=cosh t. $
  The positive sign in the first formula distinguishes it from the circular cosine rule.

  #example("5.14",title:"A point and a tangent on the hyperbola",solution:[
    At $t=ln 2$ the two exponentials are 2 and $1/2$. Thus $X=5/4$ and $Y=3/4$. Indeed, $25/16-9/16=1$. The rates are $X'=3/4$ and $Y'=5/4$. For each unit of horizontal change the local vertical change is $Y'/X'=5/3$.
  ])[Find the point and tangent slope when $t=ln 2$.]

  #activity([5.14])[Use the quotient rule and the hyperbolic identity to show that $(tanh t)'=1/cosh^2 t=1-tanh^2 t$. What are the value and slope of the hyperbolic tangent at zero?]

  #pagebreak(weak:true)
  #h3[The shape of a suspended cable]

  A flexible uniform cable hanging freely under its own weight between two supports forms a *catenary*. Taking the lowest point as the origin, a model for its height is
  $ H(x)=a(cosh(x/a)-1), quad a>0. $
  Both $x$ and $a$ are lengths. Their ratio has no units, as required by the exponential in the definition of $cosh$.

  #v(6mm)
  #cable

  #align(center,text(size:9pt)[Cable with $a=2$ m between supports at $x=plus.minus 3$ m.])

  #example("5.15",title:"The angle of the cable",solution:[
    Multiplying by the inner derivative $1/a$ gives $H'(x)=sinh(x/a)$. At $x=2$ m the slope is $sinh 1 approx 1.175$. The angle above the horizontal is $arctan(1.175) approx 0.866$ radians, or about $49.6 degree$. At the lowest point the slope is $sinh 0=0$.
  ])[For the cable shown, find the slope and tangent angle two metres to the right of the centre. Check the slope at the centre.]

  #activity([5.15])[Calculate the height and signed slope at each support. Explain why the heights agree while the slopes have opposite signs. If the cable were traced from left to right, where would the height decrease?]

  #pagebreak(weak:true)
  #h3[Reversing the hyperbolic functions]

  The formula for $sinh y$ is strictly increasing from $-infinity$ to $infinity$ because both $e^y$ and $-e^(-y)$ increase. Write $y=op("arsinh") x$ when $x=sinh y$. Then $cosh y=sqrt(1+x^2)$, so the inverse slope is $1/sqrt(1+x^2)$.

  Hyperbolic cosine is even. Choose $y>=0$ for its inverse $op("arcosh") x$. It increases on this branch since $cosh y=sqrt(1+sinh^2 y)$ and $sinh y>=0$. For $x>1$, the original slope is $sinh y=sqrt(x^2-1)$. At $x=1$ the inverse has a vertical tangent.

  Finally $tanh y=(e^(2y)-1)/(e^(2y)+1)$ increases from $-1$ to 1 without reaching either bound. Its slope is $1-tanh^2 y$. Taking reciprocals gives the last row.

  #align(center,table(columns:3,align:center,inset:5pt,stroke:none,
    fill:(i,j)=>if calc.even(j){rgb("#E8F1FA")},
    [Inverse],[Derivative],[Slope domain],
    [$op("arsinh") x$],[$1/sqrt(1+x^2)$],[$RR$],
    [$op("arcosh") x$],[$1/sqrt(x^2-1)$],[$x>1$],
    [$op("artanh") x$],[$1/(1-x^2)$],[$abs(x)<1$]))

  #example("5.16",title:"Locating a given slope",solution:[
    Solve $m=sinh(x/2)$ to obtain $x=2op("arsinh") m$ in metres. Thus $dif x/dif m=2/sqrt(1+m^2)$. At $m=1$ this is $sqrt(2)$ metres per unit of slope.
  ])[For the preceding cable, how sensitive is the location to the measured slope near $m=1$?]

  #activity([5.16])[Solve $x=tanh y$ for $e^(2y)$ and hence express $op("artanh") x$ using logarithms. Differentiate to check the table. Why must $abs(x)<1$?]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 5]

  For each row below the input is $u=u(x)$. Multiply the listed rate by $u'(x)$ to obtain the derivative with respect to $x$. The last column describes where the outer derivative exists.

  #align(center,table(columns:3,align:center,inset:5pt,stroke:none,
    fill:(i,j)=>if calc.even(j){rgb("#E8F1FA")},
    [Output],[Rate with respect to $u$],[Input],
    [$sin u$, $cos u$],[$cos u$, $-sin u$],[All radians],
    [$tan u$, $sec u$],[$sec^2 u$, $sec u tan u$],[$cos u!=0$],
    [$cot u$, $csc u$],[$-csc^2 u$, $-csc u cot u$],[$sin u!=0$],
    [$e^u$, $a^u$],[$e^u$, $a^u ln a$],[$RR$, $a>0$],
    [$ln u$, $log_a u$],[$1/u$, $1/(u ln a)$],[$u>0$, $a>0$, $a!=1$],
    [$ln abs(u)$],[$1/u$],[$u!=0$],
    [$arcsin u$, $arccos u$],[$1/sqrt(1-u^2)$, $-1/sqrt(1-u^2)$],[$abs(u)<1$],
    [$arctan u$],[$1/(1+u^2)$],[$RR$],
    [$sinh u$, $cosh u$],[$cosh u$, $sinh u$],[$RR$],
    [$tanh u$],[$1-tanh^2 u$],[$RR$],
    [$op("arsinh") u$],[$1/sqrt(1+u^2)$],[$RR$],
    [$op("arcosh") u$],[$1/sqrt(u^2-1)$],[$u>1$],
    [$op("artanh") u$],[$1/(1-u^2)$],[$abs(u)<1$]))

  #panel([Reconstructing a forgotten rule])[
    - For a quotient or reciprocal, start with sine and cosine or their hyperbolic counterparts.
    - For an exponential, separate the starting value from the growth factor. The natural base gives unit slope at zero.
    - For an inverse, choose a branch, find the matching input and take the reciprocal of its non-zero slope. Use the branch to select the sign of each square root.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 5]

  Give exact answers unless an estimate is requested. State where each derivative exists. All angles are in radians unless specified otherwise.

  #prompt([5.1])[A height is $H(t)=3sin(2t-pi/6)$ metres at time $t$ seconds. Find the vertical velocity at zero and the first positive time at which the velocity vanishes.]

  #prompt([5.2])[Differentiate $sec x-tan x$. Show that its derivative is negative everywhere the expression is defined.]

  #prompt([5.3])[Use the fundamental exponential limit to evaluate $lim_(h->0) (3^(2h)-1)/h$ and $lim_(h->0) (e^(3h)-1)/(sin(2h))$.]

  #prompt([5.4])[A signal $S(t)=120e^(-0.3t)$ is measured in volts for $t>=0$ seconds. When does it first reach 30 V? How rapidly is it changing then?]

  #prompt([5.5])[Let $g$ be the inverse of $f(x)=e^x+x$. Justify the existence of the inverse and find $g'(1)$ and $g'(e+1)$.]

  #prompt([5.6])[Differentiate $ln abs((x-1)/(x+1))$. Compare its domain with that of $ln((x-1)/(x+1))$.]

  #prompt([5.7])[Find the slope of $log_3 (cos x)$ at $pi/3$. Describe all intervals where the function is defined.]

  #prompt([5.8])[Find the derivative of $arcsin(sin x)$ on $(-pi/2,3pi/2)$. Examine the point $pi/2$ using the two branches.]

  #prompt([5.9])[Differentiate $arctan(e^x)$ and express the result in terms of $cosh x$. Check that the slope is even.]

  #prompt([5.10])[A cable has height $H(x)=4(cosh(x/4)-1)$ in metres. Find the horizontal position where the slope is 1. Express it using a logarithm.]

  #prompt([5.11])[Differentiate $ln(cosh x)$. Use exponentials to find the limiting slopes as $x -> plus.minus infinity$.]

  #prompt([5.12])[Compare the domains and derivatives of $op("arcosh")(x^2)$ and $op("arsinh")(x^2)$. Check the endpoints of the first domain.]
]
