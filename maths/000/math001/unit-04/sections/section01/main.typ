#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Understanding Equations]

  At the end of Unit 3 we met two questions that differed by a single digit.
  $ (x^2-4)/(x-2)=4 quad "and" quad (x^2-4)/(x-2)=5. $
  The first had no solution. The second had the solution $x=3$. If you remember cancelling $x-2$, pause for a moment. Which input did you have to rule out before you could cancel it?

  Keep those questions in mind. We shall return to them with a way to explain exactly what happened. To start, let us look at a problem where we can try every possibility.

  #h2[Equations as mathematical statements]

  Two stalls at the village fête sell tokens for the games. Stall A charges CHF 4 for a wristband and CHF 2 per token. Stall B charges CHF 1 for a wristband and CHF 3 per token. You buy one wristband and all your tokens at the same stall. For which order would you pay the same amount at either stall?

  Let $n$ be the number of tokens. The price at A is $4+2n$ francs and the price at B is $1+3n$ francs. We want to know when
  $ 4+2n=1+3n. $

  #block(breakable: false)[
    #definition("Equation and unknown")[An *equation* states that two expressions have the same value. The expressions are the *left-hand side* and the *right-hand side*. A variable whose value we seek is an *unknown*. We use the same value for every occurrence of that variable.]
  ]

  #block(breakable: false)[
    #example("1.1", title: "Reading both sides", solution: [
      On the left we get $4+2(2)=8$. On the right we get $1+3(2)=7$. The equation would assert $8=7$, which is false. The two-token order costs one franc less at B.
    ])[What does the equation say when $n=2$? Is the statement true for this order?]
  ]

  #block(breakable: false)[
    #activity([1.1])[Write out both prices for four tokens. Which stall is cheaper? What changed between the two-token and four-token orders?]
  ]

  #block(breakable: false)[
    #definition("Solution")[A *solution* is an allowed value of the unknown that makes the equation true. To *check* a proposed solution, substitute it into the original equation and compare the two sides.]
  ]

  Suppose the stalls offer only orders of one to five tokens. Cover the last two rows of the table with a sheet of paper and calculate the prices yourself. Which column would you mark?

  #let chart(n, ..cells) = grid(
    columns: n, align: center + horizon, inset: (x: 8pt, y: 4pt), stroke: 0.5pt + rgb("#53776d"),
    fill: (i,j) => if j == 0 { rgb("#d9eee4") },
    ..cells.pos(),
  )
  #let mark(body) = grid.cell(fill: rgb("#fae4be"), body)
  #diagram(
    chart(6, [Tokens $n$], [$1$], [$2$], [$3$], [$4$], [$5$],
      [A in CHF], [$6$], [$8$], mark([$10$]), [$12$], [$14$],
      [B in CHF], [$4$], [$7$], mark([$10$]), [$13$], [$16$]),
    [Each column compares the two prices for one order.],
  )

  #block(breakable: false)[
    #example("1.2", title: "Which number answers the question?", solution: [
      At $n=3$ both expressions give ten. The solution is three tokens, and the common price is CHF 10. Since we checked every permitted order, we also know there is no second solution in the table.
    ])[One customer answers “three” and another answers “ten”. Explain what each number tells us.]
  ]

  #block(breakable: false)[
    #activity([1.2])[A different pair of stalls charges $6+n$ and $2+2n$ francs. Test orders of three, four and five tokens. State the matching order and the common price separately.]
  ]

  An unknown can appear on either side. Reading the equality in reverse changes the order of the comparison while keeping exactly the same question.

  #block(breakable: false)[
    #example("1.3", title: "A number on the left", solution: [
      With six tokens the right side is $4+12=16$, equal to the left side. Reversing the equality compares the same two values. This is the symmetry of equality from Unit 3.
    ])[A receipt shows CHF 16 for a CHF 4 wristband and some two-franc tokens. A customer writes $16=4+2n$. Does $n=6$ fit? Would $4+2n=16$ give a different test?]
  ]

  #block(breakable: false)[
    #activity([1.3])[For $21=3(2x+1)$, identify the two sides and test $x=3$ and $x=4$. Explain why rewriting the equation with $21$ on the right cannot change the result.]
  ]

  #h2[Solution sets]

  Suppose the stallholders remove the limit of five tokens. We can no longer list every order. We know three works, but could the prices coincide again? Each extra token costs one franc more at B than at A. Once B has become dearer, the price gap keeps growing. Before three tokens B was cheaper. This argument settles all the remaining orders.

  #block(breakable: false)[
    #definition("Solution set")[The *domain* is the collection of inputs we agree to consider, subject to the restrictions of the expressions. The *solution set* contains exactly the inputs in that domain for which the equation is true. To *solve* an equation is to find the entire solution set.]
  ]

  We use braces to list members of a set. For example, $S={3}$ means that three is the only member of $S$. The symbol $in$ means “belongs to”, so $3 in S$. We use $RR$ for all real numbers and $ZZ$ for the integers. Unless a question specifies a different domain, we shall work over the real numbers and respect all restrictions in the original equation.

  #block(breakable: false)[
    #example("1.4", title: "A list we can exhaust", solution: [
      The left-hand values in order are $1,3,5,7,9$. Only the fourth input, three, gives seven. Hence $S={3}$. The list is complete because every allowed input has been tested.
    ])[Find the solution set of $2x+1=7$ for $x in {0,1,2,3,4}$. What establishes that the answer is complete?]
  ]

  #block(breakable: false)[
    #activity([1.4])[For $x in {-2,-1,0,1,2}$, list the values of $x^2+x$ in order. Find the solution set of $x^2+x=2$.]
  ]

  It takes one successful substitution to show that a value belongs to a solution set. To show there are no others, we need an argument that covers the whole domain.

  #block(breakable: false)[
    #example("1.5", title: "Two ways to be five units away", solution: [
      The distance from two is five in either direction. The points are $2-5=-3$ and $2+5=7$. These are the only two directions on the line, so $S={-3,7}$. A count of people leaves only $S={7}$.
    ])[Solve $abs(x-2)=5$ over the real numbers. What changes if $x$ counts people?]
  ]

  #block(breakable: false)[
    #activity([1.5])[Find every real solution of $abs(t+1)=3$. Repeat for a temperature $t$ in degrees Celsius known to be below zero. Give both sets.]
  ]

  #let dot(active) = circle(radius: 3pt, fill: if active { rgb("#b44d28") } else { rgb("#315b52") })
  #diagram(
    grid(columns: (6pt,84pt,6pt,84pt,6pt), row-gutter: 4pt, align: center + horizon,
      [], [5 units], [], [5 units], [],
      dot(true), line(length: 84pt, stroke: 1pt + rgb("#315b52")), dot(false),
      line(length: 84pt, stroke: 1pt + rgb("#315b52")), dot(true),
      [ #box(width: 18pt, align(center, [$-3$])) ], [], [$2$], [], [$7$]),
    [The two marked solutions are equally far from two.],
  )

  The *empty set* $emptyset$ contains no elements. Be careful to distinguish it from ${0}$, which contains one number. A response of zero is a possible answer to a counting question.

  #block(breakable: false)[
    #example("1.6", title: "Zero or no solution?", solution: [
      Only zero has square zero, so the first solution set is ${0}$. Every real square is non-negative. The second solution set is $emptyset$.
    ])[Compare $x^2=0$ and $x^2=-1$ over the real numbers.]
  ]

  #block(breakable: false)[
    #activity([1.6])[Write the solution sets of $abs(y)=0$ and $abs(y)=-2$. Explain the difference using distances.]
  ]

  #block(breakable: false)[
    #example("1.7", title: "When every input works", solution: [
      Distributing five gives $5x-10$ on the left for every real $x$. The two sides always agree, so $S=RR$. A hundred tests would leave infinitely many values unchecked.
    ])[Solve $5(x-2)=5x-10$ over the real numbers. Would checking a hundred different inputs prove your answer?]
  ]

  #block(breakable: false)[
    #activity([1.7])[Solve $2(t+4)-8=2t$ first for $t in {1,2,3}$ and then for $t in ZZ$. Which part of your reasoning stays the same?]
  ]

  #h2[Preserving equality]

  Imagine a balance with two identical sealed bags and three loose one-gram weights on the left pan. The right pan holds eleven one-gram weights. The beam is level. Each bag, including its contents, has mass $x$ grams.

  #let ink = rgb("#315b52")
  #let weight = rect(width: 8pt, height: 9pt, inset: 0pt, stroke: 0.45pt + ink, fill: rgb("#f5d6a5"))
  #let bag = rect(width: 19pt, height: 22pt, inset: 0pt, radius: 3pt, stroke: 0.65pt + ink, fill: rgb("#d9eee4"), align(center + horizon, [$x$]))
  #let scale(bags, left, right, label) = {
    let pan(b,n) = grid(columns: b+n, column-gutter: 1.5pt, align: bottom, ..(bag,)*b, ..(weight,)*n)
    grid(columns: (118pt, 14pt, 118pt), rows: (25pt, 2pt, 11pt), align: center + bottom,
      pan(bags,left), [], pan(0,right),
      rect(width: 118pt, height: 2pt, fill: ink), rect(width: 14pt, height: 2pt, fill: ink), rect(width: 118pt, height: 2pt, fill: ink),
      [], polygon(fill: ink, (0pt,11pt), (7pt,0pt), (14pt,11pt)), [])
    align(center, label)
  }
  #diagram(
    grid(columns: 1, row-gutter: 6pt, align: center,
      scale(2,3,11,[$2x+3=11$]),
      scale(2,0,8,[$2x=8$]),
      scale(1,0,4,[$x=4$])),
    [Remove three grams from each pan. Then take half of each remaining load.],
  )

  #block(breakable: false)[
    #example("1.8", title: "Reading the scale", solution: [
      Equal masses remain equal after the same mass is removed. We obtain $2x+3-3=11-3$, so the two bags together weigh eight grams. Equal bags share that mass equally, giving four grams per bag. Check that $2(4)+3=11$.
    ])[Why can we remove three weights from each side? What do we learn about the bags?]
  ]

  #block(breakable: false)[
    #activity([1.8])[Draw a balance for $3x+2=14$. Describe what to remove and how to share the remaining mass. Check the answer in the original equation.]
  ]

  The balance gives us a picture of equal quantities. Algebra takes the idea further. There is no need to imagine putting a negative mass on a pan. We can justify the operations by asking how to undo them.

  #block(breakable: false)[
    #definition("Addition and subtraction")[If $A=B$, then $A+c=B+c$ and $A-c=B-c$. Adding $c$ can be undone by subtracting $c$, and conversely. The same reasoning works when $c$ depends on the unknown, provided it is defined throughout the domain.]
  ]

  #block(breakable: false)[
    #example("1.9", title: "Adding back what was removed", solution: [
      We have $t-3=-7$. Adding three to both sides gives $t=-4$. To return to the original equation, subtract three from both sides. The reading is indeed $-4-3=-7$.
    ])[A thermometer reads three degrees below the actual temperature $t$. It shows $-7$ degrees. Find $t$ and explain how to reverse your step.]
  ]

  #block(breakable: false)[
    #activity([1.9])[A bank balance after paying CHF 12 is CHF $-5$. Write an equation for the previous balance $b$. Recover it and explain why no other initial balance works.]
  ]

  Now return to the stalls. Do we have to know the value of $n$ before we subtract $2n$ from both prices? For any particular order, the same $n$ occurs on both sides. The amount removed is the same for that order.

  #block(breakable: false)[
    #example("1.10", title: "Subtracting a variable amount", solution: [
      Subtract $2n$ from both sides to obtain $4=1+n$. Subtract one from both sides to get $3=n$. Each step can be reversed by adding back the amount removed. We have accounted for every possible order.
    ])[Use the equation $4+2n=1+3n$ to show that the prices agree only at three tokens.]
  ]

  #block(breakable: false)[
    #activity([1.10])[Starting from $9+2k=5+3k$, subtract the same variable term from both sides to leave one copy of $k$. Finish the calculation and compare the original sides.]
  ]

  #block(breakable: false)[
    #definition("Multiplication and division")[Multiplying equal numbers by the same number keeps them equal. For a non-zero multiplier $c$, dividing by $c$ recovers the original equality. Likewise, division by a non-zero number can be undone by multiplication.]
  ]

  #block(breakable: false)[
    #example("1.11", title: "Reversing a scale change", solution: [
      Multiply the first equation by three to obtain $x=-12$. Divide the second by $-3$ to obtain $y=-4$. Each multiplier or divisor is non-zero, so both steps can be reversed. The checks are $-12/3=-4$ and $(-3)(-4)=12$.
    ])[Solve $x/3=-4$ and $-3y=12$. Explain why the negative multiplier causes no difficulty.]
  ]

  #block(breakable: false)[
    #activity([1.11])[Solve $v/(-5)=3$ and $(-2/3)w=8$. For the second equation choose a multiplier that makes the coefficient one. Verify both values.]
  ]

  #h2[Equivalent equations]

  If a balance is level, emptying both pans leaves it level. The empty pans tell us nothing about the mass of a bag. This is the distinction between keeping a true equality true and keeping exactly the same solutions.

  #block(breakable: false)[
    #definition("Equivalent equations")[Two equations are *equivalent* on a specified domain when they have the same solution set there. We write $arrow.l.r.double$ between equivalent statements. Read it as “if and only if”. The symbol $arrow.r.double$ makes a one-way claim. Every solution on the left must work on the right.]
  ]

  #block(breakable: false)[
    #example("1.12", title: "Checking the return journey", solution: [
      Adding six gives $3x=15$ and dividing by three gives $x=5$. Conversely, multiply by three and subtract six on both sides to return to the first equation. Thus $ 3x-6=9 quad arrow.l.r.double quad 3x=15 quad arrow.l.r.double quad x=5. $
    ])[Compare $3x-6=9$ with $x=5$. Give a reason in each direction.]
  ]

  #block(breakable: false)[
    #activity([1.12])[Are $4(t+1)=12$ and $t+1=3$ equivalent? Describe a transformation in each direction, then write their common solution set.]
  ]

  #block(breakable: false)[
    #example("1.13", title: "Multiplying by zero", solution: [
      The new equality is true for every real input. For example, zero now works even though it failed the original test. The solution set has grown from ${6}$ to $RR$. Division by zero cannot take us back.
    ])[A student multiplies both sides of $x=6$ by zero and obtains $0=0$. Is the new equation true? Is it equivalent to the original over $RR$?]
  ]

  #block(breakable: false)[
    #activity([1.13])[Multiply both sides of $x=2$ by $x+1$. Find an extra solution by asking when the multiplier vanishes. Why does the new solution pass the new test?]
  ]

  Another operation that can hide information is squaring. Two different numbers, such as $3$ and $-3$, can have the same square. If the signs of both sides are known, we may be able to recover the original equality.

  #block(breakable: false)[
    #example("1.14", title: "A candidate introduced by squaring", solution: [
      The root requires $x>=-1$. Squaring gives $x+1=x^2-2x+1$, hence $x(x-3)=0$. The candidates are zero and three. At zero, the original asks for $1=-1$. At three it gives $2=2$. Thus $S={3}$. The original right side must also be non-negative, which already rules out zero.
    ])[Solve $sqrt(x+1)=x-1$ by examining the candidates obtained after squaring. Use the original equation to decide which survive.]
  ]

  #block(breakable: false)[
    #activity([1.14])[A learner squares $x+1=4$ and obtains $(x+1)^2=16$. List both candidates and test them. What sign condition on $x+1$ would make squaring reversible here?]
  ]

  Checking rules out additional candidates. A different error is harder to detect. If a step discards a solution, checking the answers that remain cannot bring it back.

  #block(breakable: false)[
    #example("1.15", title: "A solution lost by division", solution: [
      Division assumed $x != 0$. Check the omitted case separately. At zero we get $0=0$. For non-zero $x$ the division gives five. Alternatively, $x^2-5x=x(x-5)=0$ gives both values at once. Hence $S={0,5}$.
    ])[A student divides $x^2=5x$ by $x$ and finds $x=5$. The check succeeds. What is missing?]
  ]

  #block(breakable: false)[
    #activity([1.15])[Solve $(u-2)(u+1)=4(u-2)$. First examine $u=2$. Then divide by $u-2$ only in the remaining case. Check all answers.]
  ]

  #diagram(
    chart(3, [Operation], [Before], [After],
      [Multiply $x=6$ by zero], [${6}$], [$RR$],
      [Square $x+1=4$], [${3}$], [${-5,3}$],
      [Divide $x^2=5x$ by $x$], [${0,5}$], [${5}$]),
    [Changes to solution sets when the original domain is the real numbers.],
  )

  #block(breakable: false)[
    #example("1.16", title: "Returning to the missing input", solution: [
      Both original fractions already exclude two. For every remaining input we may cancel $x-2$, obtaining $x+2=4$ or $x+2=5$. The first gives only the excluded candidate two, so $S=emptyset$. The second gives three, and $(9-4)/(3-2)=5$. Its solution set is ${3}$.
    ])[Solve $(x^2-4)/(x-2)=4$ and $(x^2-4)/(x-2)=5$. Why is cancelling safe here when division by $x$ in the previous example lost a solution?]
  ]

  #block(breakable: false)[
    #activity([1.16])[Solve $(t^2-9)/(t-3)=6$ and $(t^2-9)/(t-3)=2$. Write the restriction before simplifying. Check each permitted candidate.]
  ]

  #h2[Equations, identities and contradictions]

  We have seen equations that select a single value, several values, every value or none. To classify an equation we compare its solution set $S$ with its domain $D$. In the examples below the domain always contains at least one value.

  #block(breakable: false)[
    #definition("Three kinds of equation")[An *identity* is true for every admissible input, so $S=D$. A *contradiction* is false for every admissible input, so $S=emptyset$. A *conditional equation* is true for some admissible inputs and false for others.]
  ]

  #block(breakable: false)[
    #example("1.17", title: "Three price comparisons", solution: [
      The first price expands to $2n+4$, so agreement with A is an identity. The second always costs one franc more. Equality would require $4=5$, a contradiction. The third agrees only at $n=3$. Its equality with A is conditional.
    ])[Stall A still charges $4+2n$. Compare it with each of the prices $2(n+2)$, $5+2n$ and $1+3n$. Classify each equality for positive whole numbers of tokens.]
  ]

  #block(breakable: false)[
    #activity([1.17])[Compare $3(t-1)+2$ with $3t-1$, $3t+1$ and $2t+4$ in turn. Give the solution set and classification of each equality over $RR$.]
  ]

  When the unknown disappears, inspect what remains. If every step was reversible on the domain, a true numerical equality means that every admissible input works. A false one means that no admissible input works.

  #block(breakable: false)[
    #example("1.18", title: "An identity with a missing value", solution: [
      The domain excludes one. Factorisation gives $(x-1)(x+1)$ above the bar, so the equality holds for every allowed input. It is an identity on its domain. Its solution set consists of all real numbers except one.
    ])[Classify $(x^2-1)/(x-1)=x+1$. Would it be accurate to say that every real number solves it?]
  ]

  #block(breakable: false)[
    #activity([1.18])[Classify $(a^2-4)/(a+2)=a-2$ and $(a^2-4)/(a+2)=a-1$. State the domain of each before cancelling.]
  ]

  #block(breakable: false)[
    #example("1.19", title: "How much does the domain matter?", solution: [
      Subtracting $x$ gives $x(x-1)=0$. Only zero and one work. On $RR$ the equation is conditional. On ${0,1}$ it is an identity. On the integers greater than one it is a contradiction.
    ])[Classify $x^2=x$ on $RR$, on ${0,1}$ and on the positive integers greater than one.]
  ]

  #block(breakable: false)[
    #activity([1.19])[Choose three different non-empty domains on which $t^2=4$ is respectively an identity, a contradiction and a conditional equation. Explain each choice.]
  ]

  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    A solution must pass the original test. A complete solution set must also account for every possibility. Substitution answers the first question. Reversible reasoning, an exhaustive list or a complete division into cases can settle the second.
  ]

  - Identify the unknown and the domain. Check denominators, roots and any limits imposed by the situation.
  - Use the same input on both sides. Record the value of the unknown separately from the common value of the two expressions.
  - Ask how to reverse each step. Before dividing by an expression, decide whether it can be zero.
  - After squaring, test every candidate in the original equation. If a step might discard a solution, investigate the omitted case separately.
  - Compare the solution set with the domain. Distinguish an empty set from a set containing zero.

  At the fête, the fixed prices and the costs per token produced an equation with the unknown on both sides. In Section 2 we shall develop a systematic method for solving linear equations of this kind, including those with brackets and fractions.

  #pagebreak(weak: true)
  #h2(numbered: false)[Exercises for Section 1]

  #block(breakable: false)[
    #prompt([1.1])[
      A sports centre offers a day pass costing CHF 6 plus CHF 2 per game. A second pass costs CHF 12 plus CHF 1 per game.
      + Let $g$ be the number of games. Write an equation for equal costs and state the practical domain, allowing zero games.
      + Compare both prices at $g=5,6,7$. Give the matching number of games and the common price.
      + Explain why there can be no second matching order.
    ]
  ]

  #block(breakable: false)[
    #prompt([1.2])[
      Consider the equation $x(x-2)=3$.
      + Test every member of ${-2,-1,0,1,2,3}$ and give the solution set on this domain.
      + Use $x^2-2x-3=(x-3)(x+1)$ to decide whether there are any further real solutions.
      + What is the solution set if $x$ is a count of objects? What if only zero, one or two objects are available?
    ]
  ]

  #block(breakable: false)[
    #prompt([1.3])[
      A balance holds four identical bags and six grams on one side, two identical bags of the same mass and twenty grams on the other.
      + Write an equation for the mass $m$ of one bag in grams.
      + Describe how to leave one bag on a pan and a known mass on the other. Record each equation.
      + Reverse your steps and check the original masses.
    ]
  ]

  #block(breakable: false)[
    #prompt([1.4])[
      Two students solve different equations.
      + Lea squares $x-2=3$ and keeps every solution of $(x-2)^2=9$. Find her candidates and identify any extra answer.
      + Sam divides $(x+2)(x-4)=0$ by $x+2$. Which solution is missing? Give the full set.
      + Explain why substitution alone can reveal Lea’s error but may leave Sam’s unnoticed.
    ]
  ]

  #block(breakable: false)[
    #prompt([1.5])[
      For each equality, give its domain, its solution set and its classification over the admissible real inputs.
      + $(x^2-9)/(x+3)=x-3$
      + $(x^2-9)/(x+3)=-6$
      + $(x^2-9)/(x+3)=0$
    ]
  ]
]
