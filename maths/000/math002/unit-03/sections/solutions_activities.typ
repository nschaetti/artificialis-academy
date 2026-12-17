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
  ]
]
