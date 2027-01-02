#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#h1[Inverse and implicit functions]

The workshop has lost the dimensions of a plate. The inspection record gives an area of 24 square centimetres and a perimeter of 20 cm. Can we recover the width and height? Would a small error in the record lead to a small error in the recovered dimensions?

#h2[Choosing a branch]

The forward calculation is $F(w,h)=(w h,2w+2h)^T$. Fixing the perimeter at 20 gives $h=10-w$. This leaves a single equation for the width:
$ A=w(10-w)=25-(w-5)^2. $
At $A=24$ we find $w=4$ or $w=6$. Interchanging the dimensions leaves both readings unchanged. To identify the width, we need a piece of information that the readings alone cannot supply.

#diagram(image("../../figures/plate-branches.svg",width:94%),[At fixed perimeter the same area occurs on two branches. On the right branch, increasing the area reduces the width.])

#block(breakable:false)[
#example("6.1",title:"Using a previous measurement",solution:[
  The width exceeds 5, so we take the positive square root in $w=5+sqrt(25-A)$. The new width is $5+sqrt(0.81)=5.9$ cm and the height is 4.1 cm. The other root, 4.1, belongs to the branch where the width is smaller than the height.
])[The previous width was 6 cm and the technician knows it changed by less than 0.5 cm. The new area is 24.19 and the perimeter is still 20. Recover the dimensions.]
]

#activity("6.1")[Keep the perimeter at 20. How many positive ordered pairs give each of the areas 24.96, 25 and 25.04? For which area do the two branches meet?]

#pagebreak(weak:true)
#h2[The inverse function theorem]

A *local inverse* recovers the input when we restrict attention to a neighbourhood of a particular input and a neighbourhood of its output. The picture shows one slice of the problem. We still need a test that allows both readings to change.

Let $F$ be continuously differentiable on an open subset of $RR^n$ with values in $RR^n$. This means its first partial derivatives exist and are continuous. We abbreviate this condition to $C^1$. Suppose $a$ belongs to the domain and $b=F(a)$.

*Inverse function theorem.* If $det J_F(a) != 0$, there are open neighbourhoods $U$ of $a$ and $V$ of $b$ such that $F$ maps $U$ bijectively onto $V$. The inverse $G:V -> U$ is $C^1$.

The theorem guarantees existence and uniqueness within these neighbourhoods. We use this result without proving existence. We can derive the derivative formula ourselves. Differentiating $G(F(x))=x$ at $a$ gives
$ J_G(b) J_F(a)=I_n, quad "hence" quad J_G(b)=(J_F(a))^(-1). $
Here $I_n$ is the identity matrix. Notice the different evaluation points. To predict the input change for a particular output change $k$, solve $J_F(a)d=k$. There is no need to compute every entry of the inverse.

#block(breakable:false)[
#example("6.2",title:"Recovering two changes together",solution:[
  The map is polynomial. At $(6,4)$ its Jacobian is $mat(4,6;2,2)$ with determinant $8-12=-4$. A local inverse therefore exists near the readings $(24,20)$. For width and height changes $u,v$ solve
  $ 4u+6v=0.14, quad 2u+2v=0.06. $
  The second equation gives $u+v=0.03$. Subtracting four times this sum from the first equation leaves $2v=0.02$. Thus $v=0.01$ and $u=0.02$.

  The predicted dimensions are 6.02 cm and 4.01 cm. Their perimeter is exactly 20.06 cm and their area is 24.1402 square centimetres. The discrepancy is the corner area $u v$ from Section 1.
])[The readings change from $(24,20)$ to $(24.14,20.06)$. Use the branch near $(6,4)$ to predict the new dimensions and check them in the forward map.]
]

#activity("6.2")[Find the two columns of $J_G(24,20)$ by solving for output steps $(1,0)^T$ and $(0,1)^T$. Use the first column to predict the dimensions in Example 6.1. How far is the predicted width from the exact one?]

#pagebreak(weak:true)
#h2[What the test can and cannot tell us]

The plate Jacobian has determinant $2(h-w)$. At a square the two columns coincide. A small increase in width and an equal decrease in height produce no first-order change in either reading. In fact the distinct pairs $(5+s,5-s)$ and $(5-s,5+s)$ have identical readings for every small nonzero $s$. Both approach the square. No open neighbourhood of the square can separate them.

A zero determinant alone does not decide whether a map is one-to-one. It does rule out a differentiable local inverse, since a singular matrix cannot multiply another matrix to give the identity.

#diagram(image("../../figures/inverse-test.svg",width:94%),[Both graphs have a horizontal tangent at zero. A horizontal line just above zero meets the parabola twice and the cubic once.])

#block(breakable:false)[
#example("6.3",title:"An inverse with no finite slope",solution:[
  The square gives the same output at $s$ and $-s$. The cubic is strictly increasing and has the unique inverse $g(y)=root(3,y)$. At zero its difference quotient along $y=s^3$ is
  $ (g(s^3)-g(0))/s^3=s/s^3=1/s^2. $
  This grows without bound as $s$ approaches zero. The cubic has a continuous inverse there, but the inverse has no finite derivative.
])[Compare $x mapsto x^2$ and $x mapsto x^3$ near zero. Both derivatives vanish. Does either map admit a local inverse on an open interval about zero?]
]

#activity("6.3")[Consider $F(x,y)=(x^3,y)^T$. Find its determinant at $(0,2)$, write its inverse and test the derivative of the inverse in the first coordinate direction.]

*The other limitation is global.* At both $(6,4)$ and $(4,6)$ the determinant is nonzero. The theorem gives a separate inverse near each plate. Each inverse takes the same base readings back to a different ordered pair. The theorem gives no instruction about which branch the workshop intended.

#pagebreak(weak:true)
#h2[Solving one equation locally]

A point moves around a circle of radius 5. A camera measures its horizontal position $x$. Can we infer its height $y$? The relation $F(x,y)=x^2+y^2-25=0$ specifies both halves of the circle. Near $(3,4)$ the upper half gives a single height. Near $(5,0)$ an arbitrarily small move left admits two heights.

#diagram(image("../../figures/circle-charts.svg",width:93%),[Near P the circle is a graph of height against horizontal position. At Q the tangent is vertical, and we can instead use height as the independent coordinate.])

*Implicit function theorem for one equation.* Suppose $F$ is $C^1$ near $(a,b)$, $F(a,b)=0$ and $F_y(a,b)!=0$. Then for each $x$ near $a$ there is a unique $y$ near $b$ satisfying the equation. It defines a $C^1$ function $y=g(x)$ with $g(a)=b$.

Differentiating $F(x,g(x))=0$ at $a$ gives $F_x(a,b)+F_y(a,b)g'(a)=0$. Thus
$ g'(a)=-F_x(a,b)/F_y(a,b). $
The denominator is the partial derivative with respect to the variable we want to recover.

#block(breakable:false)[
#example("6.4",title:"Predicting height without a square root",solution:[
  Here $F_y(3,4)=8$ and $F_x(3,4)=6$. The slope is $-6/8=-3/4$. A horizontal step of 0.08 predicts a height change of $-0.06$, giving $y approx 3.94$. Substitution gives $3.08^2+3.94^2=25.01$. The excess is $0.08^2+0.06^2$.
])[Starting at $(3,4)$, estimate the height when $x=3.08$. Check the prediction in the circle equation.]
]

#activity("6.4")[At $Q=(5,0)$, use $x$ as a function of $y$. Check the required partial derivative and find $dif x/dif y$. Predict $x$ at $y=0.1$ and compare with the exact positive root.]


#pagebreak(weak:true)
#h2[Several equations and several unknowns]

Suppose a device has two settings $p,q$ and settles at a state $(u,v)$ determined by
$ u^2+v=p, quad 2u+3v=q. $
At settings $(2,5)$ we observe the state $(1,1)$. We want to predict how the state responds to changes in both settings. We can do this without solving a quadratic equation at each new setting.

*Implicit function theorem for systems.* Write $x in RR^n$ for the parameters and $z in RR^m$ for the unknowns. Let $F(x,z)$ have $m$ components and be $C^1$ near $(a,b)$ with $F(a,b)=0$. At this point form the two blocks
$ B=J_x F quad (m times n), quad A=J_z F quad (m times m). $
If $A$ is invertible, the equations define a unique nearby $C^1$ solution $z=g(x)$ through $g(a)=b$. The chain rule applied to $F(x,g(x))=0$ gives
$ B+A J_g(a)=0, quad J_g(a)=-A^(-1)B. $
For a parameter step $h$, solve $A k=-B h$ for the predicted state change $k$. Only the block for the unknowns has to be inverted.

#block(breakable:false)[
#example("6.5",title:"Predicting the new state",solution:[
  Put everything on the left. The residual vector is $F=(u^2+v-p,2u+3v-q)^T$. At the observed state it vanishes and
  $ A=mat(2,1;2,3), quad B=mat(-1,0;0,-1). $
  Since $det A=4$, the observed state lies on a locally unique branch. Here $-B h=h$. Subtract the first equation from the second in
  $ 2 k_1+k_2=0.04, quad 2 k_1+3 k_2=0.02. $
  This gives $k_2=-0.01$, then $k_1=0.025$. The predicted state is $(1.025,0.99)$. Its first equation gives 2.040625 and its second gives 5.02. Only the squared term leaves a residual.
])[Increase $p$ by 0.04 and $q$ by 0.02. Predict the state near $(1,1)$ and check both equations.]
]

#activity("6.5")[Find the two columns of $J_g(2,5)$. If $p$ increases slightly while $q$ stays fixed, which state variable decreases? Explain using the second equation.]

#pagebreak(weak:true)
#h2[Differentiating through an equilibrium]

Suppose a program returns a state $z=g(x)$ by solving $F(x,z)=0$. A scalar loss $L(z)$ scores that state. Can we differentiate the score with respect to the settings without following every step taken by the solver?

On the regular branch from Section 6.5, let $c=nabla_z L$ at the observed state. For a parameter step $h$, we know that $A k=-B h$ and that the first-order loss change is $c^T k$. Choose a column $lambda$ by solving the *adjoint equation*
$ A^T lambda=c. $
This has a unique solution because $A$ is invertible. Replace $c$ in the loss change:
$ c^T k=(A^T lambda)^T k=lambda^T A k=-lambda^T B h. $
Reading off the coefficients of $h$ gives $nabla_x (L compose g)=-B^T lambda$. One transposed system gives the gradient for all settings, even if there are many more settings than state variables.

#block(breakable:false)[
#example("6.6",title:"A score for the two settings",solution:[
  At $(1,1)$ the quantity $u+2v-2$ equals 1, so $c=(1,2)^T$. Use the transpose of the state block:
  $ mat(2,2;1,3) mat(lambda_1;lambda_2)=mat(1;2). $
  The first equation gives $lambda_1+lambda_2=1/2$. Subtracting this from the second gives $2lambda_2=3/2$. Thus $lambda=(-1/4,3/4)^T$. Since $B=-I_2$, this is also the settings gradient.

  Its dot product with $(0.04,0.02)^T$ gives $-0.01+0.015=0.005$. The forward calculation gives $c^T k=0.025-0.02=0.005$, as required.
])[For the device in Example 6.5 take $L(u,v)=1/2 (u+2v-2)^2$. Predict the change in loss for the same settings step. Check it with the state change already computed.]
]

#activity("6.6")[Replace the score by $L(u,v)=v$. Solve the adjoint equation and compare the result with the second row of the solution Jacobian in Activity 6.5. Predict the score change for the step in Example 6.5.]

*What has been differentiated?* The formula describes the exact local solution of the equations. If a program stops before reaching that solution, its output may have a different derivative. We also assumed that the settings enter the loss only through the state.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]
- A continuously differentiable square map with an invertible Jacobian has a local differentiable inverse. Solve $J_F(a)d=k$ to recover a first-order input change.
- A singular derivative rules out a differentiable inverse there. Whether a continuous inverse exists requires a separate argument.
- For $F(x,z)=0$, check the equation and the Jacobian block for the unknowns. On a regular branch solve $J_z F k=-J_x F h$.
- For a loss depending on the state alone, solve $(J_z F)^T lambda=nabla_z L$ and return $-(J_x F)^T lambda$.

#h2(numbered:false)[Exercises]
#prompt("6.1")[A plate has dimensions $(7,3)$ cm. Find the Jacobian of its local inverse at the corresponding readings. Predict the new dimensions if the area falls by 0.08 square centimetres at fixed perimeter.]
#prompt("6.2")[Let $F(x,y)=(e^x cos y,e^x sin y)^T$. Show that the inverse function theorem applies everywhere. Give two distinct inputs with the same output and find the inverse Jacobian on the branch through $(0,pi/2)$.]
#prompt("6.3")[Compare $(x,y) mapsto (x,y^2)$ and $(x,y) mapsto (x,y^3)$ at $(1,0)$. Which has a continuous local inverse? Does either have a differentiable local inverse?]
#prompt("6.4")[For $x^2+x y+y^2=7$ near $(1,2)$, justify solving for $y$ and estimate its value at $x=1.05$. Find the tangent line.]
#prompt("6.5")[Let $z^3+x z+y=0$ near $(x,y,z)=(2,-3,1)$. Find the row of partial derivatives of $z$ with respect to $(x,y)$. Predict $z$ for $(2.03,-3.08)$.]
#prompt("6.6")[For the device of Example 6.5 eliminate $v$ at $(p,q)=(2,5)$ and find the other state. Check the state determinant at both solutions. Why is there no contradiction with local uniqueness?]
#prompt("6.7")[A scalar state satisfies $z=x+alpha z^2$. At $x=0.8$, $alpha=0.2$, $z=1$, find the sensitivities to both parameters. For which value of $alpha z$ does the test fail?]
#prompt("6.8")[The device now has score $S(p,q)=L(g(p,q))+p^2/2$ with $L$ from Example 6.6. Find its gradient at $(2,5)$ and predict its change for $(0.04,0.02)^T$. Which contribution would be missed by using the adjoint result alone?]

*Next section.* A local inverse may exist and still amplify small measurement errors. We will investigate how to measure that amplification.
