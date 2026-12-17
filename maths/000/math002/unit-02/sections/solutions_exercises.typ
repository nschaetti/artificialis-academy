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
  ]
]
