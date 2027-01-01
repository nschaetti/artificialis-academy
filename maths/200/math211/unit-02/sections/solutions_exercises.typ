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
