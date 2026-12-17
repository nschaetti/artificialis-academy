#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[From up, three positive quarter turns take you through left and down to right. The clockwise half-turn ends at left. The net turn is $3/4-1/2=1/4$ turn and the total is $3/4+1/2=5/4$ turns.]
    ]

    #block(breakable: false)[
      #solution([1.2])[Subtract 2 to obtain $1/6$, then subtract 1 to obtain $-5/6$. The difference between $1/6$ and $-1/6$ is $1/3$, not a whole turn. They end on opposite sides of the initial horizontal line.]
    ]

    #block(breakable: false)[
      #solution([1.3])[Each gap is $15 degree$. The rotation is $-465 degree$, or $-31/24$ turns. Remove one full clockwise turn to leave seven clockwise gaps. The other route is $24-7=17$ anticlockwise gaps, or $255 degree$.]
    ]

    #block(breakable: false)[
      #solution([1.4])[Subtract $720 degree$ from the first and add $360 degree$ to the second. Both give $45 degree$. The third points in the opposite direction. All the required angles have the form $45 degree+k dot 360 degree$ for an integer $k$.]
    ]

    #block(breakable: false)[
      #solution([1.5])[Use $1$ m $=100$ cm. The magnitude is $100/40=2.5$ rad. Clockwise motion gives $-2.5$ rad. The inner mark travels $10 times 2.5=25$ cm, a positive distance.]
    ]

    #block(breakable: false)[
      #solution([1.6])[Since $2 pi<7<4 pi$, the wheel completes one revolution. The remainder is $7-2 pi approx 0.717$ rad. This is between 0 and $pi/2$, so the ray points up and right.]
    ]

    #block(breakable: false)[
      #solution([1.7])[Multiplying by $pi/180$ gives $5 pi/4$ and $-3 pi$ rad. Multiplying by $180/pi$ gives $330 degree$ and $(-360/pi) degree approx -114.6 degree$.]
    ]

    #block(breakable: false)[
      #solution([1.8])[Subtract $30 degree$ from $45 degree$ to get $pi/4-pi/6=pi/12$. Adding gives $5 pi/12$. For $210 degree$ use $pi+pi/6=7 pi/6$. Checking the last, $7 pi/6 dot 180/pi=210$.]
    ]

    #block(breakable: false)[
      #solution([1.9])[Use $sin(90)$ in DEG and $sin(pi/2)$ in RAD. Both should give 1. The conversion requires $1.2 times 180/pi approx 68.75$ degrees. The mode determines how a function interprets its input. It does not supply the conversion factor.]
    ]

    #block(breakable: false)[
      #solution([1.10])[The rate is $2 pi/12=pi/6$ rad per second in magnitude. The net turn is $-3 pi/6+pi/6=-pi/3$ rad. The total distance is $30(3 pi/6+pi/6)=20 pi$ m. The shorter arc has length $10 pi$ m and omits the part traversed twice.]
    ]

    #block(breakable: false)[
      #solution([1.11])[The angle is $20/8=2.5$ rad, less than $pi$, so this is the smaller sector. The area is $8 times 20/2=80$ square centimetres and the perimeter is $20+16=36$ cm.]
    ]

    #block(breakable: false)[
      #solution([1.12])[One pass subtends $2 pi/3$ rad. The outer tip travels $2 times 40 times 2 pi/3=160 pi/3$ cm. Subtract the inner sector from the outer one to get $(40^2-10^2) pi/3=500 pi$ square centimetres. The return pass adds no new area.]
    ]

    #block(breakable: false)[
      #solution([2.1])[The first two have rise divided by run equal to $3/2$. Their legs are proportional and the included angles are right angles, so the triangles are similar. The third gives $4/3$, a different ratio.]
    ]

    #block(breakable: false)[
      #solution([2.2])[The hypotenuse is QR, of length $sqrt(25+144)=13$. Looking from Q, PR is opposite, giving $12/13$. Looking from R, PQ is opposite, giving $5/13$.]
    ]

    #block(breakable: false)[
      #solution([2.3])[The rise between ends is $15 sin 32 degree approx 7.949$ m. Add the lower height to get $1.2+15 sin 32 degree approx 9.15$ m above ground.]
    ]

    #block(breakable: false)[
      #solution([2.4])[The shallower track is longer because its sine is smaller. The lengths are $3/(sin 20 degree) approx 8.77$ m and $3/(sin 40 degree) approx 4.67$ m.]
    ]

    #block(breakable: false)[
      #solution([2.5])[The length is $L=8/(cos 35 degree) approx 9.77$ m. The rise is $L sin 35 degree approx 5.60$ m. With unrounded values, $sqrt(L^2-8^2)$ gives the same rise.]
    ]

    #block(breakable: false)[
      #solution([2.6])[Take opposite side 7 and hypotenuse 25 in a representative triangle. The remaining leg is $sqrt(625-49)=24$. Thus $cos beta=7/25$ and $cos alpha=sin beta=24/25$.]
    ]

    #block(breakable: false)[
      #solution([2.7])[The tangent is $3/2=1.5$. Both sine and cosine are less than 1 for acute angles. On the descending side the change in height is negative for a positive run, giving slope $-1.5$.]
    ]

    #block(breakable: false)[
      #solution([2.8])[The rise is $22-2=20$ m. Thus $20/d=tan 25 degree$ and $d=20/(tan 25 degree) approx 42.89$ m. Both $(sin 25 degree)/(cos 25 degree)$ and $tan 25 degree$ give approximately 0.4663.]
    ]

    #block(breakable: false)[
      #solution([2.9])[Each side is $10/sqrt(2)=5 sqrt(2)$ m. Its square is exactly 50 square metres. Rounding first gives $7.1^2=50.41$ square metres, an excess of 0.41 square metres.]
    ]

    #block(breakable: false)[
      #solution([2.10])[The angle is $60 degree$. The rise is $16 sqrt(3)/2=8 sqrt(3)$ m and the horizontal length is $16/2=8$ m. The sum of the squares is $192+64=256=16^2$.]
    ]

    #block(breakable: false)[
      #solution([2.11])[The other angle is $55 degree$. The hypotenuse is $7/(sin 35 degree) approx 12.20$ cm. The adjacent side is $7/(tan 35 degree) approx 10.00$ cm. Multiplication by a sine less than 1 would shorten the 7 cm leg instead of giving a longer side.]
    ]

    #block(breakable: false)[
      #solution([2.12])[The hypotenuse is $sqrt(81+144)=15$ cm. The three expressions $arcsin(9/15)$, $arccos(12/15)$ and $arctan(9/12)$ all give about $36.9 degree$. The remaining angle is about $53.1 degree$.]
    ]

    #block(breakable: false)[
      #solution([2.13])[The new horizontal distance is $24/(tan 35 degree) approx 34.28$ m. The boat travels $24/(tan 22 degree)-24/(tan 35 degree) approx 25.1$ m. The increased angle agrees with the shorter horizontal distance.]
    ]

    #block(breakable: false)[
      #solution([2.14])[The equations are $3y=x+20$ and $2y=x$. Subtract to get $y=20$ m, then $x=40$ m. The lamp is $20+1.6=21.6$ m above water.]
    ]

    #block(breakable: false)[
      #solution([3.1])[West gives a negative horizontal coordinate. The mark is $(-3/5,4/5)$ with squared distance $9/25+16/25=1$. The buoy is $(-3/5,3/5)$ with squared distance $18/25<1$, so it lies inside.]
    ]

    #block(breakable: false)[
      #solution([3.2])[Each 3 seconds adds a quarter turn. In order the points are $(1,0)$, $(0,1)$, $(-1,0)$ and $(0,-1)$. Removing two full turns takes 33 seconds back to 9 seconds, so the point is $(0,-1)$.]
    ]

    #block(breakable: false)[
      #solution([3.3])[The equation gives $y^2=1-16/25=9/25$, so $sin theta=plus.minus 3/5$. A spot north of the lamp has positive sine and one south of it has negative sine.]
    ]

    #block(breakable: false)[
      #solution([3.4])[The horizontal coordinate is negative, so $cos theta=-sqrt(1-64/289)=-15/17$. A horizontal coordinate of 1.02 would already give $x^2>1$, making the circle equation impossible for real $y$.]
    ]

    #block(breakable: false)[
      #solution([3.5])[The slope is $12/5$. A half-turn gives $(5/13,12/13)$ with the same slope. A horizontal-axis reflection gives $(-5/13,12/13)$ with slope $-12/5$.]
    ]

    #block(breakable: false)[
      #solution([3.6])[Substitute $y=2x$ to get $5x^2=1$. The points are $(1/sqrt(5),2/sqrt(5))$ and $(-1/sqrt(5),-2/sqrt(5))$. The second lies in quadrant III.]
    ]

    #block(breakable: false)[
      #solution([3.7])[At $210 degree$ the point is $(-sqrt(3)/2,-1/2)$ and the tangent is $sqrt(3)/3$. At $330 degree$ the point is $(sqrt(3)/2,-1/2)$ and the tangent is $-sqrt(3)/3$. The vertical coordinates agree but the horizontal ones have opposite signs.]
    ]

    #block(breakable: false)[
      #solution([3.8])[Adding $2 pi$ gives $pi/4$ and $5 pi/4$. The points are $(sqrt(2)/2,sqrt(2)/2)$ and $(-sqrt(2)/2,-sqrt(2)/2)$. A half-turn connects them. Both tangents are 1.]
    ]

    #block(breakable: false)[
      #solution([3.9])[Subtract $16 pi/4$ from the first to get $pi/4$. Sine and cosine both equal $sqrt(2)/2$ and tangent is 1. Subtract $16 pi/2$ from the second to get $3 pi/2$. This is on an axis, so read $(0,-1)$ directly. Sine is $-1$, cosine is 0 and tangent is undefined.]
    ]

    #block(breakable: false)[
      #solution([3.10])[The three values are $-5/3$, $5/4$ and $(-3/5)/(4/5)=-3/4$. The tangent is $-4/3$, giving product 1.]
    ]

    #block(breakable: false)[
      #solution([3.11])[At $(0,-1)$ cosine is 0, sine is $-1$, cosecant is $-1$ and cotangent is 0. Tangent and secant are undefined. A zero cosine makes the denominator of secant zero. No reciprocal of a non-zero real number equals 0.]
    ]

    #block(breakable: false)[
      #solution([3.12])[The inverse cosine returns the angle $pi/3$ rad. The secant is 2 and the cosine is $1/2$. No real angle has horizontal coordinate 2 on the unit circle. A reciprocal of a horizontal coordinate can nevertheless equal 2.]
    ]

    #block(breakable: false)[
      #solution([4.1])[At 1 and 2 seconds the angles are $pi/6$ and $pi/3$, giving 15 and $15 sqrt(3)$ m. The gains in metres are 15, $15 sqrt(3)-15 approx 10.98$ and $30-15 sqrt(3) approx 4.02$. The first interval gives the greatest gain.]
    ]

    #block(breakable: false)[
      #solution([4.2])[Cosine is zero at $pi/2$ and $3 pi/2$. Its maximum 1 occurs at 0 and $2 pi$, and its minimum $-1$ at $pi$. The shifted sine graph coincides with cosine. A positive quarter-turn takes $(u,v)$ to $(-v,u)$, so its new height is the old horizontal coordinate.]
    ]

    #block(breakable: false)[
      #solution([4.3])[Both $2 pi$ and $4 pi$ are periods. At 0 the value is 1, whereas at $pi$ and $3 pi$ it is $-1$. For a constant function on $RR$ every positive shift works. Half of any proposed least period is a smaller period.]
    ]

    #block(breakable: false)[
      #solution([4.4])[Since $f(0)=2$, it cannot be odd. Also $f(pi/2)=3$ and $f(-pi/2)=1$, so it is not even. It retains half-turn symmetry about $(0,2)$ because the outputs at opposite inputs add to 4.]
    ]

    #block(breakable: false)[
      #solution([4.5])[The values are approximately 57.29, 572.96, $-572.96$ and $-57.29$. Opposite signs cancel in the average, but the denominator at $90 degree$ is exactly zero. No tangent value exists there.]
    ]

    #block(breakable: false)[
      #solution([4.6])[Shift the central branch right by $pi$. The three points are $(3 pi/4,-1)$, $(pi,0)$ and $(5 pi/4,1)$. The branch rises between its asymptotes. Sine changes sign at opposite inputs while cosine stays fixed, so tangent is odd wherever defined.]
    ]

    #block(breakable: false)[
      #solution([4.7])[Since $-1<=cos x<=1$, the outputs range from 1 to 7. The midline is $y=4$ and the amplitude is 3. At zero the output is $4-3=1$, a trough. The minus sign reflects the oscillation about its midline.]
    ]

    #block(breakable: false)[
      #solution([4.8])[The periods are $2 pi/(1/2)=4 pi$ and $2 pi/2=pi$. There is one complete cycle of the first and four of the second. Cosine is even, so $cos(-2x)=cos(2x)$.]
    ]

    #block(breakable: false)[
      #solution([4.9])[The phase is $3(x+pi/6)$, so the shift is left by $pi/6$. The phase is 0 at $-pi/6$, giving a maximum. Add the period $2 pi/3$ to obtain $pi/2$, where the phase is $2 pi$, also a maximum.]
    ]

    #block(breakable: false)[
      #solution([4.10])[The period is 2. The points are $(0,1)$, $(1/2,3)$, $(1,5)$, $(3/2,3)$ and $(2,1)$. The range is $[1,5]$. The negative coefficient puts a trough at zero, so the graph rises immediately afterwards.]
    ]

    #block(breakable: false)[
      #solution([4.11])[The amplitude is 4 and the midline is $y=2$. The period is 6, giving $B=pi/3$. Use $2-4 cos(pi/3 (x-1))$. The rising crossing is at $1+6/4=5/2$, giving $2+4 sin(pi/3 (x-5/2))$.]
    ]

    #block(breakable: false)[
      #solution([4.12])[The new frequency is $1/20=0.05$ Hz and $h(t)=10-8 cos(pi t/10)$. After 5 seconds the height is 10 m. Previously it was $10-4 sqrt(2) approx 4.34$ m. Doubling the rate doubles the phase at a given time, not the height.]
    ]

    #block(breakable: false)[
      #solution([4.13])[May and September correspond to $m=4$ and 8. The cosines are both $-1/2$, so both predictions are 17. The residuals are $-2$ and $+2$ degrees Celsius. The model assumes equal temperatures at equal times on either side of the July peak. The data suggest checking that symmetry over more years.]
    ]

    #block(breakable: false)[
      #solution([4.14])[At zero position the rule is $0.4 cos(-pi t/2)$. The displacements in metres are $0.4,0,-0.4,0,0.4$. The frequency is $1/4=0.25$ Hz. Possible discrepancies include varying amplitude, irregular crest spacing or interference from other waves.]
    ]

    #block(breakable: false)[
      #solution([5.1])[At $pi/4$ the left side is 1 and the right side is $1/2$. This disproves the proposed identity. A fourth successful test alone would establish equality only at that additional input.]
    ]

    #block(breakable: false)[
      #solution([5.2])[When $cos x!=0$, substitution gives $((sin x)/(cos x)) cos x=sin x$. The left side is undefined at $pi/2+k pi$, $k in ZZ$. The right side exists there and equals 1 or $-1$.]
    ]

    #block(breakable: false)[
      #solution([5.3])[The sine is $plus.minus sqrt(1-49/625)=plus.minus 24/25$. A positive tangent requires the same sign as the cosine, giving $-24/25$. The principal square root $sqrt(sin^2 x)=abs(sin x)$ supplies only the magnitude.]
    ]

    #block(breakable: false)[
      #solution([5.4])[We get $csc^2 x=1+25/144=169/144$. The sine is negative, so $csc x=-13/12$ and $sin x=-12/13$. Thus $cos x=cot x sin x=5/13$. The squared coordinates sum to $(25+144)/169=1$.]
    ]

    #block(breakable: false)[
      #solution([5.5])[Remove two full turns to get $cos(-x)=cos x$. Removing an odd number of half-turns changes the sine to $-sin x$. The last expression is $-tan x$ because the horizontal coordinate changes sign. It requires $cos x!=0$.]
    ]

    #block(breakable: false)[
      #solution([5.6])[The reflected point is $(sin x,cos x)$, so the slope is $(cos x)/(sin x)=cot x$ for $sin x!=0$. At $x=pi/2$ both sides equal 0.]
    ]

    #block(breakable: false)[
      #solution([5.7])[The expansion is $(1/2)(sqrt(3)/2)+(sqrt(3)/2)(1/2)=sqrt(3)/2$. When $a=b$, the left side is $cos 0=1$ and the right side is $cos^2 a+sin^2 a$.]
    ]

    #block(breakable: false)[
      #solution([5.8])[The two products are $sqrt(6)/4$ and $sqrt(2)/4$. Adding gives $sin 75 degree=(sqrt(6)+sqrt(2))/4$. Subtracting gives $sin 15 degree=(sqrt(6)-sqrt(2))/4$. The first equals $cos 15 degree$, as required.]
    ]

    #block(breakable: false)[
      #solution([5.9])[In the first case both individual tangents are 1, so the denominator vanishes. The sum is $90 degree$ and its tangent is undefined. In the second case $tan a$ itself is undefined, so the fraction cannot be formed. Nevertheless the sum is $135 degree$ and its tangent is $-1$.]
    ]

    #block(breakable: false)[
      #solution([5.10])[The cosine is $-4/5$, giving $sin(2x)=-24/25$. The formula $1-2 sin^2 x$ gives $cos(2x)=7/25$ regardless of the quadrant. Without the quadrant the sign of the double-angle sine is uncertain.]
    ]

    #block(breakable: false)[
      #solution([5.11])[At $pi/2$ the initial tangent is undefined, yet $tan pi=0$. At $pi/4$ the initial tangent is 1, but the denominator becomes zero and the doubled angle has no tangent.]
    ]

    #block(breakable: false)[
      #solution([5.12])[Both original angles have cosine $1/2$. The half-angles are $5 pi/6$ and $-pi/6$. The first has sine $1/2$ and cosine $-sqrt(3)/2$. The second has sine $-1/2$ and cosine $sqrt(3)/2$. The two half-angles differ by $pi$.]
    ]

    #block(breakable: false)[
      #solution([5.13])[We need $sin x!=0$ and $cos x!=0$. The numerator is $(1-sin^2 x)/(sin x)=(cos^2 x)/(sin x)$. Dividing by $(cos x)/(sin x)$ leaves $cos x$. At $x=pi/2$ this cosine is 0, but the original denominator vanishes.]
    ]

    #block(breakable: false)[
      #solution([5.14])[The common domain requires $cos x!=0$. This already excludes $sin x=-1$. Multiplying as suggested gives $(1-sin^2 x)/(cos x (1+sin x))$. Replace the numerator by $cos^2 x$ and cancel the non-zero cosine.]
    ]

    #block(breakable: false)[
      #solution([5.15])[Expansion gives $cos x cos a+sin x sin a-(cos x cos a-sin x sin a)=2 sin x sin a$. At $a=0$ both sides vanish. Division by $sin a$ would exclude this and every other integer multiple of $pi$.]
    ]

    #block(breakable: false)[
      #solution([6.1])[The eastern point is reached at 1 second and again every 12 seconds. The times are 1, 13 and 25 seconds. The extra observation fixes the point within a revolution, but the same position recurs every turn.]
    ]

    #block(breakable: false)[
      #solution([6.2])[Sine gives $1/2$ at both $pi/6$ and $5 pi/6$. Cosine decreases strictly from 1 to $-1$ on this interval, reaching each value once.]
    ]

    #block(breakable: false)[
      #solution([6.3])[The exact angle is $-pi/4$. In RAD mode $arcsin(0.73) approx 0.818$ rad. No real angle has sine 1.03, so that input lies outside the domain.]
    ]

    #block(breakable: false)[
      #solution([6.4])[The horizontal coordinate is $-sqrt(2)/2$, so the principal angle is $3 pi/4$. The display gives radians. In degrees $arccos(-0.6) approx 126.9 degree$.]
    ]

    #block(breakable: false)[
      #solution([6.5])[The first result is $arctan(-1)=-pi/4$. The second is 7. For the downward ray the slope is undefined, so read the direction directly as $3 pi/2$ in $[0,2 pi)$.]
    ]

    #block(breakable: false)[
      #solution([6.6])[The desired positive height occurs at $pi/3$ and $2 pi/3$. The closed interval includes the zeros $0,pi,2 pi$. The half-open interval omits the last. The angles 0 and $2 pi$ are distinct inputs even though they give the same point.]
    ]

    #block(breakable: false)[
      #solution([6.7])[The first equation gives horizontal coordinate $sqrt(2)/2$ and angles $-pi/4,pi/4$. The second would require $cos x=3/2$, beyond the largest horizontal coordinate 1.]
    ]

    #block(breakable: false)[
      #solution([6.8])[The slope 1 occurs at $pi/4$ and $pi/4-pi=-3 pi/4$. At $pi/2$ there is a vertical asymptote. The two branches never meet, and tangent is undefined there.]
    ]

    #block(breakable: false)[
      #solution([6.9])[The first gives $x=plus.minus 5 pi/6+2k pi$. For cosine equal to $-1$ both families give $x=pi+2k pi$. Sine vanishes at $x=k pi$. In each case $k in ZZ$.]
    ]

    #block(breakable: false)[
      #solution([6.10])[Use $x=60 degree+k dot 180 degree$, $k in ZZ$. The allowed integers are $-1,0,1,2$, giving $-120 degree,60 degree,240 degree,420 degree$. A step of $360 degree$ from $60 degree$ misses $-120 degree$ and $240 degree$.]
    ]

    #block(breakable: false)[
      #solution([6.11])[With $u=3x$ the interval is $[0,3 pi]$. The cosine zeros are $pi/2,3 pi/2,5 pi/2$. Divide by 3 to get $pi/6,pi/2,5 pi/6$. The endpoint values of the cosine are 1 and $-1$, so neither endpoint works.]
    ]

    #block(breakable: false)[
      #solution([6.12])[Let $v=sin x$. Factoring gives $(2v-1)(v-2)=0$. Reject $v=2$ since sine cannot exceed 1. The remaining value $1/2$ gives $pi/6$ and $5 pi/6$.]
    ]

    #block(breakable: false)[
      #solution([6.13])[Using $cos(2x)=1-2 sin^2 x$ gives $2 sin^2 x+sin x-1=0$. This factors as $(2 sin x-1)(sin x+1)=0$. The solutions are $pi/6,5 pi/6,3 pi/2$.]
    ]

    #block(breakable: false)[
      #solution([6.14])[Exclude $pi/2$. Factoring the numerator as $(1-sin x)(1+sin x)$ reduces the equation to $1+sin x=1$. The answers are 0 and $pi$, both valid in the original equation.]
    ]

    #block(breakable: false)[
      #solution([6.15])[Squaring gives the four odd multiples of $pi/4$ in the interval. Only $pi/4$ and $5 pi/4$ have matching signs. If cosine were zero, sine would be $plus.minus 1$, so no solution has zero cosine. Division gives $tan x=1$ and the same two answers.]
    ]

    #block(breakable: false)[
      #solution([7.1])[We have $A H=sqrt(13^2-12^2)=5$ cm. For an interior foot, $H B=21-5=16$ cm and $a=sqrt(16^2+12^2)=20$ cm. Beyond A, $H B=21+5=26$ cm.]
    ]

    #block(breakable: false)[
      #solution([7.2])[Since $4+6=10$, the first data give a straight segment, not a triangle. The second gives one triangle by angle–side–angle. The third fixes shape but permits every positive scale factor.]
    ]

    #block(breakable: false)[
      #solution([7.3])[The third angle is $60 degree$. The distance from B is $a=(60 sin 45 degree)/(sin 60 degree)=20 sqrt(6)$ m. B is nearer because $a$ is opposite the smaller angle $45 degree$.]
    ]

    #block(breakable: false)[
      #solution([7.4])[The height is 5. Radius 4 misses the line, 5 gives one right triangle, 8 gives two triangles, and 12 gives one because the second intersection is behind A.]
    ]

    #block(breakable: false)[
      #solution([7.5])[Only $a=10$ exceeds $b$, as required for the side opposite the obtuse angle. Then $B=arcsin(8 sin 120 degree/10) approx 43.85 degree$. Its supplement exceeds $90 degree$, leaving no room for A.]
    ]

    #block(breakable: false)[
      #solution([7.6])[The squared distance is $89-80(1/2)=49$, giving 7 m. As the angle approaches $180 degree$ its cosine approaches $-1$, so the distance approaches $sqrt(169)=13$ m. At exactly $180 degree$ the points are collinear.]
    ]

    #block(breakable: false)[
      #solution([7.7])[The cosine opposite 7 is $(25+64-49)/80=1/2$, so the angle is $60 degree$. With 13 as longest side, $5+7<13$. The proposed cosine opposite 13 is $-95/70$, outside $[-1,1]$.]
    ]

    #block(breakable: false)[
      #solution([7.8])[The area is $30 sin 60 degree=15 sqrt(3)$ square centimetres. The largest possible sine is 1, attained at $90 degree$. The maximum is therefore 30 square centimetres, ruling out 31.]
    ]

    #block(breakable: false)[
      #solution([7.9])[Here $s=8$ cm and $K=sqrt(8 times 3 times 3 times 2)=12$ square centimetres. From $12=6h/2$ we get $h=4$ cm. The altitude bisects the base, giving $sqrt(5^2-3^2)=4$ cm.]
    ]

    #block(breakable: false)[
      #solution([7.10])[The bearing is $90 degree-150 degree=-60 degree$, or $300 degree$. The reverse bearing is $120 degree$. Going out, the east component is negative and the north component positive.]
    ]

    #block(breakable: false)[
      #solution([7.11])[The components in kilometres are $(4,4 sqrt(3))$ and $(4,-4 sqrt(3))$. The sum is $(8,0)$, giving 8 km due east. The northward and southward movements cancel in the displacement but both count towards the 16 km walked.]
    ]

    #block(breakable: false)[
      #solution([7.12])[The magnitude is 5 km. The direction is $arctan(3/4) approx 36.87 degree$ west of north. The outward bearing is about $323 degree$ and the return bearing $143 degree$. A negative principal angle must be converted to the clockwise bearing convention.]
    ]

    #block(breakable: false)[
      #solution([7.13])[The first two forces sum to $(-12,5)$ N. The balancing force is $(12,-5)$ N, of magnitude 13 N. It points $arctan(5/12) approx 22.6 degree$ below the positive horizontal axis.]
    ]

    #block(breakable: false)[
      #solution([7.14])[The signed angular velocity is $-pi/4$ rad per second, so the speed is $pi/2$ metres per second. The angle is $-5 pi/2$, equivalent to $-pi/2$. The arc travelled is $5 pi$ m. The endpoints $(2,0)$ and $(0,-2)$ give displacement magnitude $2 sqrt(2)$ m.]
    ]

    #block(breakable: false)[
      #solution([7.15])[The points in metres are $(3,6)$, $(5,4)$, $(3,2)$, $(1,4)$ and $(3,6)$. With uniform motion a reading of the horizontal coordinate at 2 seconds distinguishes the directions. Anticlockwise motion would give 1 instead of 5. The height alone is identical for both directions when starting at the top.]
    ]

    #block(breakable: false)[
      #solution([7.16])[The next angle is $5 pi/4$, giving $t=5$ s and height $4-sqrt(2)$ m. The reflectors stay a quarter turn apart. At this instant their horizontal coordinates are $3-sqrt(2)$ and $3+sqrt(2)$ m, so they are distinct.]
    ]
  ]
]
