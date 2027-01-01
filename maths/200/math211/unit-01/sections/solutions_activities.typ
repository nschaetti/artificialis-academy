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

#pagebreak(weak:true)
#h2(numbered:false)[Section 3]
#solution("3.1")[At $(1,-2)$ the height is $1+4=5$. At $(2,1)$ it is also 5, so the second triple fails. At $(-1,0)$ the height is 1. The first and third triples lie on the full graph. Only the first survives the restriction, since the third has negative $x$.]

#solution("3.2")[For $y=x$ we get $x^2-x^2=0$. For $y=2x$ we obtain $-3x^2$, and for $y=x/2$ we obtain $3x^2/4$. The first path stays level, the second descends away from the origin and the third climbs away from it.]

#solution("3.3")[At height zero the rim has radius 3. At height 2 the radius is $sqrt(9-4)=sqrt(5)$. At height 3 only the origin works. The square root is nonnegative, so the level $-2$ is empty. Squaring erases the sign restriction. Substitute a proposed point back into the original equation.]

#solution("3.4")[At level 4, setting $y=0$ gives $(plus.minus 2,0)$. Setting $x=0$ would require $-y^2=4$, which is impossible. For $y=3$ we have $x^2=13$, giving $(plus.minus sqrt(13),3)$. At level $-4$ the only axis intersections are $(0,plus.minus 2)$.]

#solution("3.5")[The first segment climbs $20/100=0.20$ metres per horizontal metre. The second climbs $10/(160-100)=1/6$, about 0.167. The first is steeper despite its greater horizontal length. The rises differ, so comparing the gaps alone is misleading.]

#solution("3.6")[The original height at $(2,-1)$ is $(1/2)^2=1/4$. The modified height is $1/16$. On the rightward ray $y=-1$, the original level $1/4$ occurs at $x=2$. For the modified surface we need the original height $1/2$, giving $x=1+sqrt(2)$. Measuring the height at $(2,-1)$ distinguishes the two models.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 4]
#solution("4.1")[Write $r=sqrt(x^2+y^2)$. For $r>0$ the error is $3r$. Taking $delta=0.06/3=0.02$ gives $3r<0.06$ whenever $0<r<delta$. For any tolerance take $delta=epsilon/3$. The value 100 is never used because the centre is excluded.]

#solution("4.2")[At $(t,0)$ the quotient is 1, while at $(0,t)$ it is $-1$ for $t!=0$. Thus there is no limit. On either diagonal the numerator vanishes, so the two diagonals alone would suggest zero as a candidate without proving it.]

#solution("4.3")[Balance $x^6$ and $y^2$ by taking $y=x^3$. Along $(t,t^3)$ the value is $t^6/(2t^6)=1/2$ for $t!=0$. On $(t,0)$ it is zero. These paths approach the same point and the outputs disagree.]

#solution("4.4")[For $r>0$ we have $3x^2 y^2/r^2 <= 3 y^2 <= 3r^2$. Choose $delta=sqrt(0.003/3)=sqrt(0.001)$, approximately $0.03162$. The smaller radius $0.03$ works because $3(0.03)^2=0.0027<0.003$.]

#solution("4.5")[The first expression becomes $cos theta sin theta$. It gives zero for $theta=0$ and $1/2$ for $theta=pi/4$, so there is no limit. The second becomes $r cos theta sin theta$. Its absolute value is bounded by $r$, so it tends to zero independently of direction.]

#solution("4.6")[The origin is the only point in this region with $x=0$, and it is excluded. Thus
$ abs((x y)/(x^2+y^2)) <= (abs(x) abs(y))/x^2 <= abs(x) <= r. $
Choose $delta=epsilon$. On the diagonal the restriction becomes $abs(x)<=x^2$, which fails for $0<abs(x)<1$.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 5]
#solution("5.1")[The error at distance $r$ is $r^2$. Choose $delta=sqrt(0.04)=0.2$. Then $r<0.2$ gives $r^2<0.04$. If the central reading is $20.01$, the limit remains 20 and differs from the assigned value. Continuity requires agreement for arbitrarily small tolerances.]

#solution("5.2")[Multiplying by the conjugate gives
$ (sqrt(1+s)-1)/s = s/(s(sqrt(1+s)+1)) = 1/(sqrt(1+s)+1) $
for $s>0$. As $s$ tends to zero the right side tends to $1/2$. Assign $F(0,0)=1/2$.]

#solution("5.3")[The logarithm requires $x^2+y^2<4$, while the denominator requires $x!=y$. Remove the diagonal from the open disc of radius 2. The numerator and denominator are continuous there and the denominator never vanishes. On the circle the logarithm would be evaluated at zero, so no point on it belongs to the domain.]

#solution("5.4")[The vector error is at most $sqrt(r^2+(2r)^2+(2r)^2)=3r$. Thus $delta=0.02$ suffices. Whenever $r<0.02$, the full error is strictly below $0.06$.]

#solution("5.5")[(a) Both inequalities are preserved under limits and every point is at distance at most 2 from the origin. This annulus is closed and bounded.

(b) The same distance bound holds. The sequence $(1/n,0)$ lies in the set and converges to the missing origin. The region is bounded but not closed.

(c) Taking limits in $y_n>=x_n^2$ gives $y>=x^2$. The region is closed. It contains $(0,n)$ for every positive integer $n$, so it is unbounded.]

#solution("5.6")[The maximum is 20 at the origin. All readings exceed 19, but $S(1-1/n,0)$ tends to 19. There is no minimum. A constant function, for example $S=20$, attains both extrema everywhere. Compactness is sufficient for a guarantee. An individual function may still attain both extrema on an open disc.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 6]
#solution("6.1")[The new position is $(2.5,2)$ and the pressure is $1012-5+2=1009$ hPa. The change is $+1$ hPa. Dividing by $-0.5$ km gives $-2$ hPa/km. The pressure rose while the east coordinate decreased, so the two changes have opposite signs.]

#solution("6.2")[Here $h=1.8-2=-0.2$. The tangent gives $-1-3(-0.2)=-0.4$. The profile adds $-h^2=-0.04$, giving $-0.44$. The signed error is $-0.04$. Since $-h^2<0$ for every nonzero $h$, the tangent lies above this profile on both sides of the contact point.]

#solution("6.3")[The one-variable chain rule gives $L_a=2b(a b+c)$, $L_b=2a(a b+c)$ and $L_c=2(a b+c)$. At the given point $a b+c=3$, so the three rates are $-6,12,6$. As a check, the profile $(2b+5)^2$ has derivative $4(2b+5)$, giving 12 at $b=-1$.]

#solution("6.4")[The rate is $P/60=1/30$ kWh per minute at 2 kW. A step of $-20$ minutes changes the energy by $-20/30=-2/3$ kWh. The numerical rate and the numerical step both change when we switch time units. Their product is the same energy change.]

#solution("6.5")[The forward quotient is $(999.0-1000.0)/2=-0.5$ hPa/km. The backward quotient is $(1000.0-1001.4)/2=-0.7$ hPa/km. Their mean is $-0.6$ hPa/km. The central reading cancels. Opposite errors at the two outer stations can change their difference by up to $0.2$ hPa, giving at most $0.2/4=0.05$ hPa/km. This bound excludes the error from using finite spacing.]

#solution("6.6")[Absolute value and squaring are continuous, so their sum is continuous. Along the first axis the quotient $abs(h)/h$ gives 1 for positive steps and $-1$ for negative steps. Thus $g_x(0,0)$ does not exist. Along the second axis $h^2/h=h$ tends to zero, giving $g_y(0,0)=0$. Continuity need not imply existence of both partial derivatives.]

#pagebreak(weak:true)
#h2(numbered:false)[Section 7]
#solution("7.1")[The displacement $C-A=(-4,3)$ has length 5. Divide by 5 to get $v=(-4/5,3/5)$. Half a kilometre takes us to $(3-0.4,4+0.3)=(2.6,4.3)$. The distance back to $A$ is $sqrt(0.4^2+0.3^2)=0.5$ km.]

#solution("7.2")[The eastward profile is $500+5((3+s)^2+16)=625+30s+5s^2$. The quotient is $30+5s$, so the initial rate is 30 m/km. Use $s=0.2$ km for the finite step. The rise is $30(0.2)+5(0.2)^2=6.2$ m, giving $6.2/0.2=31$ m/km.]

#solution("7.3")[The displacement is $(3,4)$, so $u=(3/5,4/5)$. The gradient at $(1,2)$ is $(4,-3)$. Its product with $u$ is $12/5-12/5=0$. Substitution gives
$ f(1+3s/5,2+4s/5)=-1+(9+12-16)s^2/25=-1+s^2/5. $
The linear term vanishes, confirming the zero initial rate.]

#solution("7.4")[The steepest descent direction is $(-3/5,-4/5)$, giving $-50$ m/km. Equal eastward and northward components give the unit vector $(1,1)/sqrt(2)$. The rate is $70/sqrt(2)$, about 49.5 m/km. The sum 70 corresponds to the unnormalised vector $(1,1)$ of length $sqrt(2)$. It exceeds the maximum per kilometre.]

#solution("7.5")[The gradient is $(0,50)$, so the two unit directions are $(1,0)$ and $(-1,0)$. Either step gives $500+5(0.25+25)=626.25$ metres. The linear prediction is the starting height of 625 metres. The exact rise is 1.25 metres.]

#solution("7.6")[Both axis profiles vanish, giving two zero partial derivatives. For $u=(3/5,4/5)$, the value at $s u$ is $s(3/5)(4/5)^2=48s/125$. The directional derivative is $48/125$. A linear rule taking both coordinate vectors to zero would be zero everywhere, contradicting this result.]
