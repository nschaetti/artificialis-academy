#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2
#h1(numbered:false)[Solutions to exercises]
#h2(numbered:false)[Section 1]
#solution("1.1")[The change rule gives $5(0.2)+10(-0.1)=0$. The predicted area is 50 square centimetres. The actual area is $10.2 times 4.9=49.98$, giving residual $-0.02$ square centimetres.]

#solution("1.2")[At $(2,1)$ the value is 7 and the partial derivatives are 4 and 3. Thus $L(u,v)=4u+3v$ and the affine prediction is $7+4(x-2)+3(y-1)=4x+3y-4$. The step $(-0.1,0.2)$ gives predicted change $0.2$ and value $7.2$.]

#solution("1.3")[The plane is $z=6+3(x-2)+2(y-3)=3x+2y-6$. The signed residual is $(x-2)(y-3)$. At $(3,2)$ it is $-1$, an overestimate. At $(3,4)$ it is 1, an underestimate. The prediction is exact on the union of $x=2$ and $y=3$.]

#solution("1.4")[For $0<r<0.5$ the ratio is at most $8r$. Taking $delta=0.04/8=0.005$ guarantees the strict inequality for $0<r<delta$. This is a sufficient radius. A smaller actual residual might allow a larger radius.]

#solution("1.5")[Expanding gives $f(1+u,2+v)=-3+2u-4v+u^2-v^2$. The residual obeys $abs(u^2-v^2)<=u^2+v^2=r^2$. Hence the ratio is bounded by $r$ and tends to zero. Exactness occurs for $v=u$ or $v=-u$, equivalently $y-2=plus.minus (x-1)$.]

#solution("1.6")[For $(0,v)$ the true change is $6v$. The candidate misses $0.01v$. Dividing its magnitude by $abs(v)$ gives $0.01$ for every nonzero step. The absolute error shrinks but the ratio never tends to zero.]

#solution("1.7")[(a) The ratio is $sqrt(r)$, so yes. (b) The absolute ratio is $abs(sin(1/r))$. Along $r_n=1/(pi/2+2pi n)$ it equals 1 even as $r_n$ tends to zero, so no. (c) The ratio is at most $r$, so yes.]

#solution("1.8")[The gradient at $(1,2)$ is $(4,1)$. Take the perpendicular unit direction $(1,-4)/sqrt(17)$. The linear change is zero. Expansion gives residual $u v+u^2$ for increments $(u,v)$. Substituting $(s/sqrt(17),-4s/sqrt(17))$ gives $-3s^2/17$. Dividing by the predicted change would divide by zero. Dividing the absolute residual by $abs(s)$ gives $3abs(s)/17$ for $s!=0$.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 2]
#solution("2.1")[The starting readings are $(24,20)$. The predicted change is $(4(0.2)+6(0.1),2(0.2)+2(0.1))=(1.4,0.6)$. Add these two pairs to predict $(25.4,20.6)$. The exact readings are $(6.2 times 4.1,20.6)=(25.42,20.6)$.]

#solution("2.2")[At $(1+u,2+v)$ the components are $3+2u+v+u^2$ and $2+2u+v+u v$. Thus $L(u,v)=(2u+v,2u+v)$ and $R=(u^2,u v)$. For $r=sqrt(u^2+v^2)>0$, $norm(R)=abs(u)r$. Dividing by $r$ leaves $abs(u)<=r$, proving the claim.]

#solution("2.3")[Write $(u,v)=u(1,0)+v(0,1)$. Linearity gives $L(u,v)=(u+3v,-2u+v,4v)$ and $L(-2,3)=(7,7,12)$. The expansion in the coordinate basis fixes the output at every input.]

#solution("2.4")[Inside the disc the partials are $-x/sqrt(4-x^2-y^2)$ and $-y/sqrt(4-x^2-y^2)$. They are continuous near $(1,1)$, giving $D f(1,1)[(u,v)]=-(u+v)/sqrt(2)$. At $(2,0)$ the denominator vanishes and no open ball about the point lies inside the domain.]

#solution("2.5")[The components are polynomials. Applying their partial derivatives gives $(2u+v+w,2u+v-2w)$. Setting $u=v=0$ gives $(w,-2w)$. Direct substitution of $z=-1+w$ gives the same change exactly.]

#solution("2.6")[With the zero map the entire change is the residual. The defining limit gives the required bound for small nonzero steps, and equality holds at zero. For example $f(x)=x^2$ has derivative zero at zero but is not constant on any interval around zero.]

#solution("2.7")[Move vertically first. The changes are $x v$ and $(y+v)u$. Horizontally first they are $y u$ and $(x+u)v$. Both sums give $y u+x v+u v$. The interaction appears in the second leg because the other coordinate has already changed.]

#solution("2.8")[The inequality gives $abs(q)<=abs(x)/2$, proving continuity. For direction $(a,b)$ with $b!=0$, the quotient $q(t a,t b)/t=t a^3 b/(t^2 a^4+b^2)$ tends to zero. For $b=0$ it is zero. The sole candidate is therefore zero. Yet $q(t,t^2)=t/2$, so the residual ratio is $1/(2sqrt(1+t^2))$, tending to $1/2$. The total derivative does not exist.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 3]
#solution("3.1")[The Jacobian is $2 times 3$. Entry $(2,3)$ is the rate of change of the second image coordinate per metre along the third position coordinate, with the other two position coordinates fixed. Its unit is pixels per metre.]

#solution("3.2")[The rows are $(1,1)$, $(y,x)$ and $(2x,-2y)$. At $(2,1)$ the predicted change is
$ mat(1,1;1,2;4,-2) mat(-0.1;0.2)=-0.1 mat(1;1;4)+0.2 mat(1;2;-2)=mat(0.1;0.3;-0.8). $]

#solution("3.3")[The rows are $(y,x,1)$ and $(2x,-z,-y)$. At the given point they become $(2,1,1)$ and $(2,1,-2)$. Multiplication gives $(2u+v+w,2u+v-2w)^T$, the linear rule of Exercise 2.5.]

#solution("3.4")[Exchanging the readings swaps rows. Exchanging the first and third inputs swaps columns. The two results, each starting from the original matrix, are
$ mat(0,3,4;1,2,-1) quad "and" quad mat(-1,2,1;4,3,0). $]

#solution("3.5")[The Jacobian is $mat(6/25,8/25)$ and the gradient is its transpose. The predicted change is $(6(0.04)-8(0.03))/25=0$. The squared distance changes from 25 to $3.04^2+3.97^2=25.0025$. The exact increase is $ln(25.0025/25)=ln(1.0001)>0$.]

#solution("3.6")[Substitution gives $J_F=mat(4,1,0;16,2,4)$. Multiplication by $(2,-3,-5)^T$ gives $(5,6)^T$. The old direction no longer lies in the kernel. The operating point matters.]

#solution("3.7")[The rows $(2x,-2y)$ and $(2y,2x)$ both vanish at zero. Expanding gives $norm(G)^2=(x^2-y^2)^2+4x^2 y^2=(x^2+y^2)^2$. The error for the zero rule is $x^2+y^2$. Dividing by step length leaves $sqrt(x^2+y^2)$, which tends to zero.]

#solution("3.8")[Write $d=(u,v,w)^T$. The equations $u+2w=3$ and $v-w=1$ give $d=(3,1,0)^T+w(-2,1,1)^T$ for any real $w$. The second vector lies in the kernel. Adding any multiple of it leaves both predicted readings unchanged.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 4]
#solution("4.1")[Write $b=F(a)$ and $c=G(b)$. The product $J_K(c) J_G(b) J_F(a)$ has successive shapes $(1 times 4)(4 times 3)(3 times 2)$. It gives a $1 times 2$ row, as required for a scalar function of two inputs.]

#solution("4.2")[At $(3,1)$ the intermediate point is $(4,2)$. The product is
$ mat(2,4;8,0) mat(1,1;1,-1)=mat(6,-2;8,8). $
The outputs simplify to $x^2-y^2$ and $(x+y)^2$. Their rows are $(2x,-2y)$ and $(2(x+y),2(x+y))$, giving the same matrix.]

#solution("4.3")[At the operating point $E=60$ and $E_t=12$. Through the numerator the contribution is $(1/5)12=2.4$ W/s. Through the denominator it is $-60/5^2=-2.4$ W/s. The sum is zero. The power $I^2 R$ is independent of duration for constant current and resistance.]

#solution("4.4")[Here $u=-1$ and $v=0$. The outer row is $(e^u cos v,-e^u sin v)=(e^(-1),0)$. Multiplication by the inner rows $(y,x)=(-1,1)$ and $(1,1)$ gives $(-e^(-1),e^(-1))$. Both routes through $v$ vanish because the cosine has zero slope at zero.]

#solution("4.5")[Motion contributes $y(-sin t)+x cos t=cos^2 t-sin^2 t$, which vanishes at $pi/4$. Explicit time dependence contributes $2t=pi/2$. Thus the moving and stationary probes at that point have the same instantaneous rate $pi/2$.]

#solution("4.6")[The residual column is $(-1,1)^T$. Working backwards gives $mat(1,1;1,2) mat(-1;1)=mat(0;1)$, predicting $-0.01$. Working forwards, $J_F h=(0.01,0)^T$. Its dot product with the residual column also gives $-0.01$.]

#solution("4.7")[The inner Jacobian is diagonal with entries 1 and 2. The student uses $(0,2)$ as the outer row and obtains $(0,4)$. In fact $F(0,1)=(1,2)$, so the row is $(2,4)$ and the product is $(2,8)$. Both points have two coordinates, so the shapes agree.]

#solution("4.8")[On both axes $G$ is zero, so both partial derivatives at zero are zero. But $G(t,t)=1/2$ for every nonzero $t$. The composition jumps at zero and has no derivative there. The outer map fails even continuity at $F(0)$, hence fails the differentiability hypothesis.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 5]
#solution("5.1")[The gradient is $2x=(2,-4,6)^T$ and the Jacobian is the row $(2,-4,6)$. Its product with $h$ is $0.2-0.6=-0.4$. The remainder $norm(h)^2=0.02$ gives an exact change of $-0.38$, from 14 to 13.62.]

#solution("5.2")[Multiplying $mat(2,4;4,4)$ by $(2,-1)^T$ gives $(0,4)^T$. Directly, the partial derivatives of $x_1^2+4x_1 x_2+2x_2^2$ are $2x_1+4x_2$ and $4x_1+4x_2$, again giving 0 and 4. The shortcut gives $(-4,-4)^T$ because it incorrectly treats $A$ as symmetric.]

#solution("5.3")[Set $h_3=1$. The second row gives $h_2=-2$ and the first gives $h_1=5$. Then $W(x+s h)=W x$ for every $s$, so the loss remains 2.5. The gradient check gives $(2,3,-4) dot (5,-2,1)=10-6-4=0$. The exact identity establishes constancy beyond first order.]

#solution("5.4")[Expansion gives $X^2+X H+H X+H^2$. The last term has Frobenius norm at most $norm(H)_"F"^2$ by applying the matrix–vector bound to each column. Hence $D P(X)[H]=X H+H X$. Here $X H=H$ and $H X=2H$. Their sum is $3H$, whereas the shortcut gives $2H$.]

#solution("5.5")[The change $u^T H v$ has coefficients $u_i v_j$, so the gradient is $u v^T=mat(3,0,1;-6,0,-2)$. Since $v_2=0$, the second column never enters the value.]

#solution("5.6")[The residual is $(3,-2)^T$. The input gradient is $W^T r=(3,4,-7)^T$, the weight gradient is $mat(6,-3,3;-4,2,-2)$ and the bias gradient is $(3,-2)^T$. The predicted change is $3(-0.02)-2(0.01)=-0.08$.]

#solution("5.7")[Each penalty term $lambda W_(i j)^2/2$ contributes $lambda W_(i j)$. The gradient becomes $r x^T+lambda W$. Entry $(1,2)$ is $-2+0.1(2)=-1.8$.]

#solution("5.8")[Add the two outer products:
$ mat(1,2;-1,-2)+mat(-2,-1;4,2)=mat(-1,1;3,0). $
The mean gives half this matrix. The product of the sums would also pair each residual with the other observation’s input, adding two cross terms absent from the loss.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 6]
#solution("6.1")[The readings are $(21,20)$. The forward Jacobian has rows $(3,7)$ and $(2,2)$, with determinant $-8$. Hence
$ J_G(21,20)=mat(-1/4,7/8;1/4,-3/8). $
Multiplying by $(-0.08,0)^T$ gives $(0.02,-0.02)^T$. The predicted dimensions are 7.02 cm and 2.98 cm.]

#solution("6.2")[The columns are $e^x (cos y,sin y)^T$ and $e^x (-sin y,cos y)^T$. The determinant $e^(2x)$ is positive everywhere, but $(0,0)$ and $(0,2pi)$ both map to $(1,0)$. At $(0,pi/2)$ the forward matrix is $mat(0,-1;1,0)$. The inverse Jacobian at $(0,1)$ on this branch is $mat(0,1;-1,0)$.]

#solution("6.3")[The square map identifies $(1,s)$ with $(1,-s)$ for arbitrarily small nonzero $s$. The cube map has continuous inverse $(u,v) mapsto (u,root(3,v))$. Both forward Jacobians have a zero second column at $(1,0)$, so neither inverse can be differentiable there.]

#solution("6.4")[Subtract 7 to form $F$. At $(1,2)$ we have $F=0$, $F_x=2x+y=4$ and $F_y=x+2y=5$. Thus $y$ is locally a function of $x$, with slope $-4/5$. The tangent line $y=2-4/5 (x-1)$ gives 1.96 at 1.05.]

#solution("6.5")[The equation holds at the given point and $F_z=3z^2+x=5$. The parameter row is $(z,1)=(1,1)$. Thus $J_z$ for the solution function is $(-1/5,-1/5)$. The predicted change is $-(0.03-0.08)/5=0.01$, giving $z approx 1.01$.]

#solution("6.6")[Substitution of $v=2-u^2$ gives $3u^2-2u-1=(3u+1)(u-1)=0$. The second state is $(-1/3,17/9)$. The determinant $6u-2$ equals 4 at the original state and $-4$ at the other. Each state is isolated in its own neighbourhood.]

#solution("6.7")[Take $F=z-x-alpha z^2$. The state derivative is $1-2alpha z=0.6$. The parameter derivatives of the solution are $1/(1-2alpha z)$ and $z^2/(1-2alpha z)$, both $5/3$ here. The test fails at $alpha z=1/2$.]

#solution("6.8")[Direct dependence on the settings contributes $(p,0)^T$. Adding this to the indirect gradient gives $(7/4,3/4)^T$. The predicted change is $0.07+0.015=0.085$. The state calculation alone gives 0.005 and misses $2(0.04)=0.08$.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 7]
#solution("7.1")[The partials are $1/y=1/4$ and $-x/y^2=-1/2$. Multiplying by the respective inputs and dividing by the output 2 gives 1 and $-1$. The predicted fractional change is $0.02-0.02=0$. The common factor 1.02 cancels exactly in the quotient.]

#solution("7.2")[The largest linear magnitude is $3(0.04)+8(0.01)=0.20$ square centimetres. The product of increments contributes at most $0.04(0.01)=0.0004$. Taking both errors at their positive limits gives an increase of 0.2004 square centimetres, so the bound is sharp.]

#solution("7.3")[On the disk, the coefficient vector has length $sqrt(9+16)=5$. The step $(3/5,-4/5)$ attains 5. On the square choose $(1,-1)$ to get $3+4=7$, the sum of the absolute coefficients. Negating either maximiser gives the negative extreme in its own region.]

#solution("7.4")[The identity $(s+t)^2+(s-t)^2=2(s^2+t^2)$ gives operator norm $sqrt(2)$. The first row reaches its positive maximum at $(1,1)/sqrt(2)$ and the second at $(1,-1)/sqrt(2)$. The directions differ, so no step gives both positive maxima.]

#solution("7.5")[The predicted width change is $-Delta A/2+3 Delta P/2$. The bound is $0.04/2+3(0.02)/2=0.05$ cm. The largest increase occurs for an underestimated area and an overestimated perimeter, with errors $-0.04$ and $+0.02$.]

#solution("7.6")[The variance is $4(0.02)^2+(0.03)^2-4(0.0003)=0.0013$, giving a standard deviation of about 0.0361. Zero covariance would give $sqrt(0.0025)=0.05$. Positive covariance reduces the spread because the two errors enter with opposite signs.]

#solution("7.7")[The input limits are 0.1 and 0.0999. Opposite signs attain an absolute error of 0.1999. The nominal difference is 0.1, giving a relative error of 1.999 or 199.9%. Taking the first input low and the second high gives $99.9-99.9999=-0.0999$, reversing the sign.]

#solution("7.8")[The slope magnitude increases with area. Its maximum is $1/(2sqrt(0.009))$, so the width error is at most $0.001/(2sqrt(0.009)) approx 0.0052705$ cm. At the endpoints the magnitudes are $sqrt(0.011)-0.1 approx 0.004881$ and $0.1-sqrt(0.009) approx 0.005132$ cm. The second is the exact maximum.]
