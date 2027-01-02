#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2
#h1(numbered:false)[Solutions to activities]
#h2(numbered:false)[Section 1]
#solution("1.1")[The displacement is $(0.6,-0.4)$. The strips give $4(0.6)+6(-0.4)=0$. The exact area is $6.6 times 3.6=23.76$ square centimetres. The residual is $0.6(-0.4)=-0.24$. The added strip is shorter than the starting height, so we must subtract the corner.]

#solution("1.2")[The base area is 24. The change rule is $L(u,v)=3u+8v$. Restoring the base value gives $24+3(w-8)+8(h-3)=3w+8h-24$. At the new dimensions the change is $3(-0.1)+8(0.2)=1.3$, giving $25.3$ square centimetres. The original dimensions give $3(8)+8(3)-24=24$.]

#solution("1.3")[The prediction is $30(-0.08)+40(0.06)=0$. The step length is $0.1$ km, so the extra term is $5(0.1)^2=0.05$ metres. The new height is 625.05 metres. The step is tangent to the circular contour. The straight path moves outside that circle, even though the initial rate is zero.]

#solution("1.4")[The exact change is $4t$. For $L_0$ the residual is $4t$ and the error per unit step is 4. For $L$ both are zero. Every rule $4u+c v$ agrees on steps with $v=0$, so no choice of horizontal test alone can distinguish the coefficients $c$.]

#solution("1.5")[For $r=norm(d)>0$, the ratio is $5r^2/r=5r$, which tends to zero. We require $5r<0.1$, hence $r<0.02$ km. Stay strictly within 20 horizontal metres. At exactly 20 metres the ratio equals the tolerance.]

#solution("1.6")[For $d=(t,t)$, $t>0$, the error is $t^2$ because the predicted change is zero. Dividing by $sqrt(2)t$ gives $t/sqrt(2)$, tending to zero. Example 1.5 bounds the ratio by $norm(d)/2$ in every direction, proving that the zero rule works for $q$ at the origin.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 2]
#solution("2.1")[The linear rule gives $(4(0.3)+6(-0.2),2(0.3)+2(-0.2))=(0,0.2)$. The new readings are $(6.3 times 3.8,2(6.3+3.8))=(23.94,20.2)$. Subtracting the starting readings gives $(-0.06,0.2)$. The residual is $(-0.06,0)$. The predicted area change vanishes, although the plate loses a little area.]

#solution("2.2")[In tolerance units the pair is $(-0.04/0.05,0/0.1)=(-0.8,0)$. A square centimetre contains 100 square millimetres, so the area error becomes $-4$ and the tolerance becomes 5. Their ratio remains $-0.8$.]

#solution("2.3")[For $d=(t,-t)$ the area changes by $4t-6t-t^2=-2t-t^2$. The perimeter stays fixed. Dividing by $t!=0$ gives $(-2-t,0)$, tending to $(-2,0)$. The coordinate responses are $(4,2)$ and $(6,2)$. Their difference gives the same vector.]

#solution("2.4")[On each axis $g$ vanishes, so both basis vectors must map to zero. Linearity forces $L=0$. But $g(t,t)=t/2$ for $t!=0$. The error per unit step is $1/(2sqrt(2))$. It does not vanish, so the candidate fails.]

#solution("2.5")[The partials $p_x=e^y$ and $p_y=x e^y$ are continuous throughout the plane. At $(2,0)$ they are 1 and 2, so $D p(2,0)[(u,v)]=u+2v$. The predicted change is $0.03-0.02=0.01$, giving a predicted value of 2.01.]

#solution("2.6")[For $x!=0$ the derivative is $3x^2 sin(1/x)-x cos(1/x)$. Its magnitude is at most $3x^2+abs(x)$, tending to zero. On the axis the defining quotient is $t^2 sin(1/t)$ and also tends to zero. The other partial is identically zero. Both partials are continuous at the origin, so the test applies.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 3]
#solution("3.1")[For a general plate the width column is $(h,2)^T$ and the height column is $(w,2)^T$. At $(8,3)$ they become $(3,2)^T$ and $(8,2)^T$. The predicted change is $0.1(3,2)^T-0.1(8,2)^T=(-0.5,0)^T$. Changing the base width alone changes the height column, since an extra strip of height must span the current width.]

#solution("3.2")[Put $d=(u,v,0)^T$. The second change is $-u+3v$, so choose $u=3v$. For example $d=(0.03,0.01,0)^T$ gives first change $2(0.03)=0.06$ and second change zero.]

#solution("3.3")[The current adjustment gives $0.02(3,60)^T=(0.06,1.2)^T$. The time adjustment gives $0.1(0,12)^T=(0,1.2)^T$. Both predict 1.2 J more energy, but only the current adjustment changes the predicted voltage.]

#solution("3.4")[Place column 3 first, then columns 1 and 2. The same permutation must be applied to the step:
$ mat(0,3,2;12,60,20) mat(0.25;0.1;-0.2)=mat(-0.1;5). $
One millisecond is 0.001 seconds. The first column becomes $(0,0.012)^T$ per millisecond and the first step becomes 250 ms. Their contribution remains 3 J.]

#solution("3.5")[The row is $mat(-2,1,6)$ and the gradient is $(-2,1,6)^T$. The prediction is $-0.2-0.3=-0.5$. The actual change is $1.1(-2)+2.95^2-7=-0.4975$. The discrepancy $0.0025$ comes from the square of the last increment.]

#solution("3.6")[At $s=0.05$ we get $6(0.9975)=5.985$ V and $60(0.9975)^2=59.700375$ J. The voltage error drops from 0.06 V to 0.015 V, a factor of four. The energy error drops from 1.194 J to 0.299625 J, a factor of about 3.985. The energy formula contains a fourth-power term as well as a quadratic term.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 4]
#solution("4.1")[The voltage route contributes $(-5/3)3=-5$ C/A and the energy route contributes $(1/6)60=10$ C/A. Their sum is 5 C/A. We predict an increase of $5(0.04)=0.2$ C. Indeed, $2.04 times 5=10.2$ C. The prediction is exact because the duration is fixed and the charge is linear in current.]

#solution("4.2")[The sensor predicts the changes
$ A h=mat(3(0.04)+2(0.2);60(0.04)+20(0.2)-12(0.1))=mat(0.52;5.2). $
Applying the display row gives $(-5/3)0.52+5.2/6=0$. Grouping the factors differently gives the same result. Reversing them gives a $2 times 2$ matrix, since $A$ is $2 times 3$ and $B$ is $1 times 2$. That matrix cannot take a three-component control step as input.]

#solution("4.3")[The inner derivative is zero at the origin, so the composite linear prediction is zero. The exact remainder is $3h^2+h^4$. The first error carried forward is $3h^2$, while the outer error is $h^4$. Their ratio in the order outer to carried is $h^2/3$, tending to zero. The carried error dominates.]

#solution("4.4")[At $(u,v)=(2,6)$ the row for multiplication is $(v,u)=(6,2)$. The path through $u$ contributes $6 times 1=6$ to the first partial. The route through $v$ contributes $2 times 3=6$. Only the second route contributes to the other partial, giving $2 times 2=4$. The row is $(12,4)$, as differentiation of $x^2 y$ confirms.]

#solution("4.5")[The velocity must satisfy $-4(3)+3y'=0$, giving $y'=4$ km/h. The velocity $(3,4)^T$ is tangent to the temperature contour. When the field warms at 2 degrees per hour, the spatial contribution is still zero at this point. The observed rate is therefore 2 degrees Celsius per hour.]

#solution("4.6")[The residuals become $2+s$ and $-1+2s$. The loss is
$ 1/2 ((2+s)^2+(-1+2s)^2)=5/2+5/2 s^2. $
Every nonzero step in this parameter alone increases the loss. Reducing $a$ by 0.01 instead predicts a decrease of 0.01. The new residuals are 1.99 and $-1.01$, giving $1/2 (1.99^2+1.01^2)=2.4901$, a decrease of 0.0099.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 5]
#solution("5.1")[The linear change is $2(-0.1)-0.05=-0.25$. The remainder is $1/2 (0.1^2+0.05^2)=0.00625$. The exact change is therefore $-0.24375$. Halving the step halves the linear part to $-0.125$ and divides the remainder by four, giving $0.0015625$.]

#solution("5.2")[The two cross terms in $x^T K x=4x_1 x_2-4x_2 x_1$ cancel for every $x$. At the given point, $S x=(4,7)^T$, so both values are $1(4)+2(7)=18$. Both gradients are $2S x=(8,14)^T$ because $K+K^T=0$.]

#solution("5.3")[The correction multiplies the last column by 0.01, giving $W h=(-0.01,0.02)^T$. The residual becomes $(1.99,-0.98)^T$. The predicted loss is $2.5-0.04=2.46$, while direct calculation gives
$ 1/2 (1.99^2+0.98^2)=2.46025. $
The difference is $1/2 norm(W h)^2=0.00025$.]

#solution("5.4")[The last column gives $W h=(-0.1,0.2)^T$ and the change in the coefficient still gives $H x=(-0.2,0)^T$. The only changed coefficient multiplies the second input, which has zero increment. Thus $H h=0$ and the exact change equals the predicted $(-0.3,0.2)^T$.]

#solution("5.5")[The two entries give $4(0.01)-1(0.04)=0$. But $H x=(0.02,0.04)^T$ is nonzero. It is perpendicular to the residual. The loss therefore increases by the quadratic term alone, $1/2 (0.02^2+0.04^2)=0.001$, giving 2.501.]

#solution("5.6")[The original $H$ has a zero in position $(1,1)$, so this gradient entry contributes nothing to the test. Choose a matrix with a single 1 there. The residual becomes $(2+2s,-1)^T$, so
$ phi(s)=2.5+4s+2s^2. $
The two losses are 2.5402 and 2.4602. Their difference divided by 0.02 gives 4, the first entry of the gradient. A directional test checks only the weighted sum selected by its direction.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 6]
#solution("6.1")[We need $(w-5)^2=25-A$. For 24.96 the right side is 0.04, giving $(4.8,5.2)$ and $(5.2,4.8)$. At 25 the two branches meet at $(5,5)$. For 25.04 the right side is negative, so there is no real solution.]

#solution("6.2")[For a unit area step at fixed perimeter, $u+v=0$ and $4u+6v=1$, giving $u=-1/2$ and $v=1/2$. For a unit perimeter step at fixed area, $u+v=1/2$ and $4u+6v=0$, giving $u=3/2$ and $v=-1$. Thus
$ J_G(24,20)=mat(-1/2,3/2;1/2,-1). $
Multiply the first column by 0.19 and add the result to $(6,4)^T$. The predicted dimensions are $(5.905,4.095)$. The predicted width exceeds the exact width by 0.005 cm.]

#solution("6.3")[The diagonal entries are $3x^2$ and 1, so the determinant is zero at $(0,2)$. The inverse is $(u,v) mapsto (root(3,u),v)$. Along the first coordinate the first component has difference quotient $root(3,s)/s$ at zero. Taking $s=t^3$ gives $1/t^2$, which has no finite limit.]

#solution("6.4")[At $Q$, $F_x=10$ and $F_y=0$. We may solve for $x$ and obtain $(dif x)/(dif y)=-F_y/F_x=0$. The predicted value is 5. The positive root is $sqrt(25-0.1^2)=sqrt(24.99) approx 4.999$. The horizontal change is invisible to first order.]

#solution("6.5")[Since $B=-I_2$, the two columns solve systems with right sides $(1,0)^T$ and $(0,1)^T$. Inverting the state block gives
$ J_g(2,5)=1/4 mat(3,-1;-2,2). $
For an increase in $p$ alone, $u$ increases and $v$ decreases. Keeping $2u+3v$ fixed requires the increase in $2u$ to be offset by a decrease in $3v$.]

#solution("6.6")[Here $c=(0,1)^T$, so $2lambda_1+2lambda_2=0$ and $lambda_1+3lambda_2=1$. The settings gradient is $lambda=(-1/2,1/2)^T$, the transpose of the second row above. The predicted score change is $-0.04/2+0.02/2=-0.01$, exactly the predicted change in $v$.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 7]
#solution("7.1")[The relative sensitivities to current and resistance are 2 and 1. The linear prediction is $2(0.01)-0.02=0$. The exact energy factor is $1.01^2 times 0.98=0.999698$, a decrease of 0.0302%. The square of the current increment and the products of increments survive the cancellation of the linear terms.]

#solution("7.2")[The linear area change is $4(0.03)+6(-0.02)=0$. The exact change is the corner term $0.03(-0.02)=-0.0006$ square centimetres. The perimeter increases by $2(0.03-0.02)=0.02$ cm. The step lies in the kernel of the area row alone, so an area check misses this perimeter change.]

#solution("7.3")[The squared length is $9s^2+t^2=1+8s^2$. It ranges from 1 to 9. The largest length is 3, attained at $(1,0)$ and $(-1,0)$. The smallest is 1, attained at $(0,1)$ and $(0,-1)$. The operator norm is therefore 3.]

#solution("7.4")[On this branch the largest area gives the smallest width. The interval in centimetres is
$ [5+sqrt(0.0064),5+sqrt(0.0136)] approx [5.08,5.11662]. $
The endpoints round to 5.08 and 5.12. A positive area error of 0.011 gives 25.001, above the maximum for this perimeter. There is then no real pair of dimensions consistent with both readings.]

#solution("7.5")[The linear change is $4U+6(-2/3 U)=0$ on every trial. The exact change is $U V=-(2/3)U^2$. Its mean is $-(2/3)(0.03)^2=-0.0006$ square centimetres. Despite zero linear spread, the area is underestimated on every trial for which $U!=0$.]

#solution("7.6")[The derivative has magnitude 0.5, suggesting $0.01/0.5=0.02$ square centimetres. The permitted widths run from 5.99 to 6.01. Their areas are $25-0.99^2=24.0199$ and $25-1.01^2=23.9799$. Relative to 24, the allowable increase is 0.0199 and the allowable decrease is 0.0201. The guaranteed symmetric tolerance is 0.0199 square centimetres.]
