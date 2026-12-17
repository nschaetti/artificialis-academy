#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Equality and Algebraic Structure]

  Two volunteers have sent instructions for setting out the chairs at the village supper. The first writes $4+2(n-1)$. The second writes $2n+2$. You have room for twelve tables today. Next week the supper moves to a larger hall.

  For today, you could simply check that both volunteers want $26$ chairs. What would persuade you that you can keep just one set of instructions for every future supper?

  #h2[Understanding mathematical equality]

  Imagine that a friend has written $8+4=12$ on a card. Turn the card over and you find $12=8+4$. Read each side aloud, saying “has the same value as” wherever you see the equals sign. Does either statement sound strange now?

  #block(breakable: false)[
    #definition("Equality")[An *equality* states that the expressions on either side of $=$ have the same value. Each side can contain a calculation. We call the two expressions the left-hand side and the right-hand side.]
  ]

  #block(breakable: false)[
    #example("2.1", title: "Moving two places", solution: [
      The first group has gained two places. To keep the total unchanged, the second must lose two. We obtain $38+17=40+15$. Both sides describe the same collection of places after two people change groups.
    ])[Complete $38+17=40+square$ without working out the total.]
  ]

  #block(breakable: false)[
    #activity([2.1])[A tray holds two piles of tickets. Complete $64+29=60+square$ by describing a transfer between the piles. Then write the equality with the sides exchanged.]
  ]

  If $a=b$, we can write $b=a$. This property is called *symmetry*. It lets us use a calculation in either direction. For instance, $60=4 times 15$ suggests a way of packing sixty tickets.

  A second property helps us link calculations. If $a=b$ and $b=c$, then $a=c$. This is *transitivity*. The middle expression acts as a common reference.

  #block(breakable: false)[
    #example("2.2", title: "Comparing two orders", solution: [
      We know $6 times 8=48$ and $4 times 12=48$. Reverse the second equality by symmetry. Now we can write $6 times 8=48=4 times 12$. By transitivity the two products are equal.
    ])[One order contains six packs of eight cups. Another contains four packs of twelve. Use the total to connect the two orders in a single line.]
  ]

  #block(breakable: false)[
    #activity([2.2])[Two pieces of ribbon measure $3/4$ m and $75$ cm. Express both lengths in millimetres. Use symmetry and transitivity to connect the original measurements, keeping the units visible.]
  ]

  Every expression in a chain of equalities must have the same value. You should be able to cover up any intermediate expression and still have a true statement. Try that test on the following calculation.

  #block(breakable: false)[
    #example("2.3", title: "Repairing a running total", solution: [
      Cover the middle expression. This leaves $3 times 8=29$, which is false. The fee must appear from the start if we are calculating the whole bill. A valid chain is $3 times 8+5=24+5=29$.
    ])[A cashier records three tickets at CHF 8 and a fee of CHF 5 as $3 times 8=24+5=29$. The bill is correct. Where does the record go wrong?]
  ]

  #block(breakable: false)[
    #activity([2.3])[A student starts with $18$, subtracts six and halves the result. They write $18-6=12 div 2=6$. Repair the record in two ways, first as two separate calculations and then as a single chain.]
  ]

  #h2[Equivalent expressions]

  Return to the two volunteers. At twelve tables, the first counts $4+2(12-1)=26$ places. The other counts $2(12)+2=26$. We have established a numerical equality. To settle next week’s question we need to say how far that equality extends.

  #block(breakable: false)[
    #definition("Equivalent expressions")[Two expressions are *equivalent* on a stated set of inputs if both are defined and give the same value for every input in that set. An equation true for every allowed input is called an *identity* on that set.]
  ]

  #block(breakable: false)[
    #example("2.4", title: "Counting the same chairs twice", solution: [
      The first table seats four. Each further table hides one old end place but creates a new end place and two side places. The net gain is two. The second volunteer counts two side places per table and the two free ends. Both count every place exactly once, so $4+2(n-1)=2n+2$ for every such row.
    ])[Why does the first volunteer start with four? Why does the second add two at the end? Explain why their rules agree for any positive whole number $n$.]
  ]

  #block(breakable: false)[
    #activity([2.4])[Arrange $n$ square tables in a row and leave both ends empty. Count the seats by starting with the first table and adding pairs. Count again by looking along the two sides. Write an identity and test it for one table.]
  ]

  What if the volunteers had sent only their results for a few small halls? To see what could go wrong, consider a proposed rule that passes several tests.

  #block(breakable: false)[
    #example("2.5", title: "A rule that survives three checks", solution: [
      At each of the first three inputs one factor in the extra product is zero. Both expressions give the input itself. At four the second gives $4+3 times 2 times 1=10$, while the first gives four. This single *counterexample* disproves equivalence on the positive integers.
    ])[Compare $x$ and $x+(x-1)(x-2)(x-3)$ at $x=1,2,3$. Predict what happens at four.]
  ]

  #block(breakable: false)[
    #activity([2.5])[Compare $t^2$ and $t$ on the set containing only zero and one. Are they equivalent on this set? What changes if the set includes all whole numbers? Explain why the two tests settle only the first question.]
  ]

  A successful test tells us about the input we used. A general argument tells us why every allowed input works. In the seating problem we can translate the counting argument into arithmetic by treating $2(n-1)$ as two copies of the same quantity.

  #block(breakable: false)[
    #example("2.6", title: "From a picture to an identity", solution: [
      Write out the two copies and collect the two subtractions of one. $ 4+2(n-1) &= 4+(n-1)+(n-1) \ &= (4-1-1)+(n+n) \ &= 2+2n=2n+2. $ The arithmetic holds for every real $n$. The seating problem itself requires a positive whole number of tables.
    ])[Show algebraically why the volunteers agree. Does the arithmetic require $n$ to be a whole number?]
  ]

  #block(breakable: false)[
    #activity([2.6])[Show that $7+2(x-3)$ and $2x+1$ are equivalent by writing out both copies of the bracket. Check your result at $x=-1$. Which part of your work establishes the identity?]
  ]

  #h2[Terms, coefficients and factors]

  Look at $3(x+2)$ and $3x+2$. The same symbols occur in the same order. Imagine evaluating each expression. Which operation would you perform last? This question reveals how the expression is built.

  #block(breakable: false)[
    #example("2.7", title: "Finding the outer operation", solution: [
      In $3(x+2)$ the last operation is multiplication. Its factors are $3$ and $x+2$. Inside the second factor the terms are $x$ and $2$. In $3x+2$ the last operation is addition. The terms are $3x$ and $2$, and the first term has factors $3$ and $x$.
    ])[Identify the outermost operation in $3(x+2)$ and $3x+2$. Describe each expression in terms of its parts.]
  ]

  #block(breakable: false)[
    #activity([2.7])[Compare $(a+4)(b-1)$ with $a+4(b-1)$. Identify the outer factors or terms in each. Evaluate both at $a=2,b=3$ to check your reading.]
  ]

  When the outer operation is subtraction, rewrite it mentally as addition of a negative term. This keeps a minus sign attached to the quantity it affects. You will need that sign if you move the term.

  #block(breakable: false)[
    #example("2.8", title: "Reading invisible coefficients", solution: [
      The terms are $5$, $-x^2$, $3x y$ and $-y$. The constant term is $5$. Writing $-x^2=(-1)x^2$ and $-y=(-1)y$ reveals the coefficients $-1,3,-1$ in that order. The square applies to $x$ alone.
    ])[In $5-x^2+3x y-y$, list the terms and give the numerical coefficient of each variable term.]
  ]

  #block(breakable: false)[
    #activity([2.8])[List the terms in $u v-6-v^2+u/3$. State the constant term and all numerical coefficients. Which terms vanish when $u=0$ for every choice of $v$?]
  ]

  #block(breakable: false)[
    #definition("Like terms")[For products of numbers and powers of variables, *like terms* have exactly the same variables raised to the same powers after the factors have been put in a common order. Their numerical coefficients may differ. All constant terms can be grouped together.]
  ]

  #block(breakable: false)[
    #example("2.9", title: "Sorting by the variable part", solution: [
      Since $b a^2=a^2 b$, the first and third terms belong together. In $a b^2$ it is $b$ that is squared, so the second term stands alone. The constants $7$ and $-2$ form a third group.
    ])[Group $4a^2 b$, $-3a b^2$, $b a^2$, $7$ and $-2$ into families of like terms.]
  ]

  #block(breakable: false)[
    #activity([2.9])[Sort $3p q$, $p^2$, $-q p$, $q^2$, $-5p p$, $8$ and $-1$ into families. At $p=q=2$ the quantities $p^2$ and $q^2$ agree. Does that put them in the same family?]
  ]

  #h2[Collecting like terms]

  The kitchen receives three trays of rolls in the morning and two more at noon. Each tray holds $x$ rolls. You could count the rolls in each delivery and add, or count the trays first. Which calculation can you start before anyone tells you the size of a tray?

  #let tray(colour) = rect(width: 33pt, height: 25pt, fill: colour, stroke: 0.6pt + rgb("#315b52"), inset: 0pt)[#align(center + horizon)[$x$]]
  #diagram(
    grid(columns: 5, column-gutter: 2pt, row-gutter: 4pt, align: center,
      grid.cell(colspan: 3)[Morning], grid.cell(colspan: 2)[Noon],
      ..(tray(rgb("#d8eee6")),) * 3, ..(tray(rgb("#f9e2bf")),) * 2,
      grid.cell(colspan: 5)[$3x+2x=(3+2)x=5x$],
    ),
    [Five trays of the same size. Colour records the delivery time.],
  )

  #block(breakable: false)[
    #definition("Collecting like terms")[To *collect like terms*, add their signed coefficients and keep the common variable part. This uses the distributive law in the direction $a u+b u=(a+b)u$.]
  ]

  #block(breakable: false)[
    #example("2.10", title: "Returning trays", solution: [
      One tray contains $x$ rolls, so its coefficient is one. Returning it contributes $-x$. Thus $3x+2x-x=(3+2-1)x=4x$. We can determine the number of trays even though we still need $x$ to count the rolls.
    ])[The kitchen returns one unopened tray from the five delivered. How many rolls remain? Write the calculation as one expression.]
  ]

  #block(breakable: false)[
    #activity([2.10])[A store receives seven boxes of $m$ pencils, sends out three boxes and receives another box. It also has six loose pencils. Write and simplify the stock count. Check it for boxes of twelve.]
  ]

  In a longer expression, underline the terms in one family. Read them back with their signs. Now mark the next family. You should use every term exactly once.

  #block(breakable: false)[
    #example("2.11", title: "Collecting several families", solution: [
      Regrouping gives $ (4-6)x+(-3+1)y+(8-5)=-2x-2y+3. $ The original gives $-4-6+8+6+2-5=1$. The shorter form gives $2-4+3=1$. The check is particularly useful because $-6x$ is positive here.
    ])[Simplify $4x-3y+8-6x+y-5$. Check the result at $x=-1,y=2$.]
  ]

  #block(breakable: false)[
    #activity([2.11])[Collect $9-2a+5b-4+3a-8b$. Check at $a=-2,b=-1$. Explain why copying $-8b$ as $+8b$ would affect your check.]
  ]

  The common part of a family may be a power or a product. If its coefficient becomes zero, that entire contribution disappears. The value of the variable itself can still be anything.

  #block(breakable: false)[
    #example("2.12", title: "A disappearing square", solution: [
      The square terms contribute $(3-3)z^2=0$ for every real $z$. The remaining terms give $(1+4)z-2=5z-2$. The cancellation places no restriction on $z$.
    ])[Simplify $3z^2+z-3z^2+4z-2$. What does the disappearance of $z^2$ tell you about $z$?]
  ]

  #block(breakable: false)[
    #activity([2.12])[Simplify $2r s+3r^2-s r-3r^2-r s+7$. Explain the result to someone who thinks the answer must depend on both letters.]
  ]

  #block(breakable: false)[
    #example("2.13", title: "Knowing when to stop", solution: [
      At one, every positive whole power of $x$ is one, so both sides give five. At two the left side is $4+12=16$ and the right side is $40$. The terms have different variable parts. Adding powers and multiplying powers are different operations.
    ])[A learner writes $2x+3x^2=5x^3$. Why might a check at one look convincing? Find a more useful check.]
  ]

  #block(breakable: false)[
    #activity([2.13])[Simplify $4t^2-t+2t+6-t^2$. A classmate suggests $4t^2+6$ as the final answer. Find one input that hides the error and one that reveals it.]
  ]

  #h2[Applying arithmetic laws to algebra]

  We have been moving terms, changing groups and collecting coefficients. Which arithmetic fact gives us permission at each step? In this subsection the letters stand for real numbers wherever the operations are defined.

  #block(breakable: false)[
    #definition("Order and grouping")[The *commutative laws* allow two inputs to exchange places. We have $a+b=b+a$ and $a b=b a$. The *associative laws* allow us to change the grouping while retaining the order. We have $(a+b)+c=a+(b+c)$ and $(a b)c=a(b c)$.]
  ]

  #block(breakable: false)[
    #example("2.14", title: "Bringing convenient factors together", solution: [
      Starting with $(25x)4$, associativity gives $25(x times 4)$. Commutativity gives $25(4x)$. Associativity gives $(25 times 4)x=100x$. Only the middle step exchanges two factors.
    ])[Calculate $25 times x times 4$ in a convenient order. Distinguish changing the order from changing the grouping.]
  ]

  #block(breakable: false)[
    #activity([2.14])[Simplify $(y+37)+63$ and $(8a)(1/8)$. Which calculation can you complete by regrouping alone, without exchanging any terms or factors?]
  ]

  Subtraction and division deserve care. In $10-4$, exchanging the numbers changes the sign. Even when the order stays fixed, moving brackets may change which quantities are subtracted.

  #block(breakable: false)[
    #example("2.15", title: "Moving a subtraction safely", solution: [
      The first gives ten and the second gives sixteen. Rewrite the first as $20+(-7)+(-3)$. Exchanging the signed terms gives $20+(-3)+(-7)=20-3-7$. Both subtractions still apply.
    ])[Compare $(20-7)-3$ and $20-(7-3)$. How can we move the three in the first expression without changing the value?]
  ]

  #block(breakable: false)[
    #activity([2.15])[Compare $(24 div 6) div 2$ with $24 div (6 div 2)$. Rewrite the first as a product of three factors and exchange the last two safely. Does $6 div 2=2 div 6$ hold?]
  ]

  #block(breakable: false)[
    #definition("Distributive law")[Multiplication distributes over addition, so $a(b+c)=a b+a c$. Replacing $c$ by $-c$ gives $a(b-c)=a b-a c$. The same equalities can be read in either direction.]
  ]

  #block(breakable: false)[
    #example("2.16", title: "A shared measurement", solution: [
      Each part has the same width. Adding their areas gives $12w+8w$ square metres. Using the full length gives $(12+8)w=20w$ square metres. Both measurements cover exactly the same garden.
    ])[A rectangular garden has width $w$ metres. A path divides its length into two parts of $12$ m and $8$ m, with negligible width lost. Explain $12w+8w=(12+8)w$ using areas.]
  ]

  #block(breakable: false)[
    #activity([2.16])[Calculate $103 times 17-3 times 17$ by spotting a common factor. Then simplify $103u-3u$ and explain why the same method works when $u$ is negative.]
  ]

  #block(breakable: false)[
    #definition("Identities and inverses")[An *identity element* leaves an input unchanged under an operation. For addition it is zero, and for multiplication it is one. An *inverse* combines with the input to give the identity element for that operation.]
  ]

  #block(breakable: false)[
    #example("2.17", title: "Two ways of undoing", solution: [
      The additive inverse is $4$ and the multiplicative inverse is $-1/4$. Regrouping gives $x+(-4+4)=x+0=x$ and $((-4)(-1/4))x=1x=x$. One pair produces zero and the other produces one.
    ])[Which number adds to $-4$ to give zero? Which multiplies it to give one? Use these pairs to simplify $(x-4)+4$ and $(-4x)(-1/4)$.]
  ]

  #block(breakable: false)[
    #activity([2.17])[Find the additive and multiplicative inverses of $2/5$. Use them to simplify $(v+2/5)-2/5$ and $(2/5 v)(5/2)$. Which inverse does zero have? Explain.]
  ]

  The reciprocal of $a$ is $1/a$ only when $a != 0$. This condition matters whenever we cancel a factor. To see why, say aloud what cancellation would ask you to divide by.

  #block(breakable: false)[
    #example("2.18", title: "Keeping a restriction visible", solution: [
      Write the numerator as $2(3x)$. Dividing by $3x$ gives two whenever $3x != 0$. Thus $(6x)/(3x)=2$ for $x != 0$. At zero the original quotient is undefined, although the constant expression $2$ still has a value.
    ])[Can we replace $(6x)/(3x)$ by $2$ for every real $x$?]
  ]

  #block(breakable: false)[
    #activity([2.18])[A student reasons that $a b=a c$ implies $b=c$. Give a counterexample using $a=0$. State a condition that makes the reasoning valid and explain how the multiplicative inverse justifies it.]
  ]

  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    The volunteers could have settled today’s order by checking twelve tables. To settle every future order they needed a reason that works for any row. Counting the same chairs in two ways and rewriting the expressions using arithmetic laws both supply that reason.
  ]

  - Read each equals sign as “has the same value as”. Check each link in a chain.
  - Specify the allowed inputs. One counterexample disproves a claim of equivalence. A proof must cover every allowed case.
  - Find the outer operation first. Keep signs with terms and compare the complete variable parts before collecting.
  - Collect coefficients by distributivity. Use commutativity to exchange inputs and associativity to regroup them.
  - Check for a zero divisor before cancelling a factor. Keep the original restrictions with the result.

  We have used $3x+2x=(3+2)x$ to collect terms. What happens when we read the distributive law from a product towards a sum, especially when both factors contain sums? Section 3 explores this direction.

  #pagebreak(weak: true)
  #h2(numbered: false)[Exercises for Section 2]

  #block(breakable: false)[
    #prompt([2.1])[
      A school buys five packs of twelve notebooks and gives away eight.
      + Write a chain of equalities for the number remaining.
      + A pupil writes $5 times 12=60-8=52$. Which link fails? Use symmetry to rewrite the correct result with $52$ first.
      + A second class has four packs of thirteen. Connect the two counts by transitivity.
    ]
  ]

  #block(breakable: false)[
    #prompt([2.2])[
      A row of $n$ lamps has one hook per lamp and one extra hook at each end. Consider $n+2$, $1+n+1$ and $n^2+2$.
      + Compare all three at one lamp and at three lamps.
      + Explain which rules always count the hooks correctly. Give an arithmetic justification as well as a counting argument.
      + Would checking just one lamp be enough to reject the third rule? Justify your answer.
    ]
  ]

  #block(breakable: false)[
    #prompt([2.3])[
      Consider $6-2p(q+1)+p q-3p$.
      + List the outer terms. Give the factors of the second term, including its sign.
      + Explain why the second term cannot be collected directly with $-3p$.
      + Use distributivity on the second term, collect and check at $p=2,q=-1$.
    ]
  ]

  #block(breakable: false)[
    #prompt([2.4])[
      Two workshops record their net changes in stock as $3x^2-4x+7$ and $-3x^2+x-2$. Here $x$ counts batches.
      + Find the combined change in its simplest form.
      + A manager expects the combined change to grow with the square of the batch count. Explain the error.
      + Evaluate each original record at $x=3$ and check the combined result. Interpret the sign.
    ]
  ]

  #block(breakable: false)[
    #prompt([2.5])[
      Consider the expressions $(8x+4x)/(4x)$ and $(8x+4)/(4x)$.
      + State the allowed real inputs for both. Simplify the first by collecting terms.
      + Test both expressions at $x=1$ and $x=2$. Are they equivalent on this set?
      + A student cancels $x$ in the second expression and obtains $(8+4)/4$. Diagnose the error and give a correct shorter form.
    ]
  ]
]
