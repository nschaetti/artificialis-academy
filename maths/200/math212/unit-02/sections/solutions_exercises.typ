#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2
#h1(numbered:false)[Solutions to exercises]
#h2(numbered:false,outlined:false)[Section 1]

#solution("1.1")[The mass is $4 times 70+2 times 130=540$ g. Divide by 6 m to obtain 90 g/m. Replacing one metre adds $130-70=60$ g.]

#solution("1.2")[The field is $7t$ and the speed is 5. The integral is $integral_0^2 35t dif t=70$. The length is 10, so the average is 7. This is halfway between 0 and 14, as expected for linear variation at constant speed.]

#solution("1.3")[Use $(2 cos t,2 sin t)$ on $[0,pi]$. The speed is 2, so $m=integral_0^pi (4+2 sin t)2 dif t=8 pi+8$ g. The density ranges from 4 to 6 g/m and the length is $2 pi$ m. The result lies between $8 pi$ and $12 pi$ grams.]

#solution("1.4")[For $r(x)=(x,x^2)$ one square root comes from the given field and the other from $norm((1,2x))$. Their product simplifies the integral to $integral_0^1 x(1+4x^2) dif x=1/2+1=3/2$.]

#solution("1.5")[The speed is $sqrt(9+16)=5$. Ascending gives $5 integral_0^pi (2+4t) dif t=10 pi+10 pi^2$ grams. The reverse path has the same speed and height $4 pi-4u$. Its mass is $5 integral_0^pi (2+4 pi-4u) dif u=10 pi+10 pi^2$ grams.]

#solution("1.6")[For $x=t$ the parameter integral is $integral_0^1 t^2 dif t=1/3$. For $x=t^3$ it is $integral_0^1 t^6 dif t=1/7$. The first speed is 1, so its path integral is $1/3$. The second speed is $3t^2$, giving $integral_0^1 3t^8 dif t=1/3$ as well.]

#solution("1.7")[On the horizontal segment $dif s=dif x$ in the outward direction, so the contribution is $integral_0^2 (2+x) dif x=6$. On the vertical segment $x=2$ and the length is 1, giving 4. Each contribution repeats on the return. The total is $2(6+4)=20$.]

#solution("1.8")[The parametrisation $(cos t,sin t)$ has unit speed. The upper semicircle contributes $integral_0^pi sin t dif t=2$ and the lower contributes $integral_pi^(2 pi) sin t dif t=-2$. The total and mean are zero. For $abs(y)$ both halves contribute 2. The total is 4 and the mean is $4/(2 pi)=2/pi$.]
