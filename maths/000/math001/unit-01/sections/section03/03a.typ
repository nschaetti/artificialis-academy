#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3


  #h1[Multiplication and Division]

  Four bags stand on a table, each holding six apples. How many apples are there?

  You could add: $6 + 6 + 6 + 6$. But you probably did not. You saw four groups of the *same size* and reached for something shorter, and the something shorter records a fact the addition leaves buried. Multiplication is the arithmetic of equal groups.

  Now reverse the question. Twelve apples, four bags, how many in each? The total is known and the size of a group is not. Same apples, same numbers, a different question — and answering it is division.

  Notice that we have met this pattern before. In Section 2 one operation answered three questions — removal, comparison, completion — because the three reduced to a single question: what must be added? Here two operations will turn out to be one question asked from either end: how many copies of one number make another?

  There is also a second inheritance. Addition was legitimate only for collections with nothing in common, and the condition lived in the situation rather than in the numbers. Multiplication inherits the same kind of condition, in a new form: the groups must be *equal*. Six and seven apples in two bags have a total, but not a product. Every error of the form "there were five groups, so I multiplied by five" when the groups differed in size is a failure to check the hypothesis, not a failure of arithmetic.

  #h2[Multiplication as equal groups]

  Let us fix the definition, since everything later is derived from it.

  Let $a$ and $b$ be natural numbers. A collection consisting of $a$ groups, each containing $b$ objects, is said to contain $a times b$ objects. The numbers $a$ and $b$ are the *factors*, and $a times b$ is their *product*.

  Read the definition as a recipe for recognising multiplication in the world: find the groups, check that they are the same size, count the groups, count one group. Nothing else is required, and nothing else is permitted.

  Written out, $a times b$ is the sum of $a$ copies of $b$:

  $ a times b = underbrace(b + b + dots.c + b, a "copies") . $

  This is the *repeated addition* reading, and it is the one schools teach first. It has the merit of reducing the new operation to the old one; it has the defect of hiding which number is doing what. Look at $4 times 6$: four copies of six. And $6 times 4$: six copies of four. The sums $6 + 6 + 6 + 6$ and $4 + 4 + 4 + 4 + 4 + 4$ look nothing alike, and no amount of staring at them shows that they are equal. Yet they are, and the reason is not algebraic but geometrical — we shall see the picture in the next subsection and the proof in 3.2.

  #example(
    "3.1",
    title: "Five bags of three, three bags of five",
    solution: [
      Five bags of three apples hold $5 times 3 = 15$ apples. Three bags of five hold $3 times 5 = 15$ apples.

      The bags are not the same bags, the groups are not the same groups, and the two collections cannot be matched bag for bag. What they share is the count.

      A collection can be regrouped without being enlarged: this is the same fact that allowed regrouping in addition (Section 2), now appearing in a new costume.
    ],
  )[
    Compare five bags holding three apples each with three bags holding five apples each. Do the two collections contain the same number of apples, and does anything about them match?
  ]

  The condition of equal size is worth a worked counter-example, because it is where the operation is most often misapplied.

  #example(
    "3.2",
    title: "Seven boxes are not seven times anything",
    solution: [
      The groups are not equal, so the definition of multiplication does not apply and $7 times 12$ has no justification in the situation. The correct treatment is a sum:

      $ 12 + 12 + 12 + 15 + 12 + 9 + 12 = 84 . $

      It happens to give the same total, and the coincidence is instructive: the arithmetic worked because the *average* box held twelve, not because the groups were equal. Change one box to hold twenty and the product $7 times 12$ is simply false while the sum remains correct.
    ],
  )[
    Seven boxes hold $12$, $12$, $12$, $15$, $12$, $9$ and $12$ pencils. A learner computes $7 times 12 = 84$. Is the multiplication legitimate here?
  ]

  #margin-note(title: "The hypothesis again")[
    Addition requires disjoint collections; multiplication requires groups of equal size. In both cases the condition belongs to the situation, and in both cases ignoring it produces an answer that is arithmetically flawless and factually wrong.
  ]

  A *rectangular array* makes the structure visible. Arrange objects in rows and columns, every row the same length and every column the same height. With $3$ rows of $5$, the array holds $3 times 5$ objects; reading the same array downwards, it holds $5$ columns of $3$.

  #diagram(image("../../figures/array-commutativity.svg", width: 100%, alt: "On the left, fifteen dots in a rectangle of three rows and five columns, labelled 3 rows of 5 and 3 times 5 equals 15. An arrow labelled counted by columns leads to the same fifteen dots drawn as five rows of three, labelled 5 rows of 3 and 5 times 3 equals 15."), [One array, two readings. The objects have not moved; only the direction in which we count has changed, and the count is the same.])

  Nothing in the picture depends on the particular numbers. Any array of $a$ rows and $b$ columns can be read as $a$ groups of $b$ or as $b$ groups of $a$, and it holds the same objects both times. That is a proof, not an illustration, and we shall use it as one.

  The second reading of multiplication abandons groups altogether, and it is the reading that survives when the numbers stop being counts.

  *Scaling.* To multiply a quantity by $k$ is to replace it by $k$ copies of itself — to stretch it, without changing its kind. A length of three multiplied by four is a length of twelve. A recipe for four people, multiplied by three, feeds twelve. A debt multiplied by two doubles.

  Why introduce a second reading at all? Because repeated addition only makes sense when the number of copies is a whole number. A recipe for four people scaled to six uses one and a half times every quantity, and "one and a half copies" is not something you can add. The scaling reading handles it: every quantity is multiplied by the same factor.

  #example(
    "3.3",
    title: "A recipe scaled twice",
    solution: [
      A recipe for four people, scaled to twelve, is multiplied by three:

      $ 300 times 3 = 900 quad "g of flour." $

      Scaled to six, it is multiplied by six quarters, that is by $1.5$:

      $ 300 times 1.5 = 450 quad "g of flour." $

      The first is repeated addition in disguise: $300 + 300 + 300$. The second is not, and cannot be made into it, because one and a half copies of a quantity is not a whole number of copies.

      What both share is that every quantity in the recipe is multiplied by the same number, which is what keeps the dish the same dish.
    ],
  )[
    A recipe for four people uses $300$ g of flour. Compute the flour needed for twelve people and for six. Which of the two answers could repeated addition not have supplied?
  ]

  Scaling also gives the two special factors their meaning before we prove anything about them. Multiplying by $1$ leaves a quantity unchanged: one copy. Multiplying by $0$ annihilates it: no copies at all.

  The vocabulary of factors deserves care, because the same number plays different roles in different products.
  
  #definition(
  "A factor pair",
)[
  A *factor pair* of a natural number $n$ is a pair of natural numbers whose product is $n$. Since $1 times n = n$ and $n times 1 = n$, every number has at least the pair $1$ and $n$; a number with no other pair is called *prime*.
]
  
  The number $0$ is the exception that proves the rule: $0 times n = 0$ for every $n$, so $0$ has infinitely many factor pairs.

  #example(
    "3.4",
    title: "Counting the factor pairs of $36$",
    solution: [
      Read the pairs in increasing order of the smaller factor:

      $ 1 times 36, quad 2 times 18, quad 3 times 12, quad 4 times 9, quad 6 times 6 . $

      Beyond $6$ the pairs repeat with the factors exchanged, because if $a times b = 36$ with $a < 6$ then $b > 6$ has already appeared. So $36$ has nine factors:

      $ 1, 2, 3, 4, 6, 9, 12, 18, 36 . $

      The list is a list of divisors, and the reason it may stop at $6$ is that $6 times 6 = 36$: the square root is the natural halfway mark. We shall pursue divisors systematically in Section 4.
    ],
  )[
    List every factor pair of $36$, without writing any pair twice, and count how many factors $36$ has. Where may the list stop, and why?
  ]

  #activity([3.1])[
    + A shelf holds seven rows of eight tins. Write the total as one multiplication, say which number counts the groups, and explain what changes and what does not if you read the shelf by columns instead.
    +  A recipe for four people uses $250$ g of rice. Compute the rice needed for six people and for ten, and say why repeated addition cannot answer the first of these directly.
    +  List every factor pair of $40$, say how many factors $40$ has, and explain why $0$ has infinitely many factor pairs.
  ]

  #h2[What multiplication always does]

  Five laws govern multiplication. Four of them are visible in a rectangle of objects, and the fifth is the only bridge between multiplication and addition. All five are proved, not assumed.

  #definition(
  "Commutativity",
)[
  For all natural numbers $a$ and $b$, $a times b = b times a$.
]

  The proof is the array. Take a rectangle of $a$ rows and $b$ columns. Counting row by row gives $a$ groups of $b$, that is $a times b$; counting column by column gives $b$ groups of $a$, that is $b times a$. Both counts are counts of the same objects, and two counts of the same finite collection agree — that was the content of Section 1's rule for counting. Hence $a times b = b times a$.

  #margin-note(title: "Why the array is a proof")[
    The argument does not examine $3$ and $5$, or any particular pair. It speaks about an arbitrary rectangle, and every pair of natural numbers gives one. A hundred checks prove nothing; a picture of the general case proves everything.
  ]

  Observe what the proof did *not* use: repeated addition. The two sums $b + dots.c + b$ and $a + dots.c + a$ are genuinely different expressions, and no rearrangement of symbols turns one into the other. What turns one into the other is the freedom to count the same objects in a different order.

  #definition(
  "Associativity",
)[
  For all natural numbers $a$, $b$ and $c$, $(a times b) times c = a times (b times c)$.
]
  
  Build a block of cubes with $a$ rows, $b$ columns and $c$ layers. Count it in slabs: there are $c$ horizontal slabs, each holding $a times b$ cubes, giving $(a times b) times c$. Count the same block in vertical slices: there are $a$ slices, each holding $b times c$ cubes, giving $a times (b times c)$. Both are counts of the cubes in one block, so they are equal.

  #example(
    "3.5",
    title: "Using associativity to avoid work",
    solution: [
      Bracket the convenient pair, using commutativity to bring the factors together and associativity to move the bracket:

      $ 4 times 13 times 25 = 13 times (4 times 25) = 13 times 100 = 1300 . $

      No arithmetic was avoided — $52 times 25$ is not harder in principle — but the numbers were chosen rather than accepted, and that is the whole art of mental calculation.
    ],
  )[
    Compute $4 times 13 times 25$, choosing the bracketing so that the arithmetic is easy, and name the laws that license the move.
  ]

  #definition(
  "The multiplicative identity",
)[
  For every natural number $a$, $1 times a = a$.
]

  One group of $a$ objects is a group of $a$ objects; in the array picture, a single row of $a$ cells. This is not a convention but a computation, and it is the reason $1$ is called the *identity* for multiplication: it is the factor that changes nothing.

  *Multiplication by zero.* For every natural number $a$, $a times 0 = 0$, and by commutativity $0 times a = 0$.

  The group reading gives this at once: $a$ groups each containing nothing contain nothing. It is worth having a second proof, because the algebraic argument is the one that will be needed when zero appears inside expressions.

  #example(
    "3.6",
    title: "$0 times a = 0$ derived from the distributive law",
    solution: [
      By the identity, $0 times a = 0 times a + 0$. By distributivity applied to the sum $0 + 0$,

      $ 0 times a + 0 times a = (0 + 0) times a = 0 times a . $

      Hence

      $ 0 times a + 0 times a = 0 times a + 0 . $

      Adding the same quantity to both sides of an equality preserves it, and conversely equal sums with one common addend have equal remainders — a fact about collections, since adding a non-empty collection strictly enlarges it. Cancelling the common addend $0 times a$ gives $0 times a = 0$.

      The derivation uses no facts about $a$ whatsoever. Zero annihilates everything, and the proof says why rather than that.
    ],
  )[
    Prove that $0 times a = 0$ for every natural number $a$, using the multiplicative identity and the distributive law, and without appealing to the picture of empty groups.
  ]

  #definition(
  "The distributive law",
)[
  For all natural numbers $a$, $b$ and $c$, 
  $ a times (b + c) = a times b + a times c . $
]

  The rectangle proves it. Take an array of $a$ rows, each of $b + c$ cells, and cut every row after the $b$-th cell. The array splits into a rectangle of $a$ rows of $b$ — holding $a times b$ cells — and a rectangle of $a$ rows of $c$, holding $a times c$ cells. Nothing was added or removed, only cut, so

  $ a times (b + c) = a times b + a times c . $

  The mirror form $(a + b) times c = a times c + b times c$ follows by commutativity, and we shall use both without comment.

  #margin-note(title: "The only bridge")[
    Distributivity is the sole law connecting multiplication to addition. Every written method in 3.5, and every algebraic expansion later in the course, is this law applied repeatedly. Without it, multiplication and addition would be two unrelated games.
  ]

  The distributive law was stated for sums. Subtraction is not a new operation, so it needs no new law: the version for differences is a theorem.

  #example(
    "3.7",
    title: "Distributivity over a difference",
    solution: [
      Let $b >= c$. Then

      $ a times (b - c) + a times c = a times ((b - c) + c) = a times b , $

      using distributivity over sums and the definition of subtraction from Section 2, which says that $(b - c) + c = b$.

      Hence $a times (b - c)$ is the number which, added to $a times c$, gives $a times b$; that is to say

      $ a times (b - c) = a times b - a times c . $

      The argument is worth more than the formula: it shows that a new law is unnecessary once the old law and a definition are in hand.
    ],
  )[
    Prove that $a times (b - c) = a times b - a times c$ whenever $b >= c$, using only distributivity over sums and the definition of subtraction.
  ]

  The geometric interpretations can now be collected, since each of the five laws had a picture.

  - *Area.* A rectangle with sides $a$ and $b$ has area $a times b$ square units. Commutativity is the same rectangle seen from a different side.
  - *Volume.* A box with sides $a$, $b$ and $c$ has volume $a times b times c$. Associativity is a different order of counting the same cubes.
  - *Cutting.* Distributivity is a rectangle cut into two, and the total area is the sum of the two pieces.
  - *Stretching.* Scaling multiplies a length by a factor and, as we shall see, an area by the square of that factor.

  The area reading is not decoration. It is the reason multiplication extends from counts to lengths, to areas, to fractions and to real numbers: a product is a rectangle whatever the sides mean, and the laws survive because the rectangle survives.

  #example(
    "3.8",
    title: "A property believed too readily",
    solution: [
      Only the first term of the sum was multiplied. The rectangle was cut into two pieces and only one of them was counted.

      Correctly,

      $ 6 times (20 + 5) = 6 times 20 + 6 times 5 = 120 + 30 = 150 . $

      The wrong answer is exactly $25$ short, and the missing $25$ is $5 times 5$: the part of the second piece that was forgotten. The error is not a slip of memory but a failure to apply the law to every term.
    ],
  )[
    A learner computes $6 times (20 + 5)$ as $6 times 20 + 5 = 125$. Diagnose the error, give the correct value, and account for the size of the difference.
  ]

  #activity([3.2])[
    + Compute $25 times 13 times 4$, naming the law used at each step.
    + Show that $7 times 98 = 7 times 100 - 7 times 2$, justifying the step, and compute the value.
    + A learner writes $6 times (20 + 5) = 6 times 20 + 5 = 125$. Explain the error, give the correct value, and identify which piece of the rectangle was left uncounted.
  ]

  #h2[Division]

  Division begins with the observation that the same collection can be described in two ways, and that the descriptions use different numbers.

  Twelve sweets. Share them equally among four children: each receives three. Twelve sweets. Put them into bags of three: four bags are filled.

  In the first account the number of groups is given and the size of a group is found. In the second the size is given and the number of groups is found. Schools treat these as two topics, *sharing* and *grouping*, and learners often believe they are two operations. They are one, and the common question is easy to state: *how many groups of that size does it take to make this total?*

  #example(
    "3.9",
    title: "Two questions, one answer, two divisions",
    solution: [
      *Shared among four children.* Each receives $12 div 4 = 3$. Here the divisor four is the number of groups, and the quotient is the size of a group.

      *Bagged three at a time.* This fills $12 div 3 = 4$ bags. Here the divisor three is the size of a group, and the quotient counts the groups.

      The answers differ because the questions differ, though both are answered by "how many copies of the divisor make the dividend?". In both cases the dividend is twelve; only the divisor has changed its role.
    ],
  )[
    Twelve sweets are shared equally among four children, or else put into bags of three. Perform both calculations and say which number plays which role in each.
  ]

  Here is the definition.

  Let $a$ and $b$ be natural numbers with $b >= 1$. If there is a natural number $c$ with $b times c = a$, then $a div b$ is defined to be that $c$. We call $a$ the *dividend*, $b$ the *divisor*, and $c$ the *quotient*.

  Three remarks on the wording.

  First, the condition $b >= 1$ is part of the hypothesis. Division by zero is not forbidden by a convention appended afterwards; it is excluded at the door, and in 3.4 we shall see exactly what would go wrong if it were not.

  Second, the words are not interchangeable. $a div b$ and $b div a$ are generally different, and one of them need not exist at all. Division is the first operation in this course for which the order of the numbers is part of the meaning.

  Third, the definition is silent about what happens when no such $c$ exists — and that case is not rare.

  #data-table(columns: (1.1fr, 0.9fr, 0.9fr, 1.6fr),
    table.header([Division], [Product test], [Outcome], [What it means]),
    [$56 div 7$], [$7 times 8 = 56$], [exact, $8$], [eight groups of seven make fifty-six],
    [$12 div 4$], [$4 times 3 = 12$], [exact, $3$], [four groups of three make twelve],
    [$17 div 5$], [$5 times 3 = 15 < 17$], [not exact], [no count of fives makes seventeen],
    [$9 div 1$], [$1 times 9 = 9$], [exact, $9$], [nine groups of one make nine],
    [$6 div 6$], [$6 times 1 = 6$], [exact, $1$], [one group of six makes six],
  )

  *Exact division* is the case in which the definition applies. *Non-exact division* is the case in which it does not: there is no natural number of copies of the divisor that makes the dividend. The distinction is not a matter of carelessness. Seventeen sweets genuinely cannot be arranged in complete bags of five, and no improvement in arithmetic will change that.

  #margin-note(title: "A familiar gap")[
    In Section 2, $5 - 12$ had no answer inside the natural numbers. Here $17 div 5$ has none either. The first gap is repaired in Section 5 by inventing new numbers; the second will be repaired by admitting a remainder.
  ]

  The repair is the *remainder*, and it is a theorem rather than a notation.

  Let $a$ and $b$ be natural numbers with $b >= 1$. Then there exist natural numbers $q$ and $r$ with

  $ a = b times q + r, quad "and" quad r < b . $

  Moreover $q$ and $r$ are unique.

  *Existence.* Repeatedly subtract $b$ from $a$, counting the subtractions, and stop as soon as the running value is smaller than $b$. Each subtraction lowers the value by $b >= 1$, so the process cannot continue indefinitely; it stops after at most $a$ steps. If it performed $q$ subtractions and left $r$, then $a = b times q + r$ by construction, and $r < b$ because that is what stopped it.

  *Uniqueness.* Suppose $b q + r = b q' + r'$ with $r < b$ and $r' < b$. Assume $q >= q'$. If $q > q'$ then $q >= q' + 1$, so $b q >= b(q' + 1) = b q' + b > b q' + r'$, since $r' < b$. Adding $r$ to both sides would then give $b q + r > b q' + r'$, contradicting the assumption. Hence $q = q'$, and then $r = r'$.

  Two numbers are therefore well defined: the largest number of complete groups that can be formed, and what is left over.

  #example(
    "3.10",
    title: "One hundred sweets, seven to a bag",
    solution: [
      Since $7 times 14 = 98$ and $98 + 2 = 100$,

      $ 100 = 7 times 14 + 2, quad "with" quad 2 < 7 . $

      So fourteen bags are filled and two sweets remain. Both conditions of the division theorem hold, and by uniqueness no other pair does: $q = 14$ is the largest number of complete groups, and $r = 2$ is what is left over.

      Note what the remainder is not: it is not the answer "two fourteenths of a bag". It is two sweets, unbagged. The distinction between a remainder and a fraction is the difference between Section 3 and Unit 2.
    ],
  )[
    One hundred sweets are packed seven to a bag. How many bags are filled, how many sweets are left over, and how do you know no other answer is possible?
  ]

  #diagram(image("../../figures/division-remainder.svg", width: 100%, alt: "A bar representing seventeen sweets, divided into three green sections holding five each and a smaller gold section holding two, labelled left over."), [Division with a remainder. Three complete groups of five are formed, and two sweets cannot form a fourth group. The bar records the identity $17 = 5 times 3 + 2$.])

  Two edge cases fix the vocabulary. Dividing by one leaves a number unchanged, since $1 times a = a$; and dividing a number by itself gives one, since $a times 1 = a$, provided $a >= 1$. Dividing zero by a non-zero number gives zero, since $b times 0 = 0$: no sweets shared among five children leaves each with none, which is a perfectly good answer.

  #activity([3.3])[
    + There are $84$ sweets. Give the division that answers "how many bags of six?" and the division that answers "how many each, if shared among fourteen children?", and say which number plays which role in each.
    + A hall holds $400$ chairs in rows of $24$. How many complete rows can be filled, how many chairs are left over, and how many rows are needed to seat everyone?
    + Explain why the remainder in the theorem above must be smaller than the divisor.
  ]
