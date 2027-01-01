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
