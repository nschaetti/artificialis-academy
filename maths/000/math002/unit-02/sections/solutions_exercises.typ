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

    #block(breakable: false)[
      #solution([3.1])[The diagonals from A are AC, AD and AE. Counting three at each of six vertices counts each twice, giving $6 times 3/2=9$. The three from A alone divide the hexagon into four triangles. The complete set includes diagonals crossing those cuts.]
    ]

    #block(breakable: false)[
      #solution([3.2])[(a) Yes. Four equal sides give two pairs of equal adjacent sides. (b) No. A trapezium with exactly one parallel pair fails the second parallel condition. (c) Yes. The four equal angles share $360 degree$, making each a right angle, and the four sides are equal.]
    ]

    #block(breakable: false)[
      #solution([3.3])[The known sum is $515 degree$, leaving $720 degree-515 degree=205 degree$. This reflex corner makes the shape concave. Yes. Cut a regular hexagon along the segment joining the midpoints of two opposite sides. Slide the halves apart perpendicular to the cut and insert a rectangle. Only the two cut sides grow longer. All angles stay at $120 degree$. See the comparison in the summary.]
    ]

    #block(breakable: false)[
      #solution([3.4])[There are $360/18=20$ sides. Each interior angle measures $162 degree$. The fan has 18 triangles. The two totals are $18 times 180 degree=3240 degree$ and $20 times 162 degree=3240 degree$.]
    ]

    #block(breakable: false)[
      #solution([3.5])[The perimeter is $2(14+10)=48$ cm. The heights are $112/14=8$ cm and $112/10=11.2$ cm. The triangle has the same 14 cm base and 8 cm height, so it covers 56 square centimetres.]
    ]

    #block(breakable: false)[
      #solution([3.6])[The two right triangles have equal hypotenuses and the same height, so their horizontal legs are equal by Pythagoras. Each has length $(16-10)/2=3$ cm. The height is $sqrt(5^2-3^2)=4$ cm. The perimeter is $16+10+5+5=36$ cm and the area is $(16+10) times 4/2=52$ square centimetres.]
    ]

    #block(breakable: false)[
      #solution([3.7])[The side is 13 cm and one half-diagonal is 5 cm. The other half is $sqrt(13^2-5^2)=12$ cm. The full diagonal is 24 cm. The area is $10 times 24/2=120$ square centimetres, so the height is $120/13 approx 9.23$ cm.]
    ]

    #block(breakable: false)[
      #solution([3.8])[One plan centimetre represents one metre. The rectangle covers $8 times 6=48$ square metres, the triangle $6 times 4/2=12$ and the bed $2^2=4$. Paving covers $48+12-4=56$ square metres. Each sloped edge is $sqrt(3^2+4^2)=5$ m. The outside measures $8+5+5+8+6=32$ m. The bed adds 8 m. The join lies inside the paved region.]
    ]

    #block(breakable: false)[
      #solution([3.9])[The requirement is $56 times 1.07=59.92$ square metres. Dividing by 2.5 gives 23.968, so 24 packs cover 60 square metres, leaving 0.08 square metres. Early rounding happens to work here. A target of 60.1 square metres would round down to 60 and leave a shortage.]
    ]

    #block(breakable: false)[
      #solution([3.10])[The area factor is $126/56=2.25$, so the length factor is $sqrt(2.25)=1.5$. The total edging is $1.5(32+8)=60$ m. The original 8 m length becomes 12 m. At $1:200$, 1200 cm is drawn as 6 cm.]
    ]

    #block(breakable: false)[
      #solution([4.1])[O is equally far from A and B, so it lies on the perpendicular bisector of AB. Thus $A M=12$ cm. In OMA, $O M=sqrt(13^2-12^2)=5$ cm. Extend OM through M to the circle. The remaining distance is $13-5=8$ cm. Any other route from O via M to the circle has length at least 13 cm by the triangle inequality.]
    ]

    #block(breakable: false)[
      #solution([4.2])[Each turn covers $0.68 pi$ m. The distance is $170 pi$ m, about 534 m. The required turn count is $1000/(0.68 pi) approx 468.1$, so 469 complete turns are needed to reach the target.]
    ]

    #block(breakable: false)[
      #solution([4.3])[The radii are 5 and 6.5 m. Subtract areas to get $pi(6.5^2-5^2)=17.25 pi$ square metres. Add the boundary lengths to get $2 pi(6.5+5)=23 pi$ m.]
    ]

    #block(breakable: false)[
      #solution([4.4])[The fraction is $(15 pi)/(36 pi)=5/12$, so the angle is $150 degree$. The area is $(5/12) times 324 pi=135 pi$ square centimetres. The perimeter is $36+15 pi$ cm. Dividing arc length by radius gives $5 pi/6$ radians, also $5/12$ of a full turn.]
    ]

    #block(breakable: false)[
      #solution([4.5])[The equal radii give equal base angles of $(180 degree-60 degree)/2=60 degree$. The triangle is equilateral. Its height is $sqrt(8^2-4^2)=4 sqrt(3)$ cm. The segment area is the sector minus the triangle, or $(32 pi)/3-16 sqrt(3)$ square centimetres.]
    ]

    #block(breakable: false)[
      #solution([4.6])[By the tangent right angle $P O=sqrt(24^2+7^2)=25$ cm. Thus PA is 18 cm and PB is 32 cm. Their product is $576=24^2$ in square centimetres. In general, writing $d=P O$, the product is $(d-r)(d+r)=d^2-r^2=P T^2$ by Pythagoras.]
    ]

    #block(breakable: false)[
      #solution([4.7])[ABC is $90 degree$ because AC is a diameter. In triangle ABC the remaining angle BCA is $180 degree-90 degree-55 degree=35 degree$. BDC and BAC subtend the same arc BC from the same side, so BDC is $55 degree$. The central angle BOC is twice this, or $110 degree$.]
    ]

    #block(breakable: false)[
      #solution([4.8])[Opposite angles give $angle B C D=76 degree$ and $angle C D A=107 degree$. The exterior angle is $180 degree-76 degree=104 degree$. Both DCE and the angle at A are supplementary to the same interior angle at C.]
    ]

    #block(breakable: false)[
      #solution([4.9])[Bisect OP to find the second centre and use radius 3.5 cm. At either intersection T, angle OTP is right because T lies on the circle with diameter OP. Thus PT is perpendicular to the first radius OT and is tangent. Both lengths are $sqrt(7^2-3^2)=2 sqrt(10)$ cm.

        #import "geometry.typ": diagram, accent
        #diagram(39,width:64,(edge,mark,dot,arrow,arc,polar)=>{
          let o=(16,19)
          let p=(51,19)
          arc(o,15,0,360,c:rgb("#21644b"))
          arc((33.5,19),17.5,0,360)
          edge(o,p,dashed:true)
          dot(o)
          dot(p)
          for s in (-1,1) {
            let t=(16+45/7,19+s*15*calc.sqrt(40)/7)
            dot(t)
            edge(o,t)
            edge(p,t)
            mark((t.first() - 2,t.last()+s*4),if s < 0 {[T]} else {[U]})
          }
          mark((12,19),[O])
          mark((55,19),[P])
        })
      ]
    ]

    #block(breakable: false)[
      #solution([4.10])[Subtract the smaller sector from the larger. The area is $pi(30^2-8^2)/3=(836 pi)/3$ square centimetres. Add both arcs and two straight edges to get $2 pi(30+8)/3+2(30-8)= (76 pi)/3+44$ cm. The full blade cleared $300 pi$ square centimetres, so the uncleared inner sector accounts for $(64 pi)/3$ square centimetres.]
    ]

    #block(breakable: false)[
      #solution([5.1])[The other corners are $(-5,-4)$ and $(3,2)$. The spans are 8 and 6, so the diagonal is $sqrt(64+36)=10$. Both diagonals have midpoint $(-1,-1)$. The rectangle is $-5<=x<=3$ and $-4<=y<=2$.]
    ]

    #block(breakable: false)[
      #solution([5.2])[The change from A to the midpoint is $(6,-4)$. Repeating it gives $B=(8,-7)$. The slope is $-2/3$, so $y-1=-2/3 (x+4)$ or $2x+3y+5=0$. Substituting $(5,-5)$ gives zero and its horizontal coordinate lies between $-4$ and 8, so the point lies on the segment.]
    ]

    #block(breakable: false)[
      #solution([5.3])[The original slope is $3/4$. The parallel is $3x-4y=-14$. The perpendicular has slope $-4/3$, giving $4x+3y=23$. For the vertical reference line, the parallel is $x=2$ and the perpendicular is $y=5$. A vertical slope is undefined.]
    ]

    #block(breakable: false)[
      #solution([5.4])[Adding the first pair gives $3x=9$, so the crossing is $(3,1)$. Doubling the original equation gives $4x+2y=14$, inconsistent with 15. Those lines are parallel. Tripling gives the last equation, so the lines coincide.]
    ]

    #block(breakable: false)[
      #solution([5.5])[The midpoint is $(1,5)$ and the diameter is $sqrt(8^2+6^2)=10$. The circle is $(x-1)^2+(y-5)^2=25$. At P the sum is $16+9=25$. Also PA is horizontal and PB vertical, so APB is a right angle. By the converse of the angle in a semicircle result, P lies on the circle with diameter AB.]
    ]

    #block(breakable: false)[
      #solution([5.6])[Adding 9 and 4 to the rearranged equation gives $(x+3)^2+(y-2)^2=25$. At $y=0$, $(x+3)^2=21$, giving $(-3 plus.minus sqrt(21),0)$. At $x=0$, $(y-2)^2=16$, giving $(0,6)$ and $(0,-2)$.]
    ]

    #block(breakable: false)[
      #solution([5.7])[The radius is $sqrt(3^2+4^2)=5$. CT has slope $4/3$, so the tangent satisfies $y-2=-3/4 (x-4)$, or $3x+4y=20$. Substituting $y=5-3x/4$ gives $16(x-1)^2+(28-3x)^2=400$. This reduces to $25(x-4)^2=0$, giving only $(4,2)$.]
    ]

    #block(breakable: false)[
      #solution([5.8])[Equating $(x+3)^2+y^2$ and $(x-3)^2+y^2$ gives $12x=0$. Setting $x=0$ leaves $9+y^2=25$, so the two points are $(0,4)$ and $(0,-4)$. Only $(0,4)$ lies on the water side. Draw both circles with radius 5 and centres U and V.

        #import "../../unit-01/sections/section02/graph.typ": graph
        #graph((-8,8,4),(-6,6,2),[$x$],[$y$],width:48mm,height:36mm,(path,dot,label)=>{
          for h in (-3,3) {
            path(range(181).map(i=>(h+5*calc.cos(i*2deg),5*calc.sin(i*2deg))))
            dot(h,0)
          }
          dot(0,4)
          dot(0,-4)
        })
      ]
    ]

    #block(breakable: false)[
      #solution([5.9])[The bisector remains $x=0$. Now $y^2=r^2-9$. For $r>3$ there are two points, one with positive height. For $r=3$ the circles touch at the origin on the shore. For $0<r<3$ there are no real solutions. A point strictly over water requires $r>3$.]
    ]

    #block(breakable: false)[
      #solution([5.10])[Equate $sqrt((x+3)^2+y^2)$ and $abs(y+4)$. Squaring gives $(x+3)^2=8y+16$, hence $y=(x+3)^2/8-2$. This upward-opening parabola has vertex $(-3,-2)$. The condition $y>0$ requires $abs(x+3)>4$, so $x< -7$ or $x>1$. Both original distances are non-negative, making the squaring reversible.

        #import "../../unit-01/sections/section02/graph.typ": graph
        #graph((-10,4,2),(-5,5,1),[$x$],[$y$],width:49mm,height:35mm,(path,dot,label)=>{
          path(range(-100,41).map(i=>(i/10,calc.pow(i/10+3,2)/8 - 2)))
          path(((-10,-4),(4,-4)),dashed:true)
          dot(-3,0)
          dot(-3,-2)
          dot(-7,0)
          dot(1,0)
          label(-3,0,[U],offset:(0mm,-3mm))
        })
      ]
    ]

    #block(breakable: false)[
      #solution([6.1])[The leg vectors are $(6,3)$ and $(4,-3)$. They add to $(10,0)$ with magnitude 10. The route length is $sqrt(45)+sqrt(25)=3 sqrt(5)+5 approx 11.71$ units, longer than the direct displacement.]
    ]

    #block(breakable: false)[
      #solution([6.2])[The combination is $(6,-9)-(-8,2)=(14,-11)$ with magnitude $sqrt(317)$. For a horizontal vector $-3+k=0$, giving $k=3$. The result $(-10,0)$ points left.]
    ]

    #block(breakable: false)[
      #solution([6.3])[The displacement AB is $(12,-9)$. Adding $(4,-3)$ to A gives $(2,4)$. Subtracting $(4,-3)$ from B gives $(6,1)$. These are the two different trisection points because the starting ends differ.]
    ]

    #block(breakable: false)[
      #solution([6.4])[The midpoint is $(1,4)$ and the joining slope is 1. The perpendicular bisector is $y=-x+5$. The perpendicular from O has equation $y=x$ and meets the mirror at $(2.5,2.5)$. Doubling this displacement gives $(5,5)$. The midpoint has coordinates summing to 5 as required.]
    ]

    #block(breakable: false)[
      #solution([6.5])[The relative vector $(4,-3)$ becomes $(3,4)$ and then $(-4,3)$. Adding the centre gives $(5,6)$ and then $(-2,5)$. The midpoint of $(6,-1)$ and $(-2,5)$ is $(2,2)$.]
    ]

    #block(breakable: false)[
      #solution([6.6])[One vertex step is $45 degree$ and exchanges the colours. Two steps give $90 degree$, so the coloured design has order 4. Without colour a single step works, giving $45 degree$ and order 8.]
    ]

    #block(breakable: false)[
      #solution([6.7])[The change $(6,4)$ equals twice the original displacement from the centre, so that displacement was $(3,2)$. The centre is $(2,1)-(3,2)=(-1,-1)$. The second point is 5 units above it, giving image $(-1,14)$. The new area is $3^2 times 12=108$ square metres.]
    ]

    #block(breakable: false)[
      #solution([6.8])[The first rule is $(y+3,x-1)$, giving $(4,0),(4,3),(6,0)$. The second is $(y-1,x+3)$, giving $(0,4),(0,7),(2,4)$. Each has one reflection, so both are clockwise. The translation from the first to the second is $(-4,4)$. The solid image below is the first.

        #import "../../unit-01/sections/section02/graph.typ": graph
        #graph((-1,7,1),(-1,8,1),[$x$],[$y$],width:40mm,height:45mm,(path,dot,label)=>{
          path(((4,0),(4,3),(6,0),(4,0)))
          path(((0,4),(0,7)),dashed:true)
          path(((0,7),(2,4)),dashed:true)
          path(((2,4),(0,4)),dashed:true)
        })
      ]
    ]

    #block(breakable: false)[
      #solution([6.9])[The rule is $(2y+6,2x-2)$. To undo it, halve both coordinates, subtract $(3,-1)$, then swap. The inverse sends $(u,v)$ to $(v/2+1,u/2-3)$. The registration mark came from $(4,2)$.]
    ]

    #block(breakable: false)[
      #solution([6.10])[The lengths agree with doubling the original. However, the single reflection in Exercise 6.9 made the order clockwise. Positive scaling, translations and rotations all preserve that order. A further reflection, for instance in the vertical axis, restores anticlockwise order while preserving the lengths.]
    ]

    #block(breakable: false)[
      #solution([7.1])[Fix $y=5$ and combine the two extreme values of each remaining coordinate. The corners are $(-2,5,0)$, $(4,5,0)$, $(4,5,3)$ and $(-2,5,3)$. The common edge consists of $(-2,5,z)$ with $0<=z<=3$.]
    ]

    #block(breakable: false)[
      #solution([7.2])[With $n$ base edges the prism has $3n=18$, so it is hexagonal with 8 faces and 12 vertices. A pyramid has $2n$ edges, so a nine-sided base gives 18 edges as well.]
    ]

    #block(breakable: false)[
      #solution([7.3])[From $15 pi r^2=375 pi$ we get $r=5$ cm. The net contains two discs of radius 5 cm and a rectangle $10 pi$ cm by 15 cm. Their area is $50 pi+150 pi=200 pi$ square centimetres.]
    ]

    #block(breakable: false)[
      #solution([7.4])[The half-side is 6 cm. The height is $sqrt(10^2-6^2)=8$ cm. The area is $144+4 times 12 times 10/2=384$ square centimetres. The volume is $144 times 8/3=384$ cubic centimetres. The numerical agreement does not make the quantities interchangeable.]
    ]

    #block(breakable: false)[
      #solution([7.5])[The common disc is internal. The cylinder wall, bottom and curved cap contribute $42 pi+9 pi+18 pi=69 pi$ square centimetres. The volumes add to $63 pi+18 pi=81 pi$ cubic centimetres.]
    ]

    #block(breakable: false)[
      #solution([7.6])[The small cone has scale factor $6/18=1/3$ and volume fraction $1/27$. The original volume is $pi times 36 times 18/3=216 pi$ cubic centimetres. Subtract $8 pi$ to leave $208 pi$ cubic centimetres.]
    ]

    #block(breakable: false)[
      #solution([7.7])[The displacement is $(4,-4,7)$ m and the distance is $sqrt(16+16+49)=9$ m. The broken route measures $7+sqrt(32)$ m, an excess of $4 sqrt(2)-2 approx 3.66$ m.]
    ]

    #block(breakable: false)[
      #solution([7.8])[Set $O P=17$ dm. Then $h^2=17^2-6^2-8^2=189$, so $h=3 sqrt(21) approx 13.75$ dm. The volume is $48h=144 sqrt(21) approx 659.9$ litres.]
    ]

    #block(breakable: false)[
      #solution([7.9])[The closed area is $2 times 48+28h=96+84 sqrt(21)$ square decimetres. Divide by 100 to get about $4.809$ square metres. With waste, $1.10(96+84 sqrt(21))/100 approx 5.29$ square metres, so 5 is insufficient.]
    ]

    #block(breakable: false)[
      #solution([7.10])[The linear factor is $sqrt(0.64)=0.8$. The volume fraction is $0.8^3=0.512$, or 51.2%. Its longest diagonal measures $0.8 times 17=13.6$ dm. No two points of the case are farther apart, so the pole cannot fit.]
    ]
  ]
]
