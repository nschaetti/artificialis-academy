#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Expanding Algebraic Expressions]

  The village hall has a square dance floor made of removable tiles. For the next supper, the organisers want to add two rows along one edge and two columns along the adjoining edge. A volunteer measures the old floor, counts $x$ tiles along each side and orders $4x$ extra tiles.

  Try drawing the old floor with five tiles along each side. Extend it to a square seven tiles wide. Where will the volunteer run out of tiles? Keep your drawing. Later in this section we shall use it to explain a common mistake in algebra.

  #h2[The distributive law]

  In Section 2 we collected $3x+2x$ into $5x$. Now we shall read the same arithmetic law in the other direction. Why take a short expression and make it longer? Sometimes the longer form makes a calculation easier, or reveals a quantity we need to count.

  #block(breakable: false)[
    #example("3.1", title: "Near a round number", solution: [
      Imagine paying CHF 50 for each ticket and receiving one franc back for each. We get $8(50-1)=8 times 50-8 times 1=392$. Subtracting just one franc would account for only one ticket.
    ])[Find the cost in francs of eight tickets at CHF 49 each without long multiplication.]
  ]

  #block(breakable: false)[
    #activity([3.1])[Find $6 times 98$ by starting from six hundreds. Then calculate $6 times 102$ using the same starting point. Explain why the two answers are equally far from $600$.]
  ]

  #block(breakable: false)[
    #definition("Expansion")[To *expand* a product over a sum, multiply each term in the sum by the outside factor. For real numbers $a,b,c$, the distributive law gives $a(b+c)=a b+a c$ and $a(b-c)=a b-a c$.]
  ]

  Look at the hall before the floor is extended. Suppose we add only the two new columns. A vertical line separates the old square from the new strip. Trace the height of each piece with your finger.

  #let tile(w, h, shade, body) = rect(width: w, height: h, inset: 0pt, fill: rgb(shade), stroke: 0.65pt + rgb("#315b52"))[#align(center + horizon, body)]
  #let mint = "d9eee4"
  #let sand = "fae4be"
  #let blue = "d9e8f5"
  #let rose = "f5d5cf"
  #diagram(
    grid(columns: (24pt, 78pt, 36pt), rows: (17pt, 78pt), align: center + horizon,
      [], [$x$], [$2$],
      [$x$], tile(78pt, 78pt, mint, [$x^2$]), tile(36pt, 78pt, sand, [$2x$]),
    ),
    [The new columns have the same height as the old floor. Lengths count tile edges.],
  )

  #block(breakable: false)[
    #example("3.2", title: "Two ways to count a rectangle", solution: [
      Each of the $x$ rows now holds $x+2$ tiles. Alternatively, count the old square and the strip separately. Thus $x(x+2)=x^2+2x$. At five we have $5 times 7=35$ and $25+10=35$.
    ])[Give two expressions for the total number of tiles after adding just the columns. Check them for a floor five tiles wide.]
  ]

  #block(breakable: false)[
    #activity([3.2])[Start instead with a rectangle $h$ tiles high and $w$ tiles wide. Add three columns on the left and one on the right. Count the tiles by rows and by regions. Give the total when $h=4$ and $w=7$.]
  ]

  A diagram counts whole tiles or measures positive lengths. The algebraic law also applies to fractions and negative numbers. We can even use an entire expression as the outside factor. First decide what is being multiplied by the bracket.

  #block(breakable: false)[
    #example("3.3", title: "A factor on the right", solution: [
      Commutativity gives $(p+4)q=q(p+4)$. Distributing gives $q p+4q$. For $q=-2$ this becomes $-2p-8$. Both contributions change sign because the factor multiplies the whole sum.
    ])[Expand $(p+4)q$ and explain how to read the result when $q=-2$.]
  ]

  #block(breakable: false)[
    #activity([3.3])[Expand $(u-v)k$. Evaluate the product and the expanded form separately at $u=3,v=5,k=-4$. Explain why the answer is positive.]
  ]

  #h2[Expanding single parentheses]

  A useful first step is to mark the factor immediately outside the parentheses. If you see a subtraction inside, think of the subtracted quantity as a signed term. For instance, the terms inside $4(3x-2)$ are $3x$ and $-2$. The four multiplies both.

  #block(breakable: false)[
    #example("3.4", title: "Multiplying each term", solution: [
      The products are $4 times 3x=12x$ and $4 times (-2)=-8$. Hence $4(3x-2)=12x-8$. At $x=0$ only the constant term survives, and the original gives $4(-2)=-8$.
    ])[Expand $4(3x-2)$ and check the constant term without choosing a complicated value of $x$.]
  ]

  #block(breakable: false)[
    #activity([3.4])[Expand $5(2t+3)$ and $3(4t-5)$. Check both at zero. Would that check detect a mistake in the coefficient of $t$? Explain.]
  ]

  A change of sign outside the parentheses affects every product. Before calculating, predict the signs of the coefficients. Remember that a negative coefficient can give a positive term value when the input is negative.

  #block(breakable: false)[
    #example("3.5", title: "A negative multiplier", solution: [
      Treat the second term as $-5$. The products are $(-3)(2y)=-6y$ and $(-3)(-5)=15$. Hence $-3(2y-5)=-6y+15$. At $y=1$ the bracket is $-3$, so the result should be nine. The expansion gives $-6+15=9$.
    ])[Expand $-3(2y-5)$. Why does the constant become positive?]
  ]

  #block(breakable: false)[
    #activity([3.5])[Expand $-2(5-3s)$ and $-2(5+3s)$. Evaluate each at $s=-1$. How does the sign inside the bracket affect the coefficient of $s$?]
  ]

  What multiplies a bracket when there is only a minus sign in front of it? Suppose you have CHF 40 and pay for two items together. Deducting their total must deduct each price. The multiplier is $-1$.

  #block(breakable: false)[
    #example("3.6", title: "Subtracting a discounted price", solution: [
      The payment is $p-4$. The change is $40-(p-4)=40+(-1)(p-4)=40-p+4$. The discount increases the change. At $p=18$ the payment is CHF 14 and the change is CHF 26.
    ])[A ticket normally costs $p$ francs. A voucher reduces its price by CHF 4. Express the change from CHF 40, assuming $4 <= p <= 44$.]
  ]

  #block(breakable: false)[
    #activity([3.6])[A learner writes $30-(2x-7)=30-2x-7$. Test the claim at $x=5$. Explain the error and give a correct expression without brackets.]
  ]

  More terms mean more products. If the bracket contains three terms, expect three products before collecting. An addition outside the product stays where it is.

  #block(breakable: false)[
    #example("3.7", title: "Three terms and a separate constant", solution: [
      The nine is a separate term. The product contributes $6a-2b+8$, so the result is $9+6a-2b+8=6a-2b+17$.
    ])[Expand $9+2(3a-b+4)$. Which quantity is outside the reach of the multiplier?]
  ]

  #block(breakable: false)[
    #activity([3.7])[Expand and simplify $7-3(2m-n-4)$. Write all three products before collecting. Check at $m=1,n=-2$.]
  ]

  #h2[Products of algebraic expressions]

  Before multiplying two sums we need to know how to multiply two individual terms. Think of the powers as instructions to repeat factors. In $x^2 times x^3$ we have two copies of $x$ followed by another three. Counting gives $x^5$.

  #block(breakable: false)[
    #definition("Monomials and binomials")[A *monomial* is a number or a product of a numerical coefficient and variables with non-negative whole-number exponents. A *binomial* is a sum of two unlike monomials, including a difference such as $x-3$. Three unlike terms give a *trinomial*.]
  ]

  #block(breakable: false)[
    #example("3.8", title: "Separating the factors", solution: [
      Reorder the factors to obtain $(-2 times 3)(x^2 x)(y y^3)=-6x^3 y^4$. Multiply the coefficients. Add exponents only for factors with the same base. There are three copies of $x$ and four of $y$.
    ])[Multiply $(-2x^2 y)(3x y^3)$. Which numbers are multiplied and which are added?]
  ]

  #block(breakable: false)[
    #activity([3.8])[Multiply $(-4a b^2)(-2a^3 b)$. Compare your result with $(-4a b^2)+(-2a^3 b)$. Why does the rule for exponents apply to only one of these calculations?]
  ]

  We can now put a monomial outside a bracket. Keep its sign, its numerical coefficient and every variable together until each multiplication is complete.

  #block(breakable: false)[
    #example("3.9", title: "A variable in the multiplier", solution: [
      The largest power comes from $x times x^2=x^3$. The three products give $3x(2x^2-x+4)=6x^3-3x^2+12x$. Every term still contains the outside factor $x$, so all vanish at zero.
    ])[Expand $3x(2x^2-x+4)$. Predict the highest power of $x$ before multiplying.]
  ]

  #block(breakable: false)[
    #activity([3.9])[Expand $-2y(3y^2+4y-5)$. Check at $y=-1$. Why should there be no non-zero constant term?]
  ]

  For two binomials, use the same law twice. First regard the entire second bracket as a single quantity. For example, if $B=x+4$, then $(x+1)B=x B+1B$. Now put $x+4$ back in place of $B$ and distribute again.

  #let area-grid(a, b, c, d, aa, ab, ba, bb, w: 76pt, h: 76pt, side: 38pt, bottom: 38pt) = grid(
    columns: (30pt, w, side), rows: (18pt, h, bottom), align: center + horizon,
    [], a, b,
    c, tile(w, h, mint, aa), tile(side, h, sand, ab),
    d, tile(w, bottom, blue, ba), tile(side, bottom, rose, bb),
  )
  #diagram(
    area-grid([$x$], [$4$], [$x$], [$1$], [$x^2$], [$4x$], [$x$], [$4$], side: 48pt, bottom: 19pt),
    [A rectangle of width $x+4$ and height $x+1$. Each row meets each column once.],
  )

  #block(breakable: false)[
    #example("3.10", title: "Accounting for every pairing", solution: [
      The top row has area $x(x+4)$ and the bottom row has area $1(x+4)$. Thus $ (x+1)(x+4) &= x^2+4x+x+4 \ &= x^2+5x+4. $ The right strip above the corner contributes $4x$ and the lower strip to its left contributes $x$.
    ])[Expand $(x+1)(x+4)$. Point to the two regions that together contribute $5x$.]
  ]

  #block(breakable: false)[
    #activity([3.10])[Sketch a rectangle of width $t+2$ and height $t+6$ for positive $t$. Label all four regions and expand the area. Use $t=3$ to compare the sum of the four areas with the whole rectangle.]
  ]

  A rectangle cannot have negative length. We can still use a grid to organise signed products. Each cell now records the product of its row and column labels. For a binomial times a trinomial we need six cells.

  #diagram(
    box(grid(columns: 4, align: center, inset: 6pt, stroke: 0.5pt + rgb("#53776d"),
      fill: (i, j) => if i == 0 or j == 0 { rgb("#d9eee4") },
      [$times$], [$x^2$], [$3x$], [$-4$],
      [$x$], [$x^3$], [$3x^2$], [$-4x$],
      [$-2$], [$-2x^2$], [$-6x$], [$8$],
    )),
    [A multiplication grid for $(x-2)(x^2+3x-4)$. Include the sign in every label.],
  )

  #block(breakable: false)[
    #example("3.11", title: "Six products, four terms", solution: [
      Add $x^3+3x^2-4x$ and $-2x^2-6x+8$. The sum is $x^3+x^2-10x+8$. At $x=2$ the original product is zero. The expansion gives $8+4-20+8=0$.
    ])[Read the grid by rows. Collect the products and check the result using a value that makes the first bracket zero.]
  ]

  #block(breakable: false)[
    #activity([3.11])[Make a grid for $(x+3)(2x^2-x-5)$. List the six products, collect and check at $x=-3$. How many cells would you need for two trinomials?]
  ]

  #h2[Fundamental algebraic identities]

  Return to the dance floor. With five tiles along each side, the volunteer ordered twenty extra tiles. The new floor needs $49-25=24$ extra tiles. What accounts for the difference?

  #diagram(
    area-grid([$x$], [$2$], [$x$], [$2$], [$x^2$], [$2x$], [$2x$], [$4$]),
    [Only the old square and the two strips are covered by $x^2+4x$. The corner needs four more tiles.],
  )

  #block(breakable: false)[
    #example("3.12", title: "Finishing the floor", solution: [
      Each strip contributes $2x$ tiles and the corner contributes $2 times 2=4$. We need $4x+4$ extra tiles. With an extension of $b$, each strip contributes $b x$ and the corner contributes $b^2$. The total area becomes $x^2+2b x+b^2$.
    ])[Find the number of extra tiles for any original side $x$. What happens if we extend both dimensions by $b$ instead of two?]
  ]

  #block(breakable: false)[
    #activity([3.12])[A square of side $12$ cm grows to a square of side $15$ cm. Find the additional area by counting the strips and corner. Check by subtracting the original area from the new area.]
  ]

  #block(breakable: false)[
    #definition("Square of a sum")[For all real $a$ and $b$, $ (a+b)^2=(a+b)(a+b)=a^2+2a b+b^2. $ The two cross products $a b$ and $b a$ give the middle term.]
  ]

  The geometry explains the two copies for positive lengths. Distributing the product establishes the identity for all real inputs. In particular, the tempting equation $(a+b)^2=a^2+b^2$ holds only when $2a b=0$, that is, when at least one of $a,b$ is zero.

  #block(breakable: false)[
    #example("3.13", title: "Squaring a whole term", solution: [
      Take $a=3t$ and $b=2$. The terms are $(3t)^2=9t^2$, $2(3t)(2)=12t$ and $2^2=4$. The result is $9t^2+12t+4$. At zero the middle term vanishes, so $9t^2+4$ would also pass that test.
    ])[Expand $(3t+2)^2$. How could a check at zero fail to reveal a missing term?]
  ]

  #block(breakable: false)[
    #activity([3.13])[Expand $(2p+5q)^2$. A friend proposes $4p^2+25q^2$. Find one pair of inputs where the two forms agree and another where they disagree. State exactly when they agree.]
  ]

  Now shrink a square of side $a$ by removing a strip of width $b$ along the right and another along the bottom. Take $0<b<a$. If both strips run the full length $a$, how many times have you removed their shared corner?

  #diagram(
    area-grid([$a-b$], [$b$], [$a-b$], [$b$], [$(a-b)^2$], [$b(a-b)$], [$b(a-b)$], [$b^2$], side: 47pt, bottom: 47pt),
    [The right column and the bottom row overlap in a square of area $b^2$.],
  )

  #block(breakable: false)[
    #definition("Square of a difference")[For all real $a$ and $b$, $ (a-b)^2=(a-b)(a-b)=a^2-2a b+b^2. $ The last product is $(-b)(-b)=b^2$.]
  ]

  #block(breakable: false)[
    #example("3.14", title: "Restoring the overlap", solution: [
      Subtracting two full strips removes their overlap twice. Adding back one copy gives $a^2-2a b+b^2$. For $97=100-3$ we get $10000-600+9=9409$.
    ])[Explain the positive last term geometrically. Use the identity to calculate $97^2$.]
  ]

  #block(breakable: false)[
    #activity([3.14])[Expand $(4x-3)^2$ and check at $x=1$. Calculate $49^2$ by a similar method. Why would subtracting the last square give an answer that is too small?]
  ]

  Compare the two products $(a-b)(a-b)$ and $(a-b)(a+b)$. Only one sign has changed. Write out the cross products before reading on. Which pair cancels?

  #block(breakable: false)[
    #definition("Difference of two squares")[For all real $a$ and $b$, $ (a-b)(a+b)=a^2+a b-b a-b^2=a^2-b^2. $ Here the opposite cross products sum to zero.]
  ]

  For a geometric explanation, cut a square of side $b$ from the lower right corner of a square of side $a$, with $0<b<a$. The piece below the top rectangle can be rotated and placed against its right edge.

  #diagram(
    grid(columns: 3, column-gutter: 8pt, align: center + horizon,
      grid(columns: 2, gutter: 0pt,
        grid.cell(colspan: 2, tile(90pt, 58pt, mint, [$a(a-b)$])),
        tile(58pt, 32pt, sand, [$b(a-b)$]), rect(width: 32pt, height: 32pt, stroke: (paint: gray, dash: "dashed"), inset: 0pt)[#align(center + horizon)[$b^2$]],
      ),
      [$arrow.r$],
      grid(columns: 2, gutter: 0pt, tile(90pt, 58pt, mint, [$a(a-b)$]), tile(32pt, 58pt, sand, [#rotate(-90deg, reflow: true, box(width: 57pt, align(center)[$b(a-b)$]))])),
    ),
    [Leave out the dashed square. Rotating the lower piece gives a rectangle of height $a-b$ and width $a+b$.],
  )

  #block(breakable: false)[
    #example("3.15", title: "Numbers equally far from a centre", solution: [
      The numbers are $40+3$ and $40-3$. Their product is $40^2-3^2=1600-9=1591$. The two contributions of size $40 times 3$ cancel.
    ])[Calculate $43 times 37$ mentally. Why is the centre useful?]
  ]

  #block(breakable: false)[
    #activity([3.15])[Use the difference of squares to find $58 times 62$. Then expand $(5u-2v)(5u+2v)$ and name the two terms that disappear.]
  ]

  #block(breakable: false)[
    #example("3.16", title: "An identity or a coincidence?", solution: [
      At $x=0$ we get nine on the left and negative nine on the right. In general subtracting the right side from the left gives $18-6x$. This is zero only at $x=3$.
    ])[A learner claims $(x-3)^2=x^2-9$ after testing $x=3$. Decide whether the claim is an identity. When does it hold?]
  ]

  #block(breakable: false)[
    #activity([3.16])[Compare $(z+2)^2$ and $(z-2)^2$. Try zero and one, then use expansions to decide for which real values they agree.]
  ]

  #h2[Simplifying expanded expressions]

  A product shows its factors. An expanded sum shows the contribution from each power of a variable. We often need to move between these views. In a long calculation, keep a line for the individual products before collecting terms. That line will help you locate any missing sign.

  #block(breakable: false)[
    #example("3.17", title: "Collecting across brackets", solution: [
      Distribute first to get $2x+6+3x-12$. Collecting gives $5x-6$. The three deductions of four outweigh the two additions of three. At zero we see the net change $6-12=-6$ directly.
    ])[Simplify $2(x+3)+3(x-4)$. Why does the constant term come out negative?]
  ]

  #block(breakable: false)[
    #activity([3.17])[Simplify $4(2a-1)-3(a+2)$. Check at $a=2$ using both forms. Which form makes the value at zero easier to read?]
  ]

  When subtracting an entire product, keep the result of its expansion inside brackets until you are ready to subtract every term. A missing pair of brackets here can change several signs at once.

  #block(breakable: false)[
    #example("3.18", title: "Predicting a cancellation", solution: [
      Each product starts with $x^2$. Keeping the second expansion together gives $ (x^2+3x-4)-(x^2-x-6) \ = x^2+3x-4-x^2+x+6 = 4x+2. $ The two square terms cancel. At zero we get $-4-(-6)=2$ as expected.
    ])[Simplify $(x+4)(x-1)-(x+2)(x-3)$. Which terms must disappear?]
  ]

  #block(breakable: false)[
    #activity([3.18])[Simplify $(y-1)^2-(y-4)(y+1)$. Predict the highest possible power after subtraction. Check the answer at $y=-1$.]
  ]

  #block(breakable: false)[
    #example("3.19", title: "Choosing a form for a purpose", solution: [
      At six the first factor is zero. At ten the expanded form gives $100-36=64$. The expanded form also shows that changing the sign of $t$ leaves the result unchanged, since $(-t)^2=t^2$.
    ])[The same quantity is written as $(t-6)(t+6)$ and $t^2-36$. Which form would you use to evaluate it at six? At ten? Which makes it easy to compare the values at $t$ and $-t$?]
  ]

  #block(breakable: false)[
    #activity([3.19])[For $x(x+8)$ and $x^2+8x$, explain which form makes the two zeros easiest to find and which shows the coefficient of $x$. Write a third form using $(x+4)^2$ and verify it.]
  ]

  A numerical check can be designed to expose a particular error. Zero isolates a constant term. One is quick to use but hides the difference between powers. A negative input is useful for checking signs. Choose a value on which the competing predictions differ.

  #block(breakable: false)[
    #example("3.20", title: "A test that misses a mistake", solution: [
      At one both give twelve. At zero the product gives six and the proposed sum gives five. Expanding systematically gives $x^2+3x+2x+6=x^2+5x+6$. The test revealed an error. The expansion establishes the correct identity.
    ])[Someone expands $(x+2)(x+3)$ as $x^2+6x+5$. The check at one succeeds. Find a more informative test and repair the work.]
  ]

  #block(breakable: false)[
    #activity([3.20])[A student proposes $(2x-1)^2=2x^2-2x+1$. Test zero and one. Choose a negative input that reveals the error. Correct the expansion and explain both incorrect coefficients.]
  ]

  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    Each term in one factor meets each term in the other. A missing product is like the missing corner of the dance floor. Drawing the regions or recording the products in a grid gives you a way to check that every part is present.
  ]

  - Carry the sign with each term. A minus before a bracket multiplies every term by $-1$.
  - Multiply numerical coefficients and add exponents of equal bases when multiplying monomials. When collecting like terms, add the coefficients and retain the variable part.
  - In $(a+b)^2$ and $(a-b)^2$ the cross products reinforce one another, giving $+2a b$ and $-2a b$ respectively. In $(a+b)(a-b)$ they cancel.
  - Use a product to spot zero factors. Use an expanded form to compare coefficients. Substitution can uncover errors, while the distributive law justifies the expansion.

  If the next volunteer sees $x^2+4x+4$ on the order sheet, can they recover the side length $x+2$ of the completed square? Section 4 works backwards from sums to products. This is *factorisation*.

  #pagebreak(weak: true)
  #h2(numbered: false)[Exercises for Section 3]

  #block(breakable: false)[
    #prompt([3.1])[
      A theatre has $r$ rows of $24$ seats. Two seats in each row are reserved for staff.
      + Count the seats available to visitors in two ways. Explain each term.
      + Calculate the capacity for $19$ rows using a nearby round number.
      + Explain what $24r-2$ would mean and when it gives the correct count.
    ]
  ]

  #block(breakable: false)[
    #prompt([3.2])[
      A calculation starts with $12-2(3x-4+y)$.
      + Write all three products and simplify.
      + A student obtains $4-6x+2y$. Identify both sign errors.
      + Find a value of $y$ that hides both errors together. Explain why changing $x$ alone cannot expose them at this value.
    ]
  ]

  #block(breakable: false)[
    #prompt([3.3])[
      Consider $(2x-3)(x^2+2x-4)$.
      + Use a grid to record every product.
      + Collect the terms. Explain why there are fewer terms than cells.
      + Check at $x=3/2$ and explain the choice.
    ]
  ]

  #block(breakable: false)[
    #prompt([3.4])[
      A square sheet has side $a$ cm. Take $a>3$.
      + Compare the areas of squares with sides $a+3$ and $a-3$ by expanding both. Find the difference, larger minus smaller.
      + A rectangle has dimensions $a+3$ by $a-3$. Compare its area with the original square.
      + For $a=20$ check both results directly from the dimensions.
    ]
  ]

  #block(breakable: false)[
    #prompt([3.5])[
      Two suppliers quote $n(n+6)+12$ and $(n+3)^2+3$ francs for the same order of $n$ kits.
      + Compare the quotes at $n=2$ and $n=10$.
      + Decide whether one supplier ever charges less. Justify your answer for every positive whole $n$.
      + A third supplier quotes $(n+2)(n+4)+5$. Find the price difference from the first supplier without testing further orders.
    ]
  ]
]
