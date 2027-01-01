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
