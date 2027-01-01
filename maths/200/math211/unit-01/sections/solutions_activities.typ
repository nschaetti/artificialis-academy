#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2
#h1(numbered:false)[Solutions to activities]
#h2(numbered:false)[Section 1]
#solution("1.1")[The intermediate point is $(3,-1)$ and the final point is $(1,4)$. Adding the moves gives $(2,2)$, also obtained by subtracting $A$ from the endpoint. In the new frame the endpoint is $(2,2)$ and the displacement remains $(2,2)$.]

#solution("1.2")[The components are $6 times 2=12$ and $3 times 3=9$ micrometres. The distance is $sqrt(144+81)=15$ micrometres. Multiplying $sqrt(6^2+3^2)$ by 2 gives about 13.42 micrometres because it assigns the horizontal scale to both axes.]

#solution("1.3")[The error vectors are $(1,1,1,1)$ and $(0,0,0,2)$. Both squared lengths equal 4. The largest individual errors are 1 and 2. The second device is worse if the largest individual error is what matters.]

#solution("1.4")[The squared distance is $2(1.5)^2=4.5>4$. The robot is outside. At $s=sqrt(2)$ the sum of the two squared differences is strictly less than $2s^2=4$. The square has its four corners on the circle and excludes its edges. For any larger $s$, the point $(1+sqrt(2),1+sqrt(2))$ would be admitted despite lying on the circle.]

#solution("1.5")[The products are $(-12+12)/5=0$ and $(-9-16)/5=-5$. The first step crosses the line at right angles. The second goes directly backwards. Both have length 5.]

#solution("1.6")[Expanding and bounding the middle term gives
$ norm(u+v)^2 = norm(u)^2+2u dot v+norm(v)^2 <= (norm(u)+norm(v))^2. $
Both sides are nonnegative, so taking square roots preserves the inequality. Set $u=x-a$ and $v=y-x$. Their sum is $y-a$, as required.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 2]
#solution("2.1")[The wind is $(-3,4)$ m/s. Its speed is $sqrt(9+16)=5$ m/s, just as for $(3,4)$. The eastward component has changed sign. Another possible arrow with this speed is $(0,5)$ m/s.]

#solution("2.2")[The logarithm requires $y>x^2$. The square root in the denominator requires $y<4$. Shade the region above the parabola and below the horizontal line, excluding both boundaries. Only $(0,1)$ is allowed. The other points give a logarithm of zero and a zero denominator respectively.]

#solution("2.3")[The defining inequalities give $1<=q<4$. For each $t in [1,4)$ use $(sqrt(t),0)$. Thus the range is $[1,4)$. The unit circle gives 1. No allowed point gives 4.]

#solution("2.4")[The triples are $(-2,1,3)$ and $(-2,1,-3)$. Exchange preserves product and sum and reverses the difference. To get a sum of 2 and difference of 0 we need $s=t=1$. Their product is 1, so $(0,2,0)$ is impossible.]

#solution("2.5")[Use $(x,y,(x+y)/2)$. From $0<=x+y<=2$ the last component lies in $[0,1]$. The input $(1,1)$ gives white. Pure blue would require $x=y=0$, which also forces blue to be zero.]

#solution("2.6")[Substitution gives $(2x+y+1-x)/4=(1+x+y)/4$. This lies in $[1/4,3/4]$. Along the diagonal $x=y=t$ the result $(1+2t)/4$ covers that interval as $t$ goes from 0 to 1. The points $(1,0)$ and $(0,1)$ give red and cyan respectively, both with value $1/2$.]
