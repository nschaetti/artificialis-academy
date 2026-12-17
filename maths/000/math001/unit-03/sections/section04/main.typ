#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Factorisation]

  The floor plan from Section 3 has gone missing. All that remains is the order for $x^2+4x+4$ tiles and a note saying that the finished floor must be square. Could you reconstruct the plan from the order?

  Put aside the $x^2$ tiles for the old square. Split the $4x$ tiles into two equal strips. How wide is each strip if its length is $x$? Where do the four loose tiles go?

  #let piece(w,h,col,label) = rect(width: w, height: h, inset: 0pt, stroke: 0.6pt + rgb("#315b52"), fill: rgb(col), align(center + horizon, label))
  #let mint = "d9eee4"
  #let gold = "fae4be"
  #let sky = "d9e8f5"
  #let rose = "f5d5cf"
  #let corner = grid(columns: 2, ..(piece(12pt,12pt,rose,[]),)*4)
  #diagram(
    grid(columns: 3, column-gutter: 13pt, align: center + horizon,
      grid(columns: 2, gutter: 6pt,
        piece(60pt,60pt,mint,[$x^2$]), piece(24pt,60pt,gold,[$2x$]),
        piece(60pt,24pt,sky,[$2x$]), corner),
      [$arrow.r$],
      grid(columns: 2,
        piece(60pt,60pt,mint,[$x^2$]), piece(24pt,60pt,gold,[$2x$]),
        piece(60pt,24pt,sky,[$2x$]), corner),
    ),
    [Each strip is two tiles wide. The four loose tiles complete a corner two tiles by two.],
  )

  The order describes the pieces. The product $(x+2)(x+2)$ tells us the dimensions. We have recovered the side length $x+2$ without deciding how large the original square was.

  #h2[Understanding factorisation]

  #block(breakable: false)[
    #definition("Factorisation")[To *factorise* an expression is to write it as an equivalent product. The quantities being multiplied are its *factors*. Reading the distributive law from a sum towards a product gives $a b+a c=a(b+c)$.]
  ]

  Read $a b+a c$ aloud as “$b$ lots of $a$ and $c$ lots of $a$”. How many lots of $a$ are there altogether? This way of reading a sum can save arithmetic even when there are no letters.

  #block(breakable: false)[
    #example("4.1", title: "A quicker count", solution: [
      Each batch contains the same number of programmes. Count the batches first. $ 37 times 18+37 times 12=37(18+12)=37 times 30=1110. $ Expanding the middle expression recovers the two deliveries.
    ])[A printer produces $37$ programmes per batch. There are $18$ batches before lunch and $12$ afterwards. Calculate $37 times 18+37 times 12$ without finding the two subtotals.]
  ]

  #block(breakable: false)[
    #activity([4.1])[Calculate $46 times 73-46 times 23$ by finding a shared factor. Explain what the subtraction inside your bracket represents.]
  ]

  A sum can have several useful product forms. Imagine a rectangular banner assembled from two panels. The panels have a common height. Their areas alone may allow more than one choice of that height.

  #block(breakable: false)[
    #example("4.2", title: "One area, two layouts", solution: [
      For height two, $8x+12=2(4x+6)$, so the width is $4x+6$ metres. For height four, $8x+12=4(2x+3)$, giving a width of $2x+3$ metres. Multiplying each height by its width gives the same area.
    ])[For positive $x$, a banner has area $8x+12$ square metres. Give possible widths for heights of two metres and four metres.]
  ]

  #block(breakable: false)[
    #activity([4.2])[A display has area $12t+18$ square metres with $t>0$. Find its width if the height is three metres, then six metres. What happens to the width when the height doubles?]
  ]

  A product can reveal something that is hard to see in a sum. In particular, a product of real numbers is zero precisely when at least one factor is zero. For instance, if $a b=0$ and $a != 0$, dividing both sides by $a$ gives $b=0$.

  #block(breakable: false)[
    #example("4.3", title: "Spotting zeros", solution: [
      The floor plan gives $(x+2)(x+2)$. The only way to obtain zero is $x+2=0$, so $x=-2$. Substitution gives $4-8+4=0$. A negative tile count is outside the original problem.
    ])[Find all real inputs for which $x^2+4x+4$ is zero. Could any of them describe the old floor?]
  ]

  #block(breakable: false)[
    #activity([4.3])[Expand $(t-3)(t+5)$. Use the product to find every input giving zero. Check both in the expanded form. Which form makes the constant term easiest to read?]
  ]

  #h2[Common factors]

  Look for a factor present in every term. Ask what must multiply it to rebuild each original term. These missing multipliers go inside the bracket, in the same order as the terms you started with.

  #block(breakable: false)[
    #definition("Greatest common factor")[For non-zero monomials with integer coefficients, the *greatest common factor* (GCF) uses the greatest positive common divisor of the numerical coefficients and the smallest exponent of each variable across all terms. An absent variable has exponent zero.]
  ]

  #block(breakable: false)[
    #example("4.4", title: "Choosing the numerical factor", solution: [
      Taking out three gives $3(6a+10b)$. The terms inside still share two. Since the greatest common divisor of $18$ and $30$ is six, we can go directly to $6(3a+5b)$. The remaining coefficients share no integer factor above one.
    ])[Both three and six divide the coefficients of $18a+30b$. What changes if we take out six first?]
  ]

  #block(breakable: false)[
    #activity([4.4])[Factorise $28m-42n+70$ using the greatest common numerical factor. Show how you could reach the same result by taking out seven first.]
  ]

  For letters, think of the factors as objects you can take from each term. If one term has three copies of $x$ and the other has two, you can take two from both. Taking a third from the second term would require a negative exponent.

  #diagram(
    grid(columns: 4, align: center, inset: 5pt, stroke: 0.5pt + rgb("#53776d"),
      fill: (i,j) => if j == 0 { rgb(mint) } else if j == 3 { rgb(gold) },
      [Term], [Coefficient], [Copies of $x$], [Copies of $y$],
      [$12x^3 y$], [$12$], [$3$], [$1$],
      [$18x^2 y^2$], [$18$], [$2$], [$2$],
      [Shared part], [$6$], [$2$], [$1$],
    ),
    [Use the greatest common divisor for the numbers and the smaller count for each letter.],
  )

  #block(breakable: false)[
    #example("4.5", title: "Rebuilding each term", solution: [
      The shared part is $6x^2 y$. To recover the first term we need $2x$. To recover the second we need $3y$. Hence $ 12x^3 y+18x^2 y^2=6x^2 y(2x+3y). $ Multiplication verifies the result even when $x$ or $y$ is zero.
    ])[Take out the greatest common factor from $12x^3 y+18x^2 y^2$.]
  ]

  #block(breakable: false)[
    #activity([4.5])[Find the GCF of $15a^3 b^2$, $10a^2 b^3$ and $25a^2$. Factorise their sum. Explain why $b$ stays inside the bracket.]
  ]

  #block(breakable: false)[
    #example("4.6", title: "When a whole term comes out", solution: [
      The second term equals the factor itself. We need $7x times 1$ to reconstruct it. The result is $7x(x+1)$. At $x=1$ the proposed product gives seven instead of fourteen.
    ])[A learner writes $7x^2+7x=7x(x)$. What has disappeared?]
  ]

  #block(breakable: false)[
    #activity([4.6])[Factorise $9p^3-3p$ and $4t-4t^2$. In each case locate the term that produces a one or a negative one inside the bracket.]
  ]

  Sometimes a negative outside factor leaves a simpler expression to read. The positive GCF is still the same. We choose its negative when that helps us make the first term inside positive.

  #block(breakable: false)[
    #example("4.7", title: "Taking out a negative factor", solution: [
      Taking out $4x$ gives $4x(-2x+3)$. Taking out $-4x$ gives $-4x(2x-3)$. Both signs inside change. In particular $(-4x)(-3)=12x$.
    ])[Write $-8x^2+12x$ as a product in two ways. Keep the square term first before extracting the factor.]
  ]

  #block(breakable: false)[
    #activity([4.7])[Extract $-5y$ from $-15y^3-10y^2+5y$. Verify the sign of the final term and check at $y=-1$.]
  ]

  A common factor can itself be a sum. If a long bracket hides the pattern, give it a temporary name. Replace every occurrence, perform the simpler calculation and restore the original expression.

  #block(breakable: false)[
    #example("4.8", title: "Treating a bracket as one object", solution: [
      Write $B=x+3$. Then $4x B-5B=(4x-5)B$. Restoring the bracket gives $(4x-5)(x+3)$. The repeated expression remains a single factor.
    ])[Factorise $4x(x+3)-5(x+3)$ without expanding.]
  ]

  #block(breakable: false)[
    #activity([4.8])[Factorise $a(2u-1)+7(2u-1)$. Then factorise $a(2u-1)+(2u-1)$. Why does the second answer contain a one?]
  ]

  #h2[Factorisation by grouping]

  What if no useful factor occurs in every term? Look at $a x+a y+b x+b y$. The first pair shares $a$ and the second shares $b$. After we remove these factors, the same sum appears twice.

  #diagram(
    grid(columns: (20pt, 72pt, 46pt), rows: (16pt, 48pt, 30pt), align: center + horizon,
      [], [$x$], [$y$],
      [$a$], piece(72pt,48pt,mint,[$a x$]), piece(46pt,48pt,gold,[$a y$]),
      [$b$], piece(72pt,30pt,sky,[$b x$]), piece(46pt,30pt,rose,[$b y$]),
    ),
    [Read across the rows to find a common width, or down the columns to find a common height.],
  )

  #block(breakable: false)[
    #definition("Factorisation by grouping")[Arrange the terms in groups and factorise each group. If the groups now share a factor, take it out of the whole sum. The grouping is useful when it reveals a product of the entire expression.]
  ]

  #block(breakable: false)[
    #example("4.9", title: "Two routes around a rectangle", solution: [
      By rows we have $a(x+y)+b(x+y)=(a+b)(x+y)$. By columns we have $x(a+b)+y(a+b)=(x+y)(a+b)$. The factors have exchanged places. Both products count the same area for positive lengths, and both expansions hold for all real inputs.
    ])[Use the diagram to factorise $a x+a y+b x+b y$ twice.]
  ]

  #block(breakable: false)[
    #activity([4.9])[Factorise $3p+3q+r p+r q$ by pairing terms in two different ways. Expand one product to check all four terms.]
  ]

  On paper the terms may arrive in a less convenient order. Look for a pair that will leave a simple bracket. Then check whether the other terms can produce the same bracket. Move each sign with its term.

  #block(breakable: false)[
    #example("4.10", title: "Reordering before grouping", solution: [
      Pair the terms containing $x$. Put the remaining terms in the matching order. $ x y+3x+4y+12 &= x(y+3)+4(y+3) \ &= (x+4)(y+3). $ The term $12$ is the product $4 times 3$, just as the constant corner in an area diagram would suggest.
    ])[Factorise $x y+12+3x+4y$.]
  ]

  #block(breakable: false)[
    #activity([4.10])[Reorder and factorise $2a b-15+5b-6a$. Expand to check the signs of the two terms containing just one letter.]
  ]

  Two brackets can look different even when one is a simple multiple of the other. In particular, $v-u=-(u-v)$. Try $u=7$ and $v=2$ before using this rule with letters.

  #block(breakable: false)[
    #example("4.11", title: "Opposite brackets", solution: [
      Write the second term as $-n(p-q)$. The product is $(m-n)(p-q)$. Put $m=n=1$, $p=3$ and $q=1$. The original gives zero, whereas the suggested product gives four.
    ])[Factorise $m(p-q)+n(q-p)$. A learner suggests $(m+n)(p-q)$. How could you expose the sign error?]
  ]

  #block(breakable: false)[
    #activity([4.11])[Factorise $5x-10-y x+2y$ by grouping the first two terms and the last two. Explain why extracting $-y$ helps. Verify your answer by expanding.]
  ]

  #h2[Factorising quadratic expressions]

  We have just worked with four terms. A quadratic such as $x^2+7x+12$ has only three. Where could a fourth term come from? Think back to multiplying two binomials. Two of the products were like terms, so we collected them. We can try to recover that pair.

  #block(breakable: false)[
    #definition("Quadratic expression")[A *quadratic expression* in $x$ has the form $a x^2+b x+c$ where $a != 0$. The number $a$ is the *leading coefficient*. When $a=1$ the quadratic is called *monic*. In this subsection we seek linear factors with integer coefficients.]
  ]

  Start with the monic case. If the factors are $x+p$ and $x+q$, expansion gives
  $ (x+p)(x+q)=x^2+p x+q x+p q=x^2+(p+q)x+p q. $
  The constant term tells us the product $p q$. The coefficient of $x$ tells us the sum $p+q$. Both conditions must hold for the same pair.

  #diagram(
    grid(columns: 3, align: center, inset: (x: 12pt, y: 4pt), stroke: 0.5pt + rgb("#53776d"),
      fill: (i,j) => if j == 0 { rgb(mint) } else if j == 3 { rgb(gold) },
      [Pair], [Product], [Sum],
      [$1,12$], [$12$], [$13$],
      [$2,6$], [$12$], [$8$],
      [$3,4$], [$12$], [$7$],
    ),
    [All three pairs fit the constant term of $x^2+7x+12$. Only one fits the middle term.],
  )

  #block(breakable: false)[
    #example("4.12", title: "Matching two clues", solution: [
      A positive product requires matching signs. The positive sum rules out two negative numbers. The pair three and four gives $(x+3)(x+4)$. Checking gives $x^2+4x+3x+12=x^2+7x+12$.
    ])[Factorise $x^2+7x+12$. Why does the table need only positive pairs here?]
  ]

  #block(breakable: false)[
    #activity([4.12])[Factorise $x^2+11x+18$ and $x^2+9x+18$. List the positive factor pairs of eighteen first. Explain why the answers differ.]
  ]

  #block(breakable: false)[
    #example("4.13", title: "Same sign or opposite signs?", solution: [
      For the first we want two negative numbers with sum $-7$. They are $-3$ and $-4$, giving $(x-3)(x-4)$. For the second the signs must differ. The negative number has greater magnitude since the sum is negative. We use $-6$ and $2$, giving $(x-6)(x+2)$.
    ])[Compare $x^2-7x+12$ with $x^2-4x-12$. How does the constant term guide each search?]
  ]

  #block(breakable: false)[
    #activity([4.13])[Factorise $t^2-9t+14$ and $t^2+5t-14$. Explain the sign choices. Check each middle term by adding the two cross products.]
  ]

  Before listing pairs, check for a missing term or an overall common factor. A zero constant means every remaining term contains $x$. A numerical factor can sometimes turn a quadratic into a monic one.

  #block(breakable: false)[
    #example("4.14", title: "Two shortcuts", solution: [
      The first gives $4x(x-3)$. In the second, eight has no factor $x$, but four is still common. We obtain $4(x^2-3x+2)=4(x-1)(x-2)$.
    ])[Factorise $4x^2-12x$ and $4x^2-12x+8$. What changes when the eight is added?]
  ]

  #block(breakable: false)[
    #activity([4.14])[Factorise $3z^2+15z$ and $3z^2+15z+18$. Which expression vanishes at zero? Explain directly from the factors.]
  ]

  What if the leading coefficient is still greater than one? Try expanding the proposed factors $(r x+s)(t x+u)$. The four products give
  $ r t x^2 + r u x + s t x + s u. $
  The two middle coefficients $r u$ and $s t$ add to $b$. Their product is $(r u)(s t)=(r t)(s u)=a c$. This explains why we now look for a pair with product $a c$. We use the pair to split the middle term, then factorise by grouping.

  #block(breakable: false)[
    #example("4.15", title: "Splitting the middle term", solution: [
      Here $a c=18$. The numbers nine and two multiply to eighteen and add to eleven. The sum preserves the middle term. The product lets the two groups share a bracket. $ 6x^2+11x+3 &= 6x^2+9x+2x+3 \ &= 3x(2x+3)+(2x+3) \ &= (3x+1)(2x+3). $ The cross products $9x$ and $2x$ check the split.
    ])[Factorise $6x^2+11x+3$. How do the two conditions on the pair help us?]
  ]

  #block(breakable: false)[
    #activity([4.15])[Factorise $6x^2+13x+6$. State the product and sum you need. Show both groups and check by expanding.]
  ]

  #block(breakable: false)[
    #example("4.16", title: "A negative product", solution: [
      The coefficient is $-1$. We need product $-12$ and sum $-1$, so use $-4$ and $3$. Then $ 6x^2-4x+3x-2 &= 2x(3x-2)+(3x-2) \ &= (2x+1)(3x-2). $ At zero the product gives $-2$, as required.
    ])[Factorise $6x^2-x-2$. What number is hidden in the term $-x$?]
  ]

  #block(breakable: false)[
    #activity([4.16])[Factorise $4y^2-4y-3$. Check the middle term and evaluate both forms at $y=-1$.]
  ]

  An unsuccessful search can be conclusive if it covers every possible pair. For a non-zero integer product, list each positive divisor up to the square root of its magnitude and pair it with the corresponding quotient. Then consider all permitted signs. Larger divisors merely exchange the entries.

  #block(breakable: false)[
    #example("4.17", title: "Knowing when the search is complete", solution: [
      For a monic quadratic the leading factors can both be taken as $x$, since two leading minus signs cancel. The only integer pairs with product five are $1,5$ and $-1,-5$, apart from order. Their sums are six and negative six. Neither is five, so no such factorisation exists.
    ])[Can $x^2+5x+5$ be written as a product of two linear factors with integer coefficients?]
  ]

  #block(breakable: false)[
    #activity([4.17])[Decide whether $x^2-2$ has integer linear factors. List all possible sums. Then expand $(x-sqrt(2))(x+sqrt(2))$. Why are the two conclusions compatible?]
  ]

  #h2[Factorisation using identities]

  Some expansions are distinctive enough to recognise immediately in reverse. Start by counting the terms after removing any common factor. Two squares separated by a minus sign suggest one identity. Three terms with squares at the ends invite a check of the middle term.

  #block(breakable: false)[
    #definition("Difference of two squares")[For any real $A$ and $B$, $ A^2-B^2=(A-B)(A+B). $ The two cross products cancel. The quantities $A$ and $B$ can themselves be expressions.]
  ]

  #block(breakable: false)[
    #example("4.18", title: "Finding the quantities being squared", solution: [
      The two squares are $(5x)^2$ and $(7y)^2$. The difference gives $(5x-7y)(5x+7y)$. The last product is $-49y^2$, so these factors do not give the sum. At $x=0,y=1$ the signs are opposite.
    ])[Factorise $25x^2-49y^2$. Would the same factors work for $25x^2+49y^2$?]
  ]

  #block(breakable: false)[
    #activity([4.18])[Factorise $81-16p^2$ and $(u+2)^2-9$. Keep the whole expression $u+2$ together until you have written both factors.]
  ]

  #block(breakable: false)[
    #definition("Perfect-square trinomials")[The identities $ A^2+2A B+B^2=(A+B)^2 quad "and" quad A^2-2A B+B^2=(A-B)^2 $ give a test for a perfect square. Check both end terms and the entire middle term, including its sign.]
  ]

  #block(breakable: false)[
    #example("4.19", title: "Checking the middle term", solution: [
      The end terms give $2x$ and $5$. Twice their product is $20x$. The first expression is $(2x-5)^2$. The second misses the required middle coefficient by one. At $x=5/2$ it is negative, which also rules out a real square.
    ])[Which of $4x^2-20x+25$ and $4x^2-21x+25$ is the square of a linear expression?]
  ]

  #block(breakable: false)[
    #activity([4.19])[Decide which of $9t^2+12t+4$ and $9t^2+6t+4$ is a perfect square. Then factorise $16p^2-40p q+25q^2$. Show each middle-term check.]
  ]

  A correct product may still contain a factor that splits further. For example, the first step in reversing the expansion of $x^4-16$ uses the fact that $x^4=(x^2)^2$. What can you do with the resulting factors?

  #block(breakable: false)[
    #definition("Complete factorisation")[For the integer-coefficient expressions here, keep a single numerical factor outside. A factorisation is *complete* when no remaining non-constant factor can be split into factors of lower positive degree with integer coefficients, and no further common numerical factor can be extracted. Repeated factors may be written as powers.]
  ]

  #block(breakable: false)[
    #example("4.20", title: "Looking inside the factors", solution: [
      Take out three. Apply the difference of squares twice. $ 3(x^4-16) &= 3(x^2-4)(x^2+4) \ &= 3(x-2)(x+2)(x^2+4). $ For $x^2+4$, integer pairs of product four have matching signs and cannot sum to zero. This quadratic stays as it is.
    ])[Factorise $3x^4-48$ completely over the integers. Explain why you stop.]
  ]

  #block(breakable: false)[
    #activity([4.20])[Factorise $2t^4-162$ completely. Identify the factor that remains quadratic and explain why. Check at $t=0$.]
  ]

  The order of the methods matters less than the structure you notice. Start by checking for a common factor. Then inspect the remaining terms for identities, groups or a quadratic. After each step, look again at the factors you have just made.

  #block(breakable: false)[
    #example("4.21", title: "Returning to the dance floor", solution: [
      First recognise the complete square. Removing the stage gives $ (x+2)^2-6^2 &= (x+2-6)(x+2+6) \ &= (x-4)(x+8). $ The remaining tiles can be rearranged into a rectangle of those dimensions. For $x=8$ there are $100-36=64$ tiles, giving a rectangle four tiles by sixteen.
    ])[The finished square contains $x^2+4x+4$ tiles. A central square of side six is reserved for a stage, with $x>4$. Factorise the number of tiles left for dancing. Interpret the factors as dimensions.]
  ]

  #block(breakable: false)[
    #activity([4.21])[A square courtyard has side $n+3$ metres. A square pond has side $n-1$ metres, where $n>1$. Factorise the area outside the pond without expanding the two squares first. How much does the area increase if $n$ increases by one?]
  ]

  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    Factorisation recovers the factors whose products made the terms. For the dance floor, the sum recorded the pieces and the product recovered the dimensions. Expanding your proposed answer should reconstruct every piece, with its original sign.
  ]

  - Look first for a common number, variable or bracket. A term equal to the extracted factor leaves one.
  - With four terms, try grouping. Keep signs attached to terms and check for opposite brackets.
  - For $a x^2+b x+c$ with $c != 0$, look for two integers with product $a c$ and sum $b$. If $a=1$ these give the constants in the two monic factors. Otherwise split the middle term and group.
  - Check the sign between two squares and the middle term of a possible perfect square.
  - Inspect each factor again. State which coefficients are allowed before declaring that a factor cannot be split further.

  In Section 5 we shall study polynomials more systematically. One question will follow us from this section. What can the factors of a polynomial tell us about the inputs at which its value is zero?

  #pagebreak(weak: true)
  #h2(numbered: false)[Exercises for Section 4]

  #block(breakable: false)[
    #prompt([4.1])[
      A club sells $n$ adult tickets at CHF 18 and twice as many child tickets at CHF 7.
      + Write the revenue as a sum and as a product. What does the numerical factor in the simplified product represent?
      + Find the revenue for $25$ adult tickets by using the product.
      + A volunteer writes $(18+7)(n+2n)$. Explain what this counts and check at $n=1$.
    ]
  ]

  #block(breakable: false)[
    #prompt([4.2])[
      Consider $-24a^3 b+36a^2 b^2-12a^2 b$.
      + Find the positive numerical GCF and the largest common powers of both letters.
      + Extract the negative of the common monomial. Explain the final term inside the bracket.
      + Check by expanding. Why would testing only at $a=0$ miss an error inside the bracket?
    ]
  ]

  #block(breakable: false)[
    #prompt([4.3])[
      Factorise $6x y-8+12x-4y$.
      + Reorder the terms and use grouping to find a common binomial.
      + Complete the factorisation and expand to check.
      + Find a value of $y$ that makes the expression zero for every $x$. Explain why this works.
    ]
  ]

  #block(breakable: false)[
    #prompt([4.4])[
      Work with integer coefficients.
      + Factorise $x^2+2x-35$. Justify the signs.
      + Factorise $8x^2-2x-3$ by splitting the middle term. Check the leading and constant terms.
      + Can $x^2+3x+8$ be written as a product of two linear factors? Give a complete argument.
    ]
  ]

  #block(breakable: false)[
    #prompt([4.5])[
      A square sign has side $2x+5$ cm. A square opening has side $2x-1$ cm, where $x>1/2$.
      + Find the remaining area by using a difference of squares.
      + Check by expanding the two squares separately. Explain the disappearance of the square terms.
      + Two identical signs are made. Give their combined remaining area in fully factorised form and check it at $x=3$.
    ]
  ]
]
