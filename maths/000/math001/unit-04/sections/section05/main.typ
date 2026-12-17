#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Quadratic Equations]

  The gardener from Section 4 has twenty metres of edging. A rectangle three metres wide and seven metres long encloses $21$ square metres. Turning it through a right angle gives another answer for the width, but the same garden. Could a different shape of rectangle do the job? And could the gardener enclose $26$ square metres by choosing the sides more carefully?

  We shall work with real numbers throughout this section. Keep both questions in mind. By the end you will be able to settle them without trying one width after another.

  #h2[Understanding quadratic equations]

  Measure both sides in metres. If one side is $x$, the other is $10-x$, since the perimeter includes each side twice. Try the widths in the table and look for a pattern on either side of five.

  #figure(table(columns: 8, inset: 5pt, align: center, stroke: 0.45pt + rgb("#73988b"), fill: (i,j) => if i == 4 { rgb("#fae6bf") } else if i == 2 or i == 6 {rgb("#daf0e6")}, [Width], [2], [3], [4], [5], [6], [7], [8], [Length], [8], [7], [6], [5], [4], [3], [2], [Area], [16], [21], [24], [25], [24], [21], [16]), caption: [The area repeats when the sides exchange roles. The table samples only whole metres.])

  The table suggests a maximum. It leaves out widths such as $4.9$ metres, so it cannot prove one. To include all possible widths, start with $x(10-x)=21$. Expanding gives $10x-x^2=21$. Subtract the left side from both sides and reverse the equality to obtain
$ x^2-10x+21=0. $

  #block(breakable: false)[
    #definition("Quadratic equation")[A *quadratic equation* in $x$ can be written in the standard form $a x^2+b x+c=0$, where $a,b,c$ are constants and $a!=0$. The highest power remaining after simplification is two. The numbers $b$ and $c$ may be zero.]
  ]

  #block(breakable: false)[
    #example("5.1", title: "Reading signed coefficients", solution: [
      Expand to get $2x^2-6x=x+4$. Subtract $x+4$ from both sides. In $2x^2-7x-4=0$ we have $a=2$, $b=-7$ and $c=-4$. Keep each sign with its coefficient.
    ])[Write $2x(x-3)=x+4$ in standard form and identify the coefficients.]
  ]

  #block(breakable: false)[
    #activity([5.1])[Put $3x(x+2)=6x+12$ in standard form. Which coefficient vanishes? What changes if you divide through by three?]
  ]

  #block(breakable: false)[
    #example("5.2", title: "A square that disappears", solution: [
      Expanding gives $x^2+4x+4=x^2+10$. Both square terms cancel, leaving $4x=6$. The equation is linear and $x=3/2$.
    ])[Is $(x+2)^2=x^2+10$ quadratic? Solve it.]
  ]

  #block(breakable: false)[
    #activity([5.2])[Classify $x(x+1)=x^2+5$ and $x(x+1)=2x^2+5$ after simplification. Solve the linear one.]
  ]

  #block(breakable: false)[
    #definition("Zeros and roots")[A *zero* of a polynomial $P$ is a number $r$ for which $P(r)=0$. The same number is a *root*, or solution, of the equation $P(x)=0$.]
  ]

  #block(breakable: false)[
    #example("5.3", title: "What does zero measure?", solution: [
      We get $P(3)=9-30+21=0$ and $P(4)=16-40+21=-3$. Here $P(x)=21-x(10-x)$ is target area minus actual area. A width of four metres gives three square metres more than requested.
    ])[Let $P(x)=x^2-10x+21$. Calculate $P(3)$ and $P(4)$. What do these values mean for the garden?]
  ]

  #block(breakable: false)[
    #activity([5.3])[Find $P(7)$ and $P(2)$. Which width solves the equation? Interpret the sign of the other result.]
  ]

  #block(breakable: false)[
    #example("5.4", title: "Counting distinct answers", solution: [
      Both $3$ and $-3$ square to nine. Only zero squares to zero. No real square is negative. These give two, one and zero distinct real solutions respectively.
    ])[Compare $x^2=9$, $x^2=0$ and $x^2=-9$. How many different real numbers solve each?]
  ]

  #block(breakable: false)[
    #activity([5.4])[Replace $x$ by $x-1$ in the three equations. List all solutions. What happened to each original solution?]
  ]

  These three counts exhaust the possibilities. We shall see why when we turn every quadratic equation into a question about a single square.

  #h2[Solving by factorisation]

  In Unit 3 you learnt to write a polynomial as a product. Why is a product particularly useful when the value on the other side is zero?

  #block(breakable: false)[
    #definition("Zero-product property")[For real numbers $u$ and $v$, $u v=0$ exactly when $u=0$ or $v=0$ or both. If $u!=0$, dividing by $u$ forces $v=0$. Conversely, a zero factor makes the product zero.]
  ]

  #block(breakable: false)[
    #example("5.5", title: "Accounting for every width", solution: [
      We need two numbers with product $21$ and sum $-10$. They are $-3$ and $-7$. Hence $ (x-3)(x-7)=0. $ The first factor vanishes at three and the second at seven. Either width gives $3 times 7=21$. The zero-product property rules out any other width, even a fractional one.
    ])[Solve $x^2-10x+21=0$ by factorising.]
  ]

  #block(breakable: false)[
    #activity([5.5])[Solve $x^2-9x+18=0$. Check the roots in the expanded equation.]
  ]

  #block(breakable: false)[
    #example("5.6", title: "Why the right side matters", solution: [
      A product of four can come from many pairs of factors. Expand and subtract four to obtain $x^2+x-6=0$. Now $(x+3)(x-2)=0$, giving $-3$ and $2$. The original products are $(-4)(-1)$ and $1(4)$.
    ])[A student sees $(x-1)(x+2)=4$ and sets each factor equal to four in turn. Solve the equation and explain the mistake.]
  ]

  #block(breakable: false)[
    #activity([5.6])[Solve $(x-2)(x+1)=10$. Check both answers before accepting them.]
  ]

  #block(breakable: false)[
    #example("5.7", title: "Keeping a solution that division would lose", solution: [
      Collect terms to get $3x(x-4)=0$. Thus $x=0$ or $x=4$. Division by $x$ assumes $x!=0$ and would lose the valid equality $0=0$.
    ])[Solve $3x^2=12x$. What assumption would division by $x$ make?]
  ]

  #block(breakable: false)[
    #activity([5.7])[A friend divides $2t^2+5t=0$ by $t$. Which solution remains and which disappears? Verify both.]
  ]

  #block(breakable: false)[
    #example("5.8", title: "Two factors, one answer", solution: [
      The first factors as $(2x-3)(x+2)=0$. The cross terms give $4x-3x=x$. Its roots are $3/2$ and $-2$. The second is $(2x-3)^2=0$. Both factors give $3/2$, a *repeated root*. We count one distinct solution.
    ])[Compare $2x^2+x-6=0$ with $4x^2-12x+9=0$.]
  ]

  #block(breakable: false)[
    #activity([5.8])[Factorise $6x^2-x-2$ and $9x^2+12x+4$. Find their zeros and identify any repeated root.]
  ]

  #h2[Solving using square roots]

  If a square is already visible, expanding it may hide the simplest route to the answer. First isolate the square. Then decide how many values the quantity inside it can take.

  #block(breakable: false)[
    #definition("Principal square root")[For $k>=0$, the symbol $sqrt(k)$ denotes the non-negative number whose square is $k$. For $k>0$, the equation $u^2=k$ has the two solutions $u=plus.minus sqrt(k)$. The symbol $plus.minus$ asks us to consider each sign separately.]
  ]

  #block(breakable: false)[
    #example("5.9", title: "A single value and a pair of solutions", solution: [
      Both expressions have value six. Squaring $-6$ gives $36$ and the principal root returns six. In general $sqrt(u^2)=abs(u)$. Thus $abs(u)=6$ allows $u=-6$ and $u=6$.
    ])[Evaluate $sqrt(36)$ and $sqrt((-6)^2)$. Then solve $u^2=36$.]
  ]

  #block(breakable: false)[
    #activity([5.9])[Evaluate $-sqrt(49)$ and $sqrt((-7)^2)$. Which values solve $z^2=49$?]
  ]

  #block(breakable: false)[
    #example("5.10", title: "Undoing operations in reverse order", solution: [
      Add five and divide by three to get $(x+2)^2=9$. Now $x+2=3$ or $x+2=-3$, giving $x=1$ or $x=-5$. Each is three units from $-2$.
    ])[Solve $3(x+2)^2-5=22$.]
  ]

  #block(breakable: false)[
    #activity([5.10])[Solve $2(3x-1)^2+1=33$. Check the value of the inner expression for each answer.]
  ]

  #block(breakable: false)[
    #example("5.11", title: "Keeping the exact distance", solution: [
      We have $x=5 plus.minus sqrt(12)=5 plus.minus 2sqrt(3)$. The roots are approximately $1.54$ and $8.46$. The exact forms show equal distances from five. Substitution gives $(plus.minus 2sqrt(3))^2=12$.
    ])[Solve $(x-5)^2=12$. Give exact answers, then approximate them to two decimal places.]
  ]

  #block(breakable: false)[
    #activity([5.11])[Solve $(x+1)^2=18$. Find the midpoint and distance between the two roots without rounding.]
  ]

  #block(breakable: false)[
    #example("5.12", title: "Stopping at the right moment", solution: [
      The first equation gives $(x-3)^2=-1$, which is impossible. With seven we get $(x-3)^2=0$, so only $x=3$ works. In fact the left side can never exceed seven.
    ])[Solve $7-2(x-3)^2=9$ over the real numbers. What if the right side is seven?]
  ]

  #block(breakable: false)[
    #activity([5.12])[For $2(x+4)^2+3=k$, choose a value of $k$ giving no real solution, one giving a single solution and one giving two. Give the solutions where possible.]
  ]

  #h2[Completing the square]

  How can we use square roots when the equation contains both $x^2$ and $x$? Start with $x^2+6x$. For a positive length $x$, picture a square of side $x$ and two strips of width three. Put one strip on the right and one below. What do you need to fill the corner?

  #figure(grid(columns: (100pt, 50pt), rows: (100pt, 50pt), align: center + horizon, stroke: 0.6pt + rgb("#356456"), fill: (i,j) => if i+j == 2 {rgb("#f9d8a0")} else if i+j == 0 {rgb("#e5f4ec")} else {rgb("#b5dfcf")}, [$x^2$], [$3x$], [$3x$], [$3 times 3$]), caption: [Completing a square of side $x+3$. The missing corner contributes nine square units.])

  Adding nine completes the square, so $x^2+6x+9=(x+3)^2$. If we want to rewrite the original expression without changing its value, we must take nine away again. The picture uses lengths, but expanding the brackets proves the identity for every real $x$.

  #block(breakable: false)[
    #example("5.13", title: "Finding the missing corner", solution: [
      Write $x^2+6x+9-9+5=(x+3)^2-4$. Expanding gives $x^2+6x+9-4$, as required. The expression is smallest at $x=-3$, where the square is zero.
    ])[Rewrite $x^2+6x+5$ as a square plus a constant. Check by expanding.]
  ]

  #block(breakable: false)[
    #activity([5.13])[Rewrite $x^2+8x+7$ in the same form. What is its smallest value, and where does it occur?]
  ]

  #block(breakable: false)[
    #definition("Completing the square")[Expanding $(x+h)^2$ gives $x^2+2h x+h^2$. To match $x^2+p x$, choose $2h=p$. Hence $ x^2+p x=(x+p/2)^2-(p/2)^2. $ Halve the signed coefficient of $x$ before squaring it.]
  ]

  #block(breakable: false)[
    #example("5.14", title: "Why the garden has a limit", solution: [
      Factor out the minus sign first. $ 10x-x^2=-(x^2-10x)=-((x-5)^2-25)=25-(x-5)^2. $ Every real square is non-negative. The largest possible area is therefore $25$ square metres, achieved by the five-metre square. An area of $26$ would require $(x-5)^2=-1$.
    ])[Express the area $10x-x^2$ as a constant minus a square. Could it reach $26$ square metres?]
  ]

  #block(breakable: false)[
    #activity([5.14])[Use the completed form to find the widths giving areas of $24$, $25$ and $20$ square metres. Which pair of widths is furthest apart?]
  ]

  When solving an equation, we can add the missing amount to both sides instead of adding and subtracting it on one side.

  #block(breakable: false)[
    #example("5.15", title: "An odd coefficient", solution: [
      Half of $-5$ is $-5/2$. Add $25/4$ to both sides. $ x^2-5x+25/4=2+25/4, quad (x-5/2)^2=33/4. $ Thus $x=(5 plus.minus sqrt(33))/2$. Keeping the fraction exact makes the square root of the denominator easy to read.
    ])[Solve $x^2-5x=2$ by completing the square.]
  ]

  #block(breakable: false)[
    #activity([5.15])[Solve $x^2+3x=1$. Why would adding $3/2$ to both sides fail to complete the square?]
  ]

  #block(breakable: false)[
    #example("5.16", title: "Making the leading coefficient one", solution: [
      Divide every term by two. Then $x^2+6x=-7/2$. Adding nine gives $(x+3)^2=11/2$, so $x=-3 plus.minus sqrt(22)/2$. Check that $2(x+3)^2-11$ expands to the original polynomial.
    ])[Solve $2x^2+12x+7=0$ by completing the square.]
  ]

  #block(breakable: false)[
    #activity([5.16])[Solve $3x^2-12x+8=0$ in the same way. Check by writing the polynomial as three times a square plus a constant.]
  ]

  #pagebreak(weak: true)
  #h2[The quadratic formula]

  We have just followed the same sequence several times. Can we do the algebra once for all coefficients, as we did with the printer's formula in Section 3?

  Start with $a x^2+b x+c=0$, where $a!=0$. Divide through by $a$ and move the constant to the right.
$ x^2+b/a x=-c/a. $
The coefficient of $x$ is now $b/a$. Half of this is $b/(2a)$. Add its square to both sides and use a common denominator on the right.
$ x^2+b/a x+b^2/(4a^2)=-c/a+b^2/(4a^2) $
$ (x+b/(2a))^2=(b^2-4a c)/(4a^2). $
Multiply by $4a^2$ to bring the denominator inside the square on the left.
$ (2a x+b)^2=b^2-4a c. $
This step works even for negative $a$. If the right side is non-negative, taking both possible signs gives $2a x+b=plus.minus sqrt(b^2-4a c)$. Subtract $b$ and divide the whole result by $2a$.

  #block(breakable: false)[
    #definition("Quadratic formula")[For $a x^2+b x+c=0$ with $a!=0$, define the *discriminant* $Delta=b^2-4a c$. When $Delta>=0$, all real roots are given by $ x=(-b plus.minus sqrt(Delta))/(2a). $]
  ]

  #block(breakable: false)[
    #example("5.17", title: "Keeping track of signs", solution: [
      Here $a=2$, $b=-7$ and $c=3$. Thus $Delta=(-7)^2-4(2)(3)=25$. Now $x=(7 plus.minus 5)/4$, giving $3$ and $1/2$. The checks are $18-21+3=0$ and $1/2-7/2+3=0$.
    ])[Use the formula for $2x^2-7x+3=0$. Verify the results.]
  ]

  #block(breakable: false)[
    #activity([5.17])[Use the formula for $-2x^2+5x+3=0$. Which sign in the numerator gives the smaller root? Why?]
  ]

  The square in the derivation gives a quick way to predict the number of answers. When $Delta>0$, the two possible values of $2a x+b$ are different and each gives exactly one $x$. When $Delta=0$, the two signs give the same value. When $Delta<0$, no real square can equal it.

  #figure(table(columns: 3,align: center,inset: 5pt,stroke: 0.45pt + rgb("#73988b"),fill: (_,j) => if j == 0 {rgb("#daf0e6")}, [Discriminant], [Values of $2a x+b$], [Distinct real roots], [$Delta>0$], [$-sqrt(Delta)$ and $sqrt(Delta)$], [Two], [$Delta=0$], [Zero], [One repeated root], [$Delta<0$], [None], [None]), caption: [The number of roots follows from the possible values of a real square.])

  #block(breakable: false)[
    #example("5.18", title: "Changing only the constant", solution: [
      Here $Delta=36-4c$. The values $4,0,-4$ give two roots, one repeated root and no real roots respectively. Completing the square gives the same information since $(x-3)^2=9-c$.
    ])[How many real roots does $x^2-6x+c=0$ have for $c=8,9,10$?]
  ]

  #block(breakable: false)[
    #activity([5.18])[For $2x^2+4x+k=0$, find the value of $k$ giving a repeated root. Give one value on each side of it and classify the roots.]
  ]

  #block(breakable: false)[
    #example("5.19", title: "Checking irrational roots together", solution: [
      The discriminant is $16+24=40$, so $x=(4 plus.minus 2sqrt(10))/6=(2 plus.minus sqrt(10))/3$. To check, expand $(3x-2)^2-10=3(3x^2-4x-2)$. Each candidate has $3x-2=plus.minus sqrt(10)$, so the left side is zero.
    ])[Solve $3x^2-4x-2=0$ exactly and verify both roots without rounding.]
  ]

  #block(breakable: false)[
    #activity([5.19])[Solve $2x^2+2x-3=0$. Use $(2x+1)^2$ to check both answers.]
  ]

  #block(breakable: false)[
    #example("5.20", title: "Choosing a method", solution: [
      The common factor $x$ gives zero and eight in the first. A square is isolated in the second, giving $4 plus.minus sqrt(7)$. In the third the formula gives $(-3 plus.minus sqrt(29))/10$ without searching for factors.
    ])[How would you start on $x^2-8x=0$, $(x-4)^2=7$ and $5x^2+3x-1=0$?]
  ]

  #block(breakable: false)[
    #activity([5.20])[Choose a method for each equation and explain your choice. Solve $x^2-49=0$, $x^2+10x+25=0$ and $4x^2-x-1=0$.]
  ]

  #h2[Applications of quadratic equations]

  A root answers an algebraic question. To decide what it tells us about a garden or a moving ball, we need to remember what the unknown measures. Write down the permitted values before solving.

  #block(breakable: false)[
    #example("5.21", title: "A rectangular stage", solution: [
      If the width is $w$ metres, we require $w>0$ and $w(w+2)=48$. Factorising gives $(w+8)(w-6)=0$. The root $-8$ would give two negative lengths. The stage measures six metres by eight metres, with area $48$ square metres.
    ])[A stage covers $48$ square metres. Its length exceeds its width by two metres. Find its dimensions.]
  ]

  #block(breakable: false)[
    #activity([5.21])[A screen has area $40$ square metres and its width exceeds its height by three metres. Find both dimensions and explain the rejected root.]
  ]

  #block(breakable: false)[
    #example("5.22", title: "A path inside a garden", solution: [
      Measure the width $w$ in metres. We need $0<w<4$ to leave a lawn. The path takes twice its width from each dimension. $ (12-2w)(8-2w)=32 $ Expanding and dividing by four gives $w^2-10w+16=0$, so $(w-2)(w-8)=0$. Only $w=2$ is feasible. The lawn measures eight metres by four metres.
    ])[A path of uniform width follows all four edges inside a garden measuring $12$ m by $8$ m. The central lawn covers $32$ square metres. How wide is the path?]
  ]

  #block(breakable: false)[
    #activity([5.22])[Keep the garden but increase the lawn to $60$ square metres. Predict the direction of change, then solve. Why is the larger root impossible?]
  ]

  #figure(box(width:180pt,height:120pt,fill:rgb("#fae6bf"),stroke:0.7pt + rgb("#846838"))[
    #place(center+horizon,rect(width:120pt,height:60pt,fill:rgb("#d3ecdb"),stroke:0.7pt + rgb("#356456"))[#align(center+horizon)[Lawn #linebreak() $8 times 4$]])
    #place(top+center,dy:9pt,[Path])
    #place(left+horizon,dx:5pt,[$2$ m])
  ],caption:[The twelve-by-eight garden with the two-metre path. The same width is removed at both ends of each dimension.])

  A time can also have two algebraic values. Whether to keep both depends on the interval over which the model applies.

  #block(breakable: false)[
    #example("5.23", title: "Passing the same height twice", solution: [
      Setting $h=0$ gives $5t(4-t)=0$, so the flight lasts four seconds. For $h=15$, divide by $-5$ after collecting terms to get $t^2-4t+3=0$. The roots are one and three seconds. Both are within the flight. Since $h=20-5(t-2)^2$, the ball passes fifteen metres on the way up and again on the way down.
    ])[A ball is thrown upwards from ground level. In a simplified model its height in metres is $h=20t-5t^2$ at time $t$ seconds from release until landing. When is it fifteen metres high?]
  ]

  #block(breakable: false)[
    #activity([5.23])[When is the same ball ten metres high? Give exact times. How long does it spend above ten metres?]
  ]

  #block(breakable: false)[
    #example("5.24", title: "When an observation disagrees with a model", solution: [
      We would need $5t^2-20t+22=0$. Its discriminant is $400-440=-40$. The model cannot produce the reported height. This agrees with its maximum of twenty metres. Check both the measurement and the assumed launch conditions.
    ])[A spectator reports that the ball reached $22$ metres. Test the report using the discriminant. What can you conclude?]
  ]

  #block(breakable: false)[
    #activity([5.24])[A second flight is modelled by $h=30t-5t^2$. Does this model allow a height of $40$ metres? Find any times and check that they occur before landing.]
  ]

  #pagebreak(weak: true)
  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    The same quadratic can reveal different information in different forms. For the garden, $(x-3)(x-7)=0$ gives the two widths directly. The area formula $25-(x-5)^2$ tells us why there is a limit and where it occurs.
  ]

  - Simplify before classifying an equation. In $a x^2+b x+c=0$, check $a!=0$ and keep the signs of the coefficients.
  - Set a product equal to zero before using the zero-product property. Dividing by an unknown factor can discard a root.
  - Isolate a square when possible. Remember both signs for a positive right side and only one root for zero.
  - To complete the square, first make the leading coefficient one. Halve the linear coefficient and square the result.
  - The sign of $Delta=b^2-4a c$ tells you how many real roots to expect. Use $x=(-b plus.minus sqrt(Delta))/(2a)$ when $Delta>=0$.
  - Check each candidate against the original equation, units and practical restrictions.

  #h2(numbered: false)[From exact values to a range]

  Suppose the gardener now asks for *at least* $21$ square metres. The widths three and seven still work, but so does five. What about $3.1$ or $6.95$?

  From $25-(x-5)^2>=21$ we see that the width can be at most two metres away from five. Every width from three to seven metres works, including both ends. In Section 6 we shall learn how to describe such ranges using inequalities and intervals.

  #pagebreak(weak: true)
  #h2(numbered: false)[Exercises for Section 5]

  #block(breakable: false)[
    #prompt([5.1])[
      Consider $(x+1)(x-4)=2x+2$.
      + Write the equation in standard form and identify $a,b,c$.
      + A student divides both sides by $x+1$. Find the resulting answer and the excluded value.
      + Factorise without dividing and test both candidates in the original equation.
    ]
  ]

  #block(breakable: false)[
    #prompt([5.2])[
      A polynomial is given by $P(x)=6x^2+7x-3$.
      + Show that $P(x)=(3x-1)(2x+3)$.
      + Find all zeros of $P$.
      + Solve $P(x)=-3$ and explain why the answers change.
    ]
  ]

  #block(breakable: false)[
    #prompt([5.3])[
      A sensor reading is modelled by $R=12-3(t-5)^2$ for $0<=t<=10$.
      + Find all times when $R=6$. Give exact values.
      + Find the largest reading and when it occurs.
      + For which real values of $k$ does $R=k$ have exactly two permitted times? Check the endpoints.
    ]
  ]

  #block(breakable: false)[
    #prompt([5.4])[
      Consider $2x^2-10x+1=0$.
      + Divide by two and complete the square.
      + Find the exact roots and their midpoint.
      + Check the answers using the quadratic formula.
    ]
  ]

  #block(breakable: false)[
    #prompt([5.5])[
      Consider $3x^2+6x+c=0$.
      + Find the discriminant in terms of $c$.
      + Find the constant giving a repeated root and identify that root.
      + Solve for $c=-1$ and explain what happens for $c=4$.
    ]
  ]

  #block(breakable: false)[
    #prompt([5.6])[
      A model rocket rises from a platform. Its height in metres is $h=5+20t-5t^2$ from launch at $t=0$ seconds until it hits the ground.
      + Complete the square and find the greatest height.
      + When is it twenty metres above the ground? Interpret both answers.
      + Find the landing time to two decimal places. Explain the other root.
    ]
  ]
]
