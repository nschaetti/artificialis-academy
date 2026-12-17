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
  ]
]
