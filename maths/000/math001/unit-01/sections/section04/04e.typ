#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3


  #h2[Division with remainder]

  At nine o'clock, five hours later, the clock shows two. Nine plus five is fourteen, and no error has been made: the clock is not adding. It is dividing fourteen by twelve, discarding the quotient and keeping the remainder.

  That is the whole of this subsection, and it is worth taking seriously as arithmetic, because it is how every cyclic process in the world is described: hours on a dial, days of the week, the last digit of a sequence of powers, seats around a table.

  The division theorem of 3.3 supplies the instrument.

  *Division with remainder.* Let $a$ and $b$ be natural numbers with $b >= 1$. Then there are unique natural numbers $q$ and $r$ with

  $ a = b q + r, quad "and" quad 0 <= r < b . $

  The two conditions are inseparable. The equation alone is satisfied by many pairs, since $17 = 5 times 2 + 7$ as well as $17 = 5 times 3 + 2$; but only the second has $r < 5$, and uniqueness is what makes the remainder a well-defined object rather than a choice.

  #margin-note(title: "The discarded quotient")[
    In this subsection the quotient is thrown away. It counts complete groups, and the questions asked here concern position in a cycle, not size. Two numbers with the same remainder are indistinguishable for those questions, and that is the point.
  ]

  The consequence is a partition. Fix $b >= 1$; every natural number falls into exactly one of $b$ classes, according to its remainder $0, 1, dots, b - 1$. For $b = 5$ the classes begin $0, 5, 10, 15, dots$ and $1, 6, 11, 16, dots$ and $2, 7, 12, 17, dots$, and so on to the class of remainders $4$.

  A number is now described by two things: how large it is, which the quotient measures, and where it sits in this partition, which the remainder measures. The second is arithmetic in its own right, and it has two laws.

  *Adding remainders.* If $a$ leaves remainder $r$ on division by $b$, and $a'$ leaves $r'$, then $a + a'$ leaves the same remainder as $r + r'$.

  *Multiplying remainders.* Under the same hypothesis, $a a'$ leaves the same remainder as $r r'$.

  Both are proved with the lemma of 4.3. Write $a = b q + r$ and $a' = b q' + r'$. Then

  $ (a + a') - (r + r') = b (q + q') , $

  which is divisible by $b$, so $a + a'$ and $r + r'$ leave the same remainder. And

  $ a a' - r r' = b (b q q' + q r' + q' r) , $

  divisible by $b$ for the same reason, so $a a'$ and $r r'$ leave the same remainder.

  The first line is worth reading twice. It says that the remainder of a sum can be computed from the remainders alone, without knowing the numbers: adding is well defined on the partition, not only on the numbers. So is multiplying. This is the observation on which the arithmetic of cycles rests.

  #margin-note(title: "A notation worth having")[
    Write $a equiv r ("mod" b)$ to mean that $a$ leaves remainder $r$ on division by $b$. Then the two laws read $a + a' equiv r + r'$ and $a a' equiv r r'$ modulo $b$, and the clock face is the case $b = 12$. We shall use the notation sparingly, since the sentence in words is always available.
  ]

  Now the cycles. Take a fixed number and list its multiples, keeping only remainders.

  #example(
    "4.17",
    title: "Multiples of four, modulo seven",
    solution: [
      The multiples are $4, 8, 12, 16, 20, 24, 28, 32, dots$ and their remainders on division by $7$ are

      $ 4, 1, 5, 2, 6, 3, 0, 4, 1, 5, dots $

      The eighth remainder is the first, because the eighth multiple is the first plus $7 times 4$, and $7 times 4$ is a multiple of $7$: adding it changes the quotient and leaves the remainder alone.

      The sequence therefore repeats with period $7$. In general the remainders of $k n$ on division by $b$ repeat with a period dividing $b$; the exact period is $b div g$, where $g = "gcd"(n, b)$. This explains the example, where $"gcd"(4, 7) = 1$ gives period $7$, and predicts period $3$ for the multiples of $4$ modulo $6$.
    ],
  )[
    List the remainders of the multiples of $4$ on division by $7$, and explain why the list must repeat. Then predict the period for the multiples of $4$ modulo $6$.
  ]

  The same reasoning settles questions about powers, which look far harder than they are.

  #example(
    "4.18",
    title: "The last digit of a power",
    solution: [
      The last digit of a number is its remainder on division by $10$, so we ask for the remainders of successive powers of $3$:

      $ 3, 9, 7, 1, 3, 9, 7, 1, dots $

      The repetition is not an accident of small numbers. We have $3^4 = 81$, which leaves remainder $1$; and multiplying by a number that leaves remainder $1$ leaves the remainder unchanged, by the multiplication law. Hence the remainders cycle with period $4$.

      Now $100 = 4 times 25$ puts us back at the start of a cycle. So $3^100$ leaves remainder $1$, and its last digit is $1$. Nothing with a hundred digits was ever computed.

      The method is general: find the least power whose remainder is $1$, then divide the exponent by that period and keep the remainder.
    ],
  )[
    Find the last digit of $3^100$ without computing the number, explaining why the answer is certain.
  ]

