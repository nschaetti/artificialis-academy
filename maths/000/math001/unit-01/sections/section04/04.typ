#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3


  #h1[Factors, Multiples and Divisibility]

  Twenty-four chairs are to be arranged in rows of equal length, with none left over. How many arrangements are possible?

  One row of twenty-four. Two rows of twelve. Three rows of eight. Four rows of six. And then the same four again with rows and columns exchanged: eight rows of three, twelve of two, twenty-four of one. Eight arrangements, and the list ends there.

  Something has just happened that deserves a second look. The question was about chairs, and the answer came back as a list of numbers: $1, 2, 3, 4, 6, 8, 12, 24$. No chair was examined to produce them. They describe twenty-four itself. Arrange twenty-three chairs instead and only two arrangements exist; arrange thirty-six and there are nine. What the exercise measures is the number.

  Until now, numbers have been the things we operate *on*. We added them, took them away, multiplied and divided them, and asked what came out. In this section we look inside them and ask how they are built.

  Five instruments, in order. In 4.1 we make precise what it means for one number to fit exactly into another, and how to find every such number without brute force. In 4.2 we isolate the numbers that cannot be taken apart at all, and meet a theorem that is far from obvious: every number is built from them in exactly one way. In 4.3 we ask why a glance at the last digit can answer a question about the whole number, and find that place value is doing the work. In 4.4 we look for structure that two numbers share, and learn an algorithm older than Euclid's geometry for finding it without factorising anything. In 4.5 we keep the remainder, which every earlier section discarded, and find that leftovers repeat.

  #h2[Factors and multiples]

  Let $a$ and $b$ be natural numbers with $b >= 1$. We say that $b$ *divides* $a$ if there is a natural number $q$ with $a = b q$. We write $b | a$, read "b divides a"; we also say that $b$ is a *divisor* of $a$, that $a$ is a *multiple* of $b$, and that $a$ is *divisible* by $b$.

  Four names for one statement, and no operation anywhere. Divisibility is a relation, like "is less than": it is true or false of a pair of numbers, and it does not produce a number. $7 | 84$ is true, $7 | 85$ is false, and the fact that $7 | 84$ says nothing whatever about $84 | 7$.

  The direction is part of the meaning, and it is the first thing a learner loses. $b | a$ is a statement about $b$ fitting into $a$, not about the two numbers being related in some vague sense. Written out, it says that $a$ can be divided into groups of $b$ with nothing left over: precisely the exact division of Section 3, now given a name and a symbol.

  Four corner cases follow at once from the definition, and each of them is used later.

  - $1 | a$ for every natural $a$, because $a = 1 times a$.
  - $a | a$ for every natural $a >= 1$, because $a = a times 1$.
  - $b | 0$ for every natural $b >= 1$, because $0 = b times 0$.
  - $0 | a$ never holds for $a >= 1$, because $0 times q = 0$ for every $q$.

  The last of these is why the definition carries the condition $b >= 1$. It is the same exclusion as in Section 3: zero may not be a divisor. Zero itself, however, is divisible by everything, and this asymmetry is worth remembering as a sentence.

  #margin-note(title: "Zero, twice over")[
    Zero is divisible by every number and divides none. It is the only number of which that is true, and it is the reason a definition of divisibility must say $b >= 1$ rather than $b$ natural.
  ]

  Divisors and multiples pull in opposite directions, and the contrast is sharp enough to be a theorem.

  #example(
    "4.1",
    title: "Few divisors, many multiples",
    solution: [
      For $9$ the divisors are $1$, $3$ and $9$; the first multiples are $9, 18, 27, 36$.
      
      *Finitely many divisors.* If $d | n$ with $n >= 1$ then $n = d q$ for some natural $q >= 1$, so $d <= d q = n$. Every divisor therefore lies in the finite stretch from $1$ to $n$.

      *Infinitely many multiples.* If $j < k$ then $k n = j n + (k - j) n >= j n + n > j n$, since $n >= 1$. The multiples $n, 2 n, 3 n, dots$ are therefore all distinct, and there is no last one.
    ],
  )[
    List the divisors and the first four multiples of $9$. Then prove that every natural number has finitely many divisors and infinitely many multiples.
  ]

  Three facts about divisibility will be used constantly, and all three are proved from the definition in a single line each.

  #definition("Transitivity")[
    If $a | b$ and $b | c$ then $a | c$. For $b = a m$ and $c = b n$, so $c = a (m n)$.
  ]

  #definition("Sums")[
    If $a | b$ and $a | c$ then $a | (b + c)$. For $b = a m$ and $c = a n$, so $b + c = a (m + n)$.
  ]

  #definition("Differences")[
    If $a | b$ and $a | c$ with $b >= c$ then $a | (b - c)$. For $b = a m$ and $c = a n$; since $b >= c$ and $a >= 1$ we have $m >= n$, and $b - c = a (m - n)$.
  ]

  The third needs a word, because the inequality is not decorative. If $b = 20$, $c = 8$ and $a = 4$, then $m = 5$ and $n = 2$, and $m - n = 3$ is a natural number. Had $c$ exceeded $b$, the difference $m - n$ would not be a natural number, and we should be subtracting in a system that does not permit it, exactly as in Section 2.

  #margin-note(title: "The whole algebra")[
    Every divisibility test in 4.3 and every step of the Euclidean algorithm in 4.4 is one of these three facts. There is no other algebra of divisibility at this level.
  ]

  #example(
    "4.2",
    title: "Knowing one divisor, knowing many",
    solution: [
      The divisors of $12$ are $1$, $2$, $3$, $4$, $6$ and $12$, and each of them divides $12$. Since $12 | n$ and each of these divides $12$, transitivity gives

      $ 1 | n, quad 2 | n, quad 3 | n, quad 4 | n, quad 6 | n, quad 12 | n , $

      with no further work.

      And if $n >= 1$ the chain stops there, because no number beyond $12$ divides $12$; so nothing else is guaranteed.
    ],
  )[
    Suppose $12 | n$. Which numbers are certainly divisors of $n$, and why is no other number guaranteed?
  ]

  So a single divisibility fact is never a single fact. It carries its whole family with it, and this is what makes the rules of 4.3 economical: one test settles several questions at once.

  There remains the practical question, and it is the one that makes the rest of the section possible: how do we find the divisors of a number without testing every number up to it?

  The answer is a pairing argument. If $a | n$ then $n = a b$ for one definite $b$, and that $b$ is also a divisor of $n$. The divisors therefore come in pairs whose product is $n$. Agree to write every pair with the smaller member first, so that $a <= b$. Then $a times a <= a times b = n$, that is $a^2 <= n$, which is to say $a <= sqrt(n)$.

  So the smaller member of every pair is at most the square root of $n$, and it is enough to test the numbers up to $sqrt(n)$. For $n = 72$ we have $8^2 = 64 < 72 < 81 = 9^2$, so $sqrt(72)$ lies between $8$ and $9$, and we need test only $1$ to $8$.

  #data-table(columns: (0.5fr, 1.5fr, 1.1fr),
    table.header([Tested $a$], [Does $a$ divide $72$?], [Partner $72 div a$]),
    [$1$], [yes], [$72$],
    [$2$], [yes], [$36$],
    [$3$], [yes], [$24$],
    [$4$], [yes], [$18$],
    [$5$], [no], [none],
    [$6$], [yes], [$12$],
    [$7$], [no], [none],
    [$8$], [yes], [$9$],
  )

  Reading off both columns, the divisors of $72$ are

  $ 1, 2, 3, 4, 6, 8, 9, 12, 18, 24, 36, 72 , $

  twelve of them. And the list is complete, which is the part that needs an argument rather than a table. Let $d$ be any divisor of $72$. If $d <= 8$ then $d$ was tested and written in the first column. If $d >= 9$ then its partner $72 div d$ satisfies $d times (72 div d) = 72$, and since $d > sqrt(72)$ that partner is smaller than $sqrt(72)$, hence at most $8$; so it was tested and written in the third column. Every divisor is in one column or the other, and nothing is missing.

  #margin-note(title: "Why the half-way mark")[
    The stopping point is not a convention but a consequence: it is the square root, and it exists because a product grows with its factors. Every number has one, and every enumeration of divisors ends there.
  ]

  One case has no second member.

  #example(
    "4.3",
    title: "The square, which is its own partner",
    solution: [
      Pair the divisors of $36$ with product $36$, writing the smaller first:

      $ 1 times 36, quad 2 times 18, quad 3 times 12, quad 4 times 9, quad 6 times 6 . $

      The last pair names one number twice, and a divisor is counted once. So the divisors are

      $ 1, 2, 3, 4, 6, 9, 12, 18, 36 , $

      nine of them: four complete pairs contribute eight, and the square root contributes one.

      Every number that is not a square has an even number of divisors, since all its pairs are complete. An odd count is the signature of a perfect square, and of nothing else.
    ],
  )[
    Count the divisors of $36$ by listing the pairs with product $36$. Why is the count odd, and when does an odd count occur?
  ]

  The count of divisors measures internal structure, not magnitude, and the two are almost unrelated.

  #example(
    "4.4",
    title: "Size and structure pull apart",
    solution: [
      Testing only up to the square root in each case:

      $ 60 : 1, 2, 3, 4, 5, 6, 10, 12, 15, 20, 30, 60 quad "(twelve)" , $

      $ 61 : 1, 61 quad "(two, as 61 is prime)" , $

      $ 64 = 2^6 : 1, 2, 4, 8, 16, 32, 64 quad "(seven, an odd count as for every square)" . $

      So $61$ has two divisors and $64$ has seven, though $64$ is barely larger. Size is silent about structure; something must be said about how a number is built, and that is the subject of the next subsection.
    ],
  )[
    Count the divisors of $60$, of $61$ and of $64$. What do the three counts show about the relation between size and divisibility?
  ]

  #diagram(image("../../figures/factor-pairs-24.svg", width: 100%, alt: "Twenty-four unit squares arranged in four rectangles: one row of twenty-four, two rows of twelve, three rows of eight, four rows of six. The rectangles share a common baseline and grow taller to the right."), [One product, four shapes. The widths $1, 2, 3, 4$ and the heights $24, 12, 8, 6$ are the same eight divisors, read as pairs.])

  #activity([4.1])[
    + List systematically every divisor of $60$, stating at which number you may stop and why. How many are there?
    + Say whether each is true or false, with a reason: $9 | 72$, $8 | 72$, $72 | 9$, $5 | 0$, $0 | 5$, $1 | 0$.
    + Explain in two sentences why a number has finitely many divisors but infinitely many multiples.
    + You are told that $108 = 12 times 9$. Using transitivity and nothing else, which numbers are certainly divisors of $108$?
  ]

  #h2[Prime and composite numbers]

  Twenty-three chairs admit only two arrangements, and that is what it means to be prime. The definition is usually given in the form we shall use, and then immediately translated.

  A natural number $n >= 2$ is *prime* if its only divisors are $1$ and $n$. It is *composite* if $n = a b$ with $1 < a < n$ and $1 < b < n$. A *prime factor* of $n$ is a divisor of $n$ that is itself prime.

  The two descriptions say the same thing in different ways: a prime is a number that cannot be produced by multiplying two smaller ones, and a composite is one that can. The first primes are

  $ 2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, dots $

  and every number from two upwards belongs to exactly one of the two classes. That sounds like a definition dressed as a theorem, but it is not: the dichotomy needs proof.

  #example(
    "4.5",
    title: "Every number is prime or composite, never both",
    solution: [
      *Never both.* Suppose $n = a b$ with $1 < a < n$ and $1 < b < n$. Then $a$ is a divisor of $n$ different from $1$ and from $n$, so $n$ is not prime. A number cannot satisfy both definitions.

      *At least one.* Suppose $n >= 2$ is not prime. Then some divisor $d$ of $n$ satisfies $1 < d < n$. Write $n = d q$. Since $d >= 2$ we get $n = d q >= 2 q$, hence $q <= n div 2 < n$; and since $d < n$, also $q = n div d >= 2$. So $q$ lies strictly between $1$ and $n$ as well, and $n = d q$ is composite.

      Neither argument used anything about $n$ beyond the hypothesis, which is what makes them proofs rather than two examples.
    ],
  )[
    Prove that every natural number $n >= 2$ is prime or composite, and that no number is both.
  ]

  Notice where the dichotomy fails. It fails at $1$, and the reason is visible in the proof: the argument for "at least one" needs a divisor strictly between $1$ and $n$, and for $n = 1$ there is no place for such a divisor to be.

  #example(
    "4.6",
    title: "Two is the only even prime",
    solution: [
      Let $n$ be even with $n >= 2$. Then $2 | n$, so $n = 2 k$ for some natural $k$.

      If $n >= 4$ then $k >= 2$, so $1 < 2 < n$ and $n = 2 times k$ exhibits $n$ as composite.

      The only even number left is $2$, whose divisors are $1$ and $2$. So $2$ is prime, and no other even number is.
    ],
  )[
    Prove that $2$ is the only even prime.
  ]

  Why is $1$ excluded? The question is not idle, because a learner who has understood "cannot be taken apart" will reasonably ask why the smallest number of all is not the smallest atom. There are two answers, one of them shallow.

  The shallow answer is that $1$ has one divisor, not two, so it fails the definition as written. That is true and unhelpful: a definition can be written either way, and the only question worth asking is which way is worth writing.

  The real answer is that admitting $1$ would destroy the theorem of this subsection. If $1$ were prime, then

  $ 6 = 2 times 3 = 1 times 2 times 3 = 1 times 1 times 2 times 3 = dots $

  and every number would have infinitely many prime factorisations, differing only in how many ones were inserted. The uniqueness we are about to state, and on which the whole of arithmetic rests, would be false at a stroke. Excluding $1$ is what makes the primes genuine atoms: multiplying by $1$ is not building, it is doing nothing at all, and atoms are the things you build with.

  #margin-note(title: "A definition, but not an arbitrary one")[
    Nothing forbids calling $1$ prime; nothing forbids calling $7$ composite. But the definitions worth adopting are the ones that make the theorems clean, and here the clean theorem is unique factorisation.
  ]

  Now the existence of a factorisation. The statement is that every number above one is a product of primes, and the proof uses the tool from Section 1 that settles questions about all natural numbers at once: the well-ordering of the naturals.

  #example(
    "4.7",
    title: "Every number above one is a product of primes",
    solution: [
      Suppose some $n >= 2$ is not a product of primes, and let $m$ be the least such number. There is one, by assumption, and well-ordering supplies the least.

      The number $m$ is not prime, since a prime is a product of one prime, namely itself. So $m = a b$ with $1 < a < m$ and $1 < b < m$, and both $a$ and $b$ are smaller than $m$.

      By the choice of $m$ as least, each of $a$ and $b$ is a product of primes. Multiplying those two expressions writes $m$ as a product of primes, contradicting the choice of $m$.

      There is therefore no such $m$: every $n >= 2$ is a product of primes. Note what the argument does not do — it gives no method of finding the factorisation, only the certainty that one exists.
    ],
  )[
    Prove that every natural number $n >= 2$ is a product of primes.
  ]

  In practice a factorisation is found by drawing a *factor tree*. Write the number at the top, split it into any two factors, split each factor in turn, and stop when every branch ends in a prime.

  #example(
    "4.8",
    title: "Two trees for 360",
    solution: [
      *First route.* Split $360 = 36 times 10$, then each factor in turn:

      $ 360 = (6 times 6) times (2 times 5) = (2 times 3) times (2 times 3) times 2 times 5 . $

      *Second route.* Split instead $360 = 24 times 15$:

      $ 360 = (4 times 6) times (3 times 5) = (2 times 2) times (2 times 3) times 3 times 5 . $

      The two routes differ at every step, and the leaves are the same: three $2$s, two $3$s and one $5$. Collected, both read $360 = 2^3 times 3^2 times 5$.

      A tree terminates because each split replaces a composite number by two strictly smaller ones, and a strictly decreasing sequence of natural numbers cannot be infinite. A branch stops when it holds a prime.
    ],
  )[
    Factorise $360$ by two different factor trees, compare the collections of leaves, and say why a tree must terminate.
  ]

  #diagram(image("../../figures/factor-tree.svg", width: 100%, alt: "Two factor trees for 360. The left splits 360 into 36 and 10, then 36 into 6 and 6, then each 6 into 2 and 3, and 10 into 2 and 5. The right splits 360 into 24 and 15, then 24 into 4 and 6, 4 into 2 and 2, 6 into 2 and 3, and 15 into 3 and 5. The leaves of the left tree read 2 3 2 3 2 5 and those of the right read 2 2 2 3 3 5."), [Two routes down, one set of leaves. Every branch ends in a prime, marked in green; the order of the leaves is different, the collection is not.])

  That every number has a factorisation is now established. The surprising statement is the next one.

  #definition("Uniqueness of prime factorisation")[
  Every natural number $n >= 2$ has exactly one prime factorisation, apart from the order in which the primes are written.
]

  Three examples, before any caution.

  $ 60 = 2 times 2 times 3 times 5 = 2^2 times 3 times 5 , $

  $ 84 = 2 times 2 times 3 times 7 = 2^2 times 3 times 7 , $

  $ 1008 = 2^4 times 3^2 times 7 . $

  Take the second by three different routes: $84 = 4 times 21 = 2 times 2 times 3 times 7$; $84 = 6 times 14 = 2 times 3 times 2 times 7$; $84 = 12 times 7 = 2 times 2 times 3 times 7$. Different arithmetic, one collection of primes. It is worth trying to break the pattern on a few numbers before believing it, because the theorem is not obvious and has been doubted.

  #margin-note(title: "Used, not proved, in this unit")[
    The uniqueness half of the theorem rests on a lemma: if a prime $p$ divides a product $a b$, then $p$ divides $a$ or $p$ divides $b$. The lemma is not obvious either, and its proof needs the Euclidean algorithm of 4.4. We therefore use uniqueness from here on, and prove it at the next level.
  ]

  Here is why it is not obvious. Uniqueness feels like a tautology about numbers, and the feeling is false: it is a property of the natural numbers, not a law of thought. Consider the collection of even numbers, $E$: those numbers divisible by $2$. Ask the same question inside $E$, counting a number as an atom when it is not the product of two numbers of $E$.

  #example(
    "4.9",
    title: "Where uniqueness fails",
    solution: [
      A product of two even numbers is divisible by $4$, since $(2 j)(2 k) = 4 j k$. So no number of the form $4 k + 2$ is a product of two numbers of $E$, and each of them is an atom of $E$: among them $2$, $6$, $10$, $14$ and $30$.

      Now take $60$, which belongs to $E$. On the one hand $60 = 6 times 10$, a product of two atoms of $E$. On the other hand $60 = 2 times 30$, also a product of two atoms of $E$.

      The two decompositions use different atoms, and there is no reconciling them: neither $6$, $10$, $2$ nor $30$ can be broken further inside $E$.

      Uniqueness is therefore not a logical triviality. It holds in the natural numbers because of a specific fact about divisibility, and it fails in a system that looks almost identical.
    ],
  )[
    Inside the collection $E$ of even numbers, decompose $60$ into atoms in two different ways. What does the result show about the uniqueness of prime factorisation?
  ]

  #margin-note(title: "The fingerprint")[
    Because the factorisation is unique, a number is identified by its list of primes and their multiplicities. Two numbers are equal exactly when their lists agree. This is the sense in which primes are the atoms of arithmetic, and why so much later work consists of translating a question about numbers into a question about their prime lists.
  ]

  There remains the practical question of deciding whether a given number is prime, and it has a clean answer that uses 4.1 twice.

  #example(
    "4.10",
    title: "Deciding whether a number is prime",
    solution: [
      The strategy rests on one observation. If $n$ is composite then $n = a b$ with $1 < a <= b < n$, so $a^2 <= a b = n$ and therefore $a <= sqrt(n)$. The number $a$ is prime or a product of primes, and in either case it has a prime divisor $p <= a <= sqrt(n)$, which divides $n$ by transitivity.

      *Conclusion.* If $n$ has no prime divisor at most $sqrt(n)$, then $n$ is prime.

      Apply it to $97$. Since $9^2 = 81 < 97 < 100 = 10^2$, we have $sqrt(97) < 10$, so only $2$, $3$, $5$ and $7$ need be tried. None divides $97$: it is odd, its digit sum is $16$, it does not end in $0$ or $5$, and $7 times 13 = 91 < 97 < 98 = 7 times 14$.

      Four tests have settled the question, and no divisor above $sqrt(97)$ could have been needed.
    ],
  )[
    Decide whether $97$ is prime, testing as few numbers as possible, and justify why no further test is required.
  ]

  #activity([4.2])[
    + Decide which of $51$, $57$, $91$ and $97$ are prime, stating for each which numbers you tested and why it was enough to test those.
    + Draw two different factor trees for $300$ and check that the leaves agree.
    + Explain why $2$ is the only even prime.
    + Explain in your own words what would go wrong with unique factorisation if $1$ were counted as prime.
  ]
