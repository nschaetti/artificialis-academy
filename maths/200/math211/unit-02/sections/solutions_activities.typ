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
