#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Decimals and the Real Number System]

  Share a metre of ribbon equally among four people. A ruler marked in centimetres will let you measure each share exactly in the mathematical model. Now share the same metre among three people. Would a ruler marked in millimetres solve the problem? What if you could add as many finer decimal markings as you liked?

  Keep this question in mind. We shall meet three different situations. A decimal can stop, it can settle into a repeating pattern, or it can continue for ever without ever settling into one.

  #h2[Decimal representation]

  In Unit 1 you moved from hundreds to tens and from tens to units. Each step to the right divided the value of a place by ten. Continue for three more steps. One unit becomes ten tenths, each tenth becomes ten hundredths and each hundredth becomes ten thousandths.

  #block(breakable: false)[
    #definition("Decimal point")[The decimal point marks the boundary between the units place and the tenths place. The first three places to its right have values $1/10$, $1/100$ and $1/1000$.]
  ]

  #block(breakable: false)[
    #example("3.1", title: "Reading a length", solution: [
      Read the length as two metres, three tenths of a metre, zero hundredths and five thousandths. Thus
    $ 2.305=2+3/10+0/100+5/1000. $
    The last digit contributes five millimetres. Removing the zero would give $2.35$ m, with the five now worth fifty millimetres.
    ])[
      A tape shows $2.305$ m. What does each digit contribute?
    ]
  ]

  #block(breakable: false)[
    #activity([3.1])[
      Write four units, six hundredths and two thousandths as a decimal. How many thousandths does the entire number contain?
    ]
  ]

  Draw a line from zero to one. Dividing it into a thousand equal parts would give very little room for the labels. Instead, enlarge one short interval at a time.

  #diagram(image("../../figures/decimal-zoom.svg", width: 100%, alt: "Each new scale enlarges one interval of the previous scale. The final dot is four thousandths beyond 0.36."), [Each new scale enlarges one interval of the previous scale. The final dot is four thousandths beyond 0.36.])

  #block(breakable: false)[
    #example("3.2", title: "A point between marks", solution: [
      On the lowest scale the right endpoint is $0.37=0.370$. It is six steps to the right of $0.364$. Adding a final zero merely counts the same length in smaller units.
    ])[
      Which is further right, $0.364$ or $0.37$?
    ]
  ]

  #block(breakable: false)[
    #activity([3.2])[
      Order $0.405$, $0.45$, $0.4$ and $0.4050$. Give two different numbers strictly between $0.4$ and $0.405$.
    ]
  ]

  #h2[Arithmetic with decimals]

  Each decimal place supplies a ready-made unit for counting. When two amounts are written to different numbers of places, choose a unit small enough for both.

  #block(breakable: false)[
    #example("3.3", title: "Adding and subtracting lengths", solution: [
      In hundredths of a metre we have $180$ and $46$. Their sum is $226$ and their difference is $134$. Thus $1.80+0.46=2.26$ and $1.80-0.46=1.34$. Aligning decimal points in a written calculation puts like units in the same column.
    ])[
      Two pieces of cord measure $1.8$ m and $0.46$ m. Find their combined length and the difference between them.
    ]
  ]

  #block(breakable: false)[
    #activity([3.3])[
      A tank holds $6.025$ litres. Add $0.8$ litre and remove $1.07$ litres. Calculate in thousandths and check by reversing both actions.
    ]
  ]

  The same digit represents ten times as much one place to the left. This gives us a useful way to change the scale of a calculation. Recall that $10^2$ means $10 times 10$ and $10^3$ means $10 times 10 times 10$.

  #block(breakable: false)[
    #example("3.4", title: "Following the digits", solution: [
      Multiplying by $100$ turns four hundredths into four units and seven thousandths into seven tenths. The result is $4.7$. Dividing the original by ten makes each contribution ten times smaller, giving $0.0047$.
    ])[
      Find $0.047 times 100$ and $0.047 div 10$.
    ]
  ]

  #block(breakable: false)[
    #activity([3.4])[
      Find $3.06 times 1000$ and $3.06 div 100$. Explain what happens to the six in each case.
    ]
  ]

  #block(breakable: false)[
    #example("3.5", title: "Locating the point in a product", solution: [
      Write the lengths in tenths and hundredths.
    $ 1.2 times 0.35=12/10 times 35/100=420/1000=0.420. $
    The area is $0.42$ square metres. The three places in $0.420$ come from the factor $10 times 100$ in the denominator. The final zero can be dropped.
    ])[
      A rectangular card measures $1.2$ m by $0.35$ m. Find its area.
    ]
  ]

  #block(breakable: false)[
    #activity([3.5])[
      Estimate $0.24 times 0.3$ by comparing it with $0.25 times 0.3$, then calculate exactly. Why is $0.72$ impossible?
    ]
  ]

  #block(breakable: false)[
    #example("3.6", title: "Counting portions", solution: [
      Count both amounts in hundredths of a litre.
    $ 1.8 div 0.12=180 div 12=15. $
    Multiplying both amounts by the same factor preserves the quotient. Indeed, $15 times 0.12=1.80$.
    ])[
      How many $0.12$ litre portions can you pour from $1.8$ litres?
    ]
  ]

  #block(breakable: false)[
    #activity([3.6])[
      Evaluate $0.315 div 0.07$. What goes wrong if you multiply only the divisor by $100$?
    ]
  ]

  #h2[Fractions and decimals]

  Return to the ribbon. One quarter of a metre is twenty-five centimetres. We have found a denominator of one hundred, so we can write the exact share as a decimal.

  #block(breakable: false)[
    #definition("Terminating decimal")[A decimal representation terminates if it can be written with finitely many digits after the point. Extra zeros to the right do not change its value.]
  ]

  #block(breakable: false)[
    #example("3.7", title: "Changing the denominator", solution: [
      Since $3/4=75/100$, we get $0.75$. For eighths, use $8 times 125=1000$, giving $7/8=875/1000=0.875$. In reverse, $0.045=45/1000=9/200$.
    ])[
      Write $3/4$ and $7/8$ as decimals. Convert $0.045$ to a fraction in lowest terms.
    ]
  ]

  #block(breakable: false)[
    #activity([3.7])[
      Write $13/20$ as a decimal and $1.125$ as a fraction in lowest terms.
    ]
  ]

  Which denominators can divide a power of ten? Every factor of $10$ comes from $2 times 5$. Multiplying more tens supplies more twos and fives, but no other primes. Conversely, if a denominator contains only twos and fives, we can supply any missing factors to make a power of ten.

  This gives a test. Reduce the fraction first. Its decimal terminates exactly when the remaining denominator has no prime factors other than two and five. A denominator of one also passes the test.

  #block(breakable: false)[
    #example("3.8", title: "Testing before dividing", solution: [
      Reduce $6/15$ to $2/5=0.4$. The denominator of $7/12$ still contains a factor three, which no power of ten supplies. Its decimal cannot terminate.
    ])[
      Which of $6/15$ and $7/12$ has a terminating decimal?
    ]
  ]

  #block(breakable: false)[
    #activity([3.8])[
      Test $9/24$, $11/40$ and $7/30$. Explain why the original denominator can mislead.
    ]
  ]

  Try to share the metre among three people. Each receives three tenths with one tenth left. Exchange the spare tenth for ten hundredths and the same thing happens again. Every finer decimal scale leaves one unit of that scale to share.

  #block(breakable: false)[
    #definition("Recurring decimal")[A decimal recurs if a fixed block of digits repeats for ever after some point. A bar marks exactly the repeating block. For instance $0.overline(3)=0.333 dots$ and $0.1 overline(6)=0.1666 dots$.]
  ]

  #block(breakable: false)[
    #example("3.9", title: "Following the remainder", solution: [
      Fifty tenths give four tenths per share and six tenths left, since $50=4 times 11+6$. Sixty hundredths give five hundredths and five hundredths left. The remainder is five again. The same inputs will produce the same digits, so $5/11=0.overline(45)$.
    ])[
      Divide $5$ by $11$. How do you know when to stop writing digits?
    ]
  ]

  #block(breakable: false)[
    #activity([3.9])[
      Divide $1$ by $6$ until a remainder repeats. Which digit lies outside the bar? Compare the result with $0.overline(16)$.
    ]
  ]

  When dividing by a positive integer $b$, there are only $b$ possible remainders, from zero to $b-1$. Zero ends the division. Otherwise some remainder must return, forcing a repeating block. This argument covers every fraction, however long its repeating block may be.

  #block(breakable: false)[
    #example("3.10", title: "Recovering a fraction from a pattern", solution: [
      Call the number $x$. Shifting two places gives $100x=27.2727 dots=27+x$. The part after the point is exactly the original number. Removing it gives $99x=27$, so $x=27/99=3/11$.
    ])[
      Find the fraction represented by $0.overline(27)$.
    ]
  ]

  #block(breakable: false)[
    #activity([3.10])[
      Convert $0.1 overline(6)$ to a fraction by comparing $10x$ and $100x$. Why would subtracting $x$ from $10x$ be less convenient?
    ]
  ]

  #block(breakable: false)[
    #example("3.11", title: "Two labels for one point", solution: [
      Put $x=0.overline(9)$. Then $10x=9+x$, so $9x=9$ and $x=1$. Each finite truncation, such as $0.999$, falls short. The infinitely recurring decimal itself equals one.
    ])[
      Is there a gap between $0.overline(9)$ and $1$?
    ]
  ]

  #block(breakable: false)[
    #activity([3.11])[
      Write $0.24 overline(9)$ as a terminating decimal. Find the gap between the finite decimal $0.2499$ and your answer.
    ]
  ]

  #h2[Rational and irrational numbers]

  In Section 1 we found a fraction between any two distinct fractions. It is tempting to conclude that every point on the line must therefore be a fraction. To test that idea we need a precise name for the numbers we have reached.

  #block(breakable: false)[
    #definition("Rational number")[A rational number is a number that can be written as $a/b$ for integers $a$ and $b$ with $b != 0$. The set of rational numbers is written $QQ$.]
  ]

  We have seen why every rational number admits a terminating or eventually recurring decimal. The converse holds too. A finite decimal gives a fraction with a power of ten below the bar. For a recurring decimal, shift past any initial non-repeating digits, then shift once more by the length of the block. Subtraction cancels the identical tails, leaving an integer multiple of the number equal to an integer.

  #block(breakable: false)[
    #example("3.12", title: "Deciding from the information given", solution: [
      All three. We can write $-8/1$, $121121/1000000$ and $121/999$ respectively. The last denominator comes from $1000x-x$ because the repeating block has length three.
    ])[
      Which of $-8$, $0.121121$ and $0.overline(121)$ are rational?
    ]
  ]

  #block(breakable: false)[
    #activity([3.12])[
      A screen displays $0.142857$. Can you tell whether the original number was exactly $1/7$? Compare the displayed value multiplied by seven with one.
    ]
  ]

  Draw a square of side one. Its diagonal joins opposite corners. How long is that diagonal? We can answer by finding the area of a square built on it, without assuming a formula for diagonal lengths.

  #diagram(image("../../figures/diagonal-area.svg", width: 100%, alt: "The tilted square joins the midpoints. Its four sides are diagonals of the four unit squares."), [The tilted square joins the midpoints. Its four sides are diagonals of the four unit squares.])

  Each small square is cut into two matching triangles. Four of the eight triangles form the tilted square, so its area is two. If its side is $d$, then $d times d=2$.

  #block(breakable: false)[
    #definition("Square root")[For a non-negative number $a$, the symbol $sqrt(a)$ denotes the non-negative number whose square is $a$. The diagonal above has length $sqrt(2)$. We shall study roots further in Section 6.]
  ]

  #block(breakable: false)[
    #example("3.13", title: "Trapping a length", solution: [
      For positive lengths a larger side gives a larger square. Since $1.4^2=1.96$ and $1.5^2=2.25$, the square of area two has a side strictly between these lengths.
    ])[
      Show that $sqrt(2)$ lies between $1.4$ and $1.5$.
    ]
  ]

  #block(breakable: false)[
    #activity([3.13])[
      Use $1.41$ and $1.42$ to narrow the interval. Does this show that the length cannot be a fraction?
    ]
  ]

  To rule out *every* fraction, we shall use a fact about even numbers. An odd number has an odd square. To see this, arrange an odd number of rows, each containing an odd number of dots. Pair off the rows. One odd row remains, so the total is odd. Consequently, if a square is even, its integer side must be even.

  #block(breakable: false)[
    #example("3.14", title: "Working backwards from a square", solution: [
      Every multiple of six is even. An odd integer would have an odd square, so the original integer must be even.
    ])[
      An integer squared is a multiple of six. What can you say about the original integer using just the observation above?
    ]
  ]

  #block(breakable: false)[
    #activity([3.14])[
      If $m$ is even, write it as $2 times k$ and show that its square is divisible by four. Is $18$ the square of an integer?
    ]
  ]

  Now suppose the diagonal really could be written as a fraction. Reduce it first. If the reasoning forces a common factor back into that reduced fraction, our starting assumption must be wrong.

  #block(breakable: false)[
    #example("3.15", title: "Could the diagonal be rational?", solution: [
      Squaring gives $a^2/b^2=2$, hence $a^2=2b^2$. So $a^2$ is even and $a$ is even. Write $a=2k$. Substitution gives
    $ 4k^2=2b^2 quad "and hence" quad b^2=2k^2. $
    Now $b$ is even too. Both entries are divisible by two, contradicting lowest terms. Every fraction can be reduced, so no fraction can represent $sqrt(2)$.
    ])[
      Suppose $sqrt(2)=a/b$ with positive integers $a$ and $b$ in lowest terms. What does this imply about their parity?
    ]
  ]

  #block(breakable: false)[
    #activity([3.15])[
      A learner stops after finding that both entries are even and suggests dividing them by two. Explain why the proof started with a reduced fraction. Would the same reasoning show that $sqrt(4)$ is irrational?
    ]
  ]

  #block(breakable: false)[
    #definition("Irrational number")[An irrational number is a point on the real number line that cannot be expressed as a quotient of integers. Its decimal expansion continues indefinitely without eventually repeating a fixed block.]
  ]

  A second geometric example is $pi$, the circumference of a circle divided by its diameter. We use the established result that $pi$ is irrational here without proving it. A calculator gives useful approximations to both $pi$ and $sqrt(2)$, but its finite display cannot establish irrationality.

  #block(breakable: false)[
    #example("3.16", title: "An exact label and a useful estimate", solution: [
      The exact circumference is $10pi$ cm. Taking $pi approx 3.14$ gives about $31.4$ cm. The decimal $3.14=157/50$ is rational, so it cannot equal $pi$.
    ])[
      A circular lid has diameter $10$ cm. Compare the exact circumference with the result obtained using $3.14$ for $pi$.
    ]
  ]

  #block(breakable: false)[
    #activity([3.16])[
      Can $22/7$ equal $pi$? A friend says that $sqrt(9)$ must be irrational because it has a root sign. Test both claims.
    ]
  ]

  #h2[The real number system]

  Where do the earlier numbers fit now? The number three began as a count. It was still available when we introduced negative numbers, and it acquired many new names when we introduced fractions. Its point on the line never moved.

  #block(breakable: false)[
    #definition("Real numbers")[We call the numbers represented by points on the number line the real numbers, written $RR$. Each real number is either rational or irrational, never both.]
  ]

  Every natural number is an integer. Every integer $n$ is rational because $n=n/1$. Every rational number is real. The symbol $subset$ below means “is a proper subset of”. Each larger set contains every member of the preceding set and some additional numbers.
  $ NN subset ZZ subset QQ subset RR $

  #diagram(image("../../figures/real-number-sets.svg", width: 100%, alt: "Read the boxes from the inside out. The irrational numbers lie inside the real numbers and outside the rational numbers."), [Read the boxes from the inside out. The irrational numbers lie inside the real numbers and outside the rational numbers.])

  #block(breakable: false)[
    #example("3.17", title: "Choosing the smallest set", solution: [
      Zero belongs to $NN$ by our convention. The first set containing $-3$ is $ZZ$. For $2/5$ it is $QQ$. For $sqrt(2)$ it is $RR$, since it is irrational.
    ])[
      For $0$, $-3$, $2/5$ and $sqrt(2)$, give the smallest set in the displayed chain that contains each one.
    ]
  ]

  #block(breakable: false)[
    #activity([3.17])[
      Classify $-12/4$, $0.overline(9)$, $-0.25$ and $pi$ in the same way. List all the sets in the chain containing $-12/4$.
    ]
  ]

  The boxes show membership. To see order, put all the numbers back on one line. You can transfer the length of the unit square’s diagonal to a line with a compass. Place one end at zero and mark the distance to the right. This construction locates an exact point even though a decimal label would need infinitely many digits.

  #block(breakable: false)[
    #example("3.18", title: "Fractions on either side", solution: [
      We already found $1.4<sqrt(2)<1.5$, so $7/5<sqrt(2)<3/2$. Finding a fraction somewhere inside every interval does not make every specified point a fraction. The diagonal gives a particular missing point.
    ])[
      Place $7/5$, $sqrt(2)$ and $3/2$ in increasing order. How can the middle point be missing from the rationals when there is a rational between every two fractions?
    ]
  ]

  #block(breakable: false)[
    #activity([3.18])[
      Find a rational number between $7/5$ and $sqrt(2)$, and another between $sqrt(2)$ and $3/2$. Justify both choices without rounding the root.
    ]
  ]

  We have used the line as a model. The precise construction of the real numbers and the study of their completeness belong to Real Analysis.

  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    A quarter of the ribbon lands on a centimetre mark. A third misses every finite decimal scale, yet it is exactly a fraction. The diagonal of a unit square goes further. It has an exact position that no fraction can name.
  ]

  - Place value continues to the right of the decimal point. Use shared units for sums and differences, count the factors of ten in products and scale both parts of a quotient together.
  - Reduce a fraction before testing for termination. Only factors two and five may remain in the denominator of a terminating decimal.
  - A repeated remainder forces a recurring block. A terminating or eventually recurring decimal represents a rational number.
  - An infinite decimal need not be irrational. A finite calculator display alone cannot decide the question.
  - The real line contains rational and irrational points. Exact expressions such as $sqrt(2)$ remain useful even when calculations require estimates.

  In Section 4 we shall use fractions and decimals to compare quantities, starting with ratios and rates.

  #pagebreak(weak: true)
  #h2(numbered: false)[Exercises for Section 3]

  #prompt([3.1])[
    + Write $5.073$ as a sum of place values.
    + Order $5.073$, $5.7$, $5.037$ and $5.070$.
    + On a line from $5.07$ to $5.08$ mark $5.073$ and the point halfway between the endpoints.
  ]

  #prompt([3.2])[
    + Calculate $4.08+0.735-1.6$ in thousandths.
    + Find $0.045 times 0.6$ and explain the position of the point.
    + How many $0.075$ litre samples can be drawn from $1.2$ litres? Check by multiplication.
  ]

  #prompt([3.3])[
    + Determine which of $21/84$, $7/60$ and $13/125$ terminate.
    + Find the recurring block of $2/7$ by recording remainders.
    + Convert $0.2 overline(45)$ to a fraction in lowest terms.
  ]

  #prompt([3.4])[
    + A square has area two square metres. Show that its side lies between $1.414$ and $1.415$ metres.
    + Explain why knowing a million digits would still be insufficient to prove irrationality.
    + Suppose $sqrt(2)=a/b$ in lowest terms. Explain why finding that $a$ is even is insufficient, and complete the argument.
  ]

  #prompt([3.5])[
    + Classify $sqrt(16)$, $-7$, $0.overline(12)$ and $pi$ using the smallest set in the chain from Subsection 3.5.
    + Order $-1.4$, $-sqrt(2)$ and $-3/2$.
    + Give a rational and an irrational number strictly between $1.4$ and $1.42$. Justify both choices.
  ]
]
