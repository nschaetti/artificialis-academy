#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Linear Equations]

  At the village fête, stall A charges CHF 4 for a wristband and CHF 2 per token. Stall B charges CHF 1 for a wristband and CHF 3 per token. In Section 1 we found that the prices agree for three tokens.

  Now imagine finding a receipt for CHF 22. The name of the stall has faded. Could you tell how many tokens were bought? Could you tell which stall issued the receipt? Keep both questions in mind as we work backwards from a result to an unknown input.

  #h2[One-step equations]

  Consider a simpler receipt. The wristband costs CHF 4 and the rest of the bill is for tokens. If $x$ is the amount spent on tokens in francs, the bill tells us that $x+4=22$. We can recover $x$ by undoing the addition.

  #block(breakable: false)[
    #definition("Linear equation in one unknown")[An equation is *linear* in $x$ if it can be written, after simplifying and collecting terms, as $a x=b$ with fixed real numbers $a,b$ and $a != 0$. We shall also meet equations in which all the variable terms cancel. In that case we must examine the statement left behind.]
  ]

  #block(breakable: false)[
    #definition("Isolating the unknown")[To *isolate* $x$ is to obtain an equivalent equation with $x$ alone on one side and a known value on the other. An *inverse operation* undoes an earlier operation. Apply it to both sides so that the solution set stays the same.]
  ]

  #block(breakable: false)[
    #example("2.1", title: "Removing a fixed charge", solution: [
      Subtract four from both sides. We get $x+4-4=22-4$, hence $x=18$. The check is $18+4=22$. The CHF 18 is the amount spent on tokens. We still need the unit price to count them.
    ])[Solve $x+4=22$. What does the answer measure?]
  ]

  #block(breakable: false)[
    #activity([2.1])[A delivery charge of CHF 7 brings a bill to CHF 31. Write an equation for the cost $c$ of the goods. Solve it and check the total.]
  ]

  A subtraction may take us across zero. Before calculating, predict whether the unknown should be greater or smaller than the given result. If a value has fallen by six, its original value was six higher.

  #block(breakable: false)[
    #example("2.2", title: "Recovering a starting temperature", solution: [
      The equation is $t-6=-2$. Add six to both sides to get $t=-2+6=4$. The check $4-6=-2$ confirms the direction of the change.
    ])[A temperature falls by six degrees and reaches $-2$ degrees Celsius. Find its starting value $t$.]
  ]

  #block(breakable: false)[
    #activity([2.2])[Solve $u-9=-14$ and $-14=v+9$. Before calculating, decide which unknown lies further below zero. Check both answers.]
  ]

  For a product, ask what one copy of the unknown is worth. If $a x=b$ and $a != 0$, dividing both sides by $a$ gives $x=b/a$. The same argument works for a negative or fractional coefficient.

  #block(breakable: false)[
    #example("2.3", title: "Finding one share", solution: [
      Divide by six to obtain $p=15/6=5/2$. Multiplying back gives $6 times 5/2=15$. A share of CHF 2.50 is possible. A count of whole tickets would require a different interpretation.
    ])[Solve $6p=15$. Must the answer be a whole number?]
  ]

  #block(breakable: false)[
    #activity([2.3])[Solve $-4r=18$. Predict the sign before dividing, give an exact fraction and verify it.]
  ]

  When the unknown is divided by a known non-zero number, multiplication reverses the operation. Read the position of the unknown carefully. The equations $x/5=3$ and $5/x=3$ ask different questions.

  #block(breakable: false)[
    #example("2.4", title: "Reconstructing a whole", solution: [
      Five equal parts each have value $-3$. Multiply both sides by five to restore the whole. Then $w=-15$, and $(-15)/5=-3$. Dividing both sides by five would leave $w/25$ on the left.
    ])[Solve $w/5=-3$. Why would dividing the right side by five again be a mistake?]
  ]

  #block(breakable: false)[
    #activity([2.4])[Compare $k/4=7$ and $4m=7$. Solve each and check by substitution. Which answer is greater than seven?]
  ]

  #h2[Multi-step equations]

  Return to the faded receipt. If it came from stall A, the cashier multiplied the number of tokens by two and then added four. We know the final amount. Which operation should we undo first?

  #let cell(body, shade) = rect(width: 49pt, height: 23pt, inset: 0pt, fill: rgb(shade), stroke: 0.6pt + rgb("#315b52"), align(center + horizon, body))
  #let green(body) = cell(body, "d9eee4")
  #let gold(body) = cell(body, "fae4be")
  #diagram(
    grid(columns: 5, column-gutter: 6pt, row-gutter: 6pt, align: center + horizon,
      green([$n$]), [$times 2 arrow.r$], green([$2n$]), [$+4 arrow.r$], green([$2n+4$]),
      gold([$9$]), [$arrow.l div 2$], gold([$18$]), [$arrow.l -4$], gold([$22$])),
    [Read the top row from left to right to calculate the bill. Read the bottom row from right to left to recover the order.],
  )

  #block(breakable: false)[
    #example("2.5", title: "Two possible receipts", solution: [
      At A, $2n+4=22$ gives $2n=18$, hence $n=9$. At B, $3n+1=22$ gives $3n=21$, hence $n=7$. Both counts are possible. The checks $2(9)+4=22$ and $3(7)+1=22$ show why the price alone cannot distinguish the orders.
    ])[Solve the receipt problem for both stalls. Can the price alone identify the stall?]
  ]

  #block(breakable: false)[
    #activity([2.5])[A second receipt shows CHF 20. Solve both equations again. This time can you identify the stall, assuming tokens are sold only in whole numbers?]
  ]

  Working backwards is particularly helpful when a single chain of operations connects the input to the result. In an equation such as $17-3x=5$, first read the left side as $17+(-3)x$. The sign belongs to the coefficient.

  #block(breakable: false)[
    #example("2.6", title: "Keeping the sign with the coefficient", solution: [
      Since the result is below seventeen, $3x$ must be positive. Subtract seventeen from both sides to get $-3x=-12$. Divide by $-3$ to obtain $x=4$. The check gives $17-3(4)=5$.
    ])[Solve $17-3x=5$. Can we predict the sign of $x$?]
  ]

  #block(breakable: false)[
    #activity([2.6])[Solve $8-5t=23$. Explain why a negative answer makes sense before checking it.]
  ]

  Sometimes simplifying one side first saves several operations. Recall the distinction between rewriting an expression and changing an equation. Replacing $5x-2x$ by $3x$ keeps the value of that expression for every $x$. There is nothing to compensate for on the other side.

  #block(breakable: false)[
    #example("2.7", title: "Simplifying before solving", solution: [
      Collecting on the left gives $4x+4=30$. Now subtract four from both sides to obtain $4x=26$. Division gives $x=13/2$. The original left side is $91/2+9-39/2-5=30$.
    ])[Solve $7x+9-3x-5=30$. Identify the first step that changes both sides.]
  ]

  #block(breakable: false)[
    #activity([2.7])[Solve $6y-8+3-2y=13$. Mark each step as a rewrite of one expression or an operation on both sides. Check the original equation.]
  ]

  #block(breakable: false)[
    #example("2.8", title: "Two routes to the same value", solution: [
      Subtracting six gives $3x=15$ and $x=5$. Dividing both sides by three gives $(3x+6)/3=7$, hence $x+2=7$ and again $x=5$. The division acts on the entire sum. Both routes give $3(5)+6=21$.
    ])[Solve $3x+6=21$ by subtracting first and by dividing first. What must be divided in the second method?]
  ]

  #block(breakable: false)[
    #activity([2.8])[Solve $4u-12=8$ in two ways. A learner begins with $u-12=2$. Explain which part of the division was missed.]
  ]

  #h2[Unknowns on both sides]

  Suppose stall A changes its offer to CHF 10 plus CHF 2 per token. Stall B now charges CHF 4 plus CHF 5 per token. Which stall is cheaper for a small order? Which price rises faster? Try to predict the matching order before you solve the equation.

  Both sides contain $n$, so neither price is known in advance. We can still remove the same variable amount from both sides. The aim is to leave all variable terms on one side and all constant terms on the other.

  #block(breakable: false)[
    #example("2.9", title: "Comparing the new offers", solution: [
      Subtract $2n$ from both sides to get $10=4+3n$. Subtract four to obtain $6=3n$. Hence $n=2$ and both stalls charge CHF 14. A costs six francs more at the start, but B charges three francs more per token. Two tokens make up the difference.
    ])[Solve $10+2n=4+5n$. Explain the calculation in terms of the two prices.]
  ]

  #block(breakable: false)[
    #activity([2.9])[A repair shop charges CHF 35 plus CHF 8 per item. Another charges CHF 15 plus CHF 12 per item. Find the order size for which the charges match and calculate the common bill.]
  ]

  You may collect the unknown on either side. Subtracting the term with the smaller coefficient often keeps the remaining coefficient positive. If you obtain a negative coefficient, the same reasoning still works.

  #block(breakable: false)[
    #example("2.10", title: "Choosing a side", solution: [
      Subtracting $2x$ gives $11=3x-4$, so $15=3x$. Subtracting $5x$ instead gives $-3x+11=-4$, so $-3x=-15$. The quotients $15/3$ and $(-15)/(-3)$ both give five. Each original side equals $21$.
    ])[Solve $2x+11=5x-4$ in two ways. Compare the signs of the final divisions.]
  ]

  #block(breakable: false)[
    #activity([2.10])[Solve $3-2z=9-5z$ by first adding $5z$ to both sides. Repeat by adding $2z$ instead. Which route leaves a positive coefficient?]
  ]

  The two calculations suggest a general pattern. Starting from $a x+b=c x+d$, subtract $c x$ and then $b$ on both sides. This gives
  $ (a-c)x=d-b. $
  Before dividing, check whether $a-c$ is zero. What happens if the two prices rise at exactly the same rate?

  #diagram(
    grid(columns: 3, align: left + horizon, inset: (x: 7pt, y: 5pt), stroke: 0.5pt + rgb("#53776d"),
      fill: (i,j) => if j == 0 { rgb("#d9eee4") },
      [After collecting], [What remains], [Solutions over $RR$],
      [$a != c$], [$x=(d-b)/(a-c)$], [Exactly one],
      [$a=c$, $b=d$], [$0=0$], [Every real number],
      [$a=c$, $b != d$], [$0=d-b$, with $d-b != 0$], [None]),
    [For $a x+b=c x+d$, compare the coefficients first. If they agree, compare the constants.],
  )

  #block(breakable: false)[
    #example("2.11", title: "A fixed gap", solution: [
      Subtracting $4x$ leaves $7=2$, a contradiction. The solution set is $emptyset$. With equal prices per item, the first offer always costs five units more. No order can close that gap.
    ])[Solve $4x+7=4x+2$. What would these two expressions mean as prices?]
  ]

  #block(breakable: false)[
    #activity([2.11])[Solve $8m-3-2m=6m+1$ over the real numbers. A learner concludes $m=0$ when the letters disappear. Test that claim and explain the error.]
  ]

  #block(breakable: false)[
    #example("2.12", title: "An equation with infinitely many solutions", solution: [
      The left side becomes $11t-4$. Subtracting that whole expression from both sides leaves $0=0$. Every step was reversible, so every real $t$ works. There is no need to divide by zero.
    ])[Solve $9t-4+2t=11t-4$. What information does the last line $0=0$ provide?]
  ]

  #block(breakable: false)[
    #activity([2.12])[Replace the blank in $5x+7+2x=7x+square$ so that every real input works. Choose a different constant giving no solution. Can any constant give exactly one solution?]
  ]

  #h2[Equations involving parentheses]

  A bracket tells us which quantities belong together. Before expanding, look at the shape of the equation. If a whole side is a single product with a known non-zero factor, division may undo that multiplication immediately.

  #block(breakable: false)[
    #example("2.13", title: "Leaving a bracket intact", solution: [
      Divide both sides by five. This gives $2x-3=7$. Adding three and dividing by two gives $x=5$. Checking in the original gives $5(10-3)=35$.
    ])[Solve $5(2x-3)=35$ without expanding. Check the original equation.]
  ]

  #block(breakable: false)[
    #activity([2.13])[Solve $-3(4p+1)=21$ without expanding. Check by expanding the original left side and substituting your result.]
  ]

  When brackets occur on both sides, expanding can make the coefficients easier to compare. Include each product and keep a separate line for collecting like terms.

  #block(breakable: false)[
    #example("2.14", title: "Expanding on both sides", solution: [
      Distribute the three and the two. $ 6x-3+4 &= 2x+10 \ 6x+1 &= 2x+10 \ 4x &= 9 \ x &= 9/4. $ In the original equation both sides give $29/2$. The fractional answer is exact.
    ])[Solve $3(2x-1)+4=2(x+5)$.]
  ]

  #block(breakable: false)[
    #activity([2.14])[Solve $2(3y+4)-5=4(y-1)+1$. Check both original sides at the value you obtain.]
  ]

  A minus immediately before a bracket stands for multiplication by $-1$. You can avoid a sign error by asking what the bracket would contribute if you subtracted each of its terms separately.

  #block(breakable: false)[
    #example("2.15", title: "Subtracting a bracket", solution: [
      Subtracting the term $-5$ adds five. The equation becomes $17-2x=x+2$. Adding $2x$ and subtracting two gives $15=3x$, so $x=5$. The check is $12-(10-5)=7=5+2$.
    ])[Solve $12-(2x-5)=x+2$. Why does the constant on the left increase when we expand?]
  ]

  #block(breakable: false)[
    #activity([2.15])[Solve $8-2(3u-4)=4-u$. A student writes $8-6u-8$ for the left side. Use $u=0$ to expose the error before solving.]
  ]

  If the same bracket occurs several times, think of it as one object. Unit 3 gave us a way to count copies of a common factor. Here we can use it to solve an equation while leaving the bracket intact.

  #block(breakable: false)[
    #example("2.16", title: "Counting copies of a bracket", solution: [
      There are $7-4=3$ copies of $2x+1$. Thus $3(2x+1)=15$, giving $2x+1=5$ and $x=2$. Expanding first gives $14x+7-8x-4=15$, which leads to the same result. The check is $35-20=15$.
    ])[Solve $7(2x+1)-4(2x+1)=15$. Compare the amount of arithmetic with expanding first.]
  ]

  #block(breakable: false)[
    #activity([2.16])[Solve $5(3t-2)+2(3t-2)=4(3t-2)+12$ by counting copies. Why is subtracting four copies safer than dividing by $3t-2$?]
  ]

  #h2[Equations involving fractions and decimals]

  Two people share a ribbon of length $x$ metres. One takes half of the original length and the other takes one third of the original length. Together they take ten metres. What length did they start with?

  #let part(col) = rect(width: 38pt, height: 18pt, fill: rgb(col), stroke: 0.6pt + rgb("#315b52"))
  #diagram(
    grid(columns: (38pt,)*6, align: center, row-gutter: 4pt,
      grid.cell(colspan: 3, [$x/2$]), grid.cell(colspan: 2, [$x/3$]), [$x/6$],
      ..(part("d9eee4"),)*3, ..(part("fae4be"),)*2, part("e0eef6"),
      grid.cell(colspan: 5, [10 metres taken]), [Left]),
    [The two shares cover five of the six equal parts.],
  )

  #block(breakable: false)[
    #example("2.17", title: "Counting sixths", solution: [
      Five sixths measure ten metres, so one sixth measures two metres. The ribbon measures twelve metres. Algebraically, multiply both sides by six to get $3x+2x=60$, hence $5x=60$ and $x=12$. The check gives $6+4=10$.
    ])[Solve $x/2+x/3=10$ using the diagram. Then show how to obtain the same result without drawing it.]
  ]

  #block(breakable: false)[
    #activity([2.17])[A second ribbon has one half and one quarter of its original length removed, leaving five metres. Write an equation using the remaining length. Solve it by multiplying by four and check the original shares.]
  ]

  #block(breakable: false)[
    #definition("Clearing numerical denominators")[Multiply both sides of the equation by a non-zero common multiple of the denominators. Distribute the multiplier to every term, including any whole numbers. The least positive common multiple often keeps the arithmetic small.]
  ]

  #block(breakable: false)[
    #example("2.18", title: "A whole number among fractions", solution: [
      The least common multiple of four and six is twelve. Multiplication gives $ 3(x-1)+24 &= 2(x+5) \ 3x+21 &= 2x+10 \ x &= -11. $ The whole number becomes $24$. At $-11$ both sides of the original give $-1$.
    ])[Solve $(x-1)/4+2=(x+5)/6$. What happens to the two?]
  ]

  #block(breakable: false)[
    #activity([2.18])[Solve $(2y+1)/3-1=(y-4)/6$. Show what happens to each term when you multiply by six. Verify the solution.]
  ]

  If a numerator contains a sum, the fraction bar groups it. Write brackets around the numerator as soon as the bar disappears. This is especially important when the fraction is subtracted.

  #block(breakable: false)[
    #example("2.19", title: "A minus before a fraction", solution: [
      Multiply by ten to obtain $5x-2(x-3)=30$. Expanding gives $3x+6=30$, so $x=8$. The original reads $4-5/5=3$. The factor $-2$ multiplies both terms in the numerator.
    ])[Solve $x/2-(x-3)/5=3$.]
  ]

  #block(breakable: false)[
    #activity([2.19])[Solve $(t+1)/2-(t-2)/3=4$. Identify the sign of the constant contributed by the second fraction after clearing denominators.]
  ]

  Terminating decimals are fractions with denominators that are powers of ten. Multiplying by ten, a hundred or a thousand can turn all the coefficients into integers. Choose the power by looking at the number of decimal places in every term.

  #block(breakable: false)[
    #example("2.20", title: "Working in centimes", solution: [
      Let $p$ count the pages. The equation is $1.20+0.35p=6.10$. Expressing all prices in centimes gives $120+35p=610$. Thus $35p=490$ and $p=14$. The pages cost CHF 4.90, bringing the bill to CHF 6.10.
    ])[A printing service charges CHF 1.20 for setup and CHF 0.35 per page. The total is CHF 6.10. Find the number of pages.]
  ]

  #block(breakable: false)[
    #activity([2.20])[Solve $0.6x+0.08=1.34$. Why does multiplying by ten leave some decimals? Check your result in the original equation.]
  ]

  An equation with terminating decimals can have a solution with a repeating decimal expansion. Keep the exact fraction until the end. The symbol $approx$ signals that a rounded value has replaced the exact one.

  #block(breakable: false)[
    #example("2.21", title: "How close is a rounded answer?", solution: [
      Multiplying by ten gives $3x=20$. Thus $x=20/3 approx 6.67$. The exact check gives $0.3(20/3)=2$. The rounded check gives $0.3(6.67)=2.001$, a discrepancy of $0.001$.
    ])[Solve $0.3x=2$ exactly, then round to two decimal places. Does the rounded value satisfy the equation exactly?]
  ]

  #block(breakable: false)[
    #activity([2.21])[Solve $0.7v=2$ exactly and to two decimal places. Calculate how far the rounded left side lies above or below two.]
  ]

  A denominator containing the unknown needs a separate check. The original equation may be a rational equation that reduces to a linear one on its allowed domain. Before multiplying, write down all the values that make a denominator zero.

  #block(breakable: false)[
    #example("2.22", title: "A restriction that changes the answer", solution: [
      In both cases $x != 1$. Multiplying the first by $x-1$ gives $2x+3=3x-3$, so $x=6$. The check is $15/5=3$. The second gives $2x-2=3x-3$, hence $x=1$. That input is excluded. The second equation has no solution.
    ])[Compare $(2x+3)/(x-1)=3$ and $(2x-2)/(x-1)=3$. Both become linear after clearing the denominator. Do both have a solution?]
  ]

  #block(breakable: false)[
    #activity([2.22])[Solve $(3t+2)/(t+2)=2$ and $(3t+6)/(t+2)=2$. Identify the forbidden input before clearing the denominator. Check every admissible candidate.]
  ]

  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    For the faded receipt, we could undo the cashier’s operations. For two competing prices, we first removed a shared cost from both sides. In each case the useful question was the same. Which reversible step will make the unknown easier to see?
  ]

  - State the domain and what the unknown measures. Keep any excluded values visible.
  - Simplify expressions, then collect the variable terms and constants. A rewrite on one side preserves its value. An operation on the equation must preserve the solution set.
  - For $a x=b$, divide by $a$ only if $a != 0$. If $a=0$, compare zero with $b$ to decide between every allowed value and none.
  - Before expanding, look for a common factor or a repeated bracket. When clearing fractions, multiply every term and keep each numerator together.
  - Verify the exact answer in the original equation. Round only when needed and check whether the answer makes sense in context.

  The printer’s bill followed the rule $C=1.20+0.35p$. Suppose we wanted to work out the page count for any possible bill without repeating the calculation each time. In Section 3 we shall rearrange formulas so that the quantity we want appears on its own.

  #pagebreak(weak: true)
  #h2(numbered: false)[Exercises for Section 2]

  #block(breakable: false)[
    #prompt([2.1])[
      For each equation, name the inverse operation, solve and check the result.
      + $x-7=-12$
      + $-6y=15$
      + $z/(-3)=-8$
    ]
  ]

  #block(breakable: false)[
    #prompt([2.2])[
      Two bicycle workshops quote CHF 18 plus CHF 6 per part and CHF 30 plus CHF 4 per part. Assume the quotes cover identical work.
      + Write an equation for matching prices and find the number of parts.
      + Check both bills and explain the effect of one more part.
      + The second workshop changes its rate to CHF 6 per part. Can the bills now match? What if it also changes the fixed fee to CHF 18?
    ]
  ]

  #block(breakable: false)[
    #prompt([2.3])[
      Consider $6(2x-1)-2(2x-1)=3x+11$.
      + Solve by collecting copies of the bracket before expanding.
      + Solve again by expanding both products first. Identify the constant contributed by the second product.
      + Check the original equation. Would $x=1/2$ make both sides zero?
    ]
  ]

  #block(breakable: false)[
    #prompt([2.4])[
      Solve $(x+2)/4-(x-1)/6=0.8$.
      + Replace the decimal by a fraction and find the least positive common denominator.
      + Clear denominators and solve exactly.
      + Check by evaluating both fractions separately. Explain why the decimal solution is exact.
    ]
  ]

  #block(breakable: false)[
    #prompt([2.5])[
      Consider $(4t-3)/(t-2)=5$.
      + State the restriction, solve and verify.
      + Replace the numerator by $4t-8$. Solve again and explain what happens to the candidate.
      + Keeping the new numerator, change only the right-hand side to make the equation true for every allowed input. Justify your choice.
    ]
  ]
]
