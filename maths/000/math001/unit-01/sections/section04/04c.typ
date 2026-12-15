#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

  #h2[Common factors and common multiples]

  Two ribbons measure $48$ cm and $18$ cm, and both must be cut into equal pieces with nothing wasted. What is the longest possible piece? Two bus services leave the terminus together, one every $12$ minutes and one every $15$. When do they next leave together?

  The first question asks for the largest number that fits into both lengths; the second for the smallest time that both schedules reach. Answers: $6$ cm, and $60$ minutes. The two questions are duals, and the whole of this subsection is the study of that duality.

  Let $a$ and $b$ be natural numbers, not both zero. A *common divisor* of $a$ and $b$ is a number dividing each; the *greatest common divisor*, written $"gcd"(a, b)$, is the largest of them. A *common multiple* is a number divisible by each; the *least common multiple*, written $"lcm"(a, b)$, is the smallest of them. When $"gcd"(a, b) = 1$ the numbers are called *coprime*.

  Both greatest and least exist, and for opposite reasons. Every common divisor is at most the smaller of $a$ and $b$, and $1$ is always one, so there are finitely many and at least one: the greatest exists. Common multiples are unbounded above, so a greatest one is hopeless; but $a b$ is a common multiple, and by well-ordering of the naturals the set has a least element.

  #margin-note(title: "Why one, and not the other")[
    A set of common divisors is bounded above, so its greatest member is the interesting one. A set of common multiples is unbounded above and bounded below, so its least member is the interesting one. Nothing deeper than that distinguishes gcd from lcm.
  ]

  Three methods are available, and they are worth knowing in the order of their usefulness.

  *Enumeration* works only for small numbers, and reduces to 4.1: list the divisors of each and take the largest common one. It is the method that shows most clearly what the words mean, and the one to use when the meaning is in doubt.

  *Prime factorisation* is the method that reveals structure. Every divisor of $a$ is built from the primes of $a$, with no multiplicity larger than $a$'s own; so a number dividing both is built from primes the two have in common, and the greatest such number takes each shared prime as often as it is available in both. The least common multiple goes the other way: it must supply every prime of either number, each as often as it is most needed.

  #example(
    "4.13",
    title: "Eighty-four and one hundred and twenty",
    solution: [
      $84 = 2^2 times 3 times 7$ and $120 = 2^3 times 3 times 5$. The shared primes are $2$ (available twice in $84$ and three times in $120$, so twice) and $3$. Hence

      $ "gcd"(84, 120) = 2^2 times 3 = 12 . $

      For the least common multiple every prime appears, each as often as it appears most: $2$ three times, $3$ twice, $5$ once and $7$ once,

      $ "lcm"(84, 120) = 2^3 times 3^2 times 5 times 7 = 840 . $

      Check: $840 = 84 times 10$ and $840 = 120 times 7$, so it is a common multiple; and $84 div 12 = 7$ with $120 div 12 = 10$ coprime, which is the sign of having taken the greatest common divisor and not merely a large one.
    ],
  )[
    Find $"gcd"(84, 120)$ and $"lcm"(84, 120)$ by prime factorisation, and check both answers.
  ]

  #diagram(image("../../figures/prime-venn.svg", width: 100%, alt: "Two overlapping circles. The left holds the primes of 84, namely 2, 2, 3 and 7, and the right those of 120, namely 2, 2, 2, 3 and 5. The overlap contains 2, 2 and 3; the left-only part contains 7; the right-only part contains 2 and 5."), [The primes of $84$ and of $120$. The overlap is what the two numbers share, and it builds the gcd; the union, counting multiplicity, builds the lcm.])

  The two answers are not independent, and the precise relation is a small theorem whose proof is entirely bookkeeping.

  #definition("Product of gcd and lcm")[
  For all natural numbers $a$ and $b$,

  $ "gcd"(a, b) times "lcm"(a, b) = a times b . $
]

  For the proof, read the two definitions prime by prime. If $p$ occurs in $a$ with multiplicity $alpha$ and in $b$ with multiplicity $beta$, then it occurs in the gcd with the smaller of the two multiplicities and in the lcm with the larger. These add to $alpha + beta$, which is its multiplicity in $a b$. Since the multiplicities agree for every prime, uniqueness of factorisation gives the product formula.

  #margin-note(title: "A formula worth having")[
    $"lcm"(a, b) = (a b) div "gcd"(a, b)$. In practice one finds the gcd, which is cheap, and divides. This is why the next algorithm matters as much as it does.
  ]

  Prime factorisation also answers the question left open in 4.1, namely how many divisors a number has.

  #example(
    "4.14",
    title: "Counting the divisors of 360",
    solution: [
      Since $360 = 2^3 times 3^2 times 5$, every divisor of $360$ has the form $2^i 3^j 5^k$ with $0 <= i <= 3$, $0 <= j <= 2$ and $0 <= k <= 1$: a divisor has no primes beyond those of the number, and no multiplicity larger than the number's own, by uniqueness.

      Conversely every choice of the three exponents gives a divisor. So the count is the number of choices,

      $ 4 times 3 times 2 = 24 . $

      There is no need to list them, and that is the point: the count follows from the shape of the prime list, not from an enumeration.
    ],
  )[
    How many divisors has $360$? Answer without listing them, justifying both why nothing is missed and why nothing is counted twice.
  ]
