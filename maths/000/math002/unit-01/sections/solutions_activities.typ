#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #block(breakable: false)[
      #solution([1.1])[The input is elapsed time $t$ in minutes. The output is volume $V$ in litres. The tap adds $3t$ litres to the original 4, so $V=4+3t$. The four volumes are 4, 7, 10 and 19 litres.]
    ]

    #block(breakable: false)[
      #solution([1.2])[In order the charges in francs are 6, 12, 18, 18, 24 and 24. Consider a hire lasting 2 minutes. Both 1 minute and 2 minutes cost CHF 6, so the claim fails.]
    ]

    #block(breakable: false)[
      #solution([1.3])[B has two outputs and C has none. Move the start of the arrow ending at 5 from B to C. Now A and B both give 2 and C gives 5. Each input has exactly one arrow.]
    ]

    #block(breakable: false)[
      #solution([1.4])[The first rule gives lake $arrow.r$ l, boat $arrow.r$ b and oar $arrow.r$ o. Each word has one first letter. The second rule permits, for instance, both l and a for lake, so it fails uniqueness.]
    ]

    #block(breakable: false)[
      #solution([1.5])[We have $g(-3)=2(9)+1=19$ and $g(2+1)=g(3)=19$. But $g(2)+1=9+1=10$. In the first instruction we add one to the input. In the second we add one to the output.]
    ]

    #block(breakable: false)[
      #solution([1.6])[The value $h(3)$ is 10. Solving $x^2=9$ gives $x=3$ or $x=-3$. Each of these inputs gives just one output, 10.]
    ]

    #block(breakable: false)[
      #solution([1.7])[The rule is $V_a(t)=a+3t$. After two minutes the tank has gained 6 litres. The two volumes are 10 and 13 litres. Solving $a+6=20$ gives $a=14$ litres.]
    ]

    #block(breakable: false)[
      #solution([1.8])[In order the outputs are 4, 1, 0, 1 and 4. The range is ${0,1,4}$ and the unused targets are 2, 3 and 5. The proposed codomain omits 4, which both $-2$ and 2 require.]
    ]

    #block(breakable: false)[
      #solution([1.9])[Solving $2t+1=0$ gives $t=-1/2$. This would give $5/0$. Every other real input is allowed, including 0 since $p(0)=5$.]
    ]

    #block(breakable: false)[
      #solution([1.10])[We need $x>=-2$ and $x!=1$. The values are $w(-2)=0$ and $w(0)=-sqrt(2)$. At 1 the denominator vanishes. Draw a ray to the right from a filled point at $-2$, with an open circle at 1.]
    ]

    #block(breakable: false)[
      #solution([1.11])[The domain is ${1,2,3,4,5}$ and the range is ${1,4,9,16,25}$. The length $sqrt(12)$ lies between 3 and 4, so the original rule allows it. The whole-centimetre rule excludes it.]
    ]

    #block(breakable: false)[
      #solution([1.12])[The new rule is $Q(n)=5+3n$ for $n=0,1,2,3,4$. The prices are 5, 8, 11, 14 and 17 francs. Extend the price scale to 17. Each point moves up by CHF 3 at the same input because $Q(n)-P(n)=3$.]
    ]

    #block(breakable: false)[
      #solution([1.13])[One graph rises steadily through 20 degrees at 1 pm. A second rises to 21 by 1 pm and then more slowly to 22. Join each set of readings with straight segments. A constant rate of warming over the two hours gives a rise of 2 degrees per hour.]
    ]

    #block(breakable: false)[
      #solution([2.1])[We read $C=(-3,-2)$ and $D=(2,-1)$. From $(3,2)$ to $(2,3)$ the horizontal coordinate falls by one and the vertical coordinate rises by one. Move 100 m west and 100 m north.]
    ]

    #block(breakable: false)[
      #solution([2.2])[P lies in IV and Q in II. R lies on the vertical axis and shares P’s height $-3$. S lies on the horizontal axis and shares P’s first coordinate 1.]
    ]

    #block(breakable: false)[
      #solution([2.3])[Pair each horizontal coordinate with the other height to get $(-4,3)$ and $(2,-2)$. The width is $2-(-4)=6$ and the height is $3-(-2)=5$. The area is 30 square units.]
    ]

    #block(breakable: false)[
      #solution([2.4])[Plot $(1,20)$ and $(7,45)$. The second point lies halfway between the 40 and 50 lines. A rise of 15 litres spans $15/10=1.5$ divisions. The volume falls from 50 to 40 litres, a decrease of 10 litres in two minutes.]
    ]

    #block(breakable: false)[
      #solution([2.5])[One path stays at 50 litres. Another falls to 45 litres at minute 5 and returns to 50 by minute 6. With a sealed tank and no flow, choose the horizontal segment at 50 litres.]
    ]

    #block(breakable: false)[
      #solution([2.6])[The filled point gives CHF 12 at 60 minutes. At 60.1 the charge is CHF 18. The third step covers $60<t<=90$. Bicycle counts admit only whole numbers, so the intermediate inputs are absent.]
    ]

    #block(breakable: false)[
      #solution([2.7])[The lowest point gives $f(0)=1$. Height 2 occurs at $-1$ and 1. Height 0 is below the curve. Although $4^2+1=17$, the domain ends at 3, so $(4,17)$ is excluded.]
    ]

    #block(breakable: false)[
      #solution([2.8])[Only the filled point counts. Two filled points would give two prices. Two hollow points would leave the allowed time without a price. Both changes would violate the definition.]
    ]

    #block(breakable: false)[
      #solution([2.9])[Each listed input has the unique output 2. On the interval, the line $x=0$ misses the graph, as do all vertical lines strictly between the two dots. The assignment is incomplete.]
    ]

    #block(breakable: false)[
      #solution([2.10])[The graph lies above the axis for $1<t<4$ and $6<t<10$. It lies below for $0<=t<1$ and $4<t<6$. The second period is after 4 pm and before 6 pm. At both endpoints the water is level with the mark.]
    ]

    #block(breakable: false)[
      #solution([2.11])[It increases from 0 to 2 and 5 to 8, decreases from 3 to 5 and 8 to 10, and stays constant from 2 to 3. At hour 9 it is positive and falling. Adjacent stretches can share an endpoint.]
    ]

    #block(breakable: false)[
      #solution([2.12])[The maximum on this shorter domain is 2 cm throughout $2<=t<=3$. The minimum is $-2$ cm at hour 5 alone. The window omits both the higher peak at hour 8 and the equal low reading at noon.]
    ]

    #block(breakable: false)[
      #solution([2.13])[At 1 hour A costs CHF 8 and B costs CHF 6. At 3 hours A costs CHF 12 and B costs CHF 14. B is cheaper before hour 2 and A afterwards. Zero lies outside the booking domain, so $(0,6)$ is excluded.]
    ]

    #block(breakable: false)[
      #solution([2.14])[At height 12 the solid line gives 3 hours and the dashed line gives 2.5 hours. Both prices fit the budget when $0.5<=t<=2.5$. The shorter upper limit is decisive.]
    ]

    #block(breakable: false)[
      #solution([2.15])[The crossings are near $-2.2$ and 2.2. The heights at 2.2 and 2.3 are 5.84 and 6.29, bracketing 6. The curve lies below 6 between the crossings. Solving $x^2=5$ gives the exact interval $-sqrt(5)<x<sqrt(5)$.]
    ]

    #block(breakable: false)[
      #solution([3.1])[The pairs $(a,b)$ are $(0,7)$, $(1,0)$, $(-2,5)$ and $(0,0)$. Both $f$ and $k$ are constant. Only $g$ is the identity.]
    ]

    #block(breakable: false)[
      #solution([3.2])[The slope is $(-1-7)/(3-(-1))=-2$. From $7=2+b$ we get $b=5$. The line $y=-2x+5$ has the same slope and a different intercept, so the lines are parallel. Reversing both differences gives $8/(-4)=-2$.]
    ]

    #block(breakable: false)[
      #solution([3.3])[The rule $4s+0.5$ gives 8.5 and 16.5 metres. Doubling fails because the allowance stays fixed. A percentage gives $1.1(4s)=4.4s$, which is proportional to $s$.]
    ]

    #block(breakable: false)[
      #solution([3.4])[Both widths lie 0.3 m from 3, so both give $9-0.3^2=8.91$ square metres. At 0 or 6 one side vanishes. A rectangle with positive sides requires $0<x<6$.]
    ]

    #block(breakable: false)[
      #solution([3.5])[Completing the square gives $(x+3)^2-4$. The roots are $-3 plus.minus 2$, giving $(x+5)(x+1)$. Plot $(-5,0)$, $(-1,0)$, $(0,5)$ and the minimum $(-3,-4)$. Draw an upward parabola symmetric about $x=-3$.]
    ]

    #block(breakable: false)[
      #solution([3.6])[The equation is $(x+2)^2=k$. For $k>0$ the roots are $-2 plus.minus sqrt(k)$. At $k=0$ the vertex lies on the axis at $(-2,0)$. For $k<0$ even the maximum is negative.]
    ]

    #block(breakable: false)[
      #solution([3.7])[The first is quartic with leading coefficient $-1$. The second simplifies to $x$, of degree 1 with coefficient 1. The constant 7 has degree 0 and coefficient 7. The last two involve powers $-1$ and $1/2$, outside the allowed exponents.]
    ]

    #block(breakable: false)[
      #solution([3.8])[The degree is 5 with leading coefficient $-1$. At $-1$ the triple root gives a crossing from positive to negative. At 2 the double root gives a touch from below. The signs are positive, negative, negative.]
    ]

    #block(breakable: false)[
      #solution([3.9])[Both ends eventually rise. At 5 we get $625-2500=-1875$. At 20 we get $160000-40000=120000$. The small window misses the zeros at $plus.minus 10$ and the eventual rise on both sides.]
    ]

    #block(breakable: false)[
      #solution([3.10])[The first row has constant ratio 3. The second has constant product 24. The third has ratios 5, 2 and $1/2$ and products 20, 32 and 32. Neither test holds for the whole third row.]
    ]

    #block(breakable: false)[
      #solution([3.11])[The values are $-298$, 302, 2.03 and 1.97. Near 1 the denominator approaches zero while the numerator stays 3, so $x=1$ is vertical. Far in either direction the fraction approaches zero, leaving the horizontal asymptote $y=2$.]
    ]

    #block(breakable: false)[
      #solution([3.12])[Exclude 1 and $-2$ first. Elsewhere $h(x)=1/(x+2)$. The missing point at 1 has height $1/3$, giving a hole at $(1,1/3)$. The remaining denominator gives $x=-2$ as a vertical asymptote. The horizontal asymptote is $y=0$.]
    ]

    #block(breakable: false)[
      #solution([3.13])[At $1/2$ we get $1/16<1/4<1/2$. At 3 we get $3<9<81$. Each extra factor between 0 and 1 reduces a positive product, while a factor above 1 increases it. The ratio is $x^2$.]
    ]

    #block(breakable: false)[
      #solution([3.14])[The first requires $x^2=1/9$, hence $x=plus.minus 1/3$. The second gives $x^3=-1/8$, so $x=-1/2$. Opposite numbers have equal squares and opposite cubes.]
    ]

    #block(breakable: false)[
      #solution([3.15])[The square root accepts $x>=0$ and reaches every $y>=0$. The cube root has domain and range $RR$ and contains $(-8,-2)$. The reciprocal square root requires $x>0$ and gives all positive outputs. It gives $1/sqrt(1/4)=2$.]
    ]

    #block(breakable: false)[
      #solution([3.16])[The distance is $abs(T-(-2))=abs(T+2)$. The boundary temperatures are $-2-3=-5$ and $-2+3=1$. The strict condition is $-5<T<1$.]
    ]

    #block(breakable: false)[
      #solution([3.17])[Use $0.20n$ up to 50 and $10+0.12(n-50)$ above 50. The bills are CHF 9.80, 10.00, 10.12 and 13.60. The rule $0.12n$ discounts the first 50 pages too, making 51 pages cheaper than 50.]
    ]

    #block(breakable: false)[
      #solution([3.18])[Use 2 on $0<t<=1$, 5 on $1<t<=3$ and 8 on $3<t<=6$. Draw three horizontal segments with open left ends and filled right ends. The first two intervals together give $0<t<=3$.]
    ]

    #block(breakable: false)[
      #solution([4.1])[The modified trace is non-decreasing from $-2$ to 2. Times 0 and 1 have the same height, so strict increase fails. The strictly rising intervals are $-2<=t<=0$ and $1<=t<=2$.]
    ]

    #block(breakable: false)[
      #solution([4.2])[Equal first values exclude strict increase. The rise from 4 to 7 excludes both kinds of decrease. A flat segment followed by a rise is non-decreasing. Inserting $(0.5,3)$ and joining all points creates a fall and a rise, so the result is not monotonic.]
    ]

    #block(breakable: false)[
      #solution([4.3])[For $u<v$, $r(v)-r(u)=(u-v)/(u v)$. On either side separately the numerator is negative and the denominator positive. Across zero the denominator changes sign. In particular $r(-1)=-1<1=r(1)$, so strict decrease fails on the full domain.]
    ]

    #block(breakable: false)[
      #solution([4.4])[An odd function defined at 0 would have value 0 there, so the value 3 excludes oddness. Evenness would give $f(-2)=-5$. The reciprocal $1/x$ is odd on the nonzero reals since $1/(-x)=-1/x$.]
    ]

    #block(breakable: false)[
      #solution([4.5])[The quotient changes sign under $x arrow.r -x$ and its denominator is always positive, so it is odd. The restricted domain lacks $-3$ and fails the domain check. The zero function satisfies both tests. If both hold, $f(x)=-f(x)$ for every input, forcing every value to be zero.]
    ]

    #block(breakable: false)[
      #solution([4.6])[The new vertices are $(-2,-1)$, $(0,0)$, $(2,3)$ and $(4,-1)$. The range is $-1<=y<=3$. We need original height 1, first at 0 and then 1.5 seconds after the peak. The zeros are 0 and 3.5.]
    ]

    #block(breakable: false)[
      #solution([4.7])[Use $g(t)=f(t+2)+1$. Subtract 2 from each time and add 1 to each height. The points are $(-4,1)$, $(-2,2)$, $(0,5)$ and $(2,1)$. The domain is $-4<=t<=2$ and the range is $1<=y<=5$.]
    ]

    #block(breakable: false)[
      #solution([4.8])[The rule is $g(x)=1/(x+4)+3$. The asymptotes move to $x=-4$ and $y=3$. The point becomes $(-3,4)$, and $g(-3)=1/1+3=4$.]
    ]

    #block(breakable: false)[
      #solution([4.9])[The vertices are $(-2,0)$, $(0,-1/2)$, $(2,-2)$ and $(4,0)$. The minimum is $-2$ at 2 and the range is $-2<=y<=0$. Both zeros stay fixed. A zero multiplier gives height 0 throughout the original domain.]
    ]

    #block(breakable: false)[
      #solution([4.10])[The rule is $g(t)=f(t/3)$. All times triple, so the peak is $(6,4)$ and the interval is $-6<=t<=12$. The old input $-1$ is reached at $t=-3$, since $g(-3)=f(-1)$.]
    ]

    #block(breakable: false)[
      #solution([4.11])[Map $(u,v)$ to $(-u,-v)$ and reverse the list to read left to right. The result is $(-4,0)$, $(-2,-4)$, $(0,-1)$ and $(2,0)$. This is a half-turn about the origin. An odd function satisfies $-f(-x)=f(x)$.]
    ]

    #block(breakable: false)[
      #solution([4.12])[Right then stretch sends 2 to 5 to 10, giving peak $(10,4)$ and rule $f(x/2-3)$. Stretch then right sends 2 to 4 to 7, giving $(7,4)$ and $f((x-3)/2)$. Substitution at the two peaks gives $f(2)$ in each case.]
    ]

    #block(breakable: false)[
      #solution([4.13])[Solve $4-2x=u$ to get $x=2-u/2$. The heights become $2v-1$. In order the points are $(0,-1)$, $(1,7)$, $(2,1)$ and $(3,-1)$. The domain is $0<=x<=3$ and the range is $-1<=y<=7$. Indeed $H(1)=2f(2)-1=7$.]
    ]

    #block(breakable: false)[
      #solution([4.14])[The width halves, so $x=1+u/2$ and $u=2(x-1)$. The new baseline is 1. The rise of 8 is twice the old rise of 4. Thus $g(x)=2f(2(x-1))+1$. B goes to $(1,3)$. The old peak time 2 gives $1+2/2=2$ and its height gives $2(4)+1=9$.]
    ]

    #block(breakable: false)[
      #solution([4.15])[Absolute value gives $abs(-3(x-2))=3abs(x-2)$, so $a=3$. Cubing gives $(-3)^3(x-2)^3=-27(x-2)^3$, so $a=-27$. The absolute-value function is even and the cube is odd.]
    ]

    #block(breakable: false)[
      #solution([5.1])[Adding gives $t+8$, so $M(t)=(t+8)/2$ for $1<=t<=4$. Solving $t+8=12$ gives $t=4$. At 5, gauge A has stopped. The formula would extrapolate beyond the common record.]
    ]

    #block(breakable: false)[
      #solution([5.2])[The root requires $x>=-2$. The product admits both test inputs. For $p/q$ exclude 0 but keep $-2$. For $q/p$ the denominator vanishes at $-2$, so the domain is $x> -2$, including 0.]
    ]

    #block(breakable: false)[
      #solution([5.3])[The rule is $10(4v-5)=40v-50$. The readings are 2 cm, then $-1$ cm, then $-10$ mm. The water is 10 mm below the marker.]
    ]

    #block(breakable: false)[
      #solution([5.4])[At 1 we obtain $g(0)=1$, $f(3)=1$ and $0 times 3=0$. The two orders agree here but differ at 0. Adding 2 and adding 5 in either order gives $x+7$ for every $x$, since addition commutes.]
    ]

    #block(breakable: false)[
      #solution([5.5])[$a(b(x))=1/sqrt(x-3)$ requires $x>3$ because the root is in the denominator. For $b(a(x))=sqrt(1/x-3)$ we need $1/x>=3$. Negative inputs fail, and for positive inputs $1>=3x$. Thus $0<x<=1/3$. In fact 3 is outside both domains, for different reasons.]
    ]

    #block(breakable: false)[
      #solution([5.6])[On the rising segment 1 cm occurs at $t=0$. Only the peak height 4 cm has a unique time, $t=2$. One repeated height, such as 1 cm, is enough to rule out a one-to-one function.]
    ]

    #block(breakable: false)[
      #solution([5.7])[Solving $3x+6=0$ gives $f^(-1)(0)=-2$. The reciprocal at 0 is $1/6$. It fails at $-2$, whereas $3x+6=-2$ gives $f^(-1)(-2)=-8/3$.]
    ]

    #block(breakable: false)[
      #solution([5.8])[From $h=8-2t$ obtain $t=(8-h)/2$. Thus $W^(-1)(h)=4-h/2$ for $0<=h<=4$, with range $2<=t<=4$. Substitution gives $W^(-1)(1)=3.5$.]
    ]

    #block(breakable: false)[
      #solution([5.9])[This is the left branch. Its values decrease from 9 to 0. Thus $q^(-1)(y)=2-sqrt(y)$ for $0<=y<=9$, with range $-1<=x<=2$. The value 16 would return $-2$, outside the chosen interval.]
    ]

    #block(breakable: false)[
      #solution([5.10])[The root with the minus sign returns a non-positive number. For $y>=0$, $f(g(y))=(-sqrt(y))^2=y$. For $x<=0$, $g(f(x))=-abs(x)=x$ since $abs(x)=-x$ there.]
    ]

    #block(breakable: false)[
      #solution([5.11])[The points $(0,3)$ and $(3/2,0)$ become $(3,0)$ and $(0,3/2)$. The inverse is $(3-x)/2$. Solving $3-2x=x$ gives $x=1$. Both rules send 1 to 1, so $(1,1)$ is fixed.]
    ]

    #block(breakable: false)[
      #solution([5.12])[The reflected point is $(4,-2)$. All inputs are non-negative and outputs non-positive, so the rule is $y=-sqrt(x)$ for $x>=0$. Apart from the origin the graph lies in quadrant IV.]
    ]

    #block(breakable: false)[
      #solution([5.13])[The point passes centre height twice. Height increases strictly on the first half-turn and decreases strictly on the second. Restricting to the first half gives $1/4$ of a turn at centre height. Restricting to the second gives $3/4$.]
    ]

    #block(breakable: false)[
      #solution([6.1])[The empty-seat count is zero at 2 and 5. Each row has one value, so this is a function. Both 1 and 3 give 3, so the function is not one-to-one and has no inverse on its full range.]
    ]

    #block(breakable: false)[
      #solution([6.2])[Plot $(0,1),(1,-1),(2,1),(3,-1),(4,1)$. There are two heights but infinitely many terms. A joining line would suggest $u_(1/2)=0$, although $1/2$ is outside the domain.]
    ]

    #block(breakable: false)[
      #solution([6.3])[$p_0=50$ and $p_(n+1)=p_n-6$ for $0<=n<8$. Directly, $p_n=50-6n$ for $0<=n<=8$. Eight stops leave 2 programmes. A ninth complete stop would require 4 more.]
    ]

    #block(breakable: false)[
      #solution([6.4])[The next six terms are $3,-2,-5,-3,2,5$. Terms 7 and 8 reproduce the starting pair in the same order. Each new term depends only on that pair, so the block of six repeats.]
    ]

    #block(breakable: false)[
      #solution([6.5])[The side at step $n$ is $n$, giving $n^2$ and then 16. The increases were 3 and 5. Repeating them gives $9+3=12$, then 17. The square construction rules out this second continuation.]
    ]

    #block(breakable: false)[
      #solution([6.6])[Starting at 0 gives $a_n=83-7n$, with $d=-7$. Nine groups leave 20. Ten leave 13 and eleven leave 6. The first count below 10 occurs after 11 groups.]
    ]

    #block(breakable: false)[
      #solution([6.7])[Five steps give a rise of 15, so $d=3$. Then $b_1=7-6=1$ and $b_(20)=1+19 times 3=58$. Without the arithmetic assumption the other terms could change independently.]
    ]

    #block(breakable: false)[
      #solution([6.8])[Multiplying by $3/4$ gives 48, 36 and 27. The fourth echo is $27 times 3/4=20.25$, the first below 25. A fall of 75% leaves 25%, giving $64(1/4)^n$ instead.]
    ]

    #block(breakable: false)[
      #solution([6.9])[The terms are $24,-12,6,-3,1.5$. The positive odd terms decrease and the negative even terms increase. Two multiplications give $(-1/2)^2=1/4$, preserving the sign.]
    ]

    #block(breakable: false)[
      #solution([6.10])[We have $3r^2=12$, so $r=2$ or $r=-2$. The second term would be 6 or $-6$. Its sign alone settles the choice.]
    ]

    #block(breakable: false)[
      #solution([6.11])[The terms are $5+7+9+11=32$. Set $k=j+1$, so $j=k-1$. This gives $sum_(k=1)^4 (3+2k)=32$.]
    ]

    #block(breakable: false)[
      #solution([6.12])[Rows 8 to 12 contain $28,30,32,34,36$ seats. The pairs total $28+36=30+34=64$ and the middle adds 32, giving 160. Rows 1 to 7 seat $7(14+26)/2=140$, leaving $300-140=160$.]
    ]

    #block(breakable: false)[
      #solution([6.13])[Directly, $8-4+2-1+1/2=11/2$. The formula gives $8(1+1/32)/(1+1/2)=11/2$. With ratio 1 there are five copies of 8, giving 40.]
    ]

    #block(breakable: false)[
      #solution([6.14])[Subtract successive totals starting at zero to get $14,16,18,20$. The next row adds 22, so the display reads $68+22=90$.]
    ]

    #block(breakable: false)[
      #solution([7.1])[The change is $240-240=0$ metres. The boat could have stayed at the buoy or moved towards the jetty and returned to the buoy. The description tells us that it paused there. Equal endpoint readings alone cannot establish this.]
    ]

    #block(breakable: false)[
      #solution([7.2])[The outward change is $+120$ m, or $120/120=100%$. The return change is $-120$ m, or $-120/240=-50%$. The move from zero adds 120 m, but division by the initial zero is undefined.]
    ]

    #block(breakable: false)[
      #solution([7.3])[The rates are $-18/6=-3$ and $-12/8=-1.5$ degrees Celsius per minute. Overall the rate is $-30/14 approx -2.14$ degrees Celsius per minute. The first interval has the larger fall per minute, since $abs(-3)>abs(-1.5)$.]
    ]

    #block(breakable: false)[
      #solution([7.4])[The boat spends two minutes at an average of 60 and three at an average of 40. The distance is $2 times 60+3 times 40=240$ m. Dividing by 5 gives 48 m/min. The simple mean gives each speed equal time.]
    ]

    #block(breakable: false)[
      #solution([7.5])[The line gives $4 times 2-3=5$ and the curve gives 4. The line lies 1 unit higher. Reversing the order gives $(1-9)/(1-3)=(-8)/(-2)=4$. Both differences change sign.]
    ]

    #block(breakable: false)[
      #solution([7.6])[The rule is $p(t)=120+40(t-2)$ for $2<=t<=5$, so $p(4)=200$ m. Stretching the page changes the visible angle but leaves the labelled coordinates and numerical slope unchanged.]
    ]

    #block(breakable: false)[
      #solution([7.7])[A changes from 7.5 to 13.5 m and B from 5.25 to 11.25 m. Both changes are 6 m in 2 s, giving 3 m/s. Adding 5 at both ends adds $5-5=0$ to each difference.]
    ]

    #block(breakable: false)[
      #solution([7.8])[The endpoints must add to 5. Examples are 1 to 4 and 2 to 3. The only four-second interval within the model is 0 to 4, with rate 4 m/s.]
    ]

    #block(breakable: false)[
      #solution([7.9])[Use the sum of the endpoints. The first pair gives 5.8 and 6.2 m/s. The second gives 5.98 and 6.02 m/s. These suggest 6 m/s, compared with $9/3=3$ m/s since the start.]
    ]

    #block(breakable: false)[
      #solution([7.10])[At 1.9 s the line gives 3.6 m and the curve gives 3.61 m. At 1.5 s the values are 2 m and 2.25 m. The errors are 0.01 m and 0.25 m respectively. The nearer point gives the smaller error.]
    ]

    #block(breakable: false)[
      #solution([7.11])[The left slope is $(0-h)/h=-1$ and the right slope is $(h-0)/h=1$. The symmetric interval gives $(h-h)/(2h)=0$ for every $h$. That zero hides the corner and does not describe either side.]
    ]

    #block(breakable: false)[
      #solution([7.12])[The slope is $8/40=0.20$ CHF/min and the fixed fee is $14-4=10$ CHF. Solving $10+0.20t=5+0.30t$ gives 50 minutes. At 40 minutes the first firm charges CHF 17 and the second CHF 18.]
    ]

    #block(breakable: false)[
      #solution([7.13])[At 40 minutes both give CHF 17. At 21 minutes the affine charge is CHF 11.30 and the block charge is CHF 17. The extra minute starts a full new block, creating a difference of CHF 5.70.]
    ]

    #block(breakable: false)[
      #solution([7.14])[The prediction is $90-72=18$ litres, so the observation is 6 litres higher. A constant removal rate of 5.5 litres per minute or a pump that started one minute late would both fit. At minute 2 the first predicts 79 litres and the second 84 litres. An early reading could distinguish them.]
    ]
  ]
]
