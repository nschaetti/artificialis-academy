#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#h1[Directional rates and gradients]

You are standing on a hillside. A signpost points east, north and towards a hut to the north-east. The map tells you how high you are. Which way would you set off to gain height as quickly as possible for each kilometre covered on the map?

In Section 6 we measured two slopes by walking along the coordinate axes. This time you can choose any bearing. We will measure horizontal distances in kilometres and elevations in metres. A kilometre on the map means a kilometre of horizontal travel, even on a steep hillside.

#h2[Choosing a direction and a scale]

Suppose you are at $A=(3,4)$ and the hut is at $B=(6,8)$. The displacement $B-A=(3,4)$ specifies a direction and a distance. To compare the slopes of two routes fairly, we want the same horizontal step length on each.

Divide the displacement by its Euclidean length. The resulting *unit vector* is
$ u=(B-A)/norm(B-A)=(3/5,4/5), quad norm(u)=1. $
The position $p(s)=A+s u$ is $abs(s)$ kilometres from $A$ because $norm(s u)=abs(s) norm(u)$. Positive $s$ takes us towards the hut and negative $s$ takes us in the opposite direction.

#diagram(image("../../figures/routes.svg",width:94%),[Five unit steps cover the displacement from A to B. The enlarged step shows how one kilometre is shared between the two coordinates.])

#block(breakable:false)[
#example("7.1",title:"Two ways to time the same walk",solution:[
  Equating the displacements gives $s=5t$. At $t=0.2$ the walker has travelled one kilometre and reached $(3.6,4.8)$. A unit increase in $t$ covers five kilometres. A unit increase in $s$ covers one. A rate per unit of $t$ will therefore be five times the corresponding rate per kilometre.
])[Another walker describes the route by $q(t)=A+t(3,4)$. How are $s$ and $t$ related? Where is the walker at $t=0.2$?]
]

#activity("7.1")[A second trail leads from $A$ to $C=(-1,7)$. Find its unit direction and the position after half a kilometre. Check by a distance calculation.]

#h2[Measuring the slope of a route]

Use the model $H(x,y)=500+5(x^2+y^2)$ for the elevation. The current height is $H(3,4)=625$ metres. Once you choose a unit direction $u$, the profile $phi(s)=H(A+s u)$ depends on a single variable. Its derivative at zero measures your initial rate of climb.

For a scalar function $f$ and an interior point $a$, define the *directional derivative* in the unit direction $u$ by
$ D_u f(a)=lim_(s -> 0) (f(a+s u)-f(a))/s, $
when this two-sided limit exists. Our convention measures change per unit distance. Choosing $u=(1,0)$ or $u=(0,1)$ gives exactly the two definitions from Section 6.

#block(breakable:false)[
#example("7.2",title:"The first kilometre towards the hut",solution:[
  Along the route $u=(3/5,4/5)$ the elevation is
  $ H(A+s u) &=500+5((3+3s/5)^2+(4+4s/5)^2) \
             &=625+50s+5s^2. $
  The quotient for a nonzero step is $(50s+5s^2)/s=50+5s$. Letting $s$ tend to zero gives $D_u H(A)=50$ metres per kilometre.

  After a full kilometre the height is 680 metres. The average climb over that kilometre is 55 m/km. The route becomes steeper as we walk.
])[Calculate the initial slope towards the hut using the definition. Compare it with the average climb over the first kilometre.]
]

Changing direction from $u$ to $-u$ reverses the initial rate. In the defining quotient, put $t=-s$. The numerator becomes $f(a+t u)-f(a)$ and the denominator becomes $-t$, so $D_(-u) f(a)=-D_u f(a)$ whenever the derivative exists.

#activity("7.2")[Walk due east from $A$. Expand $H(3+s,4)$ and calculate the initial rate and the average rate over the first 200 metres of horizontal travel. Express both in m/km.]

#h2[Collecting the partial derivatives]

Repeating a full expansion for every possible bearing would be a long way to plan a walk. Instead, leave the components of the unit direction $u=(u_1,u_2)$ unspecified. For the same hillside,
$ H(A+s u)-H(A) &= 5(6s u_1+8s u_2+s^2(u_1^2+u_2^2)) \
 &= s(30u_1+40u_2)+5s^2. $
Divide by $s$ and let $s$ tend to zero. The answer is $30u_1+40u_2$. Where have the coefficients come from? The partial derivatives are $H_x=10x$ and $H_y=10y$. At $A$ these give precisely 30 and 40.

For $f$ with scalar output, the *gradient* at $a$ is the vector of its partial derivatives, written here in coordinate order,
$ nabla f(a)=(f_(x_1)(a),dots,f_(x_n)(a)). $
Read $nabla f$ as “grad $f$”. For a *differentiable* function in Euclidean coordinates, the directional derivative is the inner product
$ D_u f(a)=nabla f(a) dot u. $

What does differentiability add? It means that a single linear rule predicts the change for all sufficiently small displacements $h$, with an error that becomes negligible compared with the step length. For scalar output the rule has the form
$ f(a+h)-f(a)=nabla f(a) dot h+R(h), quad lim_(h -> 0) abs(R(h))/norm(h)=0. $
Put $h=s u$. Since $norm(h)=abs(s)$, the term $R(s u)/s$ tends to zero after division by $s$. This gives the inner product formula. Unit 2 develops this argument in detail. For now, polynomials are safe examples, as are functions whose first partial derivatives exist and are continuous in a neighbourhood of the point.

#block(breakable:false)[
#example("7.3",title:"A route across a weather map",solution:[
  The gradient is $(-2,1)$ in hPa/km. The bearing has unit vector $(4/5,3/5)$. Taking the inner product gives $-2(4/5)+3/5=-1$ hPa/km. The northward contribution partly offsets the pressure drop caused by moving east.
])[For $P(x,y)=1012-2x+y$, find the pressure change per kilometre along a route heading four parts east and three parts north.]
]

#activity("7.3")[For $f(x,y)=x^2+x y-y^2$ at $(1,2)$, find the directional derivative towards $(4,6)$. Check by expanding the profile and identifying the coefficient of the signed step.]

#h2[Finding the steepest climb]

For $g=nabla f(a)!=0$ and any unit vector $u$, Section 1 gives
$ D_u f(a)=g dot u=norm(g) cos theta, $
where $theta$ is the angle between the gradient and the chosen direction. The cosine varies from $-1$ to 1. This gives three useful bearings.

- The greatest rate is $norm(g)$, attained along $g/norm(g)$.
- The least rate is $-norm(g)$, attained along $-g/norm(g)$.
- Every direction perpendicular to $g$ gives rate zero.

Here we assume differentiability and compare equal steps using a common spatial scale. If $g=0$, every first-order rate is zero and there is no preferred direction at this order. Dividing by $norm(g)$ would be undefined.

#diagram(image("../../figures/gradient-map.svg",width:98%),[Left, contours of the hillside with three routes from A. Right, initial rates per kilometre. Arrows on the map indicate bearings, with equal lengths for comparison.])

#block(breakable:false)[
#example("7.4",title:"Which signpost should you follow?",solution:[
  At $A$ the gradient is $(30,40)$ and its length is 50. East gives 30 m/km and north gives 40 m/km. The unit direction of greatest increase is $(30,40)/50=(3/5,4/5)$. This is precisely the direction of the hut, so the initial climb of 50 m/km is the greatest possible.
])[Compare the eastward, northward and hut routes. Could a fourth bearing give a steeper initial climb?]
]

This calculation answers a local question. It does not decide which route reaches the highest destination after a long journey. The gradient can change from point to point.

#activity("7.4")[At the same point, find the steepest descent direction. Compute the rate on a route pointing equally far east and north. Explain why adding 30 and 40 gives an impossible rate per kilometre.]

#h2[Following a contour or its tangent]

The trail towards $C$ has direction $v=(-4/5,3/5)$. Its inner product with $(30,40)$ is zero. Does this mean that a straight walk along that trail will stay at 625 metres?

#block(breakable:false)[
#example("7.5",title:"A level start",solution:[
  Substitute $v$ into the expansion from Section 7.3. The linear term vanishes, leaving
  $ H(A+s v)=625+5s^2. $
  At $s=0.2$ the rise is $5(0.2)^2=0.2$ metres. At $s=1$ it is 5 metres. The initial slope is zero, yet every nonzero step along this line takes us higher.

  To stay exactly at 625 metres we must keep $x^2+y^2=25$. That path is a circle. The straight trail only touches it at $A$.
])[Compare the height after 200 metres and after one kilometre along the straight trail with the height on the contour through $A$.]
]

#diagram(image("../../figures/tangent-walk.svg",width:97%),[The straight route and the circular route share a tangent at A. Their height profiles start with the same slope and separate as distance increases.])

Why is the gradient perpendicular to a smooth contour? A small displacement $h$ joining two points on the contour gives zero change. The linear prediction therefore satisfies $nabla f(a) dot h=-R(h)$. Divide by $norm(h)$ and approach along one side of the contour. The unit chord $h/norm(h)$ approaches a unit tangent and the right side tends to zero. Thus the tangent is perpendicular to the gradient whenever the gradient is nonzero.

#activity("7.5")[At $(0,5)$ on the same hillside, find both unit directions giving zero initial rate. Take a straight step of 0.5 km in one of them. Compare the exact height with the linear prediction.]

#pagebreak(weak:true)
#h2[When the gradient formula fails]

A pair of partial derivatives supplies information along two axes. To see why the differentiability assumption matters, consider the following function, defined to be zero at the origin and elsewhere by
$ F(x,y)=x^3/(x^2+y^2). $
It is continuous at the origin because $abs(F(x,y))<=abs(x)<=sqrt(x^2+y^2)$. Along the first coordinate axis $F(t,0)=t$, and along the second $F(0,t)=0$. Thus the vector of partial derivatives at zero is $(1,0)$.

#block(breakable:false)[
#example("7.6",title:"Every direction has a rate",solution:[
  Take any unit vector $u=(u_1,u_2)$. For $s!=0$,
  $ F(s u)=(s^3 u_1^3)/(s^2(u_1^2+u_2^2))=s u_1^3. $
  The defining quotient therefore gives $D_u F(0,0)=u_1^3$. In contrast, $(1,0) dot u=u_1$. On the diagonal $u=(1/sqrt(2),1/sqrt(2))$, the actual derivative is $1/(2sqrt(2))$, only half the predicted value.

  All the directional derivatives exist. They cannot come from a single linear approximation, so $F$ is not differentiable at zero.
])[At the origin, compare the directional derivative obtained from the definition with the prediction from the partial derivatives.]
]

#activity("7.6")[Let $G(0,0)=0$ and $G(x,y)=(x y^2)/(x^2+y^2)$ elsewhere. Find the two partial derivatives at the origin. Compute the directional derivative along $(3/5,4/5)$ directly. Can a linear rule explain all these rates?]

*Looking ahead to Unit 2.* The hillside had a remainder $5 norm(h)^2$. After division by the step length the error became $5 norm(h)$, small in every direction at once. In Example 7.6 even a single diagonal exposes a persistent relative error. This distinction will be our starting point for the total derivative.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]
- Normalise a direction before reporting a rate per unit distance. The derivative of the resulting profile at zero is the directional derivative.
- For differentiable scalar functions, the gradient gives every directional rate through an inner product. Its norm is the steepest rate of ascent.
- A nonzero gradient is normal to a smooth level curve. A tangent step may leave that curve even when the initial rate is zero.
- Existence of all directional derivatives alone does not guarantee differentiability.

#h2(numbered:false)[Exercises]
#prompt("7.1")[From $(2,-1)$ head towards $(-1,3)$. Find the unit direction and the position after travelling two units. For $f(x,y)=2x-y$, compare the rate per unit distance with the rate per unit parameter on the path $(2-3t,-1+4t)$.]
#prompt("7.2")[Use the limit definition to find the derivative of $f(x,y)=x y$ at $(2,3)$ along $(3/5,-4/5)$. Check with the gradient.]
#prompt("7.3")[For $T(x,y)=18+x^2-2x y$ at $(2,1)$, find the direction and rate of steepest ascent. Give two perpendicular-to-gradient unit directions.]
#prompt("7.4")[A map measures eastward distance in kilometres and northward distance in metres. Elevation in metres is $H(x,y)=100+30x+0.04y$. Rewrite the model using kilometres for both axes. Find the maximum climb per horizontal kilometre and its direction.]
#prompt("7.5")[For $f(x,y)=x^2+4y^2$ at $(2,1)$, find a unit tangent to the level curve and the exact change along a straight tangent step of length $s$.]
#prompt("7.6")[At the origin compare $x^2+y^2$, $-x^2-y^2$ and $x^2-y^2$. Find their gradients there. What can the common first-order information tell you about maxima and minima?]
#prompt("7.7")[A loss function is $L(a,b)=(3a+b-8)^2$. At $(2,1)$ find the steepest descent unit direction in the usual Euclidean scale. Along that line find the first positive step giving zero loss. What happens if you double the step?]
#prompt("7.8")[For $F$ in Example 7.6, take a step $h=(t,t)$ with $t>0$. Subtract the linear prediction from the actual change and divide the absolute error by $norm(h)$. Does the ratio vanish?]
