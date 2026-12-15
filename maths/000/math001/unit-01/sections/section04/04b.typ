#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3


  #h2[Divisibility rules]

  Ask whether $3748$ is divisible by $2$. You did not divide: you looked at the $8$. Ask about $12345$ and $5$: the last digit answers at once. Ask whether $91$ is divisible by $7$, and no glance at the numeral helps at all.

  A rule of divisibility is a way of reading a property of the *number* out of a property of its *numeral*, and that this should be possible at all is the strange thing. The explanation lies in place value. A numeral is a sum of digits weighted by powers of ten, and the arithmetic of ten is entangled with the arithmetic of $2$, $4$, $5$, $3$ and $9$.

  #margin-note(title: "A rule about notation")[
    Divisibility belongs to the number; the rule belongs to the way we write it. In base twelve the rules for $3$ and $4$ would differ, because twelve would be written as ten. This is the first place in the course where notation does mathematical work instead of merely recording it.
  ]

  Everything in this subsection follows from one lemma, which we shall meet again in 4.5.

  *Same remainder, same divisibility.* Let $b >= 1$ and let $u >= v$. Then $b | (u - v)$ exactly when $u$ and $v$ leave the same remainder on division by $b$.

  For the proof, write $v = b q + r$ with $0 <= r < b$, by the division theorem of 3.3, and suppose first that $b | (u - v)$, say $u - v = b m$. Then $u = v + b m = b (q + m) + r$ with $0 <= r < b$, so by the uniqueness in that theorem $u$ has remainder $r$ as well. Conversely, if $u = b q' + r$ with the same $r$, then $u - v = b (q' - q)$ is divisible by $b$.

  In words: two numbers are interchangeable as far as remainders are concerned exactly when their difference is a multiple of the divisor. Every rule below is this lemma applied to a cleverly chosen pair.

  Write the numeral of $N$ with digits $d_k dots.c d_1 d_0$, so that

  $ N = d_k 10^k + dots.c + d_1 times 10 + d_0 . $

  The behaviour of $N$ under division by $b$ is then decided by the behaviour of the powers of ten, and there are only two cases.

  *Case one: some power of ten is divisible by $b$.* Then every higher power is too, because $10^(j+1) = 10 times 10^j$ and a multiple of a multiple of $b$ is again a multiple of $b$. So all the terms beyond some point vanish as far as divisibility is concerned, and only the last few digits matter.

  - For $b = 2$, $5$ and $10$: ten itself is divisible by each, so every term but $d_0$ is. Hence $N$ leaves the remainder $d_0$, and divisibility by $2$, $5$ or $10$ is read from the last digit.
  - For $b = 4$: $100 = 4 times 25$ is divisible by $4$, so $N = 100 A + B$ with $B$ the number formed by the last two digits, and $4 | N$ exactly when $4 | B$.
  - For $b = 8$: $1000 = 8 times 125$, so the last three digits decide. The argument is not in our list, and it is the same argument.

  The last of these shows why the rule for $4$ needs two digits while the rule for $2$ needs one: the question is which power of ten the divisor divides. The smaller that power, the fewer digits must be inspected.

  *Case two: no power of ten is divisible by $b$.* Then nothing vanishes, and every digit contributes. This is the case for $3$ and $9$, and what saves the situation is that each power of ten is one more than a multiple of nine:

  $ 10 = 9 + 1, quad 100 = 99 + 1, quad 1000 = 999 + 1, quad dots $

  In general $10^k - 1$ is a string of $k$ nines, hence equal to $9$ times a string of $k$ ones, hence divisible by $9$ and by $3$. Substituting $10^k = (10^k - 1) + 1$ in the numeral,

  $ N = sum_(k) d_k (10^k - 1) + sum_(k) d_k . $

  The first sum is divisible by $9$, since each of its terms is. Therefore $N$ and its digit sum differ by a multiple of $9$, and the lemma gives the rule: $N$ and its digit sum leave the same remainder on division by $9$, and consequently on division by $3$ as well.

  #diagram(image("../../figures/divisibility-place-value.svg", width: 100%, alt: "The number 4725 shown in four place-value boxes: 4 in the thousands, 7 in the hundreds, 2 in the tens, 5 in the units. Underneath, each place value is split into a multiple of nine plus its digit: 4 times 999 plus 4, 7 times 99 plus 7, 2 times 9 plus 2, and 5. The multiple-of-nine part is printed in green and the digit sum in gold, giving 9 times 227 plus 18."), [The digit-sum rule, written out. Each place value is a multiple of nine plus its digit; the multiples of nine are discarded and the digits are left. Since $18$ is divisible by $9$, so is $4725$.])

  Two consequences are worth stating separately, because they are often confused.

  First, $9 | N$ implies $3 | N$, by transitivity, since $3 | 9$. So the rule for $9$ is the stronger test, and the rule for $3$ cannot fail where the rule for $9$ succeeds. The converse is false: $6$ has digit sum $6$, is divisible by $3$, and is not divisible by $9$.

  Second, the digit sum may be replaced by the digit sum of the digit sum, and so on, until a single digit remains. That last digit is the remainder on division by $9$, with one exception: a number divisible by $9$ ends the process at $9$ rather than at $0$.

  There remains $6$, which needs a different argument, because $6$ divides no power of ten and $10^k - 1$ is not always divisible by $6$.

  #example(
    "4.11",
    title: "Why two and three together give six",
    solution: [
      Plainly $6 | N$ implies $2 | N$ and $3 | N$. For the converse, suppose $2 | N$ and $3 | N$. By uniqueness of prime factorisation, the prime list of $N$ contains a $2$ and a $3$; hence it contains $2 times 3$, which is to say $6 | N$.

      The step that fails with other pairs is the last one, and it is worth seeing fail. Take $N = 12$: then $4 | 12$ and $6 | 12$, yet $24$ does not divide $12$. The prime list of $12$ contains a $2$ twice and a $3$ once, which supplies a $4$ and a $6$ separately, but not the two $2$s and the $3$ that a factor $24$ would require.

      So the rule "divisible by both, therefore divisible by the product" needs the two divisors to share no prime, and $4$ and $6$ share one.
    ],
  )[
    Show that $6 | N$ holds exactly when $2 | N$ and $3 | N$. Then show, by counter-example, why the same argument fails for $4$ and $6$.
  ]

  The seven rules, collected.

  #data-table(columns: (0.55fr, 1.35fr, 1.75fr),
    table.header([Divisor], [Test on the numeral], [Why]),
    [$2$], [last digit even], [$2 | 10$],
    [$3$], [digit sum divisible by $3$], [$3 | (10^k - 1)$],
    [$4$], [last two digits divisible by $4$], [$4 | 100$],
    [$5$], [last digit $0$ or $5$], [$5 | 10$],
    [$6$], [divisible by $2$ and by $3$], [$2$ and $3$ share no prime],
    [$9$], [digit sum divisible by $9$], [$9 | (10^k - 1)$],
    [$10$], [last digit $0$], [$10 | 10$],
  )

  #example(
    "4.12",
    title: "One number, all seven tests",
    solution: [
      Take $5136$. It is even, so $2 | 5136$. Its digit sum is $5 + 1 + 3 + 6 = 15$, divisible by $3$ but not by $9$, so $3 | 5136$ and $9$ does not divide it. Its last two digits are $36$, divisible by $4$, so $4 | 5136$. The last digit is neither $0$ nor $5$, so neither $5$ nor $10$ divides it. And since $2$ and $3$ both divide it and share no prime, $6 | 5136$.

      One further step costs nothing: $3$ and $4$ are coprime, so $12 | 5136$, and indeed $5136 = 12 times 428$.

      Had $8$ been wanted, the last three digits $136$ would have decided it, since $1000$ is divisible by $8$; and $136 = 8 times 17$, so $8 | 5136$ as well.
    ],
  )[
    Test $5136$ against each of the seven rules, giving a reason for every verdict. Then decide whether $8$ divides it.
  ]

  #margin-note(title: "A filter, not an oracle")[
    The rules tell you when a number is divisible by $2, 3, 4, 5, 6, 9$ or $10$. They say nothing about $7$, $11$ or $13$, and nothing about whether a number is prime. Rules exist for other divisors, by longer arguments; the general idea returns in 4.5.
  ]

  #activity([4.3])[
    + Without dividing, say which of $2, 3, 4, 5, 6, 9, 10$ divide $7644$, giving a reason for each answer.
    + Explain why no rule based on the last digit alone can decide divisibility by $3$, and give two numbers ending in the same digit of which one is divisible by $3$ and the other is not.
    + A number is divisible by $4$ and by $6$. Must it be divisible by $24$? Either prove it or give the smallest counter-example, and state what the correct rule should be.
    + Find every digit $x$ for which the four-digit number $45 x 2$ is divisible by $9$.
  ]
