#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#h1[Local linear prediction]

A workshop makes rectangular plates. Increasing the width adds a strip of metal. Increasing the height adds another strip. If both dimensions change together, is adding the two strip areas enough to price the extra material?

#h2[Accounting for two changes at once]

Write $A(w,h)=w h$ for the area in square centimetres when the dimensions are measured in centimetres. The current input is $a=(6,4)$. A change $d=(u,v)$ produces the new input $a+d=(6+u,4+v)$. The letters $u$ and $v$ denote signed changes, so a reduction has a negative sign.

#diagram(image("../../figures/plate.svg",width:94%),[The original plate, the two strips and the corner. The added widths are exaggerated so that all four pieces are visible.])

Expanding the product gives an exact account of the new area,
$ A(6+u,4+v)=(6+u)(4+v)=24+4u+6v+u v. $
The two strips contribute $4u$ and $6v$. The corner contributes $u v$. The diagram assumes two increases, but the algebra works for decreases too, provided both final dimensions remain positive.

#block(breakable:false)[
#example("1.1",title:"The missing percentage point",solution:[
  A 10% increase gives $u=0.6$ and $v=0.4$. The strips contribute $4(0.6)+6(0.4)=4.8$ square centimetres, or 20% of the original 24. The corner adds $0.24$ square centimetres, another 1%. The new area is $29.04$ square centimetres. The exact increase is 21%.
])[Use the four pieces to answer the opening question. How much of the increase is missed if we count only the strips?]
]

#activity("1.1")[Increase the width by 10% and decrease the height by 10%. Predict the change from the two strips. Then find the exact area. Explain the sign of the difference using $u v$.]

#h2[Predicting a change or a value]

From Unit 1, the partial derivatives of the area at $(6,4)$ are $A_w=4$ and $A_h=6$. Multiply each rate by the corresponding displacement and add. This gives a rule for the predicted change,
$ L(d)=L(u,v)=4u+6v. $
It is linear in the displacement. For example, doubling both changes doubles the prediction. Making no change gives $L(0,0)=0$.

The workshop also needs a prediction for the *new area*. Restore the starting value,
$ hat(A)(a+d)=A(a)+L(d)=24+4u+6v. $
As a function of $d$ this is affine. At zero displacement it returns 24. The term *linearisation* commonly refers to this whole affine prediction, even though only the change rule $L$ is linear.

#block(breakable:false)[
#example("1.2",title:"The same model in two coordinate systems",solution:[
  In displacement coordinates the input is $(0.3,0.4)$. The predicted change is $4(0.3)+6(0.4)=3.6$, giving a predicted area of $27.6$ square centimetres.

  In the original coordinates substitute $u=w-6$ and $v=h-4$:
  $ hat(A)(w,h)=24+4(w-6)+6(h-4)=4w+6h-24. $
  At $(6.3,4.4)$ this gives the same $27.6$. Substituting $(6,4)$ returns 24, as it should.
])[Predict the area of a plate measuring 6.3 cm by 4.4 cm. Give a formula that accepts the new dimensions directly.]
]

A common mistake is to insert the new dimensions into $L$ as though they were increments. That would give $4(6.3)+6(4.4)=51.6$. Checking the unchanged plate catches the mistake immediately.

#activity("1.2")[The workshop switches to an 8 cm by 3 cm plate. Write the linear change rule and the affine area prediction in the original coordinates. Estimate the area at $(7.9,3.2)$ and check the prediction at the new base point.]

#h2[The tangent plane as a prediction]

Let $f$ be a scalar function of two coordinates and choose a base point $a=(a_1,a_2)$. When the partial derivatives exist, they suggest the following candidate:
$ hat(f)(a+d)=f(a)+f_x(a)u+f_y(a)v, quad d=(u,v). $
Its graph is a plane through $(a_1,a_2,f(a))$. Holding $v=0$ gives the tangent line to the first coordinate profile. Holding $u=0$ gives the other tangent line. When the function is differentiable, this plane is the *tangent plane*.

Return to the hillside $H(x,y)=500+5(x^2+y^2)$ from Unit 1. At $a=(3,4)$ the elevation is 625 metres and the gradient is $(30,40)$ in metres per kilometre. We can now predict a change for any horizontal displacement in kilometres:
$ L(u,v)=30u+40v, quad hat(H)(a+d)=625+30u+40v. $

#block(breakable:false)[
#example("1.3",title:"A diagonal step",solution:[
  Convert the displacement to kilometres, giving $d=(0.1,-0.05)$. The predicted rise is $30(0.1)+40(-0.05)=1$ metre. The predicted height is 626 metres.

  Direct substitution gives $500+5(3.1^2+3.95^2)=626.0625$ metres. The actual height is 6.25 centimetres above the plane.
])[A walker moves 100 metres east and 50 metres south. Predict the new elevation and compare it with the exact model.]
]

Expanding the hillside formula around $a$ shows where the discrepancy comes from:
$ H(a+d)=625+30u+40v+5(u^2+v^2). $
Every point on the actual hillside lies on or above the predicted plane. The vertical gap depends only on the distance from $a$. This is a special feature of this bowl. The plate model, by contrast, has a gap $u v$ that changes sign.

#activity("1.3")[Take $d=(-0.08,0.06)$ km. Find the predicted and actual changes in elevation. Explain how the real height can increase when the predicted change is zero. Relate your answer to the contour through $a$.]

#h2[Measuring the error against the step]

Define the *residual* of the proposed change rule $L$ by subtracting the prediction from the actual value:
$ R(d)=f(a+d)-f(a)-L(d). $
A positive residual means an underestimate. A negative residual means an overestimate. In either case the magnitude of the error is $abs(R(d))$.

Small absolute errors can be deceptive. Consider predicting that the area never changes. The rule $L_0(d)=0$ will make arbitrarily small absolute errors for sufficiently small steps, simply because area is continuous. We need a test that can distinguish this guess from a useful first-order model.

#block(breakable:false)[
#example("1.4",title:"Halving both changes",solution:[
  Put $d_t=(0.3t,0.4t)$ for $t>0$. Its length is $0.5t$ cm. The strip prediction is $3.6t$ and the residual is $0.12t^2$, both in square centimetres. Divide the error by the length of the input step.
  #align(center)[
    #table(columns: 4, align: center, inset: 5pt, stroke: 0.4pt + rgb("#bdb3cf"),
      table.header([$t$], [$norm(d_t)$], [$abs(R(d_t))$], [$abs(R(d_t))/norm(d_t)$]),
      [1], [0.5], [0.12], [0.24],
      [0.5], [0.25], [0.03], [0.12],
      [0.25], [0.125], [0.0075], [0.06],
    )
  ]
  Halving the step divides the absolute error by four. Even after dividing by the step length, the error still halves.
])[Starting from the 6 cm by 4 cm plate, shrink the displacement $(0.3,0.4)$ twice by a factor of two. How does the error behave?]
]

For the constant prediction, the same experiment gives an error per unit step of $(3.6t+0.12t^2)/(0.5t)=7.2+0.24t$. This tends to 7.2, even as the absolute error tends to zero. The constant prediction misses a contribution of the same order as the step itself.

#activity("1.4")[For the plate take $d=(t,0)$ with $t>0$. Compare the residual and the error per unit step for $L_0$ and $L$. Why would measurements only on this axis fail to test the coefficient of $v$?]

#h2[The little-o test]

We want the residual to become negligible compared with the input step. The requirement is
$ lim_(d -> 0) abs(R(d))/norm(d)=0. $
We abbreviate this by writing $R(d)=o(norm(d))$, read “little o of the norm of $d$”. The ratio uses the size of the input displacement. Dividing by the predicted change would cause trouble on directions where that prediction vanishes.

For every tolerance $epsilon>0$, we must be able to choose a radius $delta>0$ so that
$ 0<norm(d)<delta quad ==> quad abs(R(d))<epsilon norm(d). $
One radius must work for all allowed displacements. The table in Example 1.4 follows a single ray. It suggests a pattern but cannot establish this limit.

#block(breakable:false)[
#example("1.5",title:"An estimate in every direction",solution:[
  Since $(abs(u)-abs(v))^2>=0$, expanding gives $2 abs(u v)<=u^2+v^2$. Write $r=norm(d)=sqrt(u^2+v^2)$. For every nonzero step,
  $ 0<=abs(u v)/r <= r^2/(2r)=r/2. $
  The upper bound tends to zero. In particular $delta=2epsilon$ suffices. Thus $u v=o(norm(d))$ and the strip model passes the test.
])[Prove that the plate residual $R(u,v)=u v$ is negligible compared with the step length as $(u,v)$ tends to zero.]
]

#diagram(image("../../figures/residual.svg",width:94%),[For a step $(r cos theta,r sin theta)$, the signed error per unit step is $r cos theta sin theta$. Halving the radius halves the maximum error per unit step.])

#activity("1.5")[For the hillside, prove that $R(d)=5norm(d)^2$ passes the little-o test. How far from the base point may you go if the error must be strictly below 0.1 metres per kilometre of displacement?]

#pagebreak(weak:true)
#h2[What a closer view should reveal]

Imagine magnifying both the horizontal and vertical scales of a profile by the same factor. If the prediction is good to first order, the surface and its tangent plane should become harder to distinguish. You can simulate this zoom by writing $d=t u$, where $u$ is a unit vector and $t>0$. After removing the starting height and dividing by $t$, we obtain
$ (f(a+t u)-f(a))/t=L(u)+R(t u)/t. $
Linearity gives $L(t u)=t L(u)$. The little-o test makes the last term small even if the direction changes as we zoom in.

#diagram(image("../../figures/zoom.svg",width:99%),[For the plate, set $u=v=t$ on the left. On the right, take $u=v=t/5$ and multiply the area change by five. The dashed prediction $10t$ stays fixed.])

#block(breakable:false)[
#example("1.6",title:"A prediction that looks plausible on the axes",solution:[
  The two axes give zero change, so a linear rule matching them would have to be $L(u,v)=0$. Take $d=(t,t)$ with $t>0$. The actual change is $t/sqrt(2)$, while the step length is $sqrt(2)t$. Their ratio is $1/2$ at every scale. The predicted plane fails the little-o test.

  The function is nevertheless continuous at the origin. The bound from Example 1.5 gives $abs(g(u,v))<=norm(d)/2$, which tends to zero.
])[Set $g(0,0)=0$ and $g(u,v)=(u v)/sqrt(u^2+v^2)$ elsewhere. Does the plane suggested by the two coordinate profiles give a valid first-order prediction at the origin?]
]

#activity("1.6")[Replace $g$ by $q(u,v)=u v$. The coordinate profiles through the origin are still zero. Find the error per unit step on the same diagonal. Which previous estimate tells you what happens away from the diagonal?]

*Looking ahead.* A scalar prediction uses a linear map from input displacements to real numbers. A camera or a group of sensors can produce several outputs at once. In Section 2 we will define the total derivative for such maps and ask why there can be only one linear rule passing the test.

#h2(numbered:false)[Summary]
- The linear map $L(d)$ predicts a change. The affine expression $f(a)+L(d)$ predicts a value.
- For a differentiable scalar function, $L(d)=nabla f(a) dot d$. Its graph after restoring the base point and value is the tangent plane for two inputs.
- The signed residual is actual minus predicted. A valid first-order model satisfies $R(d)=o(norm(d))$.
- A single path can expose a bad model. A bound valid in a whole neighbourhood can prove that a model works.

#h2(numbered:false)[Exercises]
#prompt("1.1")[A 10 cm by 5 cm card becomes 10.2 cm by 4.9 cm. Find the linear prediction for the change in area, the predicted area and the signed residual.]
#prompt("1.2")[For $f(x,y)=x^2+3y$ at $(2,1)$ give the linear change rule and the affine prediction in the original coordinates. Evaluate both for a move to $(1.9,1.2)$.]
#prompt("1.3")[Find the tangent plane to $z=x y$ at $(2,3,6)$. Give one point where the plane overestimates the surface and one where it underestimates. Find all inputs for which the prediction is exact.]
#prompt("1.4")[An instrument has a residual bounded by $8norm(d)^2$ whenever $norm(d)<0.5$. Give a radius that ensures an error per unit step below $0.04$. Is this radius necessarily the largest possible?]
#prompt("1.5")[For $f(x,y)=x^2-y^2$ at $(1,2)$ derive an exact expansion in increments $u,v$. Prove the little-o condition and identify two distinct lines of exact prediction.]
#prompt("1.6")[A student proposes $L(u,v)=4u+5.99v$ for the plate at $(6,4)$. Test vertical steps. Does a coefficient error of only 0.01 matter as the step tends to zero?]
#prompt("1.7")[Let $r=norm(d)$. For $r>0$, decide which residuals are $o(r)$ and justify each decision. (a) $r^(3/2)$. (b) $r sin(1/r)$. (c) $r^2 cos(1/r)$.]
#prompt("1.8")[A rectangular sensor uses the response $F(x,y)=x y+x^2$. At $(1,2)$ find a unit direction of zero predicted change. For a step of length $s$ along that direction, compute the exact residual. Explain why dividing by the predicted change would fail.]
