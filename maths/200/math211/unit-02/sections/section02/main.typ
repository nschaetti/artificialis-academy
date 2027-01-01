#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#h1[The total derivative]

The workshop now cuts a protective strip to fit around each plate. When an order changes, the workshop needs two predictions. How much more sheet metal will it use? How much more edging will it need? A single change in dimensions affects both answers.

#h2[One displacement, two predictions]

Keep the base plate from Section 1, with dimensions $a=(6,4)$ in centimetres. Record area in square centimetres and perimeter in centimetres. In this fixed order, the pair of numerical readings is
$ F(w,h)=(w h,2w+2h), quad F(a)=(24,20). $
For a displacement $d=(u,v)$, expand the new readings and subtract the old ones:
$ F(a+d)-F(a)=(4u+6v+u v,2u+2v). $
The perimeter is already linear in the dimensions. The only term left over from a linear prediction is the extra corner in the area.

#diagram(image("../../figures/two-outputs.svg",width:99%),[The same input step feeds both calculations. Each row reports a change, so the starting readings have already been subtracted.])

#block(breakable:false)[
#example("2.1",title:"A larger plate with the same perimeter",solution:[
  The step is $d=(-0.2,0.2)$. The two predicted changes are $4(-0.2)+6(0.2)=0.4$ and $2(-0.2)+2(0.2)=0$. The predicted readings are therefore $(24.4,20)$.

  The actual readings are $(5.8 times 4.2,2(5.8+4.2))=(24.36,20)$. The residual is $(-0.04,0)$. The plate has gained area without requiring any more edging.
])[The new dimensions are 5.8 cm by 4.2 cm. Compare the predicted and actual readings.]
]

#activity("2.1")[The width increases by 0.3 cm and the height decreases by 0.2 cm. Find the predicted change vector, the actual change vector and the residual. Which reading has zero predicted change?]

#h2[The definition and its units]

Let $F:D -> RR^m$ with $D subset.eq RR^n$ and let $a$ be an interior point of $D$. We say that $F$ is *differentiable at* $a$ if there is a linear map $L:RR^n -> RR^m$ such that
$ lim_(d -> 0) norm(F(a+d)-F(a)-L(d))/norm(d)=0. $
We call this map the *total derivative* of $F$ at $a$ and write it as $D F(a)$. To emphasise when the map is being applied, we write $D F(a)[d]$ for the predicted change in response to $d$.

The denominator measures the input step in $RR^n$. The numerator measures the prediction error in $RR^m$. Those spaces can have different dimensions. If the output is scalar, its norm is simply the absolute value used in Section 1.

#block(breakable:false)[
#example("2.2",title:"Checking the plate model against the definition",solution:[
  Each component of $L$ is a weighted sum of $u$ and $v$ with fixed coefficients. Hence $L$ is linear. Subtracting the proposed prediction from the true change leaves $R(d)=(u v,0)$. For $d!=0$, Section 1 gives
  $ norm(R(d))/norm(d) = abs(u v)/sqrt(u^2+v^2) <= norm(d)/2. $
  The bound tends to zero in every direction. We have proved that $D F(6,4)[(u,v)]=(4u+6v,2u+2v)$.
])[Verify that $L(u,v)=(4u+6v,2u+2v)$ is the total derivative for the two readings.]
]

We fixed units before forming a numerical vector. Its norm is a way of tracking whether all the numerical errors become small together. To judge whether the errors are acceptable in the workshop, divide each error by its own manufacturing tolerance before combining them. This keeps a change of units from changing the decision.

#activity("2.2")[The allowed area and perimeter errors are 0.05 square centimetres and 0.1 centimetres respectively. Express the residual in Example 2.1 in units of those tolerances. Repeat after converting area and its tolerance to square millimetres.]

#h2[Why the derivative is unique]

Suppose two people propose different linear rules. Could both errors be small enough to pass the definition? Along a fixed ray the definition lets us recover the action of the derivative directly from the function.

Choose a fixed nonzero vector $v$ and put $d=t v$. If $L$ passes the definition, then for $t!=0$,
$ (F(a+t v)-F(a))/t = L(v)+R(t v)/t. $
Linearity allowed us to replace $L(t v)$ by $t L(v)$. The error term tends to zero because
$ norm(R(t v))/abs(t)=norm(v) norm(R(t v))/norm(t v) -> 0. $
Thus every successful rule must satisfy
$ L(v)=lim_(t -> 0) (F(a+t v)-F(a))/t. $
The right side is fixed by $F$, $a$ and $v$. Any two successful rules agree on every nonzero vector. They also both send zero to zero by linearity. This proves uniqueness.

#diagram(image("../../figures/rays.svg",width:95%),[Two rays from the same base point. Each tests the action of the proposed derivative on one particular vector.])

#block(breakable:false)[
#example("2.3",title:"Testing a proposed rule without guessing a radius",solution:[
  The exact area change along $d=(0,t)$ is $6t$. Dividing by $t$ gives 6. A successful rule must therefore send $(0,1)$ to 6. The proposed rule gives only 5.99. The discrepancy stays at 0.01 as the test step shrinks.
])[For the area alone, use the vertical ray to reject $M(u,v)=4u+5.99v$ at $(6,4)$.]
]

#activity("2.3")[For the two-output plate map, compute the difference quotient along $d=t(1,-1)$ and take its limit. Recover the same result from the two coordinate directions by linearity.]

#h2[Why testing every line may still fail]

If a derivative exists, the ray calculation determines it. The converse needs care. In the definition the step may change direction as its length shrinks. A fixed-ray test cannot detect every such change.

Consider again the function from Unit 1 defined by $f(0,0)=0$ and
$ f(x,y)=x^3/(x^2+y^2) quad "for" quad (x,y)!=(0,0). $
It is continuous at zero since $abs(f(x,y))<=abs(x)$. Its coordinate profiles are $f(t,0)=t$ and $f(0,t)=0$. By linearity the only possible total derivative at zero is $L(u,v)=u$.

#block(breakable:false)[
#example("2.4",title:"A diagonal defeats the candidate",solution:[
  For $d=(t,t)$ the actual value is $t/2$, while the candidate gives $t$. The ratio in the definition is
  $ abs(t/2-t)/sqrt(t^2+t^2)=1/(2sqrt(2)) quad (t!=0). $
  The ratio never shrinks, so the only possible candidate fails. There is no total derivative at zero.
])[Test the candidate on the diagonal using the full residual criterion.]
]

For any nonzero $v=(v_1,v_2)$ the ray quotient nevertheless has a limit, namely $v_1^3/(v_1^2+v_2^2)$. This assignment is not additive. It gives 1 on $(1,0)$ and 0 on $(0,1)$ but only $1/2$ on their sum.

There is a second possible failure. Even if every ray quotient agrees with a linear rule, convergence along the rays may be too uneven. Exercise 2.8 gives a continuous example in which a parabola reveals the problem.

#activity("2.4")[For $g(0,0)=0$ and $g(x,y)=x^2 y/(x^2+y^2)$ elsewhere, determine the only possible linear rule from the axes. Test it on $(t,t)$.]

#h2[When continuous partial derivatives are enough]

Fortunately we seldom need to construct a residual from scratch. The following sufficient condition will handle many functions in this course.

*Continuous partial derivative test.* Suppose every first partial derivative of every component of $F$ exists in a neighbourhood of $a$ and is continuous at $a$. Then $F$ is differentiable at $a$. For a scalar function of two inputs the derivative is
$ D f(a)[(u,v)]=f_x(a)u+f_y(a)v. $

To understand the test, first consider one scalar output and write $a=(x,y)$. Reach $(x+u,y+v)$ in two stages. The total change is the sum of the changes along the two legs.

#diagram(image("../../figures/coordinate-steps.svg",width:95%),[The two coordinate legs stay inside the ball of radius $norm((u,v))$ about A, including its boundary. The marked intermediate points need not coincide.])

The one-variable mean value theorem gives the exact change along each leg as a signed coordinate increment times a partial derivative at some intermediate point. Calling the two intermediate points $P$ and $Q$, we obtain
$ f(x+u,y+v)-f(x,y)=f_x(P)u+f_y(Q)v. $
If a step is zero its contribution is zero. Subtract the proposed linear rule at $a$. Since $abs(u)$ and $abs(v)$ are at most $norm(d)$, for $d=(u,v)!=0$ we get
$ abs(R(d))/norm(d) <= abs(f_x(P)-f_x(a))+abs(f_y(Q)-f_y(a)). $
Both points approach $a$ as the step shrinks. Continuity of the two partials makes the right side tend to zero. This proves the scalar test in two dimensions. For more inputs take one leg per coordinate. For vector outputs apply the proof to each component and combine the finitely many errors using the Euclidean norm.

#block(breakable:false)[
#example("2.5",title:"A pressure correction",solution:[
  On $x+y>0$ both partials $f_x=1/(x+y)+y$ and $f_y=1/(x+y)+x$ are continuous. At $(1,2)$ they are $7/3$ and $4/3$. Thus $D f(1,2)[(u,v)]=(7u+4v)/3$.
])[Use the test on $f(x,y)=ln(x+y)+x y$ at $(1,2)$.]
]

#activity("2.5")[Apply the test to $p(x,y)=x e^y$ at $(2,0)$. Estimate the change for $d=(0.03,-0.01)$. State where the partial derivatives are continuous.]

#h2[What differentiability guarantees]

Differentiability implies continuity. To see this, recall from linear algebra that a fixed linear map in finite dimensions satisfies $norm(L(d))<=C norm(d)$ for some constant $C$. Indeed, writing $d=sum_i d_i e_i$ in the coordinate basis gives
$ norm(L(d))<=sum_i abs(d_i) norm(L(e_i))<=norm(d) sum_i norm(L(e_i)). $
The last sum is fixed. Hence both $L(d)$ and the residual $R(d)$ tend to zero, so $F(a+d)$ tends to $F(a)$.

Continuity of the partial derivatives is a useful way to establish differentiability, but a derivative can exist even when that test is unavailable.

#block(breakable:false)[
#example("2.6",title:"An oscillating partial derivative",solution:[
  The bound $abs(f(x,y))<=x^2<=norm((x,y))^2$ shows that the zero linear rule works at the origin. Divide by the step length to see that the ratio tends to zero.

  For $x!=0$ differentiation gives
  $ f_x(x,y)=2x sin(1/x)-cos(1/x). $
  At the origin the partial is zero. Yet along $x_n=1/(2pi n)$ with $y=0$ the partial equals $-1$ for every positive integer $n$. Thus $f_x$ is discontinuous at the origin although $f$ is differentiable there.
])[Let $f(x,y)=x^2 sin(1/x)$ for $x!=0$ and $f(0,y)=0$. Can the function be differentiable at the origin even if $f_x$ is discontinuous there?]
]

#activity("2.6")[Replace $x^2$ in Example 2.6 by $x^3$ and retain the same values on the vertical axis. Find the partial derivative with respect to $x$ away from the axis and at the origin. Does the continuous partial derivative test now apply?]

*Looking ahead.* A linear map is determined by its values on the coordinate basis. For the plate, these are the two predicted changes produced by a unit width step and a unit height step. In Section 3 we will arrange these output vectors in columns and use the resulting Jacobian matrix to calculate predictions.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]
- The total derivative $D F(a)$ is the unique linear rule whose residual divided by step length tends to zero. Its value $D F(a)[d]$ is a predicted change.
- Ray limits determine the only possible rule. Proving differentiability requires control over displacements whose directions may vary.
- Continuous first partial derivatives near a point suffice for differentiability there. Differentiability implies continuity. Neither implication reverses in general.

#h2(numbered:false)[Exercises]
#prompt("2.1")[At the base plate $(6,4)$, compare $F(a)$, $D F(a)[(0.2,0.1)]$ and $F(a+(0.2,0.1))$. Which quantities should be added to make a prediction?]
#prompt("2.2")[For $F(x,y)=(x^2+y,x y)$ at $(1,2)$ expand both components. Identify the linear rule and prove it works by bounding the norm of the residual.]
#prompt("2.3")[A linear map $L:RR^2 -> RR^3$ sends $(1,0)$ to $(1,-2,0)$ and $(0,1)$ to $(3,1,4)$. Find $L(u,v)$ and $L(-2,3)$. Explain why another linear map agreeing on the same two inputs must coincide with $L$.]
#prompt("2.4")[For $f(x,y)=sqrt(4-x^2-y^2)$ find the derivative at $(1,1)$ using continuous partial derivatives. Explain why this test does not apply at $(2,0)$.]
#prompt("2.5")[A map is $F(x,y,z)=(x y+z,x^2-y z)$. Find the predicted change at $(1,2,-1)$ for a general displacement $(u,v,w)$. Check the prediction when only $z$ changes.]
#prompt("2.6")[Suppose $D F(a)$ is the zero map. Show that for each $epsilon>0$, every sufficiently small displacement satisfies $norm(F(a+d)-F(a))<=epsilon norm(d)$. Must $F$ be constant on a neighbourhood?]
#prompt("2.7")[Use the two coordinate legs in the opposite order for $f(x,y)=x y$. Write the two exact changes. Where does the term $u v$ appear in each order?]
#prompt("2.8")[Challenge. Set $q(0,0)=0$ and $q(x,y)=x^3 y/(x^4+y^2)$ elsewhere. Use $2abs(x^2 y)<=x^4+y^2$ to prove continuity. Show that every fixed-ray derivative at zero vanishes. Test the zero linear rule along $(t,t^2)$.]
