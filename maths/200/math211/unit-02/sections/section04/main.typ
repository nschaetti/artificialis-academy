#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#h1[Composition and the chain rule]

A technician increases the resistance of the circuit from Section 3 while keeping the current and the duration fixed. Both readings rise. Yet a new display, which calculates the charge transferred during the test, stays exactly where it was. Is the display broken?

#h2[Two routes to the same display]

For positive current $I$, resistance $R$ and duration $t$, the sensor reports voltage and energy. The display divides energy by voltage to obtain charge in coulombs. We can describe the two calculations separately,
$ F(I,R,t)=(I R,I^2 R t)^T, quad G(V,E)=E/V, $
or write their *composition* $H=G compose F$. Read this from right to left. First apply $F$, then use its output as the input to $G$. Here we can simplify the entire calculation:
$ H(I,R,t)=G(F(I,R,t))=(I^2 R t)/(I R)=I t. $
Resistance has disappeared. Could we discover the same cancellation if we had only the local sensitivities of each device?

#block(breakable:false)[
#example("4.1",title:"Accounting for both readings",solution:[
  The starting readings are $(6,60)^T$, giving 10 C. Section 3 gives rates of 2 V and 20 J per ohm. The display has sensitivities
  $ G_V=-E/V^2=-5/3, quad G_E=1/V=1/6 $
  at these readings. Per extra ohm, the voltage route contributes $(-5/3)2=-10/3$ C and the energy route contributes $(1/6)20=10/3$ C. Their sum is zero, just as the simplified formula predicts.
])[At $(I,R,t)=(2,3,5)$, calculate the contributions of voltage and energy to the rate of change of charge with respect to resistance.]
]

#pagebreak(weak:true)
*Reading a diagram of dependencies.* Start on the left and trace the two routes to the charge $Q$. The number on an arrow is the rate of change of the quantity at its head with respect to the quantity at its tail, holding the other inputs to that operation fixed.

#diagram(image("../../figures/routes.svg",width:94%),[Multiply the rates along each route, then add the two results. Both products have units of coulombs per ohm.])

#activity("4.1")[Instead increase the current alone. Use the sensor rates 3 V/A and 60 J/A to find the two contributions. Predict the change for an increase of 0.04 A and check it using $I t$.]

*Does a zero rate imply a constant reading?*

For resistance alone we can answer yes here because we have the exact identity $Q=I t$. The cancellation of two rates at a single point would give much less information. To see the difference, try a second experiment.

Let a dial with dimensionless setting $s$ increase the current and shorten the test according to $I=2(1+s)$ and $t=5(1-s)$, keeping resistance fixed. At zero the two contributions to the charge rate are $5 times 2$ and $2 times (-5)$. Once again their sum is zero. Yet the exact charge is
$ Q(s)=2(1+s)5(1-s)=10-10s^2. $

#align(center)[
#table(columns:4, align:center, inset:7pt, stroke:none,
fill:(x,y)=>if y==0 {rgb("#eee8fb")} else if calc.odd(y) {rgb("#f6f5fa")},
[Dial $s$],[Prediction (C)],[Exact charge (C)],[Error magnitude (C)],
[0.10],[10],[9.900],[0.100],
[0.05],[10],[9.975],[0.025],
[0.01],[10],[9.999],[0.001])
]

Halving the step divides the error by four. A zero first derivative is consistent with this behaviour because the error per unit step is $10 abs(s)$, which tends to zero. To decide whether the reading stays constant for every setting we needed information beyond the derivative at zero.

#pagebreak(weak:true)
#h2[Composing the linear predictions]

Let $F:RR^n -> RR^m$ be differentiable at $a$ and let $G:RR^m -> RR^p$ be differentiable at $b=F(a)$. The maps need only be defined near the respective points. Write $A=J_F(a)$ and $B=J_G(b)$.

Imagine moving the input by a small column $h$. The first stage predicts a change $A h$ in the intermediate values. This is precisely the kind of input that the second linear rule accepts. It predicts $B(A h)$.

#diagram(image("../../figures/stages.svg",width:98%),[The upper row locates the points where we differentiate. The lower row carries a displacement through the two linear maps.])

The *chain rule* says that $H=G compose F$ is differentiable at $a$ and
$ D H(a)[h]=D G(F(a))[D F(a)[h]], $
$ J_H(a)=underbrace(J_G(F(a)), p times m) underbrace(J_F(a), m times n). $
The adjacent dimensions agree because the first stage produces exactly the $m$ quantities that the second stage consumes. The result has $p$ rows and $n$ columns. The factor nearest the displacement acts first.

#block(breakable:false)[
#example("4.2",title:"A complete row in one multiplication",solution:[
  Evaluate the display derivative at the readings and the sensor derivative at the controls:
  $ J_H(2,3,5)=mat(-5/3,1/6) mat(3,2,0;60,20,12)=mat(5,0,2). $
  The middle entry recovers the cancellation. For the proposed step, the predicted change is $5(0.04)+2(-0.1)=0$. The new charge is $2.04 times 4.9=9.996$ C. The missing $-0.004$ C is the product of the current and duration increments.
])[Find all three sensitivities of the charge. Predict the effect of the step $(0.04,0.2,-0.1)^T$ and check the exact result.]
]

#activity("4.2")[Use the same step. First calculate $A h$ and then apply $B$ to it. Do you get the same prediction? What would the dimensions of the reversed product $A B$ be?]

#pagebreak(weak:true)
#h2[Why the errors stay small]

We have a plausible linear rule. Section 2 gives us a way to decide whether it really is the derivative. We must show that the error divided by $norm(h)$ tends to zero, even when the first stage almost cancels the input step.

Write $k=F(a+h)-F(a)$ for the *actual* intermediate change. Differentiability at the two base points gives
$ k=A h+r(h), quad G(b+k)-G(b)=B k+s(k), $
where $r(h)=o(norm(h))$ and $s(k)=o(norm(k))$. Here $o(norm(h))$ denotes an error whose norm divided by $norm(h)$ tends to zero. Substitution separates the two sources of error:
$ H(a+h)-H(a)=B A h+underbrace(B r(h), "first error carried forward")+underbrace(s(k), "second error"). $

A fixed matrix can stretch lengths by at most a finite factor. Choose bounds $M,N$ so that $norm(A h)<=M norm(h)$ and $norm(B v)<=N norm(v)$ for all vectors of the appropriate sizes. Then
$ norm(B r(h))/norm(h)<=N norm(r(h))/norm(h) -> 0. $
For sufficiently small $h$, we have $norm(r(h))<=norm(h)$, so $norm(k)<=(M+1)norm(h)$. Thus $k$ tends to zero. Given any $epsilon>0$, for small enough $h$ we have
$ norm(s(k))<=epsilon norm(k)<=epsilon (M+1)norm(h). $
This also holds for $k=0$ because $s(0)=0$. Since $epsilon$ can be arbitrarily small, the second error passes the test too. This proves the chain rule.

#block(breakable:false)[
#example("4.3",title:"Watching both errors shrink",solution:[
  At zero the first derivative is 2 and the second is 3. With $k=2h+h^2$, the actual output change is
  $ 3k+k^2=6h+3h^2+(2h+h^2)^2. $
  The first error $h^2$ has been multiplied by 3. The second error is $k^2$. After division by $abs(h)$ their magnitudes become $3abs(h)$ and $abs(h)(2+h)^2$. Both tend to zero.
])[Identify the two errors at $a=0$ for $F(x)=2x+x^2$ and $G(u)=3u+u^2$.]
]

#activity("4.3")[Keep $G$ but replace $F(x)$ by $x^2$. Find the linear prediction at zero and the exact remainder. Which of the two errors now dominates for small nonzero $h$?]

#pagebreak(weak:true)
#h2[Following every path through a calculation]

Suppose we want just one entry of the product. Put $u=F(x)$ and $y=G(u)$. Row $i$ of the outer Jacobian meets column $j$ of the inner Jacobian, giving
$ (partial y_i)/(partial x_j)=sum_(k=1)^m (partial G_i)/(partial u_k)(F(x)) (partial F_k)/(partial x_j)(x). $
Each term records one route from $x_j$ through $u_k$ to $y_i$. A common mistake is to miss a route when the original input occurs again later in the formula.

#block(breakable:false)[
#example("4.4",title:"An input used twice",solution:[
  Give each input to the final operation a name. Set $u=x$ and $v=x y$, so that $G(u,v)=u+v^2$. At $(2,3)$ the intermediate point is $(2,6)$. We get
  $ J_G(2,6) J_F(2,3)=mat(1,12) mat(1,0;3,2)=mat(37,24). $
  The first entry contains a direct contribution of 1 and an indirect contribution of $12 times 3=36$. Holding $y$ fixed still allows $v$ to vary. As a check, differentiating $x+x^2 y^2$ gives $1+2x y^2$ and $2x^2 y$.
])[Find both partial derivatives of $H(x,y)=x+(x y)^2$ at $(2,3)$ without expanding first.]
]

#diagram(image("../../figures/shared.svg",width:95%),[Local derivatives at the chosen point. The two paths from the same input contribute to the same partial derivative.])

#activity("4.4")[Replace the final operation by $G(u,v)=u v$. Keep $u=x$ and $v=x y$. At $(2,3)$ find the contribution of each route from $x$ and the partial derivative with respect to $y$. Check by simplifying.]

*Checking the evaluation point.* In the example both spaces are two-dimensional. Substituting $(2,3)$ into $J_G$ would therefore pass a dimension check. It would give $(1,6)$ instead of $(1,12)$. Write down the intermediate values before computing any derivatives.

#pagebreak(weak:true)
#h2[Rates along a moving path]

A weather station records the temperature at a fixed point. A cyclist carries a second thermometer. Even if the temperature at each fixed point stays constant, the cyclist can record a change by moving across the landscape.

Let $r(t)=(x(t),y(t))^T$ give position in kilometres at time $t$ in hours. For a differentiable temperature field $T(x,y)$ and a differentiable path, the inner Jacobian is the velocity column. The outer Jacobian is a row. Their product is a single rate:
$ (dif)/(dif t) T(r(t))=mat(T_x,T_y) mat(x'(t);y'(t))=nabla T(r(t)) dot r'(t), $
where both partial derivatives are evaluated at $r(t)$. The units are degrees per kilometre times kilometres per hour.

#block(breakable:false)[
#example("4.5",title:"A thermometer on the move",solution:[
  At $t=1$ the cyclist is at $(2,1)$ with velocity $(2,2)^T$. The temperature gradient is $(-2x,3)^T$, hence $(-4,3)^T$ at the cyclist’s position. The rate is
  $ (-4)2+3(2)=-2 $
  degrees Celsius per hour. Travel in the positive $x$ direction contributes $-8$, while travel in the positive $y$ direction contributes $+6$. Direct substitution gives $T(r(t))=18-4t^2+3t^2=18-t^2$, confirming the result.
])[A local model in degrees Celsius is $T(x,y)=18-x^2+3y$. The cyclist follows $r(t)=(2t,t^2)^T$. Is the thermometer reading rising or falling at $t=1$?]
]

#activity("4.5")[At the same point, find a velocity with $x'=3$ for which the thermometer reading is momentarily constant. If the field becomes $18-x^2+3y+2t$, what rate will that same cyclist observe?]

*When the field itself changes.* Include time as one more intermediate coordinate. For a field $T(x,y,t)$ the inner map is $t mapsto (x(t),y(t),t)^T$. Its last coordinate has derivative 1. This gives
$ (dif)/(dif t) T(x(t),y(t),t)=T_x x'+T_y y'+T_t. $
The partial derivative $T_t$ describes the reading at a fixed station. The total derivative on the left describes the moving thermometer. Their difference is the contribution of motion.

#pagebreak(weak:true)
#h2[Working backwards from a scalar loss]

Suppose a model produces several outputs and a score measures their combined error. We want to know how each parameter affects this one score. Section 3 expressed a scalar derivative as a row. Transposing the chain rule turns that row into a column gradient.

For $z=F(x)$ and a scalar loss $L=G(z)$, the row rule is $J_(G compose F)(x)=J_G(z) J_F(x)$. Since transposing a matrix product reverses the order,
$ nabla_x L=J_F(x)^T nabla_z G(z). $
Read this calculation from right to left. Start with the sensitivity of the loss to the outputs. Multiply by the transposed Jacobian to obtain the sensitivities to the inputs. Repeating this operation through successive stages is the basis of *backpropagation*.

#block(breakable:false)[
#example("4.6",title:"One parameter feeds two predictions",solution:[
  First compute the predictions $z=(3,2)^T$. Subtracting the targets gives residuals $(2,-1)^T$. Differentiating the half-squares gives these same residuals as the output gradient. Now work back to the parameters:
  $ J_F=mat(1,1;b,a), quad nabla_((a,b)) L=mat(1,1;1,2) mat(2;-1)=mat(1;0). $
  Increasing $b$ raises both predictions. The first prediction is already too high, while the second is too low. Their contributions to the loss derivative are $2$ and $-2$. They cancel even though neither prediction is correct.
])[A model predicts $F(a,b)=(a+b,a b)^T$. Its loss is $G(z)=1/2 ((z_1-1)^2+(z_2-3)^2)$. Find the loss gradient with respect to the parameters at $(2,1)$.]
]

#activity("4.6")[Keep $a=2$ and set $b=1+s$. Expand the loss exactly. Does the zero second component of the gradient mean that $b$ can be changed freely? What happens if instead you reduce $a$ by 0.01 at fixed $b=1$?]

*Which direction is useful?* For a single proposed input step $h$, compute $J_F h$ forwards. For a scalar loss with many parameters, carry the output gradient backwards. Both calculations agree on the predicted loss change because
$ nabla_z G dot (J_F h)=(J_F^T nabla_z G) dot h. $
The transpose transfers the sensitivity to the input space. No inverse is required, even when the Jacobian is rectangular.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]
- Evaluate the functions in order. At each stage use its own input point to evaluate its derivative.
- For differentiable stages, $J_(G compose F)(a)=J_G(F(a)) J_F(a)$. The first linear prediction becomes the input to the next one.
- Multiply local derivatives along each path and add contributions from all paths linking the chosen input and output.
- A velocity travels forwards through a Jacobian. A scalar loss gradient travels backwards through its transpose.

#h2(numbered:false)[Exercises]
#prompt("4.1")[A map $F:RR^2 -> RR^3$ feeds $G:RR^3 -> RR^4$ and then $K:RR^4 -> RR$. Write the derivative of the full composition at $a$ with all evaluation points and matrix dimensions.]
#prompt("4.2")[Let $F(x,y)=(x+y,x-y)^T$ and $G(u,v)=(u v,u^2)^T$. Compute the Jacobian of $G compose F$ at $(3,1)$. Check both rows by direct differentiation.]
#prompt("4.3")[A sensor display reports $P=E/t$ using the energy from Section 3 and the same duration $t$. Use both paths from $t$ to calculate the duration sensitivity at $(2,3,5)$. Interpret the result.]
#prompt("4.4")[Use $u=x y$, $v=x+y$ and $w=e^u cos v$. Find both partial derivatives of $w$ at $(1,-1)$. Which paths contribute zero there?]
#prompt("4.5")[A probe follows $(x,y)=(cos t,sin t)$ through $T(x,y,t)=x y+t^2$. Find its observed rate at $t=pi/4$. Separate motion from explicit time dependence.]
#prompt("4.6")[For the model in Example 4.6 change the target to $(4,1)^T$. At $(2,1)$ find the parameter gradient. Predict the loss change for $h=(0.02,-0.01)^T$ by both forward and backward calculations.]
#prompt("4.7")[A student uses $J_G(a) J_F(a)$ for $F(x,y)=(x+1,2y)^T$ and $G(u,v)=u^2+v^2$ at $a=(0,1)^T$. Calculate the student’s answer and the correct row. Why does a shape check fail to reveal the mistake?]
#prompt("4.8")[Let $F(t)=(t,t)^T$ and $G(u,v)=u v/(u^2+v^2)$ away from zero with $G(0,0)=0$. Find both partial derivatives of $G$ at zero. Does $G compose F$ have a derivative there? Identify the failed hypothesis.]

*Next section.* We will use the same linear predictions when the inputs themselves are vectors or matrices.
