#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled: true)[

  #h1[Understanding Numbers]

  Hold up your hand and look at it. You do not see a number. You see skin, light, four fingers and a thumb. Yet if someone asks how many fingers you are holding up, you answer immediately: five. Nothing in the light on your hand is a five. The five is something you supplied.

  This section is about what you supplied, and about the written marks — $5$, $V$, $101$ — that let other people reconstruct it. Before we add, subtract, multiply or divide, we need to be precise about the objects we are manipulating. Most elementary difficulty with arithmetic comes from confusing three different things: a quantity in the world, a number in the mind, and a numeral on paper. Keep them apart and the subject becomes clear.

  #h2[Counting as matching]

  Imagine a shepherd with no words for numbers beyond three. He must not lose sheep. Words fail him, but he has a bag of pebbles. In the morning he lets the flock out and puts one pebble in the bag for each sheep that passes the gate. In the evening, as the sheep return, he takes one pebble out for each one. If the bag ends empty, no sheep was lost. If pebbles remain, sheep are missing.

  Notice what the shepherd never did. He never counted, and he never learned a numeral. He only *paired*: one pebble, one sheep; each pebble used once; each sheep matched once. This is the deepest idea in the section, and everything later in the unit rests on it.

  Two collections have the same quantity of things when their elements can be paired off one-to-one, with nothing left over on either side. We then say that they have the same *count*. Counting with words is a special case of this pairing: you touch each object in turn while reciting the counting words $1, 2, 3, dots$ in order, and you stop when the objects run out. The last word spoken is the count.

  #margin-note(title: "The key abstraction")[
    A count is not a property of any single object. It is a property of a collection, and it survives every rearrangement of that collection.
  ]

  From this single definition, familiar facts follow at once, without memorising anything.

  #example(
    "1.1",
    title: "Why the answer does not depend on the order",
    solution: [
      Solution coming soon.
    ]
  )[
     Suppose you count a row of seven stones from left to right and obtain seven. Now count the same stones from right to left. You are still pairing each stone with exactly one counting word, and each counting word with exactly one stone. The pairing differs; it is still a pairing. By the definition above, a one-to-one pairing certifies equality of counts. So the second answer must also be seven.

    The same argument explains why piling, scattering, or replacing the stones by seven apples changes nothing. The count belongs to the collection as a collection.
  ]

  This is why regrouping is worth the effort even when counting would work:

  #example(
    "1.2",
    title: "Counting by fives",
    solution: [
      Solution coming soon.
    ]
  )[
     A box contains twenty-three screws. Counting one by one risks losing your place. Instead, arrange them into groups of five: four complete groups, and three screws left over. Each group contributes five, so the total is $4 times 5 + 3 = 23$. You have replaced a slow count by a rule — and you have prepared the ground for multiplication.
  ]

  #activity([1.1])[
    Two bowls of coins stand on a table, one holding many small coins, the other few large ones. A friend claims that the first bowl contains more, and that the second is worth more. Which claim can be settled by pairing alone? Which cannot, and what extra information would be needed? Then describe how to check, without counting, whether two classrooms contain the same number of chairs.
  ]

  #h2[Numbers, numerals and digits]

  We can now separate four things that ordinary speech runs together.

  - The *quantity* is how much there is: the sheep, the coins, the noise.
  - The *number* is the abstract answer to "how many": the five.
  - The *numeral* is any written or spoken mark naming a number: $5$, $V$, $101$, "five", "cinq".
  - A *digit* is one of the small stock of symbols from which a numeral is built: $0, 1, 2, 3, 4, 5, 6, 7, 8, 9$ in our system.

  A number has no preferred numeral. This matters, because different systems make arithmetic easy or hard, and ours is not the only sensible one ever invented.

  In a *tally* system each object adds one mark. The system is honest and needs almost no thought: writing is adding. Its weakness appears as numbers grow. To learn how many marks are on a page you must count the marks, and you are back where you began — except that the objects are now your own symbols.

  Roman numerals improve matters. A small stock of symbols carries fixed values — I is 1, V is 5, X is 10, L is 50, C is 100, D is 500, M is 1000 — and a numeral is read by combining them, with a subtractive convention when a smaller symbol precedes a larger one. Thus 1987 is written MCMLXXXVII. The system is compact enough for monuments and emperors. But try to add in it.

  #example(
    "1.3",
    title: "Why Roman numerals make addition awkward",
    solution: [
      Solution coming soon.
    ]
  )[
     Add MCMLXXXVII, which is $1987$, to LXVIII, which is $68$. There is no column of aligned digits to work down. You must juxtapose the symbols and then rewrite the result according to the conventions, collapsing five X into one L, and four I into one IV, while keeping track of the subtractions. The arithmetic is not wrong — it is unassisted. The symbols record a number, but they do not encode the structure of the number.
  ]

  Our own numerals do encode that structure. The reason is *position*.

  #data-table(columns: (1.0fr, 0.7fr, 1.45fr, 1.45fr),
    table.header([System], [Base], [What a symbol is worth], [What addition requires]),
    [Tally], [one], [always $1$], [writing one more mark],
    [Roman], [mixed], [a fixed value, whatever its place], [rewriting and cancelling],
    [Hindu–Arabic], [ten], [ten times the symbol to its right], [aligning columns of digits],
    [Binary], [two], [twice the symbol to its right], [aligning columns, as in base ten],
  )

  Base two deserves a moment, because it shows that "ten" is a cultural accident rather than a mathematical necessity. With only two digits, $0$ and $1$, a numeral such as $1101$ is read by position: one 8, one 4, no 2, one 1.

  #example(
    "1.4",
    title: "Reading a binary numeral",
    solution: [
      Solution coming soon.
    ]
  )[
     In base two the positions have weights $1, 2, 4, 8, 16$ and so on. Hence
    $ 1101 = 1 times 8 + 1 times 4 + 0 times 2 + 1 times 1 = 13. $
    Nothing in the symbols announces that they are base two; the convention does. Machines use base two because a device distinguishing reliably between two states is cheap, whereas one distinguishing ten states is not. The mathematics is the same in either base.
  ]

  #activity([1.2])[
    Write $2055$ in Roman numerals, then verify your answer by converting back. Then express $25$ in base two, and $11001$ in base ten. Which conversion made you think about weights, and which about repeated halving?
  ]

  #h2[Place value]

  Here is our whole numeral system in one sentence: *the value of a digit is the digit multiplied by the weight of its position, and each weight is ten times the weight to its right.*

  Ten weights suffice for any number of positions. Numbering positions from the right starting at zero, the weight of position $k$ is $10^k$, that is $1, 10, 100, 1000$ and so on. The numeral $4706$ is therefore a compressed instruction:

  $ 4706 = 4 times 1000 + 7 times 100 + 0 times 10 + 6 times 1. $

  This is the *expanded form*. It is not decoration: it is what the numeral means, and most of the algorithms in the next two sections are nothing but expanded form carried out column by column.

  Zero now has two jobs, and they should be kept apart. As a number, zero is the count of an empty collection. As a digit, zero is a *placeholder*: it records that a position contributes nothing, and thereby keeps the other digits in their rightful places.

  #example(
    "1.5",
    title: "What a zero is doing",
    solution: [
      Solution coming soon.
    ]
  )[
     Compare $476$, $406$ and $4706$. In $406$ the zero is load-bearing: without it we should write $46$, a different number. In $4706$ the zero marks an empty tens position, separating the hundreds from the units. Early positional systems in Mesopotamia left a blank where a position was empty, and a blank invites ambiguity. A sign that positively records emptiness is a real invention, and it is what makes positional arithmetic safe.
  ]

  #margin-note(title: "Reading from the right")[
    Position weights grow to the left. The leftmost non-zero digit therefore carries the most information: it is multiplied by the largest power of ten present.
  ]

  #example(
    "1.6",
    title: "Decomposing a numeral with internal zeros",
    solution: [
      Solution coming soon.
    ]
  )[
     Take 30 405. Its positions, from the right, have weights $1, 10, 100, 1000, 10 000$. So
    $ 30405 = 3 times 10 000 + 0 times 1000 + 4 times 100 + 0 times 10 + 5 times 1. $
    The numeral says: three ten-thousands, no thousands, four hundreds, no tens, five units. The two zeros are not decoration; each states that a position is empty. In words, "thirty thousand four hundred and five", and the words follow the same decomposition.

    Contrast the digit $4$ here with the digit $4$ in $4305$: in the first it is worth four hundred, in the second four thousand. The digit is identical; the position is not. Nothing in the digit itself could have told you this.
  ]

  Grouping digits in threes, as in 30 405 or 1 000 000, is a reading aid for human eyes and carries no mathematical content. Some traditions group in twos; others insert no separator at all. The structure lies entirely in the positions.

  The same principle works in any base. In base $b$ there are $b$ digits, from $0$ to $b - 1$, and the weight of position $k$ is $b^k$. Decimal is the case $b = 10$; binary is $b = 2$. Nothing in the reasoning changes.

  #example(
    "1.7",
    title: "A numeral in base five",
    solution: [
      Solution coming soon.
    ]
  )[
     Interpret $342$ written in base five. The weights are $1, 5, 25, 125$ and so on, so
    $ 342 "in base 5" = 3 times 25 + 4 times 5 + 2 times 1 = 75 + 20 + 2 = 97. $
    Note how the digits are bounded: base five has no digit $5$ or above, exactly as base ten has no single digit for ten. A numeral containing a digit at least as large as its base cannot be interpreted, which is a useful first check on any answer.
  ]

  Converting in the other direction is repeated division, and the reason is worth seeing once, because it is the seed of the division algorithm in Section 3. To write $97$ in base five, divide by $5$:

  $ 97 = 5 times 19 + 2, quad 19 = 5 times 3 + 4, quad 3 = 5 times 0 + 3. $

  The remainders, read from the last division back to the first, give $342$, the numeral we started from. Each division peels off the digit belonging to one position: the first remainder counts the units, the next counts the fives, and so on.

  #activity([1.3])[
    + Write 8 072 in expanded form and in words. 
    + Find the number whose expanded form is $6 times 1000 + 0 times 100 + 3 times 10 + 9$. 
    + Convert $100$ to base two, then check by expanding your answer. 
    + Explain why $247$ cannot be a numeral in base four, yet is perfectly admissible in base eight.
  ]

  #h2[The natural numbers]

  We have been using the counting numbers without naming them. Collect them: the natural numbers are $0, 1, 2, 3, 4$ and so on, with no end. We write $NN$ for the set of all of them.

  Some authors begin at $1$ and call the version containing $0$ the "whole numbers"; the difference is a convention about where to start, not a mathematical disagreement. In this course $0$ belongs to $NN$, because zero is the count of an empty collection and because place value needs it.

  Two properties organise this set. First, every natural number has exactly one *successor*, obtained by adding one. Second, the successors never double back: starting at $0$ and repeatedly taking successors visits every natural number exactly once, in order, and never repeats. A unique successor and no cycles — these two demands characterise $NN$ completely, as Peano made precise at the end of the nineteenth century. We shall not need the formal axioms, only their consequences.

  The order of $NN$ is defined by addition: we say that $a$ is at most $b$, written $a <= b$, when there is a natural number $c$ with $b = a + c$. Thus $3 <= 8$ because $8 = 3 + 5$. This is not a formality; it ties comparison to the operation we are about to study, and it explains why "how many more" and "the difference" will turn out to be the same question.

  Two algebraic facts will be used constantly, and both are visible in the pairing picture.

  - The sum of two natural numbers is a natural number: place the objects of one collection beside those of a disjoint collection and count the result.
  - The product of two natural numbers is a natural number: arrange objects in a rectangle and count its rows and columns.

  Mathematicians call this *closure*: $NN$ is closed under addition and multiplication. It is *not* closed under subtraction or division, and that failure drives the next two sections. No natural number answers the question "three take away five", and none answers "seven divided by two, exactly". To answer the first we must build new numbers; to answer the second we must accept a new kind of answer, a quotient with a remainder.

  One fact about $NN$ deserves a proof, both because it is true and because it is your first example of a general argument.

  #example(
    "1.8",
    title: "There is no largest natural number",
    solution: [
      Solution coming soon.
    ]
  )[
     Suppose, for contradiction, that some natural number $N$ is the largest: every natural number is at most $N$. Consider $N + 1$. It is a natural number, since $NN$ is closed under addition, and it is strictly greater than $N$, since $N + 1 = N + 1$ with $1$ a natural number. That contradicts the claim that $N$ was an upper bound for all natural numbers. The assumption is therefore false, and no largest natural number exists.

    Observe what the argument did not do. It did not exhibit an enormous number. It showed that the very idea of a largest one is inconsistent with rules we already accepted. Much of mathematics proceeds in this way.
  ]

  A third principle, *induction*, proves a statement about every natural number at once: if the statement holds for $0$, and if whenever it holds for $n$ it also holds for $n + 1$, then it holds for all $n$. Picture a ladder standing on the ground: if you can stand on the first rung, and if from any rung you can reach the next, then every rung is within reach. We shall use induction sparingly, always in that ladder form; Section 4 will use it to justify prime factorisation.

  #activity([1.4])[
+ Explain why the sum of two even natural numbers is even, describing the arrangement that shows it rather than only manipulating symbols. 
+ Is $NN$ closed under the operation "take the average"? Give a counterexample or a short argument. 
+ A student objects that $0$ is not a natural number, "because you cannot count zero objects". Reply in two or three sentences, distinguishing counting from the count.
  ]

  #h2[The number line]

  Numbers so far have been counts. We now give them a second life as positions, because positions can be compared by eye, and because the operations of the next sections are easier to see than to recite.

  Draw a straight line. Choose a point and label it $0$. Choose a unit of length and mark off equal steps to the right, labelling them $1, 2, 3$ and so on. Every natural number now has a home, and the picture carries real information.

  #diagram(image("../../figures/number-line.svg", width: 100%, alt: "A horizontal number line marked from 0 to 10 with equal unit spacing, and a bracket above showing that the distance from 3 to 8 is five unit steps."), [The natural numbers as positions. The bracket measures the distance from $3$ to $8$ as five unit steps, not as six marked points.])

  Three things follow immediately.

  First, *order becomes geometry*: $a$ is less than $b$ exactly when $a$ lies to the left of $b$. Comparing two numbers no longer requires counting; you look.

  Second, *distance becomes subtraction*. The distance between $3$ and $8$ is five, and five is $8 - 3$. The common error is to count the marked points from $3$ to $8$ inclusive and answer six. Points are not steps. Lay a ruler along the interval and you are measuring a length, and lengths add: the piece from $0$ to $3$ together with the piece from $3$ to $8$ makes the piece from $0$ to $8$. In symbols, $3 + 5 = 8$.

  Third, *scale is a choice*. Doubling every step produces a different drawing with the same structure; the numbers do not care how many millimetres you granted to one unit. What must not change is that the steps are equal.

  The line also prepares the operations. To add $5$ to $3$, start at $3$ and walk five unit steps right; you arrive at $8$. To subtract $5$ from $8$, walk five steps left; you return to $3$. Addition is a displacement, and subtraction is the displacement that undoes it. This is not a metaphor: in Section 5 we shall walk left past $0$, and the same picture will remain correct, which is precisely why negative numbers are not a new arithmetic but the same arithmetic extended.

  #example(
    "1.9",
    title: "Finding a meeting point",
    solution: [
      Start with a finger on each marker. Move both fingers one unit towards
      each other at a time. The pairs of positions are $(2, 8)$, $(3, 7)$,
      $(4, 6)$ and finally $(5, 5)$. Each finger has crossed three gaps,
      so marker $5$ is equally far from both starting points.

      On a larger drawing the gaps would be wider. Each finger would still
      cross three gaps and reach the same marker.
    ],
  )[
    A path has equally spaced markers numbered from $0$ to $10$.
    Two walkers start at markers $2$ and $8$. Where can they meet so that
    both walk the same distance? Would doubling the scale of your drawing
    change the answer?
  ]

  #activity([1.5])[
    + On a number line, mark $0$, $4$ and $9$. Locate the point exactly halfway between $4$ and $9$, and explain how you found it with distances rather than by guessing. 
    + Starting at $7$, walk three steps left, then two steps right. Where do you end, and what single displacement would have taken you there directly? 
    + Using the line, explain why $8 - 3$ and $3 - 8$ cannot both be natural numbers, even though both are legitimate questions about distance.
  ]

  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    A count is certified by pairing, not by reciting. A numeral is a representation, not the number itself. Position is what makes a numeral computable.
  ]

  - Two collections have the same count when their elements pair off one-to-one, and this count survives every rearrangement.
  - Quantity, number, numeral and digit are four different things; confusing them causes most elementary errors.
  - In a positional system with base $b$, a digit is worth the digit times $b^k$, where $k$ counts its position from the right.
  - Zero is both a count and a placeholder, and the placeholder role is indispensable.
  - $NN$ is closed under addition and multiplication but not under subtraction or division; those two failures generate Sections 2, 3 and 5.
  - There is no largest natural number, and the proof is a model of reasoning by contradiction.
  - On the number line, order is left and right, and the distance between $a$ and $b$ is $b - a$ when $b$ is the larger.

  #h3(numbered: false, outlined: false)[A last check without algebra]

  Take a two-digit numeral, say 47, and write it in expanded form. Interchange its digits and expand 74 in the same way. Compare the two expansions term by term. You can now say, without computing the difference, why the two numbers differ by a multiple of nine — and where that nine comes from. Repeat with your own digits. If you can explain the origin of the nine, you have understood place value; if you can only check the answer, you have understood arithmetic.

  In Section 2 we combine quantities. The instrument is already in hand: a numeral is a sum of weighted digits, so adding two numbers means adding their column contributions and repairing any column that overflows. What remains is to say precisely what an overflow is, and why the repair is legitimate.

  #h2(numbered: false)[Exercises for Section 1]

  #prompt([1.1])[
    A theatre has $312$ seats arranged in rows. Ushers must know whether the hall is full without counting the audience. Describe the procedure in terms of pairing, state exactly what would demonstrate that the hall is full, and explain why no numeral is needed for that decision.
  ]
  #prompt([1.2])[
    + Write $1987$ in Roman numerals, and MCMXLIV in decimal. 
    + Write $64$ in base two and in base four. 
    + Explain in one paragraph why adding two numerals in our system is easier than adding two Roman numerals, referring to position rather than to memorised rules.
  ]
  #prompt([1.3])[
    + Write 2 004 070 in expanded form and in words. 
    + A numeral is described as having $7$ ten-thousands, $0$ thousands, $5$ hundreds, $0$ tens and $2$ units; write it. 
    + The digit $3$ occurs in $3000$, in $300$, in $30$ and in $3$. State the rule that fixes its four values, and explain why the numeral 3047 cannot be read in base four.
  ]
  #prompt([1.4])[
    + Prove that the sum of two odd natural numbers is even, taking as your definition that an odd number is one more than an even number. 
    + Is the difference of two natural numbers always a natural number? Give an example, and say what must be added to the number system to repair the failure. 
    + Explain why checking that a statement holds for $n = 1, 2, 3, 4$ and $5$ cannot establish it for all natural numbers, and describe a statement that survives far more checks than that before failing.
  ]
  #prompt([1.5])[
    On a number line, $A$ sits at $12$ and $B$ at $20$. 
    + Give the distance between them. 
    + Give the point halfway between them, with a one-sentence justification in terms of distances. 
    + A walker covers the interval from $12$ to $20$ in four equal jumps. How long is each jump, and which operation on the line does this illustrate?
  ]

]
