#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3


  The third method avoids factorisation altogether, and it is ancient.

  #definition("The Euclidean algorithm")[
  Let $a >= b >= 1$ and write $a = b q + r$ with $0 <= r < b$. Then $"gcd"(a, b) = "gcd"(b, r)$.
]

  The proof is one observation about common divisors. If $d | a$ and $d | b$ then, by the difference property of 4.1, $d | (a - b q) = r$; so $d$ is a common divisor of $b$ and $r$. Conversely if $d | b$ and $d | r$ then $d | (b q + r) = a$, by the sum property; so $d$ is a common divisor of $a$ and $b$. The two pairs have exactly the same common divisors, and therefore the same greatest one.

  The algorithm is to repeat this step. Each step replaces the pair by a smaller one, since $r < b$, and a strictly decreasing sequence of natural numbers cannot continue for ever; eventually a remainder is zero. At that point the pair is a number and zero, whose common divisors are the divisors of that number, so the gcd is the last non-zero remainder.

  #example(
    "4.15",
    title: "The gcd of 1071 and 462",
    solution: [
      $1071 = 2 times 462 + 147$

      $462 = 3 times 147 + 21$

      $147 = 7 times 21 + 0$

      The last non-zero remainder is $21$, so $"gcd"(1071, 462) = 21$.

      Check against the prime lists: $1071 = 3^2 times 7 times 17$ and $462 = 2 times 3 times 7 times 11$, whose shared primes are $3$ and $7$. Three divisions have done the work that factorising two numbers would have done, and for large numbers the difference is not a matter of convenience.
    ],
  )[
    Find $"gcd"(1071, 462)$ by the Euclidean algorithm, writing every division, and check the answer by prime factorisation.
  ]

  The same computation in geometric form is the most convincing picture in the section. Take a rectangle $48$ by $18$. Fit squares inside it from the left, as large as possible. Two squares of side $18$ fit, leaving a strip $12$ by $18$; one square of side $12$ fits in that, leaving $12$ by $6$; two squares of side $6$ fit exactly, and nothing is left. The largest side that tiles the rectangle is the side of the last square, and the three divisions of the algorithm are exactly the three steps of the tiling.

  #diagram(image("../../figures/euclid-tiling.svg", width: 100%, alt: "A rectangle 48 units long and 18 high, filled from the left by two squares of 18, then one square of 12 above two squares of 6, leaving no gap. The three divisions 48 equals 2 times 18 plus 12, 18 equals 1 times 12 plus 6, and 12 equals 2 times 6 are printed underneath."), [Euclid's algorithm as a tiling. Each division removes as many squares of the current size as will fit; when nothing is left over, the side of the last square is the gcd.])

  Why insist on this algorithm when factorisation exists? Because factorising a large number and dividing it are difficulties of a different order. To factorise a number of a hundred digits is beyond any computer now foreseeable; to run the Euclidean algorithm on two numbers of a hundred digits takes a few hundred divisions and is instantaneous. The algorithm replaces a hard problem by an easy one, which is what algorithms are for.

  One further theorem is needed, because it settles the loose end left in 4.3.

  *The lcm divides every common multiple.* If $a | N$ and $b | N$ then $"lcm"(a, b) | N$.

  Again read it prime by prime. If $a | N$ then every prime exponent of $a$ is at most the corresponding exponent of $N$; the same for $b$; so the larger of the two exponents is at most the exponent in $N$. Hence the lcm, which is built from those larger exponents, divides $N$.

  This is the correct general form of the rule used for $6$. Divisible by $2$ and by $3$ means divisible by $"lcm"(2, 3) = 6$, because $2$ and $3$ are coprime. Divisible by $4$ and by $6$ means divisible by $"lcm"(4, 6) = 12$, not by $24$. And in general the product $a b$ is the right answer only when the numbers are coprime.

  #example(
    "4.16",
    title: "The ribbons and the buses",
    solution: [
      *Ribbons.* The pieces must divide both $48$ and $18$, and the longest is $"gcd"(48, 18) = 6$ cm, giving $8 + 3 = 11$ pieces.

      *Buses.* The next joint departure is after $"lcm"(12, 15)$ minutes. Since $12 = 2^2 times 3$ and $15 = 3 times 5$, the lcm is $2^2 times 3 times 5 = 60$. Equivalently it is $180 div 3$, where $3 = "gcd"(12, 15)$.

      The two questions used the two notions, and neither answer is available from the other: $6$ and $60$ come from the same pair of prime lists, read in opposite directions.
    ],
  )[
    Ribbons of $48$ cm and $18$ cm are cut into equal pieces with nothing wasted: what is the longest possible piece, and how many pieces result? Separately, two services leave together and recur every $12$ and every $15$ minutes: when do they next leave together?
  ]

  #activity([4.4])[
    + Find $"gcd"(84, 126)$ and $"lcm"(84, 126)$ by prime factorisation, then check that their product is $84 times 126$.
    + Use the Euclidean algorithm on $2310$ and $1050$, writing out each remainder, and state the gcd.
    + Two lamps flash, one every $18$ seconds and one every $24$. They flash together; after how many seconds do they next do so?
    + A sheet $90$ cm by $126$ cm is cut into equal squares with nothing wasted. What is the largest possible side, and how many squares result?
    + Explain why $"gcd"(4, 6) times "lcm"(4, 6) = 24 = 4 times 6$ and yet a number divisible by both $4$ and $6$ need not be divisible by $24$.
  ]
