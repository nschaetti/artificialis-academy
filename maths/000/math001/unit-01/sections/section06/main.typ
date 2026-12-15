#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled: true)[
  #h1[Mathematical Expressions and Arithmetic Laws]

  A librarian puts three loose books on a trolley, then adds four boxes of six books each. A colleague sends a different trolley carrying six identical bundles. Each bundle contains three hardbacks and four paperbacks.

  Both librarians jot down the same three numbers, in the same order. Yet one trolley holds $27$ books and the other $42$. How much of the story do we need to keep when we replace words by symbols?

  In this final section we shall learn to read the structure of a calculation, change its form without changing its value, and judge whether an answer makes sense.

  #h2[Understanding mathematical expressions]

  Suppose you want to check the contents of one box before unloading it. The label says “two stacks of three books”. You could replace the label by the number $6$, but then you would lose the information about the stacks. Writing $2 times 3$ keeps it.

  #block(breakable: false)[
    #definition("Expression and value")[A numerical *expression* is a number, or a combination of numbers and operation signs arranged according to mathematical rules. An *operator* specifies an operation, such as $+$ or $times$. To *evaluate* an expression is to carry out its operations to find its *value*, when one exists.]
  ]

  #block(breakable: false)[
    #example(
      "6.1",
      title: "Reading a packing label",
      solution: [
        The stacks contribute $2 times 3$ books. Enclose this part in parentheses to show that it goes together. Adding the loose book gives
        $ (2 times 3)+1 = 6+1 = 7. $
        The expression on the left records the packing. The number on the right gives the value. Each equals sign says that the expressions on either side have the same value.
      ],
    )[
      A box contains two stacks of three books and one loose book. Write an expression for the number of books, then evaluate it.
    ]
  ]

  #block(breakable: false)[
    #activity([6.1])[
      A tray holds five rows of four cups. Two cups are taken away. Write an expression, name its two operations in the order you use them, and find its value. Give a different arrangement of the remaining cups.
    ]
  ]

  We have just read an expression from its parts. Reading in the other direction can be equally useful. Ask which operation joins the two largest parts. In $(5 times 4)-2$ that operation is subtraction. Its inputs are the whole expression $5 times 4$ and the number $2$.

  #block(breakable: false)[
    #definition("Syntax")[The syntax of a notation is the set of rules for forming expressions. For example, a multiplication sign needs an expression on each side, and each opening parenthesis needs a matching closing parenthesis.]
  ]

  #block(breakable: false)[
    #example(
      "6.2",
      title: "Three different diagnoses",
      solution: [
        The first gives $8 times 5=40$. In the second, the addition lacks a second input. The third is well formed, but its divisor is zero. It has no value. A missing input and an impossible operation call for different explanations.
      ],
    )[
      Examine $8 times (3+2)$, the string “8 × (3 + )” and $8 div (3-3)$. Can you evaluate each one?
    ]
  ]

  #block(breakable: false)[
    #activity([6.2])[
      Classify “12 − (5 + 2”, $12-(-5)$ and $12 div (5-5)$. Repair any missing punctuation. Explain the two roles of the minus signs in the middle expression.
    ]
  ]

  A written solution is itself a piece of mathematics. Keep the entire value in view at every step. A reader should be able to cover everything except two neighbouring expressions and still see a true equality.

  #block(breakable: false)[
    #example(
      "6.3",
      title: "A chain that breaks",
      solution: [
        The first equality claims that $24$ equals $27$. The loose books must appear from the start. A valid chain is $(4 times 6)+3=24+3=27$.
      ],
    )[
      A learner writes $4 times 6=24+3=27$ for four boxes of six and three loose books. The final count is correct. Where is the error?
    ]
  ]

  #block(breakable: false)[
    #activity([6.3])[
      Repair $30-6=24 div 4=6$ so that it records removing six objects and sharing the remainder among four people.
    ]
  ]

  #h2[Order of operations]

  Return to the trolleys. One librarian needs to count the books inside the boxes first. The other needs to find the size of a bundle. Parentheses let us mark the part that must be treated as a single quantity.

  #block(breakable: false)[
    #example(
      "6.4",
      title: "The two trolleys",
      solution: [
        For the first trolley we add three loose books to the boxed books, giving $3+(4 times 6)=3+24=27$. Addition comes last. For the second we count six bundles of seven, giving $(3+4) times 6=7 times 6=42$. Multiplication comes last.
      ],
    )[
      Write both counts with the numbers $3$, $4$ and $6$ in that order. Which operation comes last in each case?
    ]
  ]

  #diagram(image("../../figures/trolley-expressions.svg", width: 100%, alt: "Left, multiply four by six then add three. Right, add three and four then multiply by six."), [Read from the numbers towards the top. Each operation joins two branches. The top operation gives the final answer.])

  #block(breakable: false)[
    #activity([6.4])[
      Draw two branching diagrams for $10-(4+2)$ and $(10-4)+2$. Evaluate both. Which describes paying CHF 4 and CHF 2 from CHF 10?
    ]
  ]

  If every pair of inputs had to be enclosed, even short calculations would become cluttered. We agree on a default reading. This agreement is a *convention*. Arithmetic alone could never tell us which trolley a writer had in mind.

  #block(breakable: false)[
    #definition("Order of operations")[For the four operations in this unit, work inside parentheses first, starting with the innermost pair. At each level, perform multiplications and divisions from left to right. Then perform additions and subtractions from left to right.]
  ]

  #block(breakable: false)[
    #example(
      "6.5",
      title: "An unmarked group",
      solution: [
        Multiplication has higher priority than addition, so the expression means $3+(4 times 6)=27$. To make the addition happen first we must write $(3+4) times 6$.
      ],
    )[
      What does $3+4 times 6$ mean by convention? How would you change the notation to describe the other trolley?
    ]
  ]

  #block(breakable: false)[
    #activity([6.5])[
      Write $15-3 times 4$ with parentheses showing its conventional meaning. Move the parentheses to obtain a different result.
    ]
  ]

  #block(breakable: false)[
    #example(
      "6.6",
      title: "When the priorities tie",
      solution: [
        Division and multiplication share a priority. Reading from the left gives $(24 div 3) times 2=8 times 2=16$. In the second expression subtraction and addition share a priority, giving $(18-7)+2=11+2=13$.
      ],
    )[
      Calculate $24 div 3 times 2$ and $18-7+2$.
    ]
  ]

  #block(breakable: false)[
    #activity([6.6])[
      A calculator user obtains $2$ for $36 div 6 times 3$ and $7$ for $20-8+5$. Insert parentheses that would produce those answers, then evaluate the original expressions.
    ]
  ]

  #block(breakable: false)[
    #example(
      "6.7",
      title: "Working outwards",
      solution: [
        The innermost group gives $2$. Keep the outer parentheses while replacing it.
        $ 50-2 times (9-2) = 50-2 times 7 = 50-14 = 36. $
      ],
    )[
      Evaluate $50-2 times (9-(6 div 3))$.
    ]
  ]

  #block(breakable: false)[
    #activity([6.7])[
      Evaluate $48 div (2 times (7-3))+(-5)$. At which step can you remove the outer parentheses safely?
    ]
  ]

  #h2[Fundamental laws of arithmetic]

  Imagine that you have already read an expression correctly. Must you now carry out every operation in the order you first saw? A useful law lets you change the expression while guaranteeing the same value. Before making a change, try naming the law that permits it.

  We shall use $a$, $b$ and $c$ as places for any integers. Wherever a letter occurs twice in a calculation it stands for the same number both times.

  #block(breakable: false)[
    #definition("Commutative laws")[Swapping the two inputs leaves a sum or product unchanged.
    $ a+b=b+a quad "and" quad a times b=b times a. $]
  ]

  #block(breakable: false)[
    #example(
      "6.8",
      title: "Does order matter?",
      solution: [
        Both sums give $5$ and both products give $-84$. But $12-7=5$ whereas $7-12=-5$. For division, $12 div 3=4$ whereas $3 div 12$ is not even an integer. Swapping is unsafe for subtraction and division.
      ],
    )[
      Compare swapping the inputs in $-7+12$, $(-7) times 12$, $12-7$ and $12 div 3$.
    ]
  ]

  #block(breakable: false)[
    #activity([6.8])[
      Find two distinct non-zero integers for which division in either order gives an integer and the two quotients are equal. Does that make division commutative?
    ]
  ]

  #block(breakable: false)[
    #definition("Associative laws")[Regrouping three inputs while keeping their order leaves a sum or product unchanged.
    $ (a+b)+c=a+(b+c) $
    $ (a times b) times c=a times (b times c) $]
  ]

  #block(breakable: false)[
    #example(
      "6.9",
      title: "Which pair first?",
      solution: [
        The last two addends give $100$, so $37+(68+32)=137$. The last two factors also give $100$, so $17 times (4 times 25)=1700$.
      ],
    )[
      Simplify $(37+68)+32$ and $(17 times 4) times 25$ without swapping any numbers.
    ]
  ]

  #block(breakable: false)[
    #activity([6.9])[
      Evaluate both groupings of $18-6-2$ and of $48 div 6 div 2$. Explain why these examples settle the question of associativity.
    ]
  ]

  A different law connects two operations. Picture a seating plan with eight rows, each containing thirteen seats. An aisle separates ten seats on the left from three on the right.

  #diagram(image("../../figures/split-seating.svg", width: 100%, alt: "Eight rows each containing ten green seats and three orange seats."), [Every row contributes to both blocks. Counting the blocks separately counts all the seats exactly once.])

  #block(breakable: false)[
    #definition("Distributive law")[Multiplication distributes over addition and subtraction.
    $ a times (b+c)=a times b+a times c $
    $ a times (b-c)=a times b-a times c $]
  ]

  #block(breakable: false)[
    #example(
      "6.10",
      title: "Closing part of the hall",
      solution: [
        Splitting each row gives $8 times (10+3)=80+24=104$. Closing two seats in each row removes $8 times 2=16$, so $8 times (13-2)=104-16=88$.
      ],
    )[
      Count the seats in the diagram. Then suppose the last two seats in every row are closed. How many remain available?
    ]
  ]

  #block(breakable: false)[
    #activity([6.10])[
      Use a split at $20$ to calculate $7 times 23$ and $7 times 19$. Explain why $7 times (20-1)$ is different from $7 times 20-1$.
    ]
  ]

  Two more ideas let us shorten calculations. Some operations leave the input unchanged. Others reverse an earlier change.

  #block(breakable: false)[
    #definition("Identity elements")[An identity element leaves every input unchanged when combined with it on either side. For addition it is $0$, since $a+0=0+a=a$. For multiplication it is $1$, since $a times 1=1 times a=a$.]
  ]

  #block(breakable: false)[
    #example(
      "6.11",
      title: "Finding a neutral input",
      solution: [
        Try the input $9$. Then $9 times 0=0$, which loses the original value. In contrast, $9 times 1=9$, and one copy of any number gives that number back.
      ],
    )[
      Why is zero unsuitable as a multiplicative identity even though $0 times 0=0$?
    ]
  ]

  #block(breakable: false)[
    #activity([6.11])[
      Simplify $(-23+0) times 1$. Is zero a two-sided identity for subtraction? Test both orders with $-23$.
    ]
  ]

  #block(breakable: false)[
    #definition("Inverse operations")[Two operations are inverse to each other when each undoes the other on the values concerned. Subtracting $b$ undoes adding $b$. Dividing by a non-zero $b$ undoes multiplying by $b$.]
  ]

  #block(breakable: false)[
    #example(
      "6.12",
      title: "Running a calculation backwards",
      solution: [
        Undo the last operation first. Subtract $7$ to recover $35$, then divide by $5$ to recover $7$. Working forwards gives $7 times 5+7=42$.
      ],
    )[
      A number is multiplied by $5$, then $7$ is added. The result is $42$. Recover the number.
    ]
  ]

  #block(breakable: false)[
    #activity([6.12])[
      A number is increased by $4$ and the result multiplied by $-3$ to give $-27$. Find the number. Why would a final multiplication by zero make recovery impossible?
    ]
  ]

  #h2[Equivalent expressions]

  At a school fair, each of twelve stalls receives eight red tickets and two blue tickets. One organiser packs a complete envelope for each stall. Another counts all the red tickets first and then all the blue ones. Can we tell that their totals agree without calculating either total?

  #block(breakable: false)[
    #definition("Equivalent expressions")[Two numerical expressions are equivalent if they have the same value. When letters represent numbers, equivalence requires the same value for every allowed choice of those numbers.]
  ]

  #block(breakable: false)[
    #example(
      "6.13",
      title: "Two ways to pack tickets",
      solution: [
        Counting by stall gives $12 times (8+2)$. Counting by colour gives $12 times 8+12 times 2$. Each ticket appears once in each count. The distributive law still applies with any number $n$ of stalls.
        $ n times (8+2)=n times 8+n times 2. $
      ],
    )[
      Write one expression for each organiser. Explain why the counts agree even if the number of stalls changes.
    ]
  ]

  #block(breakable: false)[
    #activity([6.13])[
      A printer asks for $6 times (n+2)$ labels. A colleague orders $6 times n+2$. Test both orders for $n=5$. How many labels are missing, and does the shortage depend on $n$?
    ]
  ]

  An equality can be read in either direction. The seating plan helped us split one product into two. Reading the same law backwards lets us combine two products into one by identifying a shared factor.

  #block(breakable: false)[
    #example(
      "6.14",
      title: "Counting complete groups",
      solution: [
        Both products count groups of $17$. Together there are $36+64=100$ groups. Thus
        $ 17 times 36+17 times 64=17 times (36+64)=1700. $
      ],
    )[
      Calculate $17 times 36+17 times 64$ without evaluating the two products separately.
    ]
  ]

  #block(breakable: false)[
    #activity([6.14])[
      Calculate $43 times 28-18 times 43$ in your head. State why you can put the factor $43$ first in both products.
    ]
  ]

  Subtraction deserves special care when you rearrange a calculation. If you want to move a quantity that is being subtracted, first write it as a signed addend. Its sign must travel with it.

  #block(breakable: false)[
    #example(
      "6.15",
      title: "Keeping the sign attached",
      solution: [
        Write $73+(-48)+27$. Swap the last two addends and regroup to obtain $(73+27)+(-48)=100-48=52$. Moving the $48$ without its sign would change the calculation.
      ],
    )[
      Evaluate $73-48+27$ by making a hundred.
    ]
  ]

  #block(breakable: false)[
    #activity([6.15])[
      Rearrange $125-39-25+19$ to make two easy pairs. Give a reason for each change.
    ]
  ]

  A successful numerical test can be misleading. A single failure settles the matter against a proposed identity, but a single success may be a coincidence.

  #block(breakable: false)[
    #example(
      "6.16",
      title: "A convincing coincidence",
      solution: [
        Both expressions give $4$ at $2$. But at $3$ the sum is $6$ and the product is $9$. The expressions agree for the first input and fail to agree in general. A correct identity is $n+n=2 times n$, since it counts two copies of the same number.
      ],
    )[
      A learner tests $n+n=n times n$ using $n=2$. What does this test establish?
    ]
  ]

  #block(breakable: false)[
    #activity([6.16])[
      A friend claims that $n times (n+1)=n times n+1$. Find an input where the two sides agree and one where they disagree. Repair the right-hand side.
    ]
  ]

  #h2[Estimation and verification]

  A supplier offers $49$ cartons of $198$ pencils each. The invoice lists $97 020$ pencils. Before reaching for a calculator, ask a simpler question. Could fifty cartons holding two hundred each contain that many pencils?

  #block(breakable: false)[
    #definition("Rounding to a place")[To round to the nearest ten, hundred or thousand, locate the two neighbouring multiples of that unit and choose the closer one. Here we round an exact halfway case away from zero. An exact multiple stays unchanged.]
  ]

  #diagram(image("../../figures/rounding-198.svg", width: 100%, alt: "A line from 190 to 200 with midpoint 195 and a gap of two from 198 to 200."), [The midpoint is $195$. The number $198$ lies on the side nearer $200$.])

  #block(breakable: false)[
    #example(
      "6.17",
      title: "How close is close enough?",
      solution: [
        The distances from $198$ to $190$ and $200$ are eight and two. Choose $200$. The distances from $-250$ to $-300$ and $-200$ are both fifty. Our tie convention selects $-300$.
      ],
    )[
      Round $198$ to the nearest ten and $-250$ to the nearest hundred.
    ]
  ]

  #block(breakable: false)[
    #activity([6.17])[
      Round $146$, $155$ and $-154$ to the nearest ten. Round $149$ directly to the nearest hundred, then try rounding to tens first. What changes?
    ]
  ]

  #block(breakable: false)[
    #definition("Estimate")[An estimate is an approximate value chosen for a purpose. The symbol $approx$ means “is approximately equal to”. A useful estimate is easy to obtain and precise enough for the decision at hand.]
  ]

  #block(breakable: false)[
    #example(
      "6.18",
      title: "Checking the size of an order",
      solution: [
        Rounding both factors gives $49 times 198 approx 50 times 200=10 000$. Both positive factors were increased, so the true count must be below $10 000$. This upper bound rules out $97 020$. The exact count is $49 times (200-2)=9800-98=9702$.
      ],
    )[
      Estimate the pencil count. Can we reject the invoice with certainty?
    ]
  ]

  The estimate gives the *order of magnitude*, or rough scale, of the result. Here we expect about ten thousand pencils. The invoice is closer to a hundred thousand, about ten times too large. A misplaced zero is worth investigating.

  #block(breakable: false)[
    #activity([6.18])[
      A theatre has $31$ rows of $48$ seats. Which total looks plausible among $148$, $1488$ and $14 880$? Estimate first. Does rounding to $30 times 50$ give a guaranteed upper bound just from the directions of rounding? Check exactly.
    ]
  ]

  A close estimate can still be inadequate. If the question is whether you have enough money, being a few francs out may change the answer. Sometimes you can put the exact answer between two convenient limits.

  #block(breakable: false)[
    #example(
      "6.19",
      title: "Is the budget sufficient?",
      solution: [
        The estimate $20 times 20=400$ lands on the limit. Using $20$ and $22$ as lower and upper prices places the cost between CHF 380 and CHF 418. Both outcomes are still possible from these bounds alone. Compute $19 times 21=20 times 21-21=399$. You have CHF 1 left.
      ],
    )[
      You have CHF 400 for $19$ items at CHF 21 each. Can rounding settle the question?
    ]
  ]

  #block(breakable: false)[
    #activity([6.19])[
      You need $38$ notebooks at CHF 7 each. Use $30$ and $40$ notebooks to bound the cost. Can you decide whether CHF 300 is enough? What about CHF 260?
    ]
  ]

  A plausible answer can still be wrong. For an exact check, reconstruct the starting quantity using the inverse operation. If you can, choose a different calculation route so that you are less likely to repeat the same slip.

  #block(breakable: false)[
    #example(
      "6.20",
      title: "Checking a plausible quotient",
      solution: [
        Forty cards each would require $24 times 40=960$, so $38$ is plausible. Multiply back to check.
        $ 24 times 38=960-48=912. $
        The shortfall is $936-912=24$, exactly one more card per pupil. Thus the quotient is $39$, verified by $24 times 39=960-24=936$.
      ],
    )[
      A class shares $936$ cards equally among $24$ pupils. Someone reports $38$ cards each. Is that reasonable? Is it correct?
    ]
  ]

  #block(breakable: false)[
    #activity([6.20])[
      Check $803-467=346$ by an inverse operation. Correct the result. Then explain why estimating to the nearest hundred might have missed the error.
    ]
  ]

  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    Read a calculation three times. First ask what its parts represent. Next look for a law that makes the calculation easier. Finally ask whether the result fits the situation and whether you can check it independently.
  ]

  - An expression records a calculation. Its value is the result, when defined. Each equals sign must connect equal values.
  - Work inside parentheses first. At each level take multiplication and division from left to right, then addition and subtraction from left to right.
  - Commutativity changes order. Associativity changes grouping. Both apply to addition and multiplication. Distributivity connects multiplication with addition and subtraction.
  - Adding zero and multiplying by one leave a number unchanged. Undo a sequence of reversible steps in reverse order.
  - Equivalent expressions agree for every permitted input. One counterexample is enough to disprove a proposed identity.
  - Use $approx$ for estimates. Bounds can sometimes settle a decision without an exact calculation. An inverse operation can reveal a plausible but incorrect answer.

  At the beginning of this unit you counted objects by matching them. You can now count the same collection in several ways and explain why the answers agree. Now imagine sharing seven identical loaves equally between two families. Each family receives three whole loaves and half of the last one. No integer expresses that exact share. In Unit 2 we shall give numbers to the points between consecutive integers.

  #pagebreak(weak: true)

  #h2(numbered: false)[Exercises for Section 6]

  #prompt([6.1])[
    + A workshop has five trays of twelve screws. Eight screws are used. Write an expression for the number left and state its final operation.
    + Write a different expression for the same number using four full trays and a partly filled tray.
    + Repair the working $5 times 12=60-8=52$. Explain the error.
  ]

  #prompt([6.2])[
    + Evaluate $72 div 6 times 2-5+3$, showing the order of operations.
    + Insert one pair of parentheses into the original expression to obtain $4$.
    + Evaluate $60 div (8-(5-2))+(-4)$. Explain why the inner parentheses matter.
  ]

  #prompt([6.3])[
    + Calculate $25 times 17 times 4$ by swapping and regrouping. Name both laws.
    + A learner claims $40-(12-3)=(40-12)-3$. Test the claim and explain the effect of the parentheses.
    + A number is doubled, then decreased by $9$, giving $-3$. Recover it and check.
    + Which numbers leave every integer unchanged when added to it or multiplied by it, respectively?
  ]

  #prompt([6.4])[
    + Simplify $37 times 48+52 times 37$ without calculating either product.
    + Rearrange $84-37+16-13$ to make the arithmetic easier.
    + Are $4 times (n+3)-n$ and $3 times (n+4)$ equivalent for every integer $n$? Give an argument that goes beyond testing values.
  ]

  #prompt([6.5])[
    + A school orders $52$ boxes of $197$ pencils. Estimate the total by rounding to tens. Give a separate upper bound using $60$ and $200$.
    + The delivery note gives $10 224$. Is that plausible? Calculate the exact total using $197=200-3$.
    + How many pencils are missing if the note is accurate? Check your difference by addition.
    + A teacher plans packs of $25$ pencils. How many full packs can be made from the delivered amount, and how many pencils remain? Verify by multiplication and addition.
  ]
]
