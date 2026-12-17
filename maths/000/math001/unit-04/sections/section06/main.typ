#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Inequalities and Intervals]

  // Coordinates are in units of one tick. A missing endpoint means a ray.
  #let axis(lo, hi, spans, marks, label: none) = {
    let ink = rgb("#146b54")
    let step = 188pt / (hi - lo)
    let pos(x) = 16pt + (x - lo) * step
    grid(columns: (220pt, 96pt), align: center + horizon,
      box(width: 220pt, height: 36pt)[
        #place(top+left, dx: 4pt, dy: 12pt, line(length: 212pt, stroke: 0.65pt + gray))
        #for n in range(lo, hi+1) {
          place(top+left, dx: pos(n), dy: 9pt, line(end: (0pt,6pt), stroke: 0.65pt + gray))
          place(top+left, dx: pos(n) - 10pt, dy: 20pt, box(width:20pt, align(center,text(size:8pt,str(n)))))
        }
        #for (a,b) in spans {
          let l = if a == none {4pt} else {pos(a)}
          let r = if b == none {216pt} else {pos(b)}
          place(top+left, dx:l, dy:12pt, line(length:r - l, stroke:2.2pt + ink))
          for (v,x,d) in ((a,l,1),(b,r,-1)) {
            if v == none {
              for h in (-4pt,4pt) {
                place(top+left,dx:x,dy:12pt,line(end:(6pt*d,h),stroke:1.8pt + ink))
              }
            }
          }
        }
        #for (x,closed) in marks {
          place(top+left, dx:pos(x) - 3.5pt, dy:8.5pt, circle(radius:3.5pt,fill:if closed {ink} else {white},stroke:1.4pt + ink))
        }
      ], label)
  }

  The gardener has twenty metres of edging. Last time, a width of three metres gave exactly $21$ square metres of lawn. A width of five gave $25$. Now the instruction is to provide *at least* $21$ square metres. Would you accept both plans? Would your answer change if the instruction read *more than* $21$ square metres?

  A single word changes what happens at the boundary. In this section we shall learn to describe every acceptable width, including the ones between marks on a tape measure. Unless a problem specifies otherwise, we work with real numbers.

  #h2[Understanding inequalities]

  #block(breakable: false)[
    #definition("Strict and non-strict inequalities")[The statements $a<b$ and $a>b$ mean that $a$ is less than or greater than $b$, respectively. These are *strict* comparisons. The *non-strict* comparisons $a<=b$ and $a>=b$ also allow equality. Read $a<=b$ as “$a$ is at most $b$” and $a>=b$ as “$a$ is at least $b$”.]
  ]

  #block(breakable: false)[
    #example("6.1", title: "Where one word matters", solution: [
      The first instruction gives $A>=21$, which accepts both $21$ and $25$. The second gives $A>21$. It accepts $25$ but excludes $21$ itself.
    ])[Write the two instructions for the gardener using the area $A$ in square metres. Test the two plans.]
  ]

  #block(breakable: false)[
    #activity([6.1])[A parcel may weigh no more than $2$ kg. A surcharge applies to parcels over $1.5$ kg. Write each condition for a mass $m$ in kilograms. What happens at each boundary?]
  ]

  On a number line, values increase from left to right. Read $a<b$ as “$a$ lies to the left of $b$”. Reading the same comparison from the other end gives $b>a$.

  #block(breakable: false)[
    #example("6.2", title: "Comparing negative readings", solution: [
      The dawn reading lies four units to the left of the noon reading. Thus $-6 < -2$ and $-2 > -6$. The lower reading is further from zero, at a distance of six units.
    ])[At dawn a thermometer reads $-6$ degrees and at noon it reads $-2$ degrees. Write the comparison in two ways. Which reading is further from zero?]
  ]

  #block(breakable: false)[
    #activity([6.2])[Order $-0.8$, $-1.2$ and $0.2$ from smallest to largest. Which are greater than $-1$?]
  ]

  #block(breakable: false)[
    #definition("Solution set")[An inequality containing a variable becomes a true or false statement when a permitted value is substituted. Its *solution set* consists of all permitted values that make it true.]
  ]

  #block(breakable: false)[
    #example("6.3", title: "Testing both sides", solution: [
      The comparisons are $4<=6$, $7<=7$ and $10<=8$. The first two are true and the third is false. The tests establish membership for these three numbers only. For example, we have yet to consider $1.9$.
    ])[Test $x=1,2,3$ in $3x+1<=x+5$. What can you conclude from these tests?]
  ]

  #block(breakable: false)[
    #activity([6.3])[Test $x=-1,0,1$ in $4-x>2x+4$. Which value gives equality? Is it a solution?]
  ]

  #block(breakable: false)[
    #example("6.4", title: "Does the answer depend on the domain?", solution: [
      The chain means both $4<w$ and $w<5$. A width of $4.5$ cm works, as do infinitely many others. There is no whole number strictly between four and five.
    ])[A shelving gap has width $w$ centimetres with $4<w<5$. Could $w$ be a real number? Could it be a whole number?]
  ]

  #block(breakable: false)[
    #activity([6.4])[Give three real numbers satisfying $2<x<=3$. Which integers satisfy it? Does a smallest real solution exist?]
  ]

  #h2[Representing solution sets]

  A list cannot display every real number between three and seven. A single stroke on a number line can. Use a filled circle for an included endpoint and an empty circle for an excluded one.

  #figure(stack(dir:ttb,spacing:3pt,axis(1,9,((3,7),),((3,true),(7,true)),label:[$3<=x<=7$]),axis(1,9,((3,7),),((3,false),(7,false)),label:[$3<x<7$]),axis(1,9,((3,7),),((3,true),(7,false)),label:[$3<=x<7$])),caption:[The same interior with three different choices at the boundaries.])

  #block(breakable: false)[
    #definition("Interval notation")[An *interval* contains every real number between any two of its members. A square bracket includes a finite endpoint. A round parenthesis excludes it. The interval $[a,b]$ is closed and $(a,b)$ is open for $a<b$. We can choose each end separately, as in $[a,b)$ or $(a,b]$.]
  ]

  #block(breakable: false)[
    #example("6.5", title: "From words to brackets", solution: [
      We need $14<=t<17$, written $[14,17)$. Someone arriving at 14:00 may enter. At 17:00 the booking has ended.
    ])[A room is available from 14:00 inclusive until 17:00 exclusive. Write the interval for the time $t$ in hours after midnight.]
  ]

  #block(breakable: false)[
    #activity([6.5])[A cut piece must be longer than $9.8$ cm and no longer than $10.2$ cm. Give the interval and draw it on a number line.]
  ]

  A bounded interval has both a lower and an upper bound. To show that a set continues indefinitely, draw an arrow. The symbols $-infinity$ and $infinity$ indicate directions without a finite end. Always use a round parenthesis there, since infinity is never a real endpoint.

  #figure(stack(dir:ttb,spacing:3pt,axis(-4,4,((none,-1),),((-1,true),),label:[$(-infinity,-1]$]),axis(-4,4,((2,none),),((2,false),),label:[$(2,infinity)$])),caption:[The arrow tells us which way the interval continues beyond the drawing.])

  #block(breakable: false)[
    #example("6.6", title: "Following the arrow", solution: [
      The first is $(-infinity,-1]$ with largest value $-1$. The second is $(2,infinity)$ and has no largest value. Adding one to any member gives a larger member.
    ])[Write $x<=-1$ and $2<x$ in interval notation. Is there a largest number in either set?]
  ]

  #block(breakable: false)[
    #activity([6.6])[Describe $[-3,infinity)$ in words and as an inequality. Does it have a least member? What if the bracket at $-3$ changes to a parenthesis?]
  ]

  #block(breakable: false)[
    #example("6.7", title: "One point or none?", solution: [
      The only value in the first set is two, written $[2,2]$ or ${2}$. The second asks for a number greater than two and at most two. It gives the *empty set* $emptyset$.
    ])[Describe the sets given by $2<=x<=2$ and $2<x<=2$.]
  ]

  #block(breakable: false)[
    #activity([6.7])[Compare $-1<=x<=-1$ with $-1<=x< -1$. Does zero belong to either set?]
  ]

  #block(breakable: false)[
    #example("6.8", title: "Reading an interval in context", solution: [
      Read $in$ as “belongs to”. The load may be any mass from zero through $480$ kg, including $479.5$ kg. The empty lift accounts for zero.
    ])[A lift carries a load $m$ in kilograms, with $m in [0,480]$. What does the symbol $in$ tell us? Is $479.5$ permitted?]
  ]

  #block(breakable: false)[
    #activity([6.8])[A box holds a whole number $n$ of bottles with $n in [0,4)$. List its possible contents. Would a continuous shaded segment alone show the restriction?]
  ]

  #h2[Transforming inequalities]

  Testing numbers helps us understand a question. To find the entire solution set, we need steps that work in both directions.

  #block(breakable: false)[
    #definition("Equivalent inequalities")[Two inequalities are *equivalent* on a given domain if exactly the same values satisfy them. A reversible step preserves the full solution set.]
  ]

  #block(breakable: false)[
    #example("6.9", title: "Sliding both points", solution: [
      We get $2<7$, then $-5<0$. The gap is always five and the left point stays on the left. Adding any common amount moves both points together. Subtracting that amount undoes the move.
    ])[Start with $-2<3$. Add four to both sides, then subtract seven from both sides of the result. What stays the same?]
  ]

  #block(breakable: false)[
    #activity([6.9])[Start with $a<b$. Subtract $a$ from both sides. What does this say about $b-a$? Use it to compare $3.6$ and $3.58$.]
  ]

  #block(breakable: false)[
    #example("6.10", title: "Rescaling a gap", solution: [
      We get $120<150$. The original positive gap of $0.3$ metres becomes a positive gap of $30$ centimetres. In general, if $a<b$ and $k>0$, then $k(b-a)>0$, so $k a<k b$. Dividing by $k$ multiplies by the positive number $1/k$.
    ])[A length of $1.2$ metres is less than $1.5$ metres. Express the comparison in centimetres and explain why the direction is preserved.]
  ]

  #block(breakable: false)[
    #activity([6.10])[Start with $-8< -2$. Divide both sides by four and then multiply by six. What happens to the original gap?]
  ]

  Now imagine folding the number line at zero. The point marked two lands on minus two. The point marked five travels further to the left and lands on minus five.

  #figure(stack(dir:ttb,spacing:3pt,axis(-5,5,(),((2,true),(5,true)),label:[$2<5$]),axis(-5,5,(),((-2,true),(-5,true)),label:[$-2> -5$])),caption:[Reflection in zero reverses left and right. Follow the point two and its image minus two.])

  #block(breakable: false)[
    #example("6.11", title: "Why a negative multiplier reverses order", solution: [
      Subtract $a+b$ from both sides of $a<b$. This gives $-b< -a$, or $-a> -b$. Multiplication by positive three keeps that order. Every negative multiplier combines a reflection with a positive rescaling. Division by a negative number works the same way because its reciprocal is negative.
    ])[Explain why $a<b$ implies $-3a> -3b$ without relying on a particular pair of numbers.]
  ]

  #block(breakable: false)[
    #activity([6.11])[Use $-4<2$ to predict the order after division by $-2$. Calculate and check. Would subtracting two also reverse the comparison?]
  ]

  #block(breakable: false)[
    #definition("Order rules")[Adding or subtracting the same quantity preserves order. Multiplying or dividing both sides by a positive number preserves order. Multiplying or dividing by a negative number reverses it. The same rules apply with equality allowed because equal values remain equal.]
  ]

  #block(breakable: false)[
    #example("6.12", title: "When the multiplier might be zero", solution: [
      At $-1$ the true statement $-1<3$ becomes $1< -3$. At zero it becomes $0<0$. A negative multiplier requires reversal. Multiplication by zero destroys the information and cannot be undone. We may keep the direction in this step only if $x>0$.
    ])[A student multiplies $x<3$ by $x$ and writes $x^2<3x$. Test $x=-1$ and $x=0$. What went wrong?]
  ]

  #block(breakable: false)[
    #activity([6.12])[A student divides $x^2<=4x$ by $x$ to get $x<=4$. Test $-2$ and zero. Explain why this division is unsafe.]
  ]

  #h2[Solving linear inequalities]

  A linear inequality reduces to a comparison of expressions of the form $a x+b$. Decide which operation will isolate the unknown, then ask whether that operation reverses order. A useful check is to test the boundary and one point on either side in the original statement.

  #block(breakable: false)[
    #example("6.13", title: "One step in either direction", solution: [
      Adding four gives $x<7$, or $(-infinity,7)$. In the second, division by $-4$ gives $x> -3$, or $(-3,infinity)$. At $x=-2$ we get $8<12$, whereas $x=-4$ gives $16<12$, which is false.
    ])[Solve $x-4<3$ and $-4x<12$ separately.]
  ]

  #block(breakable: false)[
    #activity([6.13])[Solve $x+5>=2$ and $-5x>=10$ separately. Check each boundary.]
  ]

  #block(breakable: false)[
    #example("6.14", title: "Keeping a reserve", solution: [
      For $n$ banners we need $31-4n>=6$. Subtracting $31$ gives $-4n>=-25$. Dividing by $-4$ gives $n<=25/4$. Since $n$ is a non-negative integer, the maximum is six. Six leave seven metres and seven leave three.
    ])[A roll holds $31$ metres of cloth. Each banner uses four metres. At least six metres must be left. How many complete banners can be made?]
  ]

  #block(breakable: false)[
    #activity([6.14])[A tank starts with $52$ litres. Each complete cycle uses five litres. More than twelve litres must remain. Find the greatest possible number of cycles. What changes for “at least twelve”?]
  ]

  #block(breakable: false)[
    #example("6.15", title: "Unknowns on both sides", solution: [
      We require $6+0.20p<2+0.30p$. Subtract $0.20p$ and then two to obtain $4<0.10p$. Thus $p>40$. At forty pages both cost CHF 14. From forty-one whole pages onwards the first is cheaper.
    ])[Two printers quote $6+0.20p$ and $2+0.30p$ francs for $p$ pages. When is the first quote cheaper?]
  ]

  #block(breakable: false)[
    #activity([6.15])[A third printer quotes $9+0.15p$ francs. For what positive whole page counts is this quote no more expensive than the first?]
  ]

  #block(breakable: false)[
    #example("6.16", title: "Clearing fractions and brackets", solution: [
      Multiply the entire inequality by positive six. $ 2(2-x)-3(x+1)<=6 $ Expanding gives $1-5x<=6$, then $-5x<=5$. Hence $x>=-1$. In the original expression $x=-1$ gives one, $x=0$ gives $1/6$ and $x=-2$ gives $11/6$.
    ])[Solve $(2-x)/3-(x+1)/2<=1$.]
  ]

  #block(breakable: false)[
    #activity([6.16])[Solve $(x-2)/4>(1-2x)/6$. Verify the boundary in the original fractions.]
  ]

  #block(breakable: false)[
    #example("6.17", title: "When the unknown disappears", solution: [
      After subtracting $2x$, the first says $6>1$, true for every real $x$. Its solution set is $RR=(-infinity,infinity)$. The second says $6<=1$, always false. Its solution set is $emptyset$.
    ])[Solve $2(x+3)>2x+1$ and $2(x+3)<=2x+1$ separately.]
  ]

  #block(breakable: false)[
    #activity([6.17])[Compare $3(x-1)<3x-3$ with $3(x-1)<=3x-3$. Explain your answers without testing individual values.]
  ]

  #h2[Compound inequalities]

  A workshop can run only while a room is open and a tutor is available. If either of two tutors can lead the workshop, the scheduling question changes. The words *and* and *or* tell us how to combine sets.

  #block(breakable: false)[
    #definition("Intersection and union")[The *intersection* $A inter B$ consists of values in both sets. It corresponds to “and”. The *union* $A union B$ consists of values in at least one set, including values in both. It corresponds to the inclusive “or”.]
  ]

  #figure(stack(dir:ttb,spacing:2pt,axis(8,16,((9,13),),((9,true),(13,false)),label:[$A=[9,13)$]),axis(8,16,((11,15),),((11,true),(15,true)),label:[$B=[11,15]$]),axis(8,16,((11,13),),((11,true),(13,false)),label:[$A inter B$]),axis(8,16,((9,15),),((9,true),(15,true)),label:[$A union B$])),caption:[The overlap and the combined availability on the same time scale.])

  #block(breakable: false)[
    #example("6.18", title: "Finding a common time", solution: [
      Both conditions hold during $[11,13)$. The tutor is still free at 13:00 but the room has closed. The workshop may finish at 13:00 if the room is vacated by then.
    ])[The room is open during $A=[9,13)$ and the tutor is free during $B=[11,15]$. When can the workshop run? Can it include 13:00?]
  ]

  #block(breakable: false)[
    #activity([6.18])[A second room is open during $(10,14]$. When are this room and the same tutor both available? Can a session include 14:00?]
  ]

  #block(breakable: false)[
    #example("6.19", title: "Either tutor will do", solution: [
      Their union is $[9,15]$. The overlap is included once. At 13:00 the second tutor is available even though the first has left.
    ])[Suppose instead that $A$ and $B$ describe two tutors and the room is open all day. When is at least one tutor free?]
  ]

  #block(breakable: false)[
    #activity([6.19])[A tutor is free during $[8,10)$ and another during $(10,12]$. Write their union. What changes if the second can start at 10:00?]
  ]

  A chain such as $a<=u<b$ is shorthand for two comparisons joined by “and”. To keep it equivalent, apply each operation to all three parts.

  #block(breakable: false)[
    #example("6.20", title: "Reading a reversed chain", solution: [
      Subtract seven throughout to obtain $-6< -2x<=4$. Divide all three parts by $-2$ and reverse both comparisons. $ 3>x>=-2 $ Reading from the smaller end gives $-2<=x<3$, or $[-2,3)$. The endpoints yield eleven and one respectively.
    ])[Solve $1<7-2x<=11$.]
  ]

  #block(breakable: false)[
    #activity([6.20])[Solve $-4<=2-3x<8$. Write the interval and check which endpoint is included.]
  ]

  #block(breakable: false)[
    #example("6.21", title: "Two different consequences of a gap", solution: [
      The separate solutions are $x<2$ and $x>=4$. Their intersection is empty. Their union is $(-infinity,2) union [4,infinity)$. The gap $[2,4)$ satisfies neither.
    ])[Combine $2x+1<5$ and $3x>=12$ first with “and”, then with “or”.]
  ]

  #block(breakable: false)[
    #activity([6.21])[Combine $x<=3$ and $x> -1$ in both ways. Draw the two sets before combining them.]
  ]

  #h2[Absolute-value and elementary quadratic inequalities]

  Return to the garden. In Section 5 we found that a width $x$ metres gives an area of $25-(x-5)^2$ square metres. The loss compared with the largest area depends on how far the width lies from five, whichever side of five we choose.

  #block(breakable: false)[
    #definition("Absolute value as distance")[The distance between two real numbers $x$ and $a$ is $abs(x-a)$. For $r>0$, the condition $abs(x-a)<=r$ means $a-r<=x<=a+r$. For a strict distance limit, exclude both endpoints.]
  ]

  #block(breakable: false)[
    #example("6.22", title: "Staying within a tolerance", solution: [
      We need $abs(x-5)<=2$, giving $3<=x<=7$. Since the distance is non-negative, it is at most two exactly when its square is at most four. This gives $25-(x-5)^2>=21$. At the endpoints the area is exactly $21$ square metres.
    ])[Which widths are within two metres of five, including the limit? Why do they answer the gardener's question?]
  ]

  #block(breakable: false)[
    #activity([6.22])[A rod must differ from $12$ cm by less than $0.3$ cm. Write an absolute-value inequality and the permitted interval. Does $11.7$ cm pass?]
  ]

  #figure(stack(dir:ttb,spacing:3pt,axis(0,10,((3,7),),((3,true),(7,true)),label:[$abs(x-5)<=2$]),axis(0,10,((none,3),(7,none)),((3,false),(7,false)),label:[$abs(x-5)>2$])),caption:[Every real number belongs to exactly one of these two sets. The upper line includes both boundary points.])

  #block(breakable: false)[
    #example("6.23", title: "Outside a tolerance", solution: [
      The centre is $-2$ because $x+2=x-(-2)$. A point at least three units away lies at or to the left of $-5$, or at or to the right of one. The set is $(-infinity,-5] union [1,infinity)$.
    ])[Solve $abs(x+2)>=3$. Why are there two separate pieces?]
  ]

  #block(breakable: false)[
    #activity([6.23])[Solve $abs(2x-6)>4$. Factor out two first. Which two values are exactly on the boundary?]
  ]

  #block(breakable: false)[
    #example("6.24", title: "Checking the distance limit first", solution: [
      A distance cannot be negative, so the first set is empty. A distance can be zero only when the points coincide, so the second gives just $x=4$.
    ])[Solve $abs(x-4)<0$ and $abs(x-4)<=0$.]
  ]

  #block(breakable: false)[
    #activity([6.24])[What are the solution sets of $abs(x+3)> -2$ and $abs(x+3)>0$?]
  ]

  There is another way to solve the garden problem that also works when the factors look quite different. Move the area to the right and factorise.
$ 21<=x(10-x) quad <=> quad x^2-10x+21<=0 quad <=> quad (x-3)(x-7)<=0. $
A product is negative when its factors have opposite signs. It is positive when they have the same non-zero sign. The two zeros split the line into three open intervals. Within each interval neither linear factor can change sign, so one test point per interval suffices. Check the zeros separately.

  #figure(stack(dir:ttb,spacing:6pt,table(columns:6,inset:4pt,align:center,stroke:0.45pt + rgb("#73988b"),fill:(i,j)=> if j==0 {rgb("#e2eeea")} else if j==3 and i>=2 and i<=4 {rgb("#c6e9d9")},[$x$],[$x<3$],[$3$],[$3<x<7$],[$7$],[$x>7$],[$x-3$],[$-$],[$0$],[$+$],[$+$],[$+$],[$x-7$],[$-$],[$-$],[$-$],[$0$],[$+$],[Product],[$+$],[$0$],[$-$],[$0$],[$+$]),axis(0,10,((3,7),),((3,true),(7,true)),label:[$[3,7]$])),caption:[The shaded entries in the sign table give a negative or zero product. Read them as a single interval below.])

  #block(breakable: false)[
    #example("6.25", title: "Reading the sign table", solution: [
      We would need $(x-3)(x-7)>0$. Both factors are negative below three, and both are positive above seven. A real garden also requires $x>0$ and $10-x>0$. Intersecting with $(0,10)$ leaves $(0,3) union (7,10)$.
    ])[How would the solution change if the gardener wanted an area strictly below $21$ square metres?]
  ]

  #block(breakable: false)[
    #activity([6.25])[The gardener wants more than $21$ square metres and the width must be at most six metres. Write the two sets and intersect them.]
  ]

  #block(breakable: false)[
    #example("6.26", title: "A negative leading coefficient", solution: [
      Divide by $-2$ and reverse the comparison. We need $(x+1)(x-4)<=0$. The zeros are $-1$ and four. At $-2,0,5$ the products after division are $6,-4,6$. Only the middle interval gives negative values. Include both zeros to get $[-1,4]$.
    ])[Solve $-2(x+1)(x-4)>=0$.]
  ]

  #block(breakable: false)[
    #activity([6.26])[Solve $x^2+x-6>0$. Give the zeros, test a point in each interval and state the solution set.]
  ]

  #block(breakable: false)[
    #example("6.27", title: "A root where the sign stays the same", solution: [
      The expression is $(x-3)^2$. It is positive on both sides of three. Only the root itself qualifies. A repeated factor occurs twice, so both copies change sign together and the product keeps its sign.
    ])[Solve $x^2-6x+9<=0$. Would the sign change at the root?]
  ]

  #block(breakable: false)[
    #activity([6.27])[Solve $(x+2)^2>0$ and $(x+2)^2>=0$. Explain the difference on the number line.]
  ]

  #figure(stack(dir:ttb,spacing:3pt,axis(0,6,((none,3),(3,none)),((3,false),),label:[$(x-3)^2>0$]),axis(0,6,(),((3,true),),label:[$(x-3)^2<=0$])),caption:[A repeated root separates two positive regions. The second set consists of a single point.])

  Try sketching a sign table before doing any arithmetic. A factor such as $x-3$ changes sign once. In $(x-3)(x-3)$ each factor changes sign at the same point, so the product stays positive on either side. This is why alternating signs mechanically at every distinct root can give a wrong answer.

  #pagebreak(weak: true)
  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    A solution set records every permitted value. The gardener's requirement can be read as an area condition, a distance limit, a sign test or an interval. Each description answers a different practical question about the same plans.
  ]

  #figure(stack(dir:ttb,spacing:4pt,axis(0,10,((3,7),),((3,true),(7,true)),label:[$A>=21$]),axis(0,10,((3,7),),((3,false),(7,false)),label:[$A>21$]),axis(0,10,((0,3),(7,10)),((0,false),(3,false),(7,false),(10,false)),label:[$A<21$])),caption:[Three possible briefs for the gardener. Widths of zero and ten cannot form a rectangle with positive sides.])

  - Check the domain and whether equality is allowed. Test boundary values in the original statement.
  - Reverse the comparison when multiplying or dividing by a negative number. Establish the sign before multiplying by an expression containing an unknown.
  - Intersect sets for “and” and take their union for “or”. In a chain, transform every part.
  - Read absolute value as distance. For a product, find the zeros, inspect each interval and decide separately whether to include the zeros.

  #h2(numbered: false)[Which plan should the gardener choose?]

  Suppose a gate requires the width to be at least four metres and a tree limits it to six. Every width in $[4,6]$ still meets the original area requirement. Which would you recommend?

  If the aim is to maximise the lawn, five metres wins. If the aim is to minimise the length of a pipe crossing the width, four metres wins. Section 7 brings together the methods of this course to decide what to model, which question to solve and how to justify a recommendation.

  #pagebreak(weak: true)
  #h2(numbered: false)[Exercises for Section 6]

  #block(breakable: false)[
    #prompt([6.1])[
      A delivery service accepts boxes up to and including $12$ kg. A heavy-box fee applies above $8$ kg. Assume positive mass $m$ in kilograms.
      + Write the two rules as inequalities.
      + Write the interval of accepted masses subject to the fee. Describe the endpoints on a number line.
      + A scale displays masses rounded to the nearest kilogram. Does a display of eight settle whether the fee applies? Give examples.
    ]
  ]

  #block(breakable: false)[
    #prompt([6.2])[
      Consider $A=(-infinity,2]$ and $B=(-1,5)$.
      + Draw both intervals on the same scale and list the integers in $B$.
      + Find $A inter B$ and $A union B$.
      + Which members of $A$ are outside $B$? Explain the boundary.
    ]
  ]

  #block(breakable: false)[
    #prompt([6.3])[
      A student writes $5-3x<=2x+15$, then $-5x<=10$, then $x<=-2$.
      + Identify the first incorrect step and explain it.
      + Solve correctly. Test $-3,-2$ and zero in the original inequality.
      + Solve again without dividing by a negative number.
    ]
  ]

  #block(breakable: false)[
    #prompt([6.4])[
      A club has CHF 200. Room hire costs CHF 56. Each participant needs materials costing CHF 7.50.
      + Find the greatest whole number of participants the club can afford.
      + A grant requires at least sixteen participants. List the feasible counts.
      + Materials come only in packs for four people at CHF 30 per pack. Revise your answer.
    ]
  ]

  #block(breakable: false)[
    #prompt([6.5])[
      A reading is acceptable when $-2<(5-3x)/2<=7$.
      + Solve the chain and write the interval.
      + Describe all rejected values as a union.
      + Which accepted values also satisfy $abs(x-1)<=2$?
    ]
  ]

  #block(breakable: false)[
    #prompt([6.6])[
      A display panel has sides $x$ and $14-x$ centimetres. Both lengths must be positive.
      + Find all widths giving an area of at least $40$ square centimetres by factorising.
      + Complete the square and express the same condition as a distance.
      + Which widths give a positive area strictly below $40$ square centimetres? Explain all four endpoints.
    ]
  ]
]
