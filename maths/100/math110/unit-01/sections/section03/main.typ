#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": envelope, sector

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Calculating Limits]
  #h2[Fundamental limit laws]

  The width $w$ and height $h$ of a screen approach 4 cm and 3 cm. Write the lengths as $4+u$ and $3+v$. The area in square centimetres is
  $ (4+u)(3+v)=12+3u+4v+u v. $
  If both errors have magnitude below 0.01, the area differs from 12 by less than $0.03+0.04+0.0001=0.0701$. Smaller errors give tighter bounds.

  #definition("Starting limits and arithmetic laws")[
    For real constants $a$ and $c$ we have
    $ lim_(x -> a) c=c, quad lim_(x -> a) x=a. $
    Suppose $f(x) -> L$ and $g(x) -> M$ as $x -> a$, with $L$ and $M$ finite. On their common domain, as $x -> a$,
    $ f(x) plus.minus g(x) &-> L plus.minus M, &
      c f(x) &-> c L, \
      f(x)g(x) &-> L M, &
      (f(x))/(g(x)) &-> L/M quad (M != 0). $
  ]

  For the constant function the output error is zero. For the identity function the output error is exactly the input error. These two facts are enough to start building more complicated limits.

  #example("3.1",title:"Combining measurements",solution:[
    The perimeter is $2(w+h)$, so it approaches $2(4+3)=14$ cm. The product law gives $w h -> 4 dot 3=12$ square centimetres.
  ])[Find the limiting perimeter and area of the screen using the laws.]

  #activity([3.1])[Using the same screen, find the limits of $w-h$, $w/h$ and $w^2+h^2$. Which calculation requires a non-zero limiting height?]

  #pagebreak(weak:true)
  #h3[Checking the conditions]

  Why does the quotient law require $M != 0$? Suppose $g(x)$ approaches 3. Eventually it lies between 2 and 4, so division by $g(x)$ cannot magnify a small error without bound. More generally, if $M != 0$, require $abs(g(x)-M)<abs(M)/2$. Then $abs(g(x))>abs(M)/2$, keeping the denominator away from zero.

  What if both limits are zero? As $x -> 0$, compare
  $ x/x=1, quad x^2/x=x, quad abs(x)/x=cases(-1 & x<0, 1 & x>0.) $
  All three quotients have the form $0/0$ on substitution. The first approaches 1, the second approaches 0 and the third has no two-sided limit. We call $0/0$ an *indeterminate form*. It tells us that we need more information about the functions.

  #definition("Powers and roots")[
    If $f(x) -> L$ and $n$ is a positive integer, then
    $ f(x)^n -> L^n, quad root(n,f(x)) -> root(n,L). $
    For even roots require $L>=0$ and a non-negative radicand throughout the approach. For negative integer powers also require $L != 0$, since a reciprocal is involved.
  ]

  Repeated multiplication gives the power law. For a root at a domain endpoint, use the available side. For instance, $sqrt(x) -> 0$ as $x -> 0^+$.

  #example("3.2",title:"From an area to a length",solution:[
    The diagonal is $sqrt(w^2+h^2)$. Its radicand is a sum of squares and approaches $4^2+3^2=25$. The root law gives a limiting diagonal of 5 cm.
  ])[Find the limit of the screen diagonal. Check the condition on the square root.]

  #activity([3.2])[Suppose $u(x) -> -8$ and $v(x) -> 0$. What can the laws tell you about $root(3,u(x))$, $sqrt(u(x))$, $v(x)/u(x)$ and $u(x)/v(x)$? Work over the real numbers.]

  #pagebreak(weak:true)
  #h2[Direct substitution]

  Consider the polynomial $P(x)=2x^3-5x+4$. Start with $x -> 2$ and follow the operations in the order in which you would evaluate the polynomial.
  $ x -> 2 quad ==> quad x^3 -> 8 quad ==> quad 2x^3 -> 16. $
  Meanwhile $5x -> 10$. Combining the parts gives $16-10+4=10$. This is exactly $P(2)$. The same reasoning works for every polynomial, since each is built from constants and the identity using finitely many sums and products.

  #panel([When substitution works])[
    For a polynomial $P$, $lim_(x -> a) P(x)=P(a)$. For polynomials $P$ and $Q$, if $Q(a) != 0$, then
    $ lim_(x -> a) (P(x))/(Q(x))=(P(a))/(Q(a)). $
    More generally, a function is *continuous at* $a$ when its value there is defined and equals its limit there. Once continuity at the point is known, substitution follows directly.
  ]

  #example("3.3",title:"Checking a nested expression",solution:[
    The radicand approaches $2^2+5=9$. It is positive for every real input. The numerator therefore approaches $3+1=4$. The denominator approaches $2^2-1=3$, which is non-zero. Hence the limit is $4/3$.
  ])[Evaluate $lim_(x -> 2) (sqrt(x^2+5)+1)/(x^2-1)$. State why each operation is allowed.]

  Substitution can also be useful when it fails. If the numerator approaches a non-zero number and the denominator approaches zero, a finite quotient limit is impossible. Otherwise multiplying that finite limit by zero would force the numerator limit to be zero. Check the signs on either side to find out more.

  #activity([3.3])[At $x=1$, sort the following into three groups. Which limit follows by substitution, which gives $0/0$, and which cannot be finite? Explain each choice.
    $ (x^2+1)/(x+1), quad (x^2-1)/(x-1), quad (x+1)/(x-1). $
  ]

  #pagebreak(weak:true)
  #h2[Algebraic simplification]

  In the last activity the middle quotient gives $0/0$. Its numerator and denominator both become small. Their *relative* sizes determine what the quotient does. A common factor lets us compare them exactly.

  #definition("Agreement near a point")[
    If two functions agree for all inputs with $0<abs(x-a)<r$ for some $r>0$, then either both have the same limit at $a$ or neither has a limit there. The functions may differ at $a$ itself.
  ]

  The interval with its centre removed is called a *punctured neighbourhood*. Every sufficiently close input used in the limit lies in this region. Replacing one formula by the other leaves all these outputs unchanged.

  #example("3.4",title:"The slope of a cubic curve",solution:[
    Substitution gives $0/0$. Factor the difference of cubes. For $x != 2$,
    $ (x^3-8)/(x-2) = ((x-2)(x^2+2x+4))/(x-2) = x^2+2x+4. $
    The polynomial has limit $4+4+4=12$ at 2. By agreement off the point, the original quotient also approaches 12. The secants therefore approach a tangent of slope 12.
  ])[For $y=x^3$, find the limiting slope of the secants through $(2,8)$ and $(x,x^3)$ as $x -> 2$.]

  It would be incorrect to evaluate the *original* quotient at 2 and write that its value is 12. The polynomial extends the simplified rule to an extra input. That extra value belongs to the polynomial.

  #activity([3.4])[Find $lim_(x -> -3)(x^2+x-6)/(x+3)$. Give the input restriction on the simplified identity. What value would fill the hole in the original graph?]

  #h3[Choosing a factor]

  If $P(a)=0$, the factor theorem tells us that $x-a$ divides the polynomial $P(x)$. When two polynomials vanish together, look for this factor in both. After cancelling, check the denominator again. A second common factor may remain.

  #pagebreak(weak:true)
  #h3[Fractions inside fractions]

  Section 1 used a difference quotient to study position. The same expression occurs for other functions. For $f(x)=1/x$, the change from input 2 to input $2+h$ involves a difference of reciprocals. A common denominator makes the small factor visible.

  #example("3.5",title:"Combining before dividing",solution:[
    Take $h != 0$ and $h != -2$. First work on the numerator alone.
    $ 1/(2+h)-1/2 = (2-(2+h))/(2(2+h)) = (-h)/(2(2+h)). $
    Dividing by $h$ and cancelling gives
    $ (1/(2+h)-1/2)/h = -1/(2(2+h)) -> -1/4. $
    The sign is a useful check. For small positive $h$, the larger denominator makes the reciprocal smaller.
  ])[Find $lim_(h -> 0) (1/(2+h)-1/2)/h$.]

  #activity([3.5])[Replace 2 by a fixed real number $a != 0$ in Example 3.5. Find the resulting limit in terms of $a$. Can the answer be positive?]

  #h3[A sign check for reciprocals]

  Compare the values at $h=-0.1$ and $h=0.1$. The simplified quotient gives $-1/3.8$ and $-1/4.2$, approximately $-0.2632$ and $-0.2381$. Both are negative, even though the input increments have opposite signs. For a negative increment the reciprocal increases, so the numerator is positive and the denominator is negative.

  #panel([Check the order of subtraction])[
    If you reverse the order of the two reciprocals, reverse the input difference as well. Changing just one sign changes the slope.
  ]

  #pagebreak(weak:true)
  #h3[Using a conjugate]

  The identity $(u-v)(u+v)=u^2-v^2$ turns a difference of square roots into a difference of radicands. Section 2 used this trick to improve numerical accuracy. It can also reveal a common factor.

  #example("3.6",title:"Removing a difference of roots",solution:[
    Multiply by $(sqrt(x+5)+3)/(sqrt(x+5)+3)$. This multiplier is 1 throughout the domain. For $x != 4$ near 4,
    $ (sqrt(x+5)-3)/(x-4) = (x+5-9)/((x-4)(sqrt(x+5)+3))
      = 1/(sqrt(x+5)+3). $
    The denominator now approaches 6, giving a limit of $1/6$.
  ])[Evaluate $lim_(x -> 4) (sqrt(x+5)-3)/(x-4)$.]

  #activity([3.6])[Evaluate $lim_(x -> 0) x/(sqrt(9+x)-3)$. Which part of the fraction should you rationalise?]

  #h3[Two roots in one numerator]

  Suppose you want to compare $sqrt(4+3h)$ with $sqrt(4+h)$ when $h$ is small. Both approach 2. To see how their difference compares with $h$, multiply by the sum of the roots divided by itself.
  $ (sqrt(4+3h)-sqrt(4+h))/h
    = ((4+3h)-(4+h))/(h(sqrt(4+3h)+sqrt(4+h))). $
  The numerator is $2h$. For $h != 0$ near zero we can cancel $h$, leaving $2/(sqrt(4+3h)+sqrt(4+h))$. The denominator approaches 4, so the limit is $1/2$.

  Notice the brackets around the second radicand. Subtracting the whole expression $4+h$ is essential. Losing the minus sign on $h$ would double the answer.

  #pagebreak(weak:true)
  #h2[The Squeeze Theorem]

  In the final exercise of Section 2 you met $x sin(pi/x)$. The sine factor keeps oscillating as $x$ approaches zero. The product law cannot be applied directly because one factor has no limit. Yet the height of each wave is constrained by the factor $x$.

  #envelope
  #align(center,text(size:9pt)[The curve $y=x sin(pi/x)$ stays in the shaded region between the two bounds.])

  Since $abs(sin(pi/x))<=1$, the magnitude of the product is at most $abs(x)$. This gives the two inequalities
  $ -abs(x)<=x sin(pi/x)<=abs(x) quad (x != 0). $
  The upper and lower boundaries meet at the origin. Moving towards zero forces every point between them towards height zero as well.

  #definition("The Squeeze Theorem")[
    Suppose $l(x)<=f(x)<=u(x)$ whenever $0<abs(x-a)<r$ for some $r>0$. If
    $ lim_(x -> a) l(x)=lim_(x -> a) u(x)=L, $
    then $lim_(x -> a) f(x)=L$.
  ]

  *Proof.* Choose any positive tolerance $epsilon$. Since $l(x)$ approaches $L$, it exceeds $L-epsilon$ sufficiently close to $a$. Likewise $u(x)$ is below $L+epsilon$ sufficiently close to $a$. Take the smallest of the two distances and $r$. Within that distance, excluding $a$ itself,
  $ L-epsilon < l(x) <= f(x) <= u(x) < L+epsilon. $
  This puts $f(x)$ within every chosen tolerance of $L$, as required.

  #activity([3.7])[Use the graph to find a distance from zero that guarantees $abs(x sin(pi/x))<0.02$. Would your distance still work if sine were replaced by cosine?]

  #pagebreak(weak:true)
  #h3[Finding useful bounds]

  The theorem requires both bounds to approach the same number. Knowing that $-1<=sin(pi/x)<=1$ alone leaves a gap of width 2. To close the gap we need a factor that shrinks, or some other reason for the bounds to come together.

  #example("3.7",title:"An oscillation around a moving centre",solution:[
    First identify the centre $2+x$. The distance from this centre is
    $ abs(x^2 cos(1/x)) <= x^2. $
    Adding the centre to the lower and upper bounds gives
    $ 2+x-x^2 <= F(x) <= 2+x+x^2. $
    Both outer expressions are polynomials with limit 2. The Squeeze Theorem gives $lim_(x -> 0) F(x)=2$.
  ])[Find the limit of $F(x)=2+x+x^2 cos(1/x)$ as $x -> 0$.]

  The absolute value is useful when a factor changes sign. Multiplying $-1<=sin(1/x)<=1$ by a negative $x$ reverses both inequalities. Bounding the magnitude first handles both signs in one step.

  #activity([3.8])[A sensor reading is $R(t)=5+3(t-2) sin(1/(t-2))$ for $t != 2$. Give upper and lower bounds valid on both sides of 2. Find the limit and a distance that guarantees an error below 0.06.]

  #h3[Returning to the circular pond]

  In Section 1 the areas of the inner and outer polygons bounded the area of a disk. We wanted to know whether the gap really disappears. The argument depended on the fact that $sin theta$ approaches zero as $theta$ approaches zero.

  Can we establish that fact without assuming that sine is continuous? We will compare three areas on the unit circle. The same comparison will tell us how fast the sine of a small angle approaches zero relative to the angle itself.

  #pagebreak(weak:true)
  #h2[Fundamental trigonometric limits]

  Take a positive angle $x<pi/2$, measured in *radians*. On a circle of radius 1, its arc has length $x$. Let $A=(1,0)$ and $B=(cos x,sin x)$. Extend the ray $O B$ to meet the vertical tangent at $A$ in the point $T$. Its height is $tan x$ because the horizontal distance from $O$ to $A$ is 1.

  #sector

  #example("3.8",title:"Comparing three areas",solution:[
    Both triangles have base $O A$ of length 1. Their heights are $sin x$ and $tan x$. The sector occupies the fraction $x/(2pi)$ of a disk of area $pi$. Hence
    $ underbrace(1/2 sin x, "triangle OAB") < underbrace(x/2, "sector OAB") < underbrace(1/2 tan x, "triangle OAT"). $
    Doubling gives $sin x < x < tan x$.
  ])[The smaller triangle lies inside the sector, which lies inside the larger triangle. Express the three areas in terms of $x$.]

  The sector formula explains why radians matter. In degrees a full turn is 360, so a sector of $d$ degrees has area $pi d/360$. Only in radians does the unit sector have area exactly half the angle measure.

  #activity([3.9])[Check the area comparison at $x=pi/6$ using exact values. Then use $sin(-x)=-sin x$ to explain why $abs(sin x)<=abs(x)$ for $abs(x)<pi/2$.]

  #pagebreak(weak:true)
  #h3[Why sine and cosine are continuous]

  The bound $-abs(x)<=sin x<=abs(x)$ gives $lim_(x -> 0) sin x=0$ by squeezing. To deal with cosine, use the half-angle identity
  $ 0 <= 1-cos x=2 sin^2(x/2) <= x^2/2. $
  Both bounds approach zero, so $cos x -> 1$. We now know both limits at zero without assuming continuity of either function.

  For any fixed angle $a$, let $h -> 0$. The addition formulas give
  $ sin(a+h)&=sin a cos h + cos a sin h -> sin a, \
    cos(a+h)&=cos a cos h - sin a sin h -> cos a. $
  These limits equal the values at $a$. Thus sine and cosine are continuous at every real angle. We can now use direct substitution for them. For tangent we also need $cos a != 0$.

  #h3[The sine quotient]

  Return to $sin x < x < sin x / cos x$ for $0<x<pi/2$. Divide the first inequality by $x$. Multiply the second by $cos x/x$, which is positive. Together these steps give
  $ cos x < (sin x)/x < 1. $
  Both bounds tend to 1. For negative inputs the ratio is unchanged because $sin(-x)/(-x)=sin x/x$. The two sides therefore agree.

  #panel([The fundamental sine limit])[
    $ lim_(x -> 0) (sin x)/x=1 quad ("radians"). $
    For small non-zero angles, sine and the angle itself have a ratio close to 1. At zero the quotient is still undefined.
  ]

  #example("3.9",title:"A change of angular units",solution:[
    Put $u=pi d/180$. Then $u -> 0$ and
    $ (sin(pi d/180))/d = pi/180 (sin u)/u -> pi/180. $
    The constant is the number of radians in one degree.
  ])[What is the limiting ratio of the sine of an angle to its numerical measure $d$ in degrees as $d -> 0$?]

  #pagebreak(weak:true)
  #h3[Recognising the same limit in a new expression]

  When the sine contains a multiple of the variable, arrange for its argument and the denominator to match. Keep track of any extra constant. For instance, setting $u=3x$ gives
  $ (sin(3x))/(2x)=3/2 (sin(3x))/(3x) -> 3/2. $
  This works because $3x$ approaches zero through non-zero values whenever $x$ does. We can also use the quotient law to obtain
  $ (tan x)/x=(sin x)/x dot 1/(cos x) -> 1 dot 1=1. $

  #example("3.10",title:"How fast does cosine approach one?",solution:[
    Use the identity $1-cos x=2 sin^2(x/2)$. To produce a matching denominator, write $x^2=4(x/2)^2$. Then
    $ (1-cos x)/x^2=1/2 ((sin(x/2))/(x/2))^2 -> 1/2. $
    The difference $1-cos x$ is therefore close to $x^2/2$ in the sense that the ratio of these two quantities approaches 1.
  ])[The bound on the previous page tells us that $1-cos x$ is at most $x^2/2$ near zero. Find $lim_(x -> 0)(1-cos x)/x^2$.]

  #activity([3.10])[Find the limits of $sin(5x)/sin(2x)$ and $(1-cos(3x))/x^2$ as $x -> 0$. In each case write down the factor that compensates for changing the denominator.]

  #h3[Closing the circle]

  The inscribed polygon in Section 1 had area $A_n=n/2 sin(2pi/n)$ in radians. Set $u=2pi/n$. As the number of sides grows, $u$ approaches zero from the right and
  $ A_n=pi (sin u)/u -> pi. $
  The outer polygon has area $n tan(pi/n)$. With $v=pi/n$ it becomes $pi (tan v)/v$, which also approaches $pi$. Both estimates converge to the known disk area. Since we used the disk area to compute the sector area, this is a consistency check.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 3]

  #panel([Choosing a method])[
    + Check the domain and try substitution where the laws allow it.
    + If substitution gives $0/0$, look for a common factor, a common denominator or a conjugate. Keep the excluded input visible.
    + For an oscillating factor, bound its magnitude. Check that both outer limits agree.
    + For trigonometric quotients near zero, use radians and match the argument of the sine to its denominator.
  ]

  #h2(numbered:false)[Exercises for Section 3]

  Justify each step. All angles are in radians.

  #prompt([3.1])[As $x -> a$, suppose $f(x) -> 2$ and $g(x) -> -3$. Find the limits of $f(x)^2-2g(x)$ and $sqrt(f(x)+7)/g(x)$. Can the quotient law alone settle $f(x)/(g(x)+3)$?]

  #prompt([3.2])[Evaluate $lim_(x -> -2) (x^3+3x^2-1)/sqrt(5-x)$ by explaining why direct substitution works.]

  #prompt([3.3])[Find $lim_(x -> 1)(x^3-x^2-x+1)/(x-1)^2$. Explain why cancelling just once still leaves a problem.]

  #prompt([3.4])[Simplify $(1/x-1/3)/(x-3)$ for $x != 0,3$. Find its limit at 3 and interpret it as a slope.]

  #prompt([3.5])[Find $lim_(x -> 0)(sqrt(1+2x)-sqrt(1-x))/x$.]

  #prompt([3.6])[Suppose $2-x^2<=F(x)<=2+3abs(x)$ for $0<abs(x)<1$. Determine the limit at zero. Give a distance that ensures an error below 0.03.]

  #prompt([3.7])[If $abs(b(x))<=7$ for $x != 2$, find $lim_(x -> 2)(x-2)b(x)$. Does $b$ need a limit at 2?]

  #prompt([3.8])[Use the sine quotient to find $lim_(x -> 0) tan(4x)/sin(3x)$.]

  #prompt([3.9])[Find $lim_(x -> 0)(1-cos(2x))/x^2$ in two ways, using a half-angle identity and then a conjugate.]

  #prompt([3.10])[For a circle of radius $r>0$, a central angle $theta$ cuts off an arc of length $r theta$. Find the chord length and the limiting ratio of chord to arc as $theta -> 0^+$.]
]
