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
  ]
]
