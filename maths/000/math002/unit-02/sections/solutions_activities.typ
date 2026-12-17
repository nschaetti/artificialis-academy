#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #block(breakable: false)[
      #solution([1.1])[Q and R belong to both inward-facing rays. Their overlap is the whole segment $overline(Q R)$. From Q, R and S indicate the same direction, so the two new rays coincide all the way from Q onwards.]
    ]

    #block(breakable: false)[
      #solution([1.2])[The contact points are collinear, so a board can rotate about their line without losing contact. Move the middle support away from the line through the outer two. The three non-collinear contact points now determine one plane.]
    ]

    #block(breakable: false)[
      #solution([1.3])[Convert PR to 125 cm. If Q and R are on the same side of P, Q lies between P and R and $Q R=125-80=45$ cm. On opposite sides, P lies between them and $Q R=125+80=205$ cm. Knowing the order removes the ambiguity.]
    ]

    #block(breakable: false)[
      #solution([1.4])[The halves measure 36 mm. Bisecting the left half gives pieces of 18, 18 and 36 mm in order. Changing the opening between centres would remove the guarantee that each intersection is equally far from both endpoints.]
    ]

    #block(breakable: false)[
      #solution([1.5])[Each of 12 equal steps is $360 degree/12=30 degree$. Eight steps clockwise give $240 degree$. The smaller angle measures $120 degree$. The vertex is the centre of the clock.]
    ]

    #block(breakable: false)[
      #solution([1.6])[Start from the zero at the left end of the scale. The reflex angle is $325 degree$. The extension points right, leaving $180 degree-35 degree=145 degree$, an obtuse angle.]
    ]

    #block(breakable: false)[
      #solution([1.7])[We have $3x=90 degree$, giving $30 degree$ and $60 degree$. They can be drawn anywhere. When adjacent they make a right angle, since their sum is 90 degrees.]
    ]

    #block(breakable: false)[
      #solution([1.8])[The adjacent pair forms a straight angle. If equal, each measures $180 degree/2=90 degree$. Their opposite angles are equal to them, so all four are right angles.]
    ]

    #block(breakable: false)[
      #solution([1.9])[Nine parts make $360 degree$, so each part is $40 degree$. The angles are $80 degree$, $120 degree$ and $160 degree$. None is a straight angle, so no two rays are opposite.]
    ]

    #block(breakable: false)[
      #solution([1.10])[The two perpendiculars have the same direction and are parallel. Tilting one changes the direction, so the extended lines meet. On a short sheet their separation may appear constant to the eye.]
    ]

    #block(breakable: false)[
      #solution([1.11])[The pairs are 1 and 5, 2 and 6, 3 and 7, 4 and 8. At the upper crossing, angle 4 equals angle 2 and angles 1 and 3 are supplementary to it. Without further information the lower crossing is undetermined.]
    ]

    #block(breakable: false)[
      #solution([1.12])[The crosspiece is a transversal. Corresponding angles are equal, so the second angle must also be $90 degree$. Unequal exact corresponding angles rule out parallel edges. With physical measurements, check the accuracy of the instrument before altering the boards.]
    ]
  ]
]
