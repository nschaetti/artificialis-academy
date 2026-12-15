#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled: true)[

  #h1[Addition and Subtraction]

  Put five stones on a table and three more beside them. Sweep the two heaps together and count: eight.

  Now keep them apart and ask a different question. How many more stones lie in the first heap than in the second? Two.

  The stones have not moved, yet the answer has changed from eight to two. Nothing about the objects decided which answer was right; the question did. One asked how much altogether, the other asked how much more.

  That difference is the subject of this section. You have been adding and subtracting since you were small, and it is quite possible that nobody has ever told you under what conditions either operation is legitimate. That is what we settle here, with the instruments of Section 1: collections, pairing and the number line.

  #h2[Addition as combining]

  The definition is shorter than you expect.

  Let $A$ and $B$ be two collections with nothing in common. Together they form a third collection, containing everything in $A$ and everything in $B$, each object counted once. If $A$ has $a$ objects and $B$ has $b$, the combined collection is said to have $a + b$ objects. The number $a + b$ is the *sum* of $a$ and $b$, and the two numbers are its *addends*.

  Read that twice, because it contains a condition that ordinary language hides: *nothing in common*. Combining is adding only when no object is counted twice. There is no arithmetic error in the world quite as common as the correct addition of the wrong collections.

  #example(
    "2.1",
    title: "Counting the same people twice",
    solution: [
      Solution coming soon.
    ]
  )[
     A school has twelve pupils in its chess club and fifteen in its football club. The secretary announces that twenty-seven pupils take part in these activities. If seven pupils belong to both clubs, the announcement is false: those seven have been counted once in each list. The number of pupils in at least one club is $12 + 15 - 7 = 20$.

    The addition was performed correctly. It was applied to collections that were not disjoint, which is not an error of arithmetic but an error of deciding what to add. Notice also that correcting the over-count is itself a subtraction, an operation we do not yet have.
  ]

  #margin-note(title: "The hidden condition")[
    Two collections may be added only when they are disjoint. Most mistakes in applied arithmetic are not mistakes of addition, but mistakes about what may be added to what.
  ]

  The number line gives the second picture of the same operation. Take a segment of length $a$ and lay a segment of length $b$ end to end with it. The combined segment has length $a + b$.

  #diagram(image("../../figures/addition-subtraction-line.svg", width: 100%, alt: "A number line from 0 to 10. Above it, a bracket from 0 to 3 is labelled 3 and a bracket from 3 to 8 is labelled 5, and both lie under a bracket from 0 to 8 labelled 3 + 5 = 8. Below the line, a leftward arrow runs from 8 back to 3 and is labelled 8 minus 5 = 3."), [Addition as concatenation, and subtraction as the same journey read backwards. Above the line, $0$ to $3$ and $3$ to $8$ join to give $0$ to $8$. Below it, the return from $8$ to $3$ covers the same five unit steps.])

  On the line, adding $b$ means walking $b$ unit steps to the right. The picture says something stronger than it first appears: addition is the concatenation of lengths, and the total length does not care where the pieces were placed or in what order. That is why one operation serves heaps of stones, sums of money and spans of time without being redefined for each.

  Addition with zero now follows rather than being decreed. A collection with nothing in it contributes nothing to a union, so $a + 0 = a$ for every natural number $a$, and in particular $0 + 0 = 0$. Nothing mysterious has been added: zero is the empty collection, and the empty collection adds nothing.

  #example(
    "2.2",
    title: "Making the addition easier by moving objects",
    solution: [
      Solution coming soon.
    ]
  )[
     A jar holds $38$ marbles and a bag holds $22$. Adding them as they stand needs a carry. Instead, move two marbles from the bag to the jar: the jar now holds $40$ and the bag $20$.

    The marbles on the table are the same marbles; only their grouping has changed. Since addition is the count of the combined collection, and that collection is unchanged, the sum is unchanged: $40 + 20 = 60$. You have replaced an awkward addition by an easy one, and what licensed the move was the meaning of addition, not a rule.
  ]

  #activity([2.1])[
    + Find two groups of things around you whose sizes may be added, and two whose sizes may not be added without knowing more. Say exactly what distinguishes the first pair from the second.
    + A shelf holds $18$ books. You take $5$ away, and later put $9$ back. Describe both movements on the number line, and say where you end.
    + "Five and three make eight" and "five and three make two" are both true. State precisely what each sentence claims, and which operation answers each.
  ]

  #h2[What addition always does]

  Three properties hold for addition, and each follows from the definition rather than from experiment.

  #definition("Commutativity")[
    For all natural numbers $a$ and $b$, $a + b = b + a$.
  ]

  The proof is one sentence: the combined collection contains everything in $A$ and everything in $B$, and nothing in the definition refers to which heap was set down first. Two heaps form the same union in either order. On the line the same fact appears as two segments laid end to end; reversed, they cover the same interval.

  #definition("Associativity")[
    For all natural numbers $a$, $b$ and $c$, $(a + b) + c = a + (b + c)$.
  ]
  
  Add three collections in two stages. Either you first merge $A$ with $B$ and then add $C$, or you first merge $B$ with $C$ and then add $A$. In both cases the final collection contains exactly the objects of $A$, of $B$ and of $C$, each once. The intermediate collections differ; the final collection does not.

  #definition("The additive identity")[
    For every natural number $a$, $a + 0 = a$. That is the empty collection once more.
  ]
  
  #margin-note(title: "Two claims, not one")[
    Commutativity exchanges the numbers. Associativity moves the brackets. They are independent claims, and an operation may have one without the other.
  ]

  That independence deserves a moment, because learners conflate the two constantly. Consider the operation on natural numbers given by "the larger of the two minus the smaller". It is commutative — the description never mentions order — yet it is not associative: combining $1$ with $2$ gives $1$, and then $1$ with $3$ gives $2$; but combining $2$ with $3$ gives $1$, and then $1$ with $1$ gives $0$.

  Why do these properties matter in practice? Because together they license every rearrangement you perform without noticing, and they tell you precisely which rearrangements are allowed.

  #example(
    "2.3",
    title: "Regrouping to compute",
    solution: [
      Solution coming soon.
    ]
  )[
     Evaluate $47 + 86 + 53$. In the order written this needs three steps and a carry. Instead, bring $53$ next to $47$ — commutativity permits it — and bracket them: $(47 + 53) + 86$. Associativity licenses the bracket. Now $47 + 53 = 100$, and the answer is $186$.

    The arithmetic performed is identical in both routes. The work is not.
  ]

  #example(
    "2.4",
    title: "A property carried too far",
    solution: [
      Solution coming soon.
    ]
  )[
     A learner notices that $7 + 4 = 4 + 7$ and concludes that the order of the numbers never matters. Testing the conclusion on subtraction, they attempt $4 - 7$ and are baffled.

    The mistake is not arithmetic but logical. A property proved of one operation says nothing about another. Commutativity belongs to the operation, not to the symbols that surround it.
  ]

  One further remark, which will govern the rest of the course. The arguments above were not checks. Trying a hundred pairs of numbers establishes the claim for a hundred pairs and says nothing about the hundred and first. What makes the argument a proof is that it speaks about collections in general, of which any particular pair is an instance. In Section 1 we proved by contradiction that no largest natural number exists, and we met a statement that holds for forty consecutive cases and fails at the next. Arithmetic is full of such traps, and the only reliable escape is a proof from the definition.

  #activity([2.2])[
    + Compute $38 + 17 + 62 + 83$ by regrouping, and name the property you use at each step.
    + Compute $47 + 86 + 53$ in two different orders. Say why the two answers must agree before you compute either.
    + For natural numbers, let $d(a, b)$ be the larger of $a$ and $b$ minus the smaller. Is $d$ commutative? Compute $d(d(1, 2), 3)$ and $d(1, d(2, 3))$, and say whether $d$ is associative.
  ]

  #h2[Subtraction]

  Three everyday situations produce the same number, and the fact that they do is the whole content of this subsection.

  - Twelve eggs are in a box and seven are used. Five remain.
  - One child is twelve and another is seven. The first is five years older.
  - A plank measures seven metres and twelve are needed. Five more metres are required.

  In the first you take away, in the second you compare, in the third you complete. Your hands behave differently in each case, and school arithmetic usually presents them as three separate topics. They are one operation, and the reason becomes visible as soon as the common question is named: *what must be added to the second number to obtain the first?*

  #example(
    "2.5",
    title: "Three stories, one question",
    solution: [
      Solution coming soon.
    ]
  )[
     Eggs: what must be added to seven to make twelve? Five. Ages: what must be added to seven years to reach twelve years? Five. Plank: what must be added to seven metres to reach twelve? Five.

    The answers coincide because the three questions were the same question, asked of different objects. What differed was the situation, not the arithmetic.
  ]

  Here is the definition that captures it.

  Let $a$ and $b$ be natural numbers. If there is a natural number $c$ with $b + c = a$, then $a - b$ is defined to be that $c$. We call $a$ the *minuend*, $b$ the *subtrahend*, and $c$ the *difference*.

  The word *if* is doing real work here, and we shall come to it in a moment.

  #data-table(columns: (0.8fr, 1.25fr, 1.5fr, 1.05fr),
    table.header([Story], [What you do], [Question about $12$ and $7$], [The answer]),
    [Removal], [take away], [twelve eggs, seven of them used], [five eggs remain],
    [Comparison], [measure how much more], [twelve years against seven years], [five years more],
    [Completion], [add until you arrive], [seven, and how many more make twelve], [five more],
  )

  The name *difference* is not an accident. It was chosen because the answer is also a distance. On the number line, subtracting $b$ from $a$ means walking $b$ steps left from $a$, and where you arrive is $a - b$. Equivalently it is the length of the segment joining $b$ to $a$. The two readings agree because walking and measuring are the same act performed in opposite directions.

  #example(
    "2.6",
    title: "Reading a subtraction off the line",
    solution: [
      Solution coming soon.
    ]
  )[
     Take $a = 8$ and $b = 5$. From $8$, five steps left arrives at $3$, so $8 - 5 = 3$. The same number appears as the length of the segment from $5$ to $8$. The completion story asks what must be added to $5$ to reach $8$, and the walk answers three steps.

    One answer, three readings. This is why subtraction feels like several operations: it is one operation seen from several directions.
  ]

  Nothing forbids asking the reverse question, and this is where the definition earns its *if*.

  #example(
    "2.7",
    title: "Why 5 - 12 has no natural answer",
    solution: [
      Solution coming soon.
    ]
  )[
     We ask for a natural number $c$ with $12 + c = 5$. Every natural number $c$ satisfies $12 <= 12 + c$, because $12 + c = 12 + c$ exhibits a natural number added to $12$; in the notation of Section 1, $12$ is at most $12 + c$ by definition. Since $5 < 12$, no such $c$ can be $5$.

    There is therefore no natural number $c$ with $12 + c = 5$, and $5 - 12$ is not defined in $NN$. This is the failure of closure noted in Section 1, now localised and proved; Section 5 repairs it by inventing numbers to the left of zero.
  ]

  #margin-note(title: "A distance without a number")[
    "How far is it from $5$ to $12$?" always has the answer seven. "What is $5 - 12$?" has none, until the number system is enlarged. The question about the world is legitimate; the answer is what is missing.
  ]

  Two properties that addition possessed are now lost, and the loss explains why subtraction is the first genuinely difficult operation in arithmetic.

  #example(
    "2.8",
    title: "Order and brackets both matter",
    solution: [
      Solution coming soon.
    ]
  )[
     $8 - 3 = 5$, but $3 - 8$ is not even defined: the order of the two numbers matters. And $(8 - 3) - 2 = 3$, whereas $8 - (3 - 2) = 7$: the brackets matter.

    Written with neither, as $8 - 3 - 2$, the expression is not a mathematical statement until a convention is supplied, namely that we work from left to right. We shall return to such conventions in Section 6.
  ]

  This is why subtraction cannot be taught as "addition backwards" and then abandoned. In an addition you may reorder at will. In a subtraction the two numbers play different roles — one is what you have, the other is what you take away — and confusing the roles is the commonest error in the subject. A learner who subtracts the smaller digit from the larger in every column, whatever the column, has refused to keep the roles straight, and the wrong answer is a consequence of that refusal rather than of miscalculation.

  #example(
    "2.9",
    title: "A comparison settled without subtracting",
    solution: [
      Solution coming soon.
    ]
  )[
     Which is larger, $800 - 399$ or $799 - 398$? Take one away from each number of the first expression. You have removed one from what you have and one from what you take away, so what remains is unchanged. The two expressions are equal, and both equal $401$.

    The argument is worth more than the answer. It shows that arithmetic has structure, and that a structural argument can settle a question without performing any computation. In general $(a - 1) - (b - 1) = a - b$ whenever $1 <= b < a$.
  ]

  #activity([2.3])[
    + Invent three different situations, one of removal, one of comparison and one of completion, all answered by $12 - 7 = 5$.
    + A jar holds $40$ marbles and a bag holds $26$. State two questions about them that subtraction answers, and one that it does not.
    + Explain why $25 - 40$ cannot be answered with a natural number, and say what the natural answer to the *situation* would be.
  ]

  #h2[Inverse operations]

  Two operations are inverse when each undoes the other. Addition and subtraction are inverse in exactly that sense, and the proof takes one line, because the second statement is the definition read backwards.

  For all natural numbers $a$ and $b$, $(a + b) - b = a$, and $(a - b) + b = a$ whenever $a - b$ is defined.

  Look at the second statement. It says that $a - b$ is a number which, added to $b$, gives $a$. That is precisely how $a - b$ was defined, so the statement is not a new fact about arithmetic; it is the definition itself. The first statement follows by the same reasoning with the roles exchanged.

  #margin-note(title: "Why checking is not a ritual")[
    You were told to check a subtraction by adding. The reason is the definition: $a - b$ was introduced as the answer to an addition, so adding it back must return what you started from.
  ]

  This has an immediate practical consequence, and it is the only reliable way to catch a slip.

  #example(
    "2.10",
    title: "Catching an error by inverting",
    solution: [
      Solution coming soon.
    ]
  )[
     A learner writes $71 - 38 = 43$. Rather than repeat the subtraction, add: $43 + 38 = 81$, which is not $71$. The answer is therefore wrong. Computing afresh gives $71 - 38 = 33$, and $33 + 38 = 71$ confirms it.

    Note what the check did and did not do. It did not say where the error lay; it said that an error existed. Detection and diagnosis are different services, and detection is by far the cheaper of the two.
  ]

  The same relation solves the puzzles written with a blank. What fills the blank depends on what was done to it, and the operation applied is the one that undoes that.

  - $7 + square = 12$: seven was added, so subtract seven, giving $square = 5$.
  - $square - 4 = 9$: four was subtracted, so add four, giving $square = 13$.
  - $20 - square = 13$: the blank itself was subtracted, so it is the difference, $square = 7$.

  The asymmetry is worth pausing over. The blank is recovered by subtraction in the first and third cases and by addition in the second. There is no single rule to memorise; there is one principle — undo what was done — and what was done depends on where the blank sits.

  #example(
    "2.11",
    title: "Order matters in the world, not in the sum",
    solution: [
      Solution coming soon.
    ]
  )[
     Twelve passengers are aboard a bus; five get on at one stop, three get off at the next. At the end there are $12 + 5 - 3 = 14$ aboard. Had the three left first, the count would be $12 - 3 + 5 = 14$: the same.

    What differs is the journey. In the first route the bus carries seventeen at its fullest, in the second only fourteen. If the bus seats sixteen, the first route overloads it and the second does not. Arithmetic tells you that the final count is unchanged; it does not tell you that the two journeys are the same, and it is the journey that the passengers experience.
  ]

  #activity([2.4])[
    + Find the missing numbers: $6 + square = 14$, $square - 9 = 4$, $31 - square = 12$.
    + A learner writes $82 - 47 = 45$. Use an inverse operation to show that the answer is wrong, then find the right one.
    + Explain, in one sentence each, why the first puzzle above is solved by subtracting while the second is solved by adding.
  ]

  #h2[Written methods]

  Everything so far has been meaning. Now we need speed, and speed in arithmetic comes from the notation of Section 1: a numeral is a sum of weighted digits.

  If $a = 4 times 10 + 7$ and $b = 3 times 10 + 8$, then adding the two numbers means adding their parts, because addition is the same operation however its inputs are described:

  $ 47 + 38 = (4 + 3) times 10 + (7 + 8) = 7 times 10 + 15. $

  The only awkward item is $15$, which is not a digit. Rewrite it as $1 times 10 + 5$ — that is what fifteen means in positional notation — and collect:

  $ 7 times 10 + 15 = 7 times 10 + 1 times 10 + 5 = 8 times 10 + 5 = 85. $

  That is the whole algorithm. Nothing has been added to arithmetic; it is expanded form executed column by column, with one repair. The repair is what schools call *carrying*: a column whose total reaches ten or more is exchanged for one unit in the column to its left. The exchange is legitimate because ten units of one weight *are* one unit of the next weight — ten ones are one ten, ten tens are one hundred — and the notation was built to say so.

  #diagram(image("../../figures/carrying-exchange.svg", width: 100%, alt: "Four rods and seven units represent 47; three rods and eight units represent 38. In a third row the same objects are regrouped as eight rods and five units, the eighth rod drawn in a different colour to mark the ten units of 7 plus 8 that were exchanged for it."), [Carrying is an exchange, not a trick. The seven units of $47$ and the eight of $38$ make fifteen units; ten of them are exchanged for one further rod, leaving five units and one more ten.])

  Working from the right is not a superstition either. An overflow is repaired in the column to the left, so no column can be finished before the column on its right has produced its carry. Right to left is the only order in which each column is settled exactly once.

  Subtraction runs the same exchange in the opposite direction.

  #example(
    "2.12",
    title: "52 - 27 by exchange",
    solution: [
      Solution coming soon.
    ]
  )[
     Write $52 = 5 times 10 + 2$ and $27 = 2 times 10 + 7$. The units column asks for $2 - 7$, which has no natural answer, so we re-describe the minuend. One ten is exchanged for ten units: $52 = 4 times 10 + 12$. The number is unchanged; only its description is. Then

    $ 52 - 27 = (4 - 2) times 10 + (12 - 7) = 2 times 10 + 5 = 25. $

    The word "borrowing" is the worst name in elementary arithmetic. Nothing is borrowed and nothing is given back. You have exchanged one of your own tens for ten of your own units.
  ]

  #example(
    "2.13",
    title: "Subtracting when a middle column is empty",
    solution: [
      Solution coming soon.
    ]
  )[
     Compute $903 - 458$. The units column needs $3 - 8$, and the tens column holds nothing to exchange. So take one hundred: $903 = 8 times 100 + 10 times 10 + 3$, then exchange one of those tens: $903 = 8 times 100 + 9 times 10 + 13$. Now subtract column by column: $13 - 8 = 5$, $9 - 5 = 4$, $8 - 4 = 4$, giving $445$.

    Check by adding: $445 + 458 = 903$. The check is needed here more than elsewhere, because the cascade of exchanges is easy to misapply.
  ]

  Each column performs a finite computation and each exchange moves one unit one place to the left. A numeral has finitely many places, so there can be only finitely many exchanges: the algorithms terminate, and they always produce a numeral. This is worth stating because it is not obvious, and because Section 3 will ask the same question again when a remainder appears.

  Mental arithmetic is not a separate skill. It is the laws of the previous subsection and the inverse relation above, applied to numbers chosen for convenience.

  - *Splitting.* $63 + 28 = 63 + 20 + 8 = 83 + 8 = 91$.
  - *Making ten.* $7 + 8 = 7 + 3 + 5 = 10 + 5 = 15$.
  - *Compensating.* $249 + 99 = 249 + 100 - 1 = 348$, and $500 - 298 = 500 - 300 + 2 = 202$.

  Every line is justified by associativity, commutativity or inversion. None is a trick, and a learner who can say which law licenses which step will not lose the method when the numbers change.

  The danger of the column algorithm is that it can be learned *instead of* the meaning. Someone who can only carry will compute $48 973 + 27 041$ to five digits and have no way of telling whether the first digit is plausible. Estimation is the guard: $49 000 + 27 000$ is about $76 000$, so the true answer $76 014$ is credible. The same guard works for subtraction: $903 - 458$ is about $900 - 460 = 440$, and $445$ sits where it should.

  #activity([2.5])[
    + Compute $368 + 457$ in columns and state what happened in the units column.
    + Compute $500 - 276$, explaining each exchange you make and why the number is unchanged by it.
    + Compute mentally, naming the strategy: $249 + 99$, $500 - 298$, $76 + 38$.
  ]

  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    Addition combines disjoint collections. Subtraction answers what must be added to one number to obtain another. Addition keeps its properties under any reordering; subtraction keeps none of them, and exists only when the subtrahend does not exceed the minuend. Carrying and borrowing are exchanges inside a fixed notation, not new arithmetic.
  ]

  - Addition is legitimate only for collections with nothing in common; the arithmetic can be flawless and the answer still false.
  - $a + b$ is the count of the combined collection, and the same count whichever heap was set down first.
  - Commutativity exchanges the numbers; associativity moves the brackets. They are independent, and both are proved from the meaning of addition.
  - Zero is the additive identity because the empty collection adds nothing.
  - $a - b$ is defined as the number $c$ with $b + c = a$. One definition supplies removal, comparison and completion.
  - Subtraction is not defined for all pairs of natural numbers. $5 - 12$ has no answer until Section 5 supplies one.
  - Addition and subtraction undo each other, so each can be checked by the other; the check is the definition, not a habit.
  - Column methods are expanded form performed column by column, and a carry is the exchange of ten units for one unit of the next weight.

  #h3(numbered: false, outlined: false)[A last check without computing]

  Take $1000$ and subtract $1$. The answer is $999$: every zero becomes a nine, and the number of nines equals the number of zeros. Now write out why. The units column needs ten units and holds none; the tens column needs ten tens and holds none; so one thousand is exchanged for ten hundreds, one of those hundreds for ten tens, and one of those tens for ten units. The exchanges cascade leftwards until something can be given, and that cascade is the reason the nines appear.

  Reverse the operation and check it by adding: $999 + 1 = 1000$. If you can explain both directions in terms of exchanges, and say what an exchange leaves unchanged, you have understood subtraction in positional notation rather than merely performed it.

  In Section 3 we turn to equal groups. Repeated addition of one number to itself gives multiplication, and the notation of Section 1 will again do the work: a rectangle of objects shows at a glance why the order of the factors cannot matter. Division will then reopen the question that subtraction left unsettled — what happens when the answer does not exist.

  #h2(numbered: false)[Exercises for Section 2]

  #prompt([2.1])[
    + A class has fourteen pupils studying French and eleven studying German, six of whom study both languages. Explain why $14 + 11$ is not the number of pupils studying a language, and give that number.
    + A lift carries at most twelve people. Starting with five aboard, four get in, seven get out, then three get in. Write the journey as one calculation, give the number aboard at the end, and say whether the lift was ever overloaded.
    + Explain in two or three sentences why $a + 0 = a$ follows from the meaning of addition, rather than being an additional rule imposed on it.
  ]
  #prompt([2.2])[
    + Compute $38 + 17 + 62 + 83$ by regrouping, naming the property used at each step.
    + For natural numbers let $d(a, b)$ be the larger of $a$ and $b$ minus the smaller. Show that $d$ is commutative, compute $d(d(1, 2), 3)$ and $d(1, d(2, 3))$, and explain what the two values show.
    + A learner argues that since addition is associative, $47 + 38$ may be written as $47 + (30 + 8)$ and then as $(47 + 30) + 8$. Is the reasoning correct, and does it help?
  ]
  #prompt([2.3])[
    + Give three different situations, one of each kind, all answered by $12 - 7 = 5$.
    + Without computing either result, decide which is larger: $800 - 399$ or $799 - 398$. Justify in one sentence, then check.
    + A learner computes $43 - 17$ and writes $34$. Explain the likely error, and give an argument that rules $34$ out without computing the correct answer.
  ]
  #prompt([2.4])[
    + Find the missing numbers: $9 + square = 15$, $square - 6 = 8$, $20 - square = 13$.
    + A learner writes $64 - 25 = 49$. Check by adding, locate the error, and give the correct value.
    + Explain why $7 + square = 12$ is solved by subtracting, while $square - 4 = 9$ is solved by adding.
  ]
  #prompt([2.5])[
    + Compute $478 + 265$ in columns. State which column required a carry, and what exactly was exchanged.
    + Compute $903 - 458$ in columns, explaining why the tens column cannot supply a unit and what you did instead.
    + Compute mentally, describing the strategy: $249 + 99$, $500 - 298$, $76 + 38$.
  ]

]
