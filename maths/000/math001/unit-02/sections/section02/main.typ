#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Arithmetic with Fractions]

  A jug contains $3/4$ litre of juice. A glass holds $1/8$ litre. How many glasses can you fill? Now change just a few words. How much juice is *one eighth of* the contents of the jug?

  In the first question we expect several glasses. In the second we expect a small amount of juice. Before doing any arithmetic, we already know that the answers will mean different things. Keep both questions in mind as we build the four operations on fractions.

  #h2[Adding and subtracting fractions]

  Mark a litre jug in eighths. Pour in three eighths of a litre, then two more eighths. Five marks are now covered. The jug has exactly the same scale as before. This is the reason the denominator stays fixed.

  #block(breakable: false)[
    #example("2.1", title: "Counting in eighths", solution: [
      Each step on the scale represents $1/8$ litre. Counting steps gives
    $ 3/8+2/8=(3+2)/8=5/8. $
    Serving one glass leaves $5/8-1/8=4/8=1/2$ litre.
    ])[
      How much juice is in the jug now? How much remains after serving one eighth of a litre?
    ]
  ]

  #block(breakable: false)[
    #activity([2.1])[
      A walker follows a trail for $5/9$ km, then another $7/9$ km in the same direction. How far has she walked? How far beyond the one-kilometre mark is she?
    ]
  ]

  What if the first measure is half a litre and the second a third? Calling the result “two pieces” leaves us with a problem. Which size of piece should we use to measure the total? Try drawing both measures on strips of equal length.

  #diagram(image("../../figures/adding-sixths.svg", width: 100%, alt: "Each strip represents one litre. The bottom strip joins three sixths to two sixths."), [Each strip represents one litre. The bottom strip joins three sixths to two sixths.])

  #block(breakable: false)[
    #definition("Common denominator")[A common denominator is a shared denominator for equivalent forms of the fractions. For fractions in lowest terms, the least common denominator is the least common multiple of their positive denominators.]
  ]

  #block(breakable: false)[
    #example("2.2", title: "Choosing a scale", solution: [
      Six is the first positive multiple shared by two and three. On this scale $1/2+1/3=3/6+2/6=5/6$. Adding a positive amount to a half must give more than a half. Two fifths is less than a half.
    ])[
      Find $1/2+1/3$. Why would $2/5$ be impossible?
    ]
  ]

  #block(breakable: false)[
    #activity([2.2])[
      Find $3/4+1/6$ using twelfths and then twenty-fourths. Explain why the answers agree.
    ]
  ]

  #block(breakable: false)[
    #example("2.3", title: "Subtracting across a whole", solution: [
      First write the length as $7/6$ m. Twelve is the least common multiple of six and four. The difference in metres is
    $ 7/6-3/4=14/12-9/12=5/12. $
    Check by putting the piece back. Five twelfths and nine twelfths make fourteen twelfths.
    ])[
      A board is $1 thin 1/6$ m long. A piece of length $3/4$ m is removed. Ignore the width of the cut. How long is the remainder?
    ]
  ]

  #block(breakable: false)[
    #activity([2.3])[
      Find $3/8-5/12$ and $5/12-3/8$. How are the two answers related on the number line?
    ]
  ]

  There is always a common scale. With positive denominators $b$ and $d$, use $b times d$. Split each part of size $1/b$ into $d$ equal pieces and each part of size $1/d$ into $b$ equal pieces. This gives
  $ a/b + c/d = (a times d + c times b)/(b times d), quad a/b - c/d = (a times d - c times b)/(b times d). $
  These formulas describe the same counting process. A smaller shared scale often makes the work easier.

  #block(breakable: false)[
    #example("2.4", title: "Two routes to the same sum", solution: [
      The product gives $(45+42)/54=87/54$. Using eighteenths gives $(15+14)/18=29/18$. Dividing both entries of the first answer by three recovers the second.
    ])[
      Compare the product and least common denominator methods for $5/6+7/9$.
    ]
  ]

  #block(breakable: false)[
    #activity([2.4])[
      Use both methods for $7/10-1/4$. Which scale would you choose next time?
    ]
  ]

  #h2[Multiplying fractions]

  Suppose a class has twenty pupils. To find three quarters of the class, form four groups of five and take three groups. We can apply this same instruction to a length, an area or a fraction of a litre.

  #block(breakable: false)[
    #definition("Scale factor")[A scale factor is a number by which we multiply a quantity. To take $a/b$ of a quantity, divide it into $b$ equal shares and take $a$ such shares. If $a>b$, extend the count using more shares of the same size.]
  ]

  #block(breakable: false)[
    #example("2.5", title: "Scaling a length", solution: [
      One quarter measures $5$ cm. Three quarters measure $15$ cm and five measure $25$ cm. A positive factor below one shrinks a positive length. A factor above one enlarges it.
    ])[
      Scale a length of $20$ cm by $3/4$, then start again and scale it by $5/4$.
    ]
  ]

  #block(breakable: false)[
    #activity([2.5])[
      A drawing shows an $18$ cm line. Predict which copy will be longer than the original, then calculate the lengths for factors $2/3$ and $7/6$.
    ]
  ]

  Now take two thirds of three fifths of a sheet. First mark three of five equal columns. Then take two of three equal rows across just those columns. The original sheet remains our unit of area.

  #diagram(image("../../figures/fraction-product.svg", width: 100%, alt: "The three green columns occupy three fifths of the sheet. The six dark cells occupy two thirds of those columns."), [The three green columns occupy three fifths of the sheet. The six dark cells occupy two thirds of those columns.])

  #block(breakable: false)[
    #example("2.6", title: "Counting the overlap", solution: [
      There are $3 times 5=15$ equal cells and $2 times 3=6$ dark cells. Thus
    $ 2/3 times 3/5 = (2 times 3)/(3 times 5)=6/15=2/5. $
    The result is smaller than the original three fifths, as taking only two rows suggests.
    ])[
      What fraction of the whole sheet is dark?
    ]
  ]

  #block(breakable: false)[
    #activity([2.6])[
      Draw a rectangle to find $3/4$ of $2/5$. Label the total number of cells and the number selected.
    ]
  ]

  The same drawing works for $a/b$ of $c/d$ when both fractions are between zero and one. Make $b$ rows and $d$ columns. The selected rectangle has $a$ rows and $c$ columns. Counting cells gives
  $ a/b times c/d=(a times c)/(b times d). $
  For a factor above one, repeat the grid beyond the edge of the sheet. Each cell still represents $1/(b times d)$ of one sheet. For negative factors the sign rules from Unit 1 apply.

  #block(breakable: false)[
    #example("2.7", title: "Back to the jug", solution: [
      Splitting every quarter into eight pieces makes each piece $1/32$ litre. One piece from each of the three quarters gives $1/8 times 3/4=3/32$ litre. Eight such portions restore $24/32=3/4$ litre.
    ])[
      What is one eighth of the $3/4$ litre of juice in the opening question?
    ]
  ]

  #block(breakable: false)[
    #activity([2.7])[
      A container holds $5/6$ litre. You pour out $2/5$ of its contents. How much did you pour and how much remains?
    ]
  ]

  #block(breakable: false)[
    #example("2.8", title: "Simplifying before multiplying", solution: [
      In $(14 times 25)/(15 times 21)$ divide numerator and denominator by seven, then by five. This gives $(2 times 5)/(3 times 3)=10/9$. We can remove shared factors because each division acts on the entire numerator and denominator.
    ])[
      Find $14/15 times 25/21$ without forming the full products.
    ]
  ]

  #block(breakable: false)[
    #activity([2.8])[
      Simplify $(-9)/14 times 21/15$ before multiplying. Why would deleting the $9$ from $(9+7)/9$ be invalid?
    ]
  ]

  #h2[Dividing fractions]

  How many glasses of size $1/8$ litre fit into $3/4$ litre? Here we know the size of one group and want to count the groups. Mark off glassfuls along a litre scale.

  #diagram(image("../../figures/measuring-eighths.svg", width: 100%, alt: "Six measures of one eighth of a litre reach the three-quarter mark."), [Six measures of one eighth of a litre reach the three-quarter mark.])

  #block(breakable: false)[
    #example("2.9", title: "Counting glassfuls", solution: [
      Three quarters is six eighths, so $3/4 div 1/8=6$. This counts glasses. In Example 2.7 we took a fraction of the available juice and obtained a volume of $3/32$ litre. The units help us distinguish the questions.
    ])[
      How many full glasses can you serve? Compare the answer with the amount found in Example 2.7.
    ]
  ]

  #block(breakable: false)[
    #activity([2.9])[
      How many portions of $1/6$ litre fit into $5/6$ litre? What volume is one sixth of the same supply?
    ]
  ]

  #block(breakable: false)[
    #example("2.10", title: "A partly filled glass", solution: [
      In quarters of a litre we have three units and need two per measure. The quotient is $3 div 2=3/2$. After one full measure the remaining quarter litre is half of a measure.
    ])[
      How many $1/2$ litre measures are there in $3/4$ litre?
    ]
  ]

  #block(breakable: false)[
    #activity([2.10])[
      A jug contains $7/8$ litre. Each glass holds $3/8$ litre. How many glassfuls does the jug contain, and how many full glasses can you serve?
    ]
  ]

  There is a way to turn any non-zero divisor into one. For a measure of $3/8$ litre, ask how many measures make a litre. Eight eighths divided into groups of three give $8/3$ measures. Multiplying $3/8$ by $8/3$ gives exactly one.

  #block(breakable: false)[
    #definition("Reciprocal")[The reciprocal, or multiplicative inverse, of a non-zero number is the number that gives one when multiplied by it. For $c$ and $d$ both non-zero, the reciprocal of $c/d$ is $d/c$ because $(c times d)/(d times c)=1$.]
  ]

  #block(breakable: false)[
    #example("2.11", title: "Finding the inverse", solution: [
      Write $5=5/1$ to obtain $1/5$. The reciprocal of $-2/3$ is $-3/2$ since the two negative signs give a positive product. The reciprocal of $1/4$ is $4$. Every product with zero is zero, so none gives one.
    ])[
      Find the reciprocals of $5$, $-2/3$ and $1/4$. Can zero have one?
    ]
  ]

  #block(breakable: false)[
    #activity([2.11])[
      Find the reciprocal and the additive inverse of $4/7$. Verify each using the appropriate operation.
    ]
  ]

  Let $q$ count how many groups of size $c/d$ fit into $a/b$. The multiplication check for this division is
  $ q times c/d=a/b. $
  Multiply both sides by $d/c$. Equal amounts remain equal when scaled by the same factor. Group the last two factors on the left.
  $ q times (c/d times d/c)=a/b times d/c. $
  The bracket is one, leaving $q$ on its own. We have derived the rule
  $ a/b div c/d=a/b times d/c. $
  The divisor alone is inverted because it is the factor we need to undo.

  #block(breakable: false)[
    #example("2.12", title: "Predicting the effect of division", solution: [
      The reciprocal of $2/3$ is $3/2$, greater than one. Scaling a positive amount by it increases the number. We obtain $5/6 times 3/2=5/4$. Check that $5/4 times 2/3=5/6$.
    ])[
      Calculate $5/6 div 2/3$. Should the answer exceed $5/6$?
    ]
  ]

  #block(breakable: false)[
    #activity([2.12])[
      Predict which result is larger than $4/5$ before calculating $4/5 div 2/5$ and $4/5 div 5/2$.
    ]
  ]

  #h2[Complex fractional expressions]

  Suppose a cook combines two amounts of soup and then divides the mixture into portions. A long fraction bar can record the whole instruction. Its length matters because it tells us exactly what is being divided.

  #block(breakable: false)[
    #definition("Complex fraction")[A complex fraction has a fraction in its numerator, denominator or both. The main bar groups the entire expression above it and the entire expression below it. Evaluate those groups before carrying out the final division.]
  ]

  #block(breakable: false)[
    #example("2.13", title: "Reading the main bar", solution: [
      The first expression divides the whole sum by $3/8$, giving $3/4 div 3/8=2$. The second divides only the quarter by $3/8$, giving $1/2+2/3=7/6$. Writing each division with parentheses makes the difference visible.
    ])[
      Compare $frac(1/2+1/4,3/8)$ with $1/2+frac(1/4,3/8)$.
    ]
  ]

  #block(breakable: false)[
    #activity([2.13])[
      Write $frac(5/6-1/3,1/4)$ on one line using parentheses and a division sign. Evaluate it. What happens if you omit the parentheses around the difference?
    ]
  ]

  #block(breakable: false)[
    #example("2.14", title: "Clearing small denominators", solution: [
      Twelve is a multiple of all four small denominators. Multiplying both groups by twelve preserves their quotient. Distribute across each group to get
    $ frac(6+4,9-2)=10/7. $
    Equivalently the original groups were $10/12$ and $7/12$.
    ])[
      Simplify $frac(1/2+1/3,3/4-1/6)$ by multiplying both parts by the same number.
    ]
  ]

  #block(breakable: false)[
    #activity([2.14])[
      Simplify $frac(2/3-1/4,1/2+1/8)$ using a common multiplier. Check by evaluating the two groups separately.
    ]
  ]

  Before simplifying, check every divisor. A denominator can hide a zero even when every individual fraction looks harmless.

  #block(breakable: false)[
    #example("2.15", title: "A hidden zero", solution: [
      The lower group is $1/2-1/2=0$. The original division is undefined. Exchanging the groups gives $0 div 3/5=0$, a valid calculation.
    ])[
      Does $frac(3/5,1/2-2/4)$ have a value? What if we exchange the two groups?
    ]
  ]

  #block(breakable: false)[
    #activity([2.15])[
      Decide whether $frac(1/3-2/6,3/4-6/8)$ and $frac(0,2/3+1/3)$ have values. Justify each decision.
    ]
  ]

  #h2[Applications of fractional arithmetic]

  Before choosing an operation, write down the unit of the answer you want. Look for the whole to which each fraction refers. A fraction of the remaining supply can be quite different from the same fraction of the original supply.

  #block(breakable: false)[
    #example("2.16", title: "Sharing what remains", solution: [
      The remaining volume is $9/4-3/4=6/4=3/2$ litres. Each walker receives $3/2 div 3=1/2$ litre. Three shares and the cooking water give $3/2+3/4=9/4$ litres again.
    ])[
      Three walkers start with $2 thin 1/4$ litres of water. They use $3/4$ litre for cooking and share the remainder equally. How much does each receive?
    ]
  ]

  #block(breakable: false)[
    #activity([2.16])[
      Four people have $3 thin 1/2$ litres. They set aside $1/2$ litre and share the rest equally. Find each share and reconstruct the starting volume.
    ]
  ]

  #block(breakable: false)[
    #example("2.17", title: "Scaling a recipe", solution: [
      Nine rolls require one batch and half another. The factor is $9/6=3/2$. Use $3/2 times 3/4=9/8$ kg of flour and $3/2 times 1/2=3/4$ litre of water. Scale both ingredients by the same factor to preserve the recipe.
    ])[
      A recipe for six rolls uses $3/4$ kg of flour and $1/2$ litre of water. How much of each ingredient is needed for nine rolls?
    ]
  ]

  #block(breakable: false)[
    #activity([2.17])[
      Scale the original recipe to four rolls. Why would adding the two numerical answers fail to give a total mass?
    ]
  ]

  #block(breakable: false)[
    #example("2.18", title: "Two stages of a mixture", solution: [
      The total is $5/4$ litres. The poured volume is $2/5 times 5/4=1/2$ litre. Uniform mixing means that $2/5$ of each juice leaves. The fraction left is $3/5$, so the apple juice left is $3/5 times 3/4=9/20$ litre.
    ])[
      A jug holds $3/4$ litre of apple juice and $1/2$ litre of pear juice. Stir thoroughly and pour out $2/5$ of the mixture. How much apple juice remains?
    ]
  ]

  #block(breakable: false)[
    #activity([2.18])[
      Find the volume of pear juice left. Add it to the remaining apple juice and check against the total volume left in the jug.
    ]
  ]

  #block(breakable: false)[
    #example("2.19", title: "Enough material for another bag?", solution: [
      The quotient is $9/2 div 5/8=36/5=7 thin 1/5$. Only seven complete bags can be made. They use $35/8$ m of the available $36/8$ m. The remaining $1/8$ m is one fifth of the cord needed for a bag.
    ])[
      A workshop has $4 thin 1/2$ m of cord. Each bag needs $5/8$ m. How many bags can be finished, and how much cord remains?
    ]
  ]

  #block(breakable: false)[
    #activity([2.19])[
      A gardener has $5 thin 1/4$ kg of seed and fills bags of $2/3$ kg. Find the number of full bags and the leftover mass. Explain why rounding to the nearest whole bag could mislead.
    ]
  ]

  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    The same two fractions can answer quite different questions. Decide whether you are combining amounts, scaling a quantity or counting groups. Write down what one unit of your answer will represent.
  ]

  - For addition and subtraction, count parts of the same size. A least common denominator often keeps the numbers small.
  - For multiplication, count cells in a grid. Multiply numerators together and denominators together. Remove only factors shared by the entire numerator and denominator.
  - For division, find the missing factor. Multiplying by the reciprocal of the divisor undoes multiplication by that divisor. Check by multiplying back.
  - Read a long fraction bar as a grouping instruction. Check each divisor for zero.
  - Distinguish a fraction of a group from a leftover quantity in the original units. Reconstruct the starting amount to test the answer.

  In Section 3 we shall see why a fraction such as $3/4$ can be written with a finite number of decimal places while $1/3$ cannot.

  #pagebreak(weak: true)
  #h2(numbered: false)[Exercises for Section 2]

  #prompt([2.1])[
    + Calculate $5/12+7/18$ using the least common denominator.
    + Find $1 thin 1/4-7/10$. Check by addition.
    + Explain why $3/7+2/7=5/14$ cannot be correct.
  ]

  #prompt([2.2])[
    + Draw an area model for $3/5$ of $4/7$.
    + Simplify $21/32 times 16/35$ before multiplying.
    + A photo is enlarged by $5/4$, then reduced by $4/5$. What happens to its width?
  ]

  #prompt([2.3])[
    + Predict whether $7/9 div 5/6$ exceeds $7/9$, then calculate and check.
    + How many $3/10$ litre portions does $7/5$ litres contain? Give the leftover volume after filling complete portions.
    + Explain why dividing by $-2/3$ reverses the sign of a non-zero number.
  ]

  #prompt([2.4])[
    + Evaluate $frac(3/4-1/6,1/3+1/2)$ by clearing denominators.
    + Compare $frac(1/2,3/4) div 2$ with $frac(1/2,(3/4) div 2)$.
    + Explain why $frac(2/3-4/6,1-3/3)$ cannot be simplified to zero.
  ]

  #prompt([2.5])[
    + A kitchen mixes $1 thin 1/2$ litres of stock and $3/4$ litre of tomato juice. Assume the volumes add. What fraction of the mixture is tomato juice?
    + One third of the well-stirred mixture is set aside. How much tomato juice remains?
    + Serve the remaining mixture in bowls of $2/5$ litre. Find the number of full bowls and the volume left over. Check the original total.
  ]
]
