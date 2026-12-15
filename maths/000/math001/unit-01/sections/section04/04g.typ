#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    Divisibility is a relation, not an operation: $b | a$ means that $a$ is a whole number of $b$'s. Every number above one is a product of primes, and in exactly one way, which makes the primes the atoms of arithmetic. The divisibility rules are consequences of place value, and which digits they require depends on which power of ten the divisor divides. The gcd and the lcm are the dual measures of what two numbers share; prime factorisation computes them, the Euclidean algorithm computes the gcd without factorising anything, and the product of gcd and lcm is the product of the numbers. The remainder is the quotient's discarded companion, and it is the only part that matters for cyclic questions.
  ]

  - $b | a$ means there is a natural $q$ with $a = b q$. Zero is divisible by everything and divides nothing.
  - A number has finitely many divisors, all at most itself, and infinitely many multiples, none smaller than itself.
  - Every divisor comes in a pair with product $n$, so enumerating divisors requires testing only up to $sqrt(n)$.
  - Every $n >= 2$ is prime or composite, never both; $1$ is neither, and counting it as prime would destroy unique factorisation.
  - Uniqueness of prime factorisation is a theorem, not a truism: it fails among the even numbers.
  - A divisibility rule reads the numeral, not the number. Two digits suffice for $4$ because $4 | 100$; every digit is needed for $3$ and $9$ because $10^k - 1$ is a multiple of $9$.
  - Divisible by $2$ and by $3$ gives divisible by $6$ because $2$ and $3$ are coprime; divisible by $4$ and by $6$ gives only $12$.
  - The gcd takes each shared prime with the smaller multiplicity and the lcm with the larger, and their product is the product of the two numbers.
  - The Euclidean algorithm replaces the pair $(a, b)$ by $(b, r)$ where $a = b q + r$, and terminates because the remainder decreases and cannot fall below zero.
  - Remainders add and multiply: the remainder of a sum, or of a product, is computed from the remainders alone. Hence cycles, and hence the clock.

  #h3(numbered: false, outlined: false)[A last check without computing]

  Is $91$ prime?

  Do not divide by anything except the primes up to $sqrt(91)$, which is a little under $10$. So test $2$, $3$, $5$ and $7$, and no others need be considered: were $91$ composite, some prime at most its square root would divide it, by the argument of 4.2.

  It is odd, so $2$ fails. Its digit sum is $10$, so $3$ fails. It does not end in $5$, so $5$ fails. And $7 times 13 = 91$, so $7$ succeeds. The number is composite.

  Notice how narrow the escape was. Had the test stopped at $5$, the answer would have been "prime", and wrong: $7$ is the only prime dividing $91$, and it lies just past the point where hand-testing usually stops. Nothing in the method protects against impatience; only the argument about the square root protects against testing the wrong things.

  That argument is the useful residue of this section. A question about a whole number was settled by looking at a bounded list of its possible divisors, and the bound came not from a table but from a proof. The same pattern recurs throughout arithmetic: a finite search is legitimate once a theorem says where to search.

  Section 5 turns to the numbers to the left of zero, and divisibility survives the move almost untouched, since a number and its negative are built from the same primes. What does not survive is the order of the numbers, and with it the picture of divisors as lying between $1$ and $n$; that picture will have to be replaced by the definition. And when fractions arrive, the prime list becomes the instrument for comparing them, because two fractions are equal exactly when their prime lists can be matched. The atoms we have just isolated are not a curiosity at the edge of arithmetic. They are the arithmetic.

  #h2(numbered: false)[Exercises for Section 4]
  
  #prompt([4.1])[
    + List systematically every divisor of $84$, stating the number at which you stop and why it is enough. How many divisors are there?
    + Say whether each is true, with a justification: $13 | 0$; $0 | 13$; $1 | 1$; $5 | 1$; if $8 | m$ and $8 | n$ then $8 | (m + n)$.
    + A number is divisible by $24$. Which numbers are certainly divisors of it? Justify each with transitivity.
  ]
  #prompt([4.2])[
    + Decide which of $87$, $89$, $91$ and $101$ are prime, stating which numbers you tested and why no others were needed.
    + Draw two different factor trees for $90$, and check that the leaves agree. Express the result in exponent form.
    + Explain why $1$ is not prime, and state what would happen to the uniqueness of factorisation if it were.
    + How many divisors has $2^10$? Answer without listing them.
  ]
  #prompt([4.3])[
    + Without dividing, say which of $2, 3, 4, 5, 6, 9, 10$ divide $4716$, and which divide $4715$. Give a reason for each answer.
    + Explain why the rule for $9$ needs every digit while the rule for $2$ needs only the last one, in terms of the powers of ten.
    + Find every digit $x$ for which $45 x 2$ is divisible by $9$.
    + A learner claims that $1246$ is divisible by $6$ because its last digit is even. Show that the claim is false and say which condition was overlooked.
  ]
  #prompt([4.4])[
    + Find $"gcd"(168, 180)$ and $"lcm"(168, 180)$ by prime factorisation, and verify that their product equals $168 times 180$.
    + Run the Euclidean algorithm on $2431$ and $935$, writing each division, and state the gcd.
    + Two bells ring every $12$ and every $18$ minutes. They ring together at noon; when do they next do so?
    + A sheet $90$ cm by $126$ cm is cut into the largest possible equal squares. Give the side and the number of squares, and say which of gcd and lcm the question required.
  ]
  #prompt([4.5])[
    + Write $271$ in the form $8 q + r$ with $0 <= r < 8$, and $1000$ in the form $13 q + r$ with $0 <= r < 13$.
    + Find the remainder when $2^100$ is divided by $7$, explaining how the period is found.
    + A twelve-hour clock shows $8$. What does it show $100$ hours later?
    + Explain with an example why a check by digit sums can accept a wrong answer, and why it is nevertheless worth doing.
  ]

