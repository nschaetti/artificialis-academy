#import "section04/graphs.typ" as g4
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

    #block(breakable: false)[
      #solution([4.1])[At successive multiples of $pi/2$ starting at $-pi$, the sine values are $0,-1,0,1,0,-1,0$ and cosine values are $-1,0,1,0,-1,0,1$. Join each set smoothly. Cosine vanishes at $-pi/2, pi/2,3 pi/2$, with sine values $-1,1,-1$. Sine is green and cosine is orange.

        #scale(x:58%,y:58%,reflow:true)[#g4.plot(-g4.halfturn,2*g4.halfturn,-1.25,1.25,g4.both,(-1,0,1),((-g4.halfturn,2*g4.halfturn,g4.sn,g4.ink),(-g4.halfturn,2*g4.halfturn,g4.cs,g4.rust)))]
      ]
    ]

    #block(breakable: false)[
      #solution([4.2])[The inputs differ by $2 pi$, and equal outputs at one pair of inputs cannot establish a period. Since $sin(x+pi)=-sin x$, absolute values repeat after $pi$. Consecutive zeros are $pi$ apart, so no smaller positive shift can be a period.]
    ]

    #block(breakable: false)[
      #solution([4.3])[Cosine is even and sine is odd, so the first is even and the second odd. The third has value 1 at 0 and cannot be odd. At $pi/4$ and $-pi/4$ it gives 2 and 0, so it is not even.]
    ]

    #block(breakable: false)[
      #solution([4.4])[Doubling the input halves the period to $pi/2$. Zeros occur at $-pi/2,0,pi/2$. Asymptotes occur at $-pi/4$ and $pi/4$. Each branch rises. The central branch passes through $(-pi/8,-1)$ and $(pi/8,1)$. Keep the three pieces separate.

        #scale(x:58%,y:58%,reflow:true)[#{
          let a=calc.atan(4)/2rad
          let h=g4.halfturn/2
          let tn(x)=g4.sn(2*x)/g4.cs(2*x)
          g4.plot(-h,h,-4,4,((-h,[$-pi/2$]),(-h/2,[$-pi/4$]),(0,[0]),(h/2,[$pi/4$]),(h,[$pi/2$])),(-4,0,4),((-h,-h+a,tn,g4.ink),(-a,a,tn,g4.ink),(h - a,h,tn,g4.ink)),poles:(-h/2,h/2))
        }]
      ]
    ]

    #block(breakable: false)[
      #solution([4.5])[Write the phase as $2(x-pi/4)$. The shift is right by $pi/4$, the midline $y=3$, amplitude 4, range $[-1,7]$ and period $pi$. The successive points are $(pi/4,3)$, $(pi/2,-1)$, $(3 pi/4,3)$, $(pi,7)$ and $(5 pi/4,3)$.

        #scale(x:58%,y:58%,reflow:true)[#{
          let a=g4.halfturn/4
          g4.plot(a,5*a,-2,8,((a,[$pi/4$]),(2*a,[$pi/2$]),(3*a,[$3 pi/4$]),(4*a,[$pi$]),(5*a,[$5 pi/4$])),(-1,0,3,7),((a,5*a,x=>3 - 4*g4.sn(2*(x - a)),g4.ink),),guide:3)
        }]
      ]
    ]

    #block(breakable: false)[
      #solution([4.6])[The amplitude is 4, midline 7 and period 12. Use $7+4 cos(pi (x-2)/6)$. A rising crossing is at $2-3=-1$, giving $7+4 sin(pi (x+1)/6)$. At $x=8$ the cosine phase is $pi$ and the sine phase is $3 pi/2$. Both give 3.]
    ]

    #block(breakable: false)[
      #solution([4.7])[The frequency is $15/60=0.25$ Hz and the period 4 s. Starting at the peak gives $h(t)=1.5+0.6 cos(pi t/2)$ metres. Half a period later, at 2 s, the height is $1.5-0.6=0.9$ m.]
    ]

    #block(breakable: false)[
      #solution([4.8])[July at $m=6$ gives 15 hours and January gives 9 hours. October has $m=9$, giving 12 hours, so the residual is $-0.6$ hours. The model treats months as equally spaced and assumes perfect seasonal symmetry.]
    ]

    #block(breakable: false)[
      #solution([4.9])[The amplitude is 0.3 m, wavelength 12 m, period 6 s and frequency $1/6$ Hz. The zero-phase crest satisfies $x/12=t/6$, hence $x=2t$. It moves at 2 metres per second and reaches $x=8$ m after 4 s.]
    ]

    #block(breakable: false)[
      #solution([4.10])[The delay is $3/2=1.5$ s, a quarter period. At a crest of the first sensor, the phase at the second is greater by $pi/2$, so the displacement is zero. A zero reading alone occurs twice per cycle. A subsequent reading distinguishes the directions. With the first sensor's crest as extra information we know the second is rising towards that crest.]
    ]

    #block(breakable: false)[
      #solution([5.1])[At $x=pi$ the left side is 1 and the right side is $-1$. The radicand equals $cos^2 x$, so the correct identity is $sqrt(1-sin^2 x)=abs(cos x)$ for all real $x$.]
    ]

    #block(breakable: false)[
      #solution([5.2])[The cosine is $-5/13$. From $tan^2 x=169/25-1=144/25$ the positive tangent is $12/5$. Multiplication gives $sin x=-12/13$. Both coordinates are negative, consistent with quadrant III.]
    ]

    #block(breakable: false)[
      #solution([5.3])[The first sum is $-sin x+sin x=0$ for all real $x$. The second is $tan x cos x=sin x$ provided $cos x!=0$, which excludes $pi/2+k pi$, $k in ZZ$.]
    ]

    #block(breakable: false)[
      #solution([5.4])[Cosine is negative in quadrant II. Expanding $cos(60 degree+45 degree)$ gives $(sqrt(2)-sqrt(6))/4$. Tangent is positive in quadrant I. Using $45 degree-30 degree$ gives $(sqrt(3)-1)/(sqrt(3)+1)=2-sqrt(3)$.]
    ]

    #block(breakable: false)[
      #solution([5.5])[The cosine is $(-20-36)/65=-56/65$. The sine is $(-15+48)/65=33/65$. The check gives $(56^2+33^2)/65^2=(3136+1089)/4225=1$.]
    ]

    #block(breakable: false)[
      #solution([5.6])[Since $sec^2 x=5$, $cos^2 x=1/5$. Thus $sin(2x)=2 tan x cos^2 x=-4/5$ and $cos(2x)=2/5-1=-3/5$. Their quotient is $4/3$. A half-turn of the original ray adds a full turn to the doubled angle.]
    ]

    #block(breakable: false)[
      #solution([5.7])[The double angle is $5 pi/6$ with cosine $-sqrt(3)/2$. The half-angle is in quadrant I, giving $sqrt(2-sqrt(3))/2$. Addition gives $(sqrt(6)-sqrt(2))/4$. Both expressions are positive and their squares are $(2-sqrt(3))/4$, so they agree.]
    ]

    #block(breakable: false)[
      #solution([5.8])[Combining fractions gives $2/(1-sin^2 x)=2/(cos^2 x)=2 sec^2 x$. Exclude $sin x=plus.minus 1$, equivalently $x=pi/2+k pi$ for integer $k$.]
    ]

    #block(breakable: false)[
      #solution([5.9])[The mean is $15(sin(x+a)+sin(x-a))=30 sin x cos a$ metres. With $a=pi/3$ it is $15 sin(pi t/6)$. The amplitude falls from 30 m to 15 m and the period stays at 12 seconds.]
    ]

    #block(breakable: false)[
      #solution([5.10])[At $t=3$ the sine factor is 1, so a continuously zero mean requires $cos a=0$. Conversely $a=pi/2+k pi$ for integer $k$ makes the mean zero for all times. The phase difference $2a$ is an odd multiple of $pi$, so the spots are diametrically opposite. At $t=0$ the sine factor vanishes for every $a$, giving no information about the separation.]
    ]

    #block(breakable: false)[
      #solution([6.1])[The sine is $-sqrt(3)/2$, giving $-pi/3$ in $[-pi/2,pi/2]$. Evenness of cosine gives $5 pi/6$ in $[0,pi]$. Subtracting $pi$ from $7 pi/6$ gives $pi/6$ in the central tangent interval.]
    ]

    #block(breakable: false)[
      #solution([6.2])[The principal angle is $a=arccos(0.35)$. The second is $2 pi-a$ by reflection. The results are approximately 1.213 and 5.070 radians. Only the first belongs to $[0,pi]$.]
    ]

    #block(breakable: false)[
      #solution([6.3])[The principal angle is $-pi/4$ and the other family starts at $5 pi/4$. Shifting by whole turns gives $-3 pi/4,-pi/4,5 pi/4,7 pi/4$. All four intersections have height $-sqrt(2)/2$.

        #scale(x:58%,y:58%,reflow:true)[#{
          let h=g4.halfturn
          let b=-calc.sqrt(2)/2
          g4.plot(-h,2*h,-1.2,1.2,g4.both,(-1,0,1),((-h,2*h,g4.sn,g4.ink),),
            guide:b,dots:((-3*h/4,b),(-h/4,b),(5*h/4,b),(7*h/4,b)))
        }]]
    ]

    #block(breakable: false)[
      #solution([6.4])[Use $x=-pi/6+k pi$. The interval gives $-11/6<=k<13/6$, so $k=-1,0,1,2$. The angles are $-7 pi/6,-pi/6,5 pi/6,11 pi/6$.]
    ]

    #block(breakable: false)[
      #solution([6.5])[The angle $u=2x+pi/3$ lies in $[pi/3,13 pi/3)$. The permitted values are $pi/3,5 pi/3,7 pi/3,11 pi/3$. Subtract $pi/3$ and halve to get $0,2 pi/3,pi,5 pi/3$. At 0 the original left side is $2 cos(pi/3)=1$.]
    ]

    #block(breakable: false)[
      #solution([6.6])[The factors are $(2 sin x-1)(sin x-1)$. Height $1/2$ occurs twice, at $pi/6$ and $5 pi/6$. Height 1 occurs only at the top, $pi/2$.]
    ]

    #block(breakable: false)[
      #solution([6.7])[Factoring gives $cos x(2 sin x+1)=0$. The angles are $pi/2,7 pi/6,3 pi/2,11 pi/6$. Dividing by cosine would lose $pi/2$ and $3 pi/2$.]
    ]

    #block(breakable: false)[
      #solution([6.8])[Squaring gives a true identity but loses the sign condition. The left side is $abs(cos x)$, equal to $-cos x$ precisely when $cos x<=0$. The solution is the closed interval $[pi/2,3 pi/2]$, including both zeros.]
    ]

    #block(breakable: false)[
      #solution([6.9])[The phases are $pi/6+2k pi$ and $5 pi/6+2k pi$. The times are $1+12k$ and $5+12k$ seconds. The full list is 1, 5, 13, 17, 25 and 29. The second family is on the descending part of each cycle, leaving 5, 17 and 29 seconds.]
    ]

    #block(breakable: false)[
      #solution([6.10])[Let $a=arcsin(0.6)$. The times are $6a/pi approx 1.23$ s and $6(pi-a)/pi approx 4.77$ s. The first is on the rising branch and the second on the falling branch. Using the exact second time, $30 sin(pi-a+pi/60) approx 16.72$ m, below 18 m. Thus $t approx 4.77$ s.]
    ]

    #block(breakable: false)[
      #solution([7.1])[The angle sum gives $C=30 degree$. Since $c/(sin C)=24$, the sides are $a=24 sin 110 degree approx 22.55$ cm and $b=24 sin 40 degree approx 15.43$ cm. The angles decrease in the order A, B, C and the sides in the order $a,b,c$.]
    ]

    #block(breakable: false)[
      #solution([7.2])[The altitude is $14 sin 30 degree=7$ cm. The counts are 0, 1, 2 and 1. For $a=10$, $sin B=7/10$, so $B approx 44.4 degree$ or $135.6 degree$. Both leave a positive third angle.]
    ]

    #block(breakable: false)[
      #solution([7.3])[The squared distance is $81+144-216 cos 60 degree=117$, giving $3 sqrt(13)$ km. The area is $9 times 12 times sin 60 degree/2=27 sqrt(3)$ square kilometres.]
    ]

    #block(breakable: false)[
      #solution([7.4])[The cosine of the largest angle is $(169+196-225)/(2 times 13 times 14)=5/13$. The angle is about $67.4 degree$. With $s=21$, the area is $sqrt(21 times 8 times 7 times 6)=84$ square metres. The height is $168/15=11.2$ m.]
    ]

    #block(breakable: false)[
      #solution([7.5])[From $24=48 sin A$ we obtain $30 degree$ or $150 degree$. Their cosines have opposite signs, giving third sides $sqrt(208-96 sqrt(3))$ cm and $sqrt(208+96 sqrt(3))$ cm respectively. Supplementary angles have equal sines.]
    ]

    #block(breakable: false)[
      #solution([7.6])[The legs give $(10,0)$ and $(-5,5 sqrt(3))$ km. The sum is $(5,5 sqrt(3))$ km with magnitude $sqrt(25+75)=10$ km. The angle east of north is $30 degree$, so the bearing is $030 degree$.]
    ]

    #block(breakable: false)[
      #solution([7.7])[The required force is $(-40,-30)$ N with magnitude 50 N. It points south-west at $arctan(40/30) approx 53.1 degree$ west of south. The bearing is $233 degree$.]
    ]

    #block(breakable: false)[
      #solution([7.8])[The circumference is $6 pi$ m. Dividing by speed gives 12 s per turn, hence $1/12$ Hz. In 9 s the marker travels $9 pi/2$ m, three quarters of a turn. The endpoint radii are perpendicular, giving a chord $3 sqrt(2)$ m.]
    ]

    #block(breakable: false)[
      #solution([7.9])[The angle is $pi t/6$ and P is $(30 cos theta,30 sin theta)$. The cosine rule gives $30^2+50^2-2 times 30 times 50 cos theta$. In the second half-turn the interior angle is $2 pi-theta$ with the same cosine. At collinear positions the coordinate distance formula still gives the stated expression, as it does on every subsequent turn.]
    ]

    #block(breakable: false)[
      #solution([7.10])[Cosine is 1 at 0 s and $-1$ at 6 s, giving 20 m and 80 m respectively. The minima repeat every 12 s with no earlier repetition. A sinusoid with these extremes and timing would cross 50 m at 3 s. Instead $d(3)=sqrt(3400)=10 sqrt(34)$ m. The squared distance is sinusoidal but the distance is not.

        #scale(x:59%,y:59%,reflow:true)[#g4.plot(0,12,10,90,((0,[0]),(3,[3]),(6,[6]),(9,[9]),(12,[12])),(20,50,80),((0,12,t=>calc.sqrt(3400 - 3000*g4.cs(g4.halfturn*t/6)),g4.ink),),guide:50,axis:[$t$])]
        Distance in metres against time in seconds. The dashed line marks 50 m.]
    ]

    #block(breakable: false)[
      #solution([7.11])[Squaring gives $1900=3400-3000 cos theta$, so $cos theta=1/2$. The angles $pi/3$ and $5 pi/3$ give 2 s and 10 s. Each area is $30 times 50 times sqrt(3)/4=375 sqrt(3)$ square metres. Reflection across OQ preserves the base and perpendicular height.]
    ]

    #block(breakable: false)[
      #solution([7.12])[The perpendicular height is $30 abs(sin(pi t/6))$, so $K(t)=750 abs(sin(pi t/6))$ square metres. The maximum 750 occurs at 3 and 9 seconds. The absolute sine repeats after a half-turn, giving a period of 6 seconds, half the distance period.

        #scale(x:59%,y:59%,reflow:true)[#g4.plot(0,12,0,800,((0,[0]),(3,[3]),(6,[6]),(9,[9]),(12,[12])),(0,375,750),((0,12,t=>750*calc.abs(g4.sn(g4.halfturn*t/6)),g4.ink),),axis:[$t$])]
        Area in square metres against time in seconds. At 6 s the distance is greatest but the three points are collinear, so the area is zero.]
    ]
  ]
]
