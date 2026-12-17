#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[The two angles are $-225 degree$ and $90 degree$. Their sum is $-135 degree$, coterminal with $225 degree$, so the pointer faces down and left. The total is $225 degree+90 degree=315 degree$.]
    ]

    #block(breakable: false)[
      #solution([1.2])[Add $1080 degree$ to the first to obtain $270 degree$. Subtract $360 degree$ from the second to get $150 degree$. Add $360 degree$ to the third to get $150 degree$. The last two agree.]
    ]

    #block(breakable: false)[
      #solution([1.3])[The fraction is $14/40=7/20$. Multiplying by 360 gives $126 degree$. Multiplying by $2 pi$ gives $7 pi/10$ rad.]
    ]

    #block(breakable: false)[
      #solution([1.4])[The first two give $-72 pi/180=-2 pi/5$ rad and $315 pi/180=7 pi/4$ rad. The others give $5 times 180/12=75$ degrees and $(612/pi) degree approx 194.81 degree$.]
    ]

    #block(breakable: false)[
      #solution([1.5])[Use $r=60$ cm. Then $theta=45/60=3/4$ rad, or $(135/pi) degree approx 42.97 degree$. This is less than $90 degree$, so the arc is shorter than a quarter circumference.]
    ]

    #block(breakable: false)[
      #solution([1.6])[The whole disc has area $36 pi approx 113.1$ square metres. The proposed sector is larger than the disc. The formula requires $pi/3$ rad, so the area is $36 pi/6=6 pi$ square metres.]
    ]

    #block(breakable: false)[
      #solution([1.7])[Subtract the two radii to get $s=34-14=20$ cm. Then $theta=20/7$ rad and $A=7 times 20/2=70$ square centimetres. The remaining arc measures $14 pi-20 approx 23.98$ cm, so it is longer.]
    ]

    #block(breakable: false)[
      #solution([1.8])[From $54=12r/2$ we have $r=9$ cm. Thus $theta=12/9=4/3$ rad. Substitution gives $9^2 times (4/3)/2=54$ square centimetres.]
    ]

    #block(breakable: false)[
      #solution([1.9])[One full turn leaves 5 seconds, or $150 degree$ anticlockwise from east, which is $30 degree$ north of west. The total turn is $17 pi/6$ rad. The distances are $51 pi$ m and $85 pi$ m. Their ratio is $3:5$, the ratio of the radii, because the angle is common.]
    ]

    #block(breakable: false)[
      #solution([1.10])[The whole ring has area $pi(30^2-18^2)=576 pi$ square metres. In 5 seconds the beam covers $5/12$ of it, or $240 pi$ square metres. In 17 seconds it covers the entire ring. Multiplication gives $816 pi$, counting the first $240 pi$ square metres twice.]
    ]

    #block(breakable: false)[
      #solution([2.1])[The hypotenuse is $sqrt(64+225)=17$. For A, sine, cosine and tangent are $15/17$, $8/17$ and $15/8$. For B they are $8/17$, $15/17$ and $8/15$. Thus $sin A=cos B=15/17$.]
    ]

    #block(breakable: false)[
      #solution([2.2])[The factor $51/17=3$ gives legs 24 and 45 cm. Doubling the shorter leg changes the tangent from $45/24$ to $45/48$, changing the angle.]
    ]

    #block(breakable: false)[
      #solution([2.3])[Use adjacent side 5 and hypotenuse 13. The opposite leg is $sqrt(169-25)=12$. Hence $sin theta=12/13$ and $tan theta=12/5$. The quotient $(12/13)/(5/13)$ also equals $12/5$.]
    ]

    #block(breakable: false)[
      #solution([2.4])[The 6 m side lies opposite the given angle, so the length is $6/(sin 30 degree)=12$ m. The height is $12 cos 30 degree=6 sqrt(3)$ m.]
    ]

    #block(breakable: false)[
      #solution([2.5])[The side is 12 cm. The altitude is $12 sin 60 degree=6 sqrt(3)$ cm, also $sqrt(12^2-6^2)$. The area is $12 times 6 sqrt(3)/2=36 sqrt(3)$ square centimetres.]
    ]

    #block(breakable: false)[
      #solution([2.6])[The rise is $0.12 times 250=30$ m. The length is $sqrt(250^2+30^2) approx 251.79$ m. The angle is $arctan(0.12) approx 6.8 degree$. A $12 degree$ angle would give $tan 12 degree approx 0.213$, a steeper gradient.]
    ]

    #block(breakable: false)[
      #solution([2.7])[The angle is $arccos(7/9) approx 38.9 degree$. The rise is $sqrt(81-49)=4 sqrt(2)$ m. The display gives radians.]
    ]

    #block(breakable: false)[
      #solution([2.8])[The remaining acute angle is $pi/3$ rad. The opposite side is $14 sin 30 degree=7$ cm, the adjacent side $14 cos 30 degree=7 sqrt(3)$ cm. In DEG mode enter 30, since $(pi/6) times 180/pi=30$.]
    ]

    #block(breakable: false)[
      #solution([2.9])[The nearer buoy has elevation $60 degree$, measured upwards from the horizontal towards the camera. The distances are $18/(tan 60 degree)=6 sqrt(3)$ m and $18/(tan 30 degree)=18 sqrt(3)$ m. Their difference is $12 sqrt(3)$ m.]
    ]

    #block(breakable: false)[
      #solution([2.10])[Let $h$ be the height in metres. The near distance is $h/(tan 45 degree)=h$ and the far distance $h/(tan 30 degree)=h sqrt(3)$. Thus $h(sqrt(3)-1)=40$ and $h=20(sqrt(3)+1)$. The distances are $20(sqrt(3)+1)$ and $20(3+sqrt(3))$ metres. Subtracting gives 40 m.]
    ]

    #block(breakable: false)[
      #solution([3.1])[The squared distances are $(49+576)/625=1$, $0.36+0.64=1$ and $1/4+1/4=1/2$. The first two lie on the circle. The third is inside.]
    ]

    #block(breakable: false)[
      #solution([3.2])[The distance is $sqrt(64+225)=17$. Divide both coordinates by 17 to get $(-8/17,15/17)$. Sine is $15/17$, cosine is $-8/17$ and tangent is $-15/8$.]
    ]

    #block(breakable: false)[
      #solution([3.3])[The cosine is negative. A positive quotient requires a negative sine too, placing the point in quadrant III. The sine is $-sqrt(1-144/169)=-5/13$ and the tangent is $5/12$.]
    ]

    #block(breakable: false)[
      #solution([3.4])[Reduce the angles to $7 pi/6$, $3 pi/4$ and $45 degree$. The points are $(-sqrt(3)/2,-1/2)$, $(-sqrt(2)/2,sqrt(2)/2)$ and $(sqrt(2)/2,sqrt(2)/2)$. Only the last two have equal heights and opposite horizontal coordinates.]
    ]

    #block(breakable: false)[
      #solution([3.5])[Subtract $4 pi$ from the first to leave $pi/3$, giving $sqrt(3)$. Add $2 pi$ to the second to get $pi/6$, giving $1/2$. Subtract $4 pi$ from the third to get $pi/2$, giving 0.]
    ]

    #block(breakable: false)[
      #solution([3.6])[The point is $(-sqrt(2)/2,-sqrt(2)/2)$. Sine and cosine are both $-sqrt(2)/2$, tangent and cotangent are both 1, and secant and cosecant are both $-sqrt(2)$. A half-turn reverses both coordinates, leaving tangent and cotangent unchanged.]
    ]

    #block(breakable: false)[
      #solution([3.7])[At $pi/2$ the point is $(0,1)$. Cotangent is 0 but tangent is undefined. For both expressions to exist, both coordinates must be non-zero. Equivalently $theta$ must not be an integer multiple of $pi/2$.]
    ]

    #block(breakable: false)[
      #solution([3.8])[The sine is $1/2$. Its inverse sine is $pi/6$, the angle in $[-pi/2,pi/2]$ with that sine. Cosecant takes the reciprocal of $1/2$ and gives 2.]
    ]

    #block(breakable: false)[
      #solution([3.9])[The rate is $2 pi/12=pi/6$ rad per second. The angle is $pi t/6$. Scaling the unit circle gives $(30 cos(pi t/6),30 sin(pi t/6))$. At 4 and 8 seconds the angles are $2 pi/3$ and $4 pi/3$, giving $(-15,15 sqrt(3))$ and $(-15,-15 sqrt(3))$. The vertical separation is $30 sqrt(3)$ m.]
    ]

    #block(breakable: false)[
      #solution([3.10])[The unit vertical coordinate is $15/30=1/2$. The angles are $pi/6$ and $5 pi/6$, reached at 1 and 5 seconds. The horizontal coordinates are $15 sqrt(3)$ m and $-15 sqrt(3)$ m. A single height reading does not distinguish them.]
    ]
  ]
]
