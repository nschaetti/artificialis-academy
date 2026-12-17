#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "../section02/graph.typ": graph

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Elementary Families of Functions]

  A rowing club needs a larger floating platform. The builder offers to double the side length of the square deck. Will the club need twice as much edging? Twice as many boards? If twice as many members share the bill, what happens to each person’s contribution?

  Try a deck with sides of 3 metres, then one with sides of 6 metres. The perimeter goes from 12 to 24 metres. The area goes from 9 to 36 square metres. For a fixed bill of CHF 600, increasing the number of contributors from 3 to 6 reduces each share from CHF 200 to CHF 100. The same change to an input has produced three different patterns. We shall learn to recognise them in a formula, a table and a graph.

  #h2[Constant and affine functions]

  Suppose the builder charges CHF 4 per metre of edging and CHF 6 for delivery. Lay out the costs for an order of $x$ metres. The supplier sells any positive length, including fractions of a metre.

  #align(center)[#data-table(columns: 5,
    [Length (m)], [1], [2], [3], [4],
    [Delivery (CHF)], [6], [6], [6], [6],
    [Edging (CHF)], [4], [8], [12], [16],
    [Total (CHF)], [10], [14], [18], [22],
  )]

  #block(breakable: false)[
    #definition("Affine functions")[
      An *affine function* has the form $f(x)=a x+b$ for fixed real numbers $a$ and $b$. Its graph on the real line is a straight line. A *constant function* $f(x)=b$ has $a=0$. The *identity function* $I(x)=x$ returns its input unchanged.
    ]
  ]

  #block(breakable: false)[
    #example("3.1", title: "Reading a bill as a family of rules", solution: [
      The delivery rule $D(x)=6$ is constant. The edging costs $E(x)=4x$ and the total is $T(x)=4x+6$. All three are affine. A fourth rule, the length sent out in metres for an order of $x$ metres, is $I(x)=x$ if the order is filled exactly.
    ])[Write a function for each cost in the table. Where might the identity function appear on a dispatch note?]
  ]

  #block(breakable: false)[
    #activity([3.1])[For each of $f(x)=7$, $g(x)=x$, $h(x)=5-2x$ and $k(x)=0$, identify $a$ and $b$. Which rules always give the same output? Which returns every input unchanged?]
  ]

  #h3[Measuring the slope]

  Moving from 1 metre to 4 metres adds CHF 12 to the bill. Divide this change by the extra 3 metres to get CHF 4 per metre. The graph shows the total as a solid line and the edging cost as a rising dashed line. The two shorter guides show the horizontal and vertical changes. We have extended both formulas to zero to see their intercepts.

  #graph((0,5,1),(0,28,4),[Length (m)],[Cost (CHF)],(path,dot,label)=>{
    path(((0,6),(5,26)))
    path(((0,0),(5,20)),dashed:true)
    path(((1,10),(4,10)),dashed:true)
    path(((4,10),(4,22)),dashed:true)
    dot(1,10)
    dot(4,22)
    label(2.5,8,[3 m])
    label(4.55,16,[CHF 12])
  })

  #block(breakable: false)[
    #definition("Slope and intercept")[
      For two points with $x_1!=x_2$ on a straight line, its *slope* is
      $ a=(y_2-y_1)/(x_2-x_1). $
      In $y=a x+b$ the vertical intercept is $(0,b)$. Distinct lines with the same slope are parallel.
    ]
  ]

  Why does the choice of points make no difference? Subtracting the two heights gives $(a x_2+b)-(a x_1+b)=a(x_2-x_1)$. Dividing by the horizontal change leaves $a$. The fixed charge disappears from the difference. The two price lines stay CHF 6 apart at every length.

  #block(breakable: false)[
    #example("3.2", title: "Reconstructing a line", solution: [
      The slope is $(2-8)/(5-2)=-2$. Using $(2,8)$ gives $8=-2(2)+b$, hence $b=12$. The rule is $y=12-2x$. At $x=5$ it gives 2 as required.
    ])[Find the affine rule through $(2,8)$ and $(5,2)$.]
  ]

  #block(breakable: false)[
    #activity([3.2])[Find the line through $(-1,7)$ and $(3,-1)$. Is it parallel to the line in Example 3.2? What would happen to the slope calculation if you reversed the order of the points?]
  ]

  #h3[What does doubling tell us?]

  #block(breakable: false)[
    #definition("Direct proportionality")[
      Two quantities are *directly proportional* when $y=k x$ for a fixed constant $k$. For $x!=0$ the ratio $y/x$ is constant. We use *linear* in the strict sense for functions $x arrow.r k x$ on the real numbers. These are the affine functions with $b=0$.
    ]
  ]

  #block(breakable: false)[
    #example("3.3", title: "A straight line with a fixed charge", solution: [
      At 2 and 4 metres the edging costs CHF 8 and CHF 16. The ratio is always $4x/x=4$ for $x>0$. The total goes from CHF 14 to CHF 22. Its ratio is $4+6/x$, which changes with the length. A single counterexample disproves proportionality.
    ])[Which parts of the builder’s quotation are directly proportional to length?]
  ]

  #block(breakable: false)[
    #activity([3.3])[The perimeter of a square of side $s$ is $4s$. A carpenter adds a fixed half metre to the order for waste. Write the order length as a function of $s$. Compare the orders for sides of 2 and 4 metres. Would adding 10 percent of the perimeter instead preserve direct proportionality?]
  ]

  #h2[Quadratic functions]

  The club has 12 metres of edging for a rectangular practice platform. With width $x$, the length must be $6-x$. Which dimensions give the most space? Try a few widths before doing any algebra.

  #align(center)[#data-table(columns: 6,
    [Width (m)], [1], [2], [3], [4], [5],
    [Length (m)], [5], [4], [3], [2], [1],
    [Area ($"m"^2$)], [5], [8], [9], [8], [5],
  )]

  #block(breakable: false)[
    #definition("Quadratic function")[
      A *quadratic function* has standard form $f(x)=a x^2+b x+c$ with $a!=0$. Its graph is a *parabola*. It opens upwards when $a>0$ and downwards when $a<0$. The turning point is the *vertex*. The vertical line through it is the *axis of symmetry*.
    ]
  ]

  #graph((0,6,1),(0,10,2),[Width (m)],[Area (square metres)],(path,dot,label)=>{
    path(((3,0),(3,10)),dashed:true)
    path(range(121).map(i => (i/20,(i/20)*(6-i/20))))
    for i in range(7) { dot(i,i*(6-i),open:i==0 or i==6) }
  })

  #block(breakable: false)[
    #example("3.4", title: "Why the square wins", solution: [
      Write the area as $A(x)=x(6-x)=6x-x^2$. Since $(x-3)^2=x^2-6x+9$, we have
      $ A(x)=9-(x-3)^2. $
      Every real square is at least zero. The area can therefore reach at most 9 square metres. It reaches 9 exactly when $x=3$, which also gives length 3. This argument covers fractional widths too.
    ])[The table suggests that a square gives the greatest area. Could a width of 3.1 metres give more? Prove your answer.]
  ]

  #block(breakable: false)[
    #activity([3.4])[Find the areas at widths 2.7 and 3.3. Explain the equal answers using the squared term. Why are the two endpoints hollow?]
  ]

  #h3[Three ways to read one parabola]

  In MATH001 you completed the square to solve equations. The same operation now gives a way to locate a whole curve. Consider the following three descriptions of one function on the real numbers.

  #align(center)[#data-table(columns: 3,
    [Form], [Expression], [Information in view],
    [Standard], [$x^2-4x-5$], [Vertical intercept $(0,-5)$],
    [Factorised], [$(x+1)(x-5)$], [Roots $-1$ and 5],
    [Vertex], [$(x-2)^2-9$], [Vertex $(2,-9)$],
  )]

  #graph((-2,6,1),(-10,8,2),[$x$],[$y$],height:60mm,(path,dot,label)=>{
    path(((2,-10),(2,8)),dashed:true)
    path(range(-40,121).map(i => (i/20,(i/20-2)*(i/20-2)-9)))
    for p in ((-1,0),(5,0),(0,-5),(2,-9)) { dot(..p) }
  })

  #block(breakable: false)[
    #example("3.5", title: "Completing the square with a coefficient", solution: [
      Take 2 outside the terms containing $x$. Half the coefficient of $x$ inside the brackets is $-3$.
      $ 2(x^2-6x)+10 &=2((x-3)^2-9)+10 \
        &=2(x-3)^2-8. $
      The minimum is $-8$ at $x=3$. Setting the expression to zero gives $(x-3)^2=4$, hence $x=1$ or $x=5$. The factorised form is $2(x-1)(x-5)$.
    ])[Find the vertex and roots of $q(x)=2x^2-12x+10$.]
  ]

  #block(breakable: false)[
    #activity([3.5])[Write $p(x)=x^2+6x+5$ in vertex and factorised forms. Mark both intercepts with the horizontal axis, the vertical intercept and the vertex. Sketch the curve and label its axis of symmetry.]
  ]

  #block(breakable: false)[
    #example("3.6", title: "How many real roots?", solution: [
      The least value of $(x-1)^2$ is 0. Adding 2 keeps the curve above the axis. With no addition it touches at $x=1$. Subtracting 2 gives zeros at $1 plus.minus sqrt(2)$. A parabola can therefore have zero, one or two distinct real roots.
    ])[Compare the horizontal intercepts of $(x-1)^2+2$, $(x-1)^2$ and $(x-1)^2-2$.]
  ]

  #block(breakable: false)[
    #activity([3.6])[For which values of $k$ does $k-(x+2)^2$ have two distinct real roots? What happens for the remaining values?]
  ]

  #h2[Polynomial functions]

  Suppose the club builds a sealed cubic float. Its edge length $x$ gives a face area of $x^2$ and a volume of $x^3$. A second source of cubic expressions appears when three different lengths vary together. For example, a box with sides $x$, $x+1$ and $x+2$ has volume $x^3+3x^2+2x$.

  #block(breakable: false)[
    #definition("Polynomial, degree and leading coefficient")[
      A *polynomial* is a finite sum of constant multiples of non-negative integer powers of $x$. Combine like terms first. In a nonzero polynomial the largest exponent with a nonzero coefficient is the *degree*, and its coefficient is the *leading coefficient*. A nonzero constant has degree zero. We leave the degree of the zero polynomial undefined.
    ]
  ]

  #block(breakable: false)[
    #example("3.7", title: "What survives simplification?", solution: [
      Expanding gives $x^4-2x^3-x^4+5=-2x^3+5$. The fourth powers cancel. The degree is 3 and the leading coefficient is $-2$. A degree-three polynomial is called a *cubic*. A degree-four polynomial is a *quartic*.
    ])[Find the degree and leading coefficient of $x^3(x-2)-x^4+5$.]
  ]

  #block(breakable: false)[
    #activity([3.7])[Classify $4-x^4+2x$, $x(x+1)-x^2$, $7$, $1/x$ and $sqrt(x)$. For each polynomial give the degree and leading coefficient.]
  ]

  #h3[Crossing or touching?]

  Compare the factors of $p(x)=(x+2)(x-1)^2$. At $-2$ the first factor changes sign. At 1 the squared factor falls to zero and becomes positive again. Before looking at the graph, predict which root gives a crossing.

  #graph((-3,3,1),(-16,20,4),[$x$],[$p(x)$],height:62mm,(path,dot,label)=>{
    path(range(-90,91).map(i => {
      let x = i/30
      (x, (x + 2) * (x - 1) * (x - 1))
    }))
    dot(-2,0)
    dot(1,0)
  })

  #block(breakable: false)[
    #example("3.8", title: "Counting a repeated factor", solution: [
      The factor $x+2$ occurs once, so $-2$ is a simple root. The factor $x-1$ occurs twice, so 1 is a double root. At $-3$, 0 and 2 the values are $-16$, 2 and 4 respectively. The graph crosses at $-2$ and touches at 1.
    ])[Identify the roots of $p$ and check its sign in each region separated by the roots.]
  ]

  The number of copies of a factor $x-r$ is the *multiplicity* of the root $r$. Near $r$ the other factors keep their signs if none vanishes there. An odd number of sign changes reverses the sign of the product. An even number preserves it. A triple root therefore gives a crossing even though the graph can look very flat.

  #block(breakable: false)[
    #activity([3.8])[For $g(x)=-(x+1)^3(x-2)^2$, identify the degree, leading coefficient and multiplicities. Predict the sign to the left of $-1$, between the roots and to the right of 2. Sketch the crossings or touches.]
  ]

  #h3[What happens far from the origin?]

  A small window around the origin can hide the eventual direction of a curve. For $p(x)=x^3-3x+2$, the cubic and linear terms compete near zero. At $x=10$ their magnitudes are 1000 and 30. At $x=100$ they are a million and 300. The leading term increasingly dominates the sum.

  #block(breakable: false)[
    #example("3.9", title: "Which ends point upwards?", solution: [
      On the far right, $x^3$ is large and positive. On the far left it is large and negative. Thus $p$ falls to the left and rises to the right. For $q(x)=-2x^4+3x^2+1$, the fourth power is positive on both sides and its coefficient is negative. Both ends point down.
    ])[Compare the end behaviour of $p(x)=x^3-3x+2$ and $q(x)=-2x^4+3x^2+1$.]
  ]

  #block(breakable: false)[
    #activity([3.9])[Predict the two ends of $x^4-100x^2$. Check at $x=5$ and $x=20$. Why might a graph drawn only from $-5$ to 5 mislead you?]
  ]

  #h2[Reciprocal and rational functions]

  Return to the CHF 600 bill. If $n$ people pay equal shares, each pays $600/n$ francs. Double the number of people and each share halves. The product of the number of people and the individual share stays at 600.

  #block(breakable: false)[
    #definition("Inverse proportionality")[
      The *reciprocal function* is $f(x)=1/x$ for $x!=0$. Two quantities are *inversely proportional* when $y=k/x$ for a fixed nonzero $k$. Equivalently, their product $x y$ is constant.
    ]
  ]

  #block(breakable: false)[
    #example("3.10", title: "Two ways to share a fixed quantity", solution: [
      With 8 contributors the share is CHF 75. With 12 it is CHF 50. For a tap delivering $r$ litres per minute, filling time is $600/r$ minutes. The first input counts people, so it must be a positive integer. A flow rate can take any positive real value in this idealised model.
    ])[Compare sharing CHF 600 among 8 or 12 people with filling a 600-litre tank at 8 or 12 litres per minute. Which inputs make sense?]
  ]

  #block(breakable: false)[
    #activity([3.10])[For each row of outputs decide whether the relationship on the listed inputs is direct or inverse, or neither. The inputs are 2, 4 and 8. The three rows are $(6,12,24)$, $(12,6,3)$ and $(10,8,4)$. Test both ratios and products where needed.]
  ]

  #h3[Approaching a line]

  Allow negative inputs as well as positive ones and consider $y=1/x$. Read the pairs in the table from left to right, then imagine continuing in both directions.

  #align(center)[#data-table(columns: 7,
    [$x$], [$0.01$], [$0.1$], [1], [10], [100], [1000],
    [$1/x$], [100], [10], [1], [$0.1$], [$0.01$], [$0.001$],
  )]

  #graph((-4,4,1),(-4,4,1),[$x$],[$1/x$],width:75mm,height:75mm,(path,dot,label)=>{
    for sign in (-1,1) {
      path(range(10,161).map(i => (sign*i/40,sign*40/i)))
      dot(sign,sign)
    }
  })

  #block(breakable: false)[
    #definition("Asymptotes")[
      A line $x=a$ is a *vertical asymptote* if the magnitude of the function grows without bound as $x$ approaches $a$ from at least one side. A line $y=b$ is a *horizontal asymptote* if the difference $f(x)-b$ approaches zero as $x$ goes arbitrarily far to the right or left.
    ]
  ]

  #block(breakable: false)[
    #example("3.11", title: "Two branches of the reciprocal", solution: [
      At $0.1$, $0.01$ and $0.001$ the outputs are 10, 100 and 1000. At the corresponding negative inputs the signs reverse. Both branches approach the vertical line $x=0$. For large positive or negative inputs the heights approach zero, so $y=0$ is a horizontal asymptote. No nonzero input has reciprocal zero.
    ])[Explain why the axes are asymptotes of $1/x$. Can its graph meet either axis?]
  ]

  #block(breakable: false)[
    #activity([3.11])[For $g(x)=2+3/(x-1)$ compute the values at 0.99, 1.01, 101 and $-99$. Identify both asymptotes and explain your choices from the formula.]
  ]

  #h3[A missing point or an unbounded branch?]

  A *rational function* is a quotient of polynomials $P(x)/Q(x)$, where $Q$ is not the zero polynomial. Exclude every input where the original denominator vanishes. The behaviour nearby depends on which factors survive cancellation.

  #block(breakable: false)[
    #example("3.12", title: "The same forbidden input", solution: [
      Both denominators vanish at 2. For $x!=2$,
      $ r(x)=((x-2)(x+2))/(x-2)=x+2. $
      At 1.99 and 2.01 the values are 3.99 and 4.01. The missing point $(2,4)$ is a *removable hole*. Assigning the value 4 would fill it. For $s$ the same inputs give $-100$ and 100. Moving ten times closer gives $-1000$ and 1000. The line $x=2$ is a vertical asymptote of $s$.
    ])[Compare $r(x)=(x^2-4)/(x-2)$ and $s(x)=1/(x-2)$ near 2.]
  ]

  #graph((-1,5,1),(-5,7,1),[$x$],[$y$],height:70mm,(path,dot,label)=>{
    path(((2,-5),(2,7)),dashed:true)
    path(((-1,1),(5,7)))
    dot(2,4,open:true)
    for sign in (-1,1) {
      let start = if sign == 1 { 1/7 } else { 1/5 }
      path(range(161).map(i => {
        let d = start + (3 - start) * i / 160
        (2 + sign*d, sign/d)
      }))
    }
    label(4,6.8,[$r$])
    label(4,1.2,[$s$])
  })

  The line and the two curved branches belong to different functions. The dashed line marks the excluded input. At a hole the surrounding heights approach a finite value. At a vertical asymptote no single finite height can mend the break.

  #block(breakable: false)[
    #activity([3.12])[Find every excluded input of $h(x)=(x-1)/((x-1)(x+2))$. Simplify on the allowed domain. Give the coordinates of any hole and the equations of all vertical and horizontal asymptotes.]
  ]

  #h2[Power and root functions]

  For the square deck and the cubic float, the same input $x$ produced $x^2$ and $x^3$. It is tempting to say that the cube is always bigger. Try the edge of a small model measured in metres.

  #align(center)[#data-table(columns: 6,
    [$x$], [$-2$], [$0$], [$1/2$], [$1$], [$2$],
    [$x^2$], [$4$], [$0$], [$1/4$], [$1$], [$4$],
    [$x^3$], [$-8$], [$0$], [$1/8$], [$1$], [$8$],
  )]

  We compare the numerical outputs of the two functions here. An area and a volume have different physical units. Negative inputs let us examine the mathematics beyond the physical model.

  #block(breakable: false)[
    #definition("Integer powers")[
      For a positive integer $n$, the power function $x arrow.r x^n$ multiplies $n$ copies of $x$. An even exponent gives the same value at $x$ and $-x$. An odd exponent reverses the sign when the input changes sign. For $x!=0$, $x^(-n)=1/x^n$ and $x^0=1$.
    ]
  ]

  #block(breakable: false)[
    #example("3.13", title: "Which power grows faster?", solution: [
      For $x>0$ the ratio $x^3/x^2=x$ compares the outputs directly. Between 0 and 1 the ratio is below 1, so $x^3<x^2$. Beyond 1 we have $x^3>x^2$. At 1 they agree. At zero direct substitution gives 0 for both. Doubling a positive input multiplies the square by 4 and the cube by 8.
    ])[Compare the square and cube for all non-negative inputs. What changes if the input doubles?]
  ]

  #block(breakable: false)[
    #activity([3.13])[Place $x$, $x^2$ and $x^4$ in increasing order at $x=1/2$ and $x=3$. Explain why the ordering reverses. What is the ratio $x^4/x^2$ for positive $x$?]
  ]

  #block(breakable: false)[
    #example("3.14", title: "A negative exponent", solution: [
      At $-2$ the values are $1/4$ and $-1/8$. At 2 they are $1/4$ and $1/8$. Both rules exclude zero. The reciprocal square takes every positive value, since for $y>0$ we may take $x=1/sqrt(y)$. The reciprocal cube takes both signs and can never be zero.
    ])[Compare $x^(-2)$ and $x^(-3)$ at $-2$ and 2. Which inputs and outputs are impossible?]
  ]

  #block(breakable: false)[
    #activity([3.14])[Solve $x^(-2)=9$ and $x^(-3)=-8$. Explain why the first equation has two solutions and the second only one.]
  ]

  #h3[Recovering a length]

  A square has area 9 square metres. Its side is 3 metres. The equation $x^2=9$ has two solutions, but the symbol $sqrt(9)$ always picks the non-negative one. A cube has only one real cube root for each real input, including negative inputs.

  #block(breakable: false)[
    #definition("Real roots and fractional powers")[
      The *square root* $sqrt(x)=x^(1/2)$ is the unique non-negative number whose square is $x$, defined for $x>=0$. The *cube root* $root(3,x)=x^(1/3)$ is the unique real number whose cube is $x$. For a fraction $m/n$ in lowest terms with $n>0$, take the real $n$th root first and then raise it to the power $m$. Even denominators require $x>=0$. Negative exponents also exclude zero.
    ]
  ]

  #graph((-8,8,2),(-2,3,1),[$x$],[Root value],height:55mm,(path,dot,label)=>{
    path(range(-60,61).map(i => {
      let t=i/30
      (t*t*t,t)
    }))
    path(range(161).map(i => (i/20,calc.sqrt(i/20))))
    label(5,2.7,[$sqrt(x)$])
    label(6,1.4,[$root(3,x)$])
    dot(0,0)
    dot(1,1)
  })

  #block(breakable: false)[
    #example("3.15", title: "The denominator decides which root", solution: [
      The cube root of $-8$ is $-2$, so $(-8)^(2/3)=(-2)^2=4$. For $16^(-3/4)$ the fourth root is 2 and the negative exponent gives $1/2^3=1/8$. A real fourth root of $-16$ would have to give a negative number when raised to an even power. That is impossible.
    ])[Evaluate $(-8)^(2/3)$, $16^(-3/4)$ and $(-16)^(3/4)$ wherever they are real.]
  ]

  #block(breakable: false)[
    #activity([3.15])[Find the natural real domain and range of $sqrt(x)$, $root(3,x)$ and $x^(-1/2)$. Which graph contains $(-8,-2)$? Which rule gives the value 2 at $x=1/4$?]
  ]

  #h2[Absolute-value and piecewise functions]

  A launch point lies at the 3 km mark on a straight path beside the lake. Someone standing at kilometre 1 and someone at kilometre 5 are equally far from it. Their signed displacements are $-2$ and 2 kilometres. For the distance we want 2 in both cases.

  #block(breakable: false)[
    #definition("Absolute value as distance")[
      The *absolute value* $abs(x)$ is the distance from $x$ to zero on the number line. The distance between $x$ and $a$ is $abs(x-a)$. In particular,
      $ abs(x)=cases(-x & "if " x<0, x & "if " x>=0). $
    ]
  ]

  #graph((0,7,1),(0,4,1),[Position along path (km)],[Distance from launch point (km)],height:42mm,(path,dot,label)=>{
    path(((0,3),(3,0),(7,4)))
    path(((0,2),(7,2)),dashed:true)
    dot(1,2)
    dot(5,2)
    dot(3,0)
  })

  #block(breakable: false)[
    #example("3.16", title: "Within walking distance", solution: [
      To the left of the launch point, $x-3$ is negative, so the distance is $3-x$. To the right it is $x-3$. The dashed line cuts the graph at 1 and 5. Points on or below it satisfy $abs(x-3)<=2$, which gives $1<=x<=5$.
    ])[Which positions are at most 2 kilometres from the launch point? Explain the two straight parts of the graph.]
  ]

  #block(breakable: false)[
    #activity([3.16])[A sensor reports a temperature $T$ in degrees Celsius. Its target is $-2$ degrees. Write the distance from the target using absolute value. Solve for a deviation of exactly 3 degrees and for a deviation strictly below 3 degrees.]
  ]

  #h3[Choosing the correct rule]

  A *piecewise function* uses different formulas on different parts of its domain. Read the condition first. Every permitted input must receive one value. At a boundary, check which condition includes the endpoint and whether the two formulas would agree there.

  #block(breakable: false)[
    #example("3.17", title: "A change of price per hour", solution: [
      Let $t$ be the hire duration in hours. After two hours the first CHF 10 has already been spent. The extra time is $t-2$, so the price is
      $ P(t)=cases(5t & "if " 0<=t<=2, 10+3(t-2) & "if " 2<t<=5). $
      We obtain $P(1.5)=7.50$, $P(2)=10$ and $P(3)=13$ francs. At the boundary the second formula would also give 10. The graph changes direction there without a jump.
    ])[A club charges CHF 5 per hour for the first two hours, then CHF 3 per additional hour. Fractions are billed proportionally. Write the rule for up to five hours, including a zero charge for zero time. Price 1.5, 2 and 3 hours.]
  ]

  #block(breakable: false)[
    #activity([3.17])[A printer charges CHF 0.20 per page for the first 50 pages and CHF 0.12 for each further page. Write a piecewise function for a whole number $n>=0$ of pages. Find the costs of 49, 50, 51 and 80 pages. Why is $0.12n$ unsuitable above 50?]
  ]

  #graph((0,5,1),(0,20,5),[Hire duration (h)],[Charge (CHF)],height:42mm,(path,dot,label)=>{
    path(((0,0),(2,10),(5,19)))
    path(((2,0),(2,10)),dashed:true)
    dot(2,10)
    dot(5,19)
  })

  Trace the graph of the hourly price $P$. Before hour 2, moving one hour to the right adds CHF 5. After hour 2, the same move adds CHF 3. The point $(2,10)$ belongs to the first piece and the second piece approaches it. A change of slope need not mean a sudden change in the bill.

  #h3[Paying for a block of time]

  Return to the original jetty tariff. A *step function* stays constant on successive intervals and changes value in jumps. The decision to charge for every half-hour started determines exactly where the steps begin and end.

  #block(breakable: false)[
    #example("3.18", title: "Writing the steps as a formula", solution: [
      In minutes the four price bands are
      $ B(t)=cases(6 & "if " 0<t<=30, 12 & "if " 30<t<=60, 18 & "if " 60<t<=90, 24 & "if " 90<t<=120). $
      Thus $B(60)=12$ and $B(60.01)=18$. Each interval includes its right endpoint. The graph in Section 2 shows this with a filled dot at the right end of each step.
    ])[Write the CHF 6 per started half-hour tariff for a positive hire of at most two hours. Compare 60 and 60.01 minutes.]
  ]

  #block(breakable: false)[
    #activity([3.18])[A locker costs CHF 2 for up to one hour, CHF 5 for more than one and up to three hours, and CHF 8 for more than three and up to six hours. Write the three cases, draw the endpoints and solve $L(t)<=5$ for positive hires.]
  ]

  #h2(numbered: false)[Summary of Section 3]

  #align(center)[#data-table(columns: (1fr,1.2fr,2fr),
    [Family], [Typical rule], [What to look for],
    [Affine], [$a x+b$], [Constant slope, intercept $b$],
    [Quadratic], [$a(x-h)^2+k$], [Vertex $(h,k)$, axis $x=h$],
    [Polynomial], [$(x-1)^2(x+2)$], [Degree, leading term, root multiplicity],
    [Rational], [$P(x)/Q(x)$], [Excluded inputs, holes and asymptotes],
    [Power and root], [$x^n$, $x^(1/n)$], [Parity, signs and admissible inputs],
    [Absolute value], [$abs(x-a)$], [Distance from $a$],
    [Piecewise], [Several rules], [Conditions and boundary values],
  )]

  The families overlap. For instance, $x^2$ is a power, a quadratic and a polynomial. The question determines the most useful description. To find the highest possible area, write a quadratic in vertex form. To decide where its graph crosses the axis, look for factors. Before using either answer, check that the input belongs to the original problem.

  Return to the deck. Doubling the side doubles the edging and multiplies the area by four. Sharing a fixed bill among twice as many members halves each share. You can now explain all three predictions from the functions $4s$, $s^2$ and $600/n$.

  #h2(numbered: false)[Exercises for Section 3]

  #block(breakable: false)[
    #prompt([3.1])[An affine delivery charge is CHF 17 for 3 km and CHF 32 for 8 km. Find the rule and interpret both coefficients. A competitor charges CHF 3 per kilometre with no fixed fee. Draw both lines for distances up to 10 km and decide whether they ever meet.]
  ]

  #block(breakable: false)[
    #prompt([3.2])[Write $f(x)=-2x^2+8x+10$ in vertex and factorised forms. Give its range on the real line and sketch it. For which inputs is $f(x)>=10$?]
  ]

  #block(breakable: false)[
    #prompt([3.3])[A builder has 20 metres of fencing for three sides of a rectangle against a long wall. Let $x$ be the length of each side perpendicular to the wall. Find the practical domain, largest area and dimensions. Which widths give an area of 48 square metres?]
  ]

  #block(breakable: false)[
    #prompt([3.4])[Sketch a possible graph for $p(x)=(x+3)^2(x-1)(x-4)$. Label all intercepts, describe the two ends and decide where $p(x)<0$. What changes if you multiply the entire expression by $-1$?]
  ]

  #block(breakable: false)[
    #prompt([3.5])[For $r(x)=(x^2-9)/(x^2-x-6)$, find the domain, any hole, both types of asymptote and all intercepts. Explain why $x=3$ is not a zero.]
  ]

  #block(breakable: false)[
    #prompt([3.6])[For each rule give the natural real domain and range. Then solve for all inputs giving the value 4.
      + $u(x)=x^(-2)$
      + $v(x)=x^(2/3)$
      + $w(x)=sqrt(x-5)$]
  ]

  #block(breakable: false)[
    #prompt([3.7])[Two sensors are placed at positions $-2$ and 6 on a number line. Write the distances from $x$ to the sensors. Find the positions equally far from both and those strictly closer to the first. Check your conclusion at $x=-4$ and $x=5$.]
  ]

  #block(breakable: false)[
    #prompt([3.8])[A car park offers two tariffs for stays of more than zero and at most three hours. A charges CHF 4 per hour, billed proportionally. B charges CHF 3 per hour started. Write both functions and sketch them together. Find every interval on which B is strictly cheaper. Check each exact hour separately.]
  ]
]
