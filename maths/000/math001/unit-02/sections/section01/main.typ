#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Understanding Fractions]

  Which would you rather have, half a loaf or a quarter of a loaf? Before choosing, you might want to see the loaves. Half of a small roll could easily weigh less than a quarter of a large loaf. This simple question will guide us throughout the section. What counts as one whole?

  #h2[Fractions as parts of a whole]

  Fold a strip in half, then in half again. Unfold it and check the four lengths against one another. If the folds were accurate, each part would cover any other exactly. That equality is what allows us to count the parts using a single unit.

  #definition("Unit fraction")[For a positive integer $b$, one of $b$ equal parts of a whole is the unit fraction $1/b$. In $a/b$, the *denominator* $b$ tells us how the unit is divided and the *numerator* $a$ counts how many such parts we take, for now with $a$ non-negative.]

  #block(breakable: false)[
    #example("1.1", title: "Counting lengths", solution: [
      Four equal lengths must each measure $20 div 4=5$ cm. Three of them measure $3 times 5=15$ cm. In $3/4$ the four determines the length of each piece and the three counts pieces.
    ])[
      A strip measures $20$ cm. What length is represented by three quarters?
    ]
  ]

  #block(breakable: false)[
    #activity([1.1])[
      A ribbon is cut into lengths of $2$, $2$, $2$ and $6$ cm. Is the last piece one quarter of the ribbon? Find a true quarter.
    ]
  ]

  #diagram(image("../../figures/area-and-set.svg", width: 100%, alt: "Three of four equal areas and three of four equal groups of counters are shaded."), [Three of four equal areas and three of four equal groups of counters are shaded.])

  #block(breakable: false)[
    #example("1.2", title: "Choosing a whole collection", solution: [
      The whole is all twelve counters. Each column contains three, so a quarter is three counters. Three columns contain nine. The same fraction describes a share of an area and a share of a collection.
    ])[
      In the diagram, how many counters make up one quarter of the set? How many are shaded?
    ]
  ]

  #block(breakable: false)[
    #activity([1.2])[
      Arrange twenty counters into equal groups to show $3/5$ of the set. How many counters are unshaded?
    ]
  ]

  #block(breakable: false)[
    #example("1.3", title: "Running out of strip", solution: [
      Keep the original strip as the unit. Take a second strip of the same length and divide it into quarters too. Use all four quarters of the first and three of the second. The amount exceeds one whole.
    ])[
      How can you show $7/4$ if a strip has only four quarters?
    ]
  ]

  #block(breakable: false)[
    #activity([1.3])[
      Draw $9/5$ using identical strips. How many fifths would complete two wholes?
    ]
  ]

  #h2[Fractions as numbers]

  Imagine placing the strips end to end along a ruler. Replace the shading by a single dot at its right endpoint. We can now talk about a fraction as a number with a definite position.

  #diagram(image("../../figures/quarter-steps.svg", width: 100%, alt: "Seven quarter steps from zero reach the highlighted point between one and two."), [Seven quarter steps from zero reach the highlighted point between one and two.])

  #definition("Proper and improper fractions")[For non-negative fractions with positive denominators, a proper fraction has numerator smaller than denominator. An improper fraction has numerator at least as large as denominator. A mixed number combines a whole number and a proper fraction by addition.]

  #block(breakable: false)[
    #example("1.4", title: "Two names for one point", solution: [
      Seven steps give one full group of four and three extra steps. Thus $7/4=1+3/4=1 thin 3/4$. Here the space in the mixed number means addition. Four quarters give exactly one, so $4/4$ is improper.
    ])[
      Write $7/4$ as a mixed number. How would you classify $4/4$?
    ]
  ]

  #block(breakable: false)[
    #activity([1.4])[
      Mark $2/5$, $5/5$ and $13/5$ on one line. Classify each and write the last as a mixed number.
    ]
  ]

  #block(breakable: false)[
    #example("1.5", title: "Reflecting a fraction", solution: [
      Reflect the marked point across zero. Seven quarter steps left land between $-2$ and $-1$. The distance from zero remains $7/4$.
    ])[
      Where is $-7/4$?
    ]
  ]

  #block(breakable: false)[
    #activity([1.5])[
      Which is greater, $-5/4$ or $-3/4$? Mark each relative to $-1$.
    ]
  ]

  #h2[Fractions as division]

  Return to the seven loaves. Instead of distributing whole loaves first, cut *every* loaf into halves. Each family takes one half from every loaf. The seven halves must give the same share as three loaves and a half.

  #definition("Fraction as quotient")[For integers $a$ and $b$ with $b != 0$, $a/b$ means $a div b$. Multiplying the quotient by $b$ must give $a$.]

  #block(breakable: false)[
    #example("1.6", title: "Three loaves for four people", solution: [
      Cut each loaf into four equal pieces. Each person receives one piece from each loaf, hence three quarters. Four shares contain twelve quarters, which reconstruct the three loaves.
    ])[
      Why does $3 div 4$ give $3/4$ of a loaf per person?
    ]
  ]

  #block(breakable: false)[
    #activity([1.6])[
      Share eleven identical bars equally among four people. Give the share in quarters and as a mixed number.
    ]
  ]

  #block(breakable: false)[
    #example("1.7", title: "A zero in the wrong place", solution: [
      Five shares of zero give zero, so $0/5=0$. No candidate for $5/0$ can work because multiplying it by zero would have to give five.
    ])[
      Compare $0/5$ with $5/0$.
    ]
  ]

  #block(breakable: false)[
    #activity([1.7])[
      Could we define $0/0$ as zero using the same multiplication check? Try two other candidates.
    ]
  ]

  #h2[Equivalent fractions]

  Shade two thirds of a strip. Now cut each third in half without changing the shading. The number of shaded pieces doubles, but so does the number of pieces in the whole.

  #diagram(image("../../figures/thirds-sixths.svg", width: 100%, alt: "Two thirds and four sixths end at exactly the same point."), [Two thirds and four sixths end at exactly the same point.])

  #definition("Equivalent fractions")[Fractions representing the same number are equivalent. Splitting each piece into $k$ equal pieces gives $a/b=(a times k)/(b times k)$ for any positive integer $k$.]

  #block(breakable: false)[
    #example("1.8", title: "Changing the unit of counting", solution: [
      Each fifth must become four twentieths. Three fifths therefore become twelve twentieths, giving $3/5=12/20$.
    ])[
      Write $3/5$ in twentieths.
    ]
  ]

  #block(breakable: false)[
    #activity([1.8])[
      Express $5/6$ in eighteenths. Explain why adding twelve to both numbers fails.
    ]
  ]

  #definition("Lowest terms")[A fraction with positive denominator is irreducible, or in lowest terms, when numerator and denominator have greatest common divisor one.]

  #block(breakable: false)[
    #example("1.9", title: "Grouping pieces again", solution: [
      Since $56=42+14$ and $42=3 times 14$, the Euclidean algorithm gives a greatest common divisor of $14$. Grouping fourteen pieces at a time gives $42/56=3/4$. Three and four have no common factor above one.
    ])[
      Reduce $42/56$ to lowest terms.
    ]
  ]

  #block(breakable: false)[
    #activity([1.9])[
      Reduce $36/60$. If you begin by dividing both numbers by six, how can you tell whether to continue?
    ]
  ]

  #h2[Comparing and ordering fractions]

  Two walkers have covered three fifths and three eighths of the same trail. Which is ahead? Decide whether the counts or the step sizes are the same before comparing.

  #block(breakable: false)[
    #example("1.10", title: "Two shortcuts", solution: [
      Fifths are larger than eighths, so three fifths exceed three eighths. With equal denominators the step sizes agree, so five eighths exceed three eighths.
    ])[
      Compare $3/5$ with $3/8$, then $3/8$ with $5/8$.
    ]
  ]

  #block(breakable: false)[
    #activity([1.10])[
      Order $4/9$, $4/7$ and $6/7$ from smallest to largest. Explain each comparison.
    ]
  ]

  #block(breakable: false)[
    #example("1.11", title: "Finding a shared scale", solution: [
      Use the least common multiple of eight and three, which is twenty-four. The points are $15/24$ and $16/24$. Thus $2/3$ lies one twenty-fourth further right.
    ])[
      Which is further right, $5/8$ or $2/3$?
    ]
  ]

  #block(breakable: false)[
    #activity([1.11])[
      Compare $7/10$ and $5/8$ using fortieths. Then compare their opposites.
    ]
  ]

  #block(breakable: false)[
    #example("1.12", title: "Is there a next fraction?", solution: [
      Halve every step. The endpoints become $30/48$ and $32/48$, leaving room for $31/48$. We can always subdivide again. Given any two distinct fractions, put them on a common scale and halve its steps. There will be at least one new mark between them.
    ])[
      Find a fraction between $5/8$ and $2/3$. The marks in twenty-fourths look adjacent.
    ]
  ]

  #block(breakable: false)[
    #activity([1.12])[
      Find two distinct fractions strictly between $2/5$ and $3/5$ by subdividing each fifth into three.
    ]
  ]

  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    Ask what counts as one whole. The denominator sets the step size and the numerator counts steps. A share, a point on a line and a quotient can all describe the same number.
  ]

  - Count equal parts. Continue beyond one whole or reflect across zero when needed.
  - A denominator cannot be zero. Check a quotient by multiplying back.
  - Change the scale by multiplying or dividing both numbers by the same positive integer, keeping both entries integral. The greatest common divisor takes you directly to lowest terms.
  - Compare on a shared scale. Even consecutive marks can be separated by refining the scale.

  In Section 2 we shall use the same idea of a shared scale to add and subtract fractions.

  #h2(numbered: false)[Exercises for Section 1]

  #prompt([1.1])[A large loaf weighs $800$ g and a roll weighs $120$ g. Compare a quarter of the loaf with half the roll. Explain why comparing the fractions alone gives the wrong prediction.]

  #prompt([1.2])[Draw a line from $-2$ to $2$. Mark $-7/6$, $5/6$ and $9/6$. Which point is nearest zero? Write the largest as a mixed number in lowest terms.]

  #prompt([1.3])[Five friends share thirteen identical flatbreads. Describe two ways to distribute them fairly and check the shares.]

  #prompt([1.4])[Reduce $84/126$ using the greatest common divisor. A friend says it equals $18/27$. Decide without using decimals.]

  #prompt([1.5])[Order $3/4$, $5/6$ and $7/10$. Find another fraction between the two smallest. Can you name the smallest fraction greater than $3/4$?]
]
