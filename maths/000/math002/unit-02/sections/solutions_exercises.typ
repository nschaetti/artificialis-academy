#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #block(breakable: false)[
      #solution([1.1])[The first pair covers the segment AC in common, including its endpoints. The second pair points in opposite directions from B, so only B is shared. Any two of the three distinct points determine the line.]
    ]

    #block(breakable: false)[
      #solution([1.2])[The point has dimension 0, the line 1 and the plane 2. Platform design requires the station's extent, track widths and clearances. The point and line discard those dimensions.]
    ]

    #block(breakable: false)[
      #solution([1.3])[In centimetres the lengths are 240, 35 and 45. Thus $B C=240-35-45=160$ cm. Half of BC is 80 cm, so the midpoint is $35+80=115$ cm from A.]
    ]

    #block(breakable: false)[
      #solution([1.4])[Bisect PQ with equal-radius arcs centred at P and Q using a radius above 48 mm. Join their two intersections. Repeat on each 48 mm half using a radius above 24 mm. The division points are 24, 48 and 72 mm from P. The bisector also contains points off PQ. Only the crossing with PQ is the midpoint.]
    ]

    #block(breakable: false)[
      #solution([1.5])[The turn is $3/8 times 360 degree=135 degree$, an obtuse angle. Continuing clockwise requires $225 degree$, a reflex angle. Reversing direction requires only $135 degree$ anticlockwise.]
    ]

    #block(breakable: false)[
      #solution([1.6])[Let the angle measure $x$ degrees. Then $180-x=3(90-x)$, so $2x=90$ and $x=45$. The complement is $45 degree$ and the supplement $135 degree$. The angle is acute, the sums are 90 and 180 degrees, and $135=3 times 45$.]
    ]

    #block(breakable: false)[
      #solution([1.7])[The pair gives $6x+30=180$, hence $x=25$. The angles are $110 degree$ and $70 degree$, each twice by vertical opposition. Bisection gives the cyclic list 55, 55, 70, 110, 70 in degrees. The total is 360 degrees.]
    ]

    #block(breakable: false)[
      #solution([1.8])[Alternate interior angles are equal, so $2x+5=3x-20$ gives $x=25$. Angles 2, 4, 6 and 8 are $55 degree$ by opposition and correspondence. Angles 1, 3, 5 and 7 are $125 degree$. Angle 5 forms a straight angle with 6. Alternatively it is an interior angle on the same side as 4, so their sum is $180 degree$.]
    ]

    #block(breakable: false)[
      #solution([1.9])[Both midpoints are 2.4 m along the same direction from the starting line. Sliding AD by 2.4 m along the edges takes A to M and D to N. The slide preserves length and direction. Thus MN is perpendicular to the first edge and has length 1.6 m.]
    ]

    #block(breakable: false)[
      #solution([1.10])[Convert to centimetres. The drawing measures $480/40=12$ cm by $160/40=4$ cm. Bisect each long side with equal-radius arcs to locate M and N at 6 cm from AD. The next crosspiece is $80/40=2$ cm farther along. It is $12-6-2=4$ cm from BC on paper, representing 160 cm or 1.6 m on the deck.]
    ]

    #block(breakable: false)[
      #solution([2.1])[The sum gives $6x=180 degree$, so the angles are $30 degree,30 degree,120 degree$. The triangle is obtuse. Name the equal angles B and C. Compare ABC with ACB. The angles at B and C match in reverse order and the included side BC is shared. ASA gives $A B=A C$, so the triangle is isosceles.]
    ]

    #block(breakable: false)[
      #solution([2.2])[Writing the measure at B as $x$ gives $x+(x+14)=116$, so $x=51$. The measures at A, B and C are 65, 51 and $180-116=64$ degrees. Their sum is 180 degrees.]
    ]

    #block(breakable: false)[
      #solution([2.3])[The third length must satisfy $4<x<16$. The choices are 6, 8, 10, 12 and 14 cm. The lengths 6 and 10 give isosceles triangles. For a scalene example draw a 10 cm base, then arcs of radii 6 and 8 cm from opposite endpoints. Join a crossing to both endpoints.]
    ]

    #block(breakable: false)[
      #solution([2.4])[SAS applies since the angles lie between the given sides. The order is ABC and DEF, so BCA matches EFD. A and D are not the included angles. The two possible crossings in Example 2.7 give a counterexample with lengths 8 and 5 and an angle of 30 degrees.]
    ]

    #block(breakable: false)[
      #solution([2.5])[AA applies by the common angle at A and corresponding angles at D and B. The factor from ADE to ABC is $10/6=5/3$. Thus $A C=9 times 5/3=15$ cm and $E C=15-9=6$ cm. Also $B C=7.2 times 5/3=12$ cm.]
    ]

    #block(breakable: false)[
      #solution([2.6])[Match the sorted lengths. The ratios are $9/6=12/8=15/10=1.5$, so the triangles are similar by SSS and have different sizes. Directly, $9^2+12^2=225=15^2$. Alternatively, $6^2+8^2=10^2$ establishes a right angle in the first triangle, which similarity preserves.]
    ]

    #block(breakable: false)[
      #solution([2.7])[The height is $sqrt(65^2-56^2)=sqrt(1089)=33$ cm. The drawing has diagonal 13 cm, width 11.2 cm and height 6.6 cm. The check is $11.2^2+6.6^2=125.44+43.56=169=13^2$.]
    ]

    #block(breakable: false)[
      #solution([2.8])[The shadows give a scale factor of $18/0.75=24$ by AA. The tower is $1.2 times 24=28.8$ m tall. The distance is $sqrt(28.8^2+18^2)=sqrt(1153.44) approx 34.0$ m.]
    ]

    #block(breakable: false)[
      #solution([2.9])[Triangles ABD and ACD have three matching sides, including AD. SSS gives $angle B A D=angle C A D$. Now ABM and ACM have equal sides AB and AC, common AM and equal included angles. SAS gives $B M=M C=4$ cm and equal adjacent angles at M, each right. Pythagoras gives $A M=sqrt(25-16)=3$ cm and similarly $D M=3$ cm. Thus AD is 6 cm. Joining the two arc crossings produces the perpendicular bisector, as in Section 1.]
    ]

    #block(breakable: false)[
      #solution([2.10])[The midpoint remains 4 cm from either end. Both triangles have the same unique base of length 8 cm, but the equal sides change from 5 to 6 cm. No common scale factor works. The new distance is $2 sqrt(6^2-4^2)=4 sqrt(5)$ cm. At radius 4 cm the circles just touch at M, so there are no longer two distinct crossings.]
    ]
  ]
]
