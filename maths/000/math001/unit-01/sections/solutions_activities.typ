#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2, h3
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[

  #h1(numbered: false)[Solutions to Activities]

  #columns(
    theme.solutions-columns,
    gutter: theme.solutions-column-gap,
  )[

    #solution([1.1])[
      Pairing settles "more coins": match coin against coin until one bowl is exhausted. It cannot settle "worth more", because worth depends on each coin's denomination, which pairing ignores; you would need every value and an addition. For chairs, pair each person with one chair: a person left standing shows too few chairs, and an unused chair at the end shows too many.
    ]

    #solution([1.2])[
      $2055$ is MMLV, since $2000 + 50 + 5$; converting back gives $2055$. Also $25 = 11001$ in base two, because $16 + 8 + 1 = 25$, and $11001$ in base two is $16 + 8 + 1 = 25$. The first conversion used repeated halving and its remainders; the second used position weights directly.
    ]

    #solution([1.3])[
      + $8 times 1000 + 0 times 100 + 7 times 10 + 2$, read as "eight thousand and seventy-two".
      + $6039$.
      + $100 = 1100100$ in base two, since $64 + 32 + 4 = 100$.
      + Base four admits only the digits $0, 1, 2, 3$, and $7$ exceeds the base; base eight admits digits up to $7$, so $247$ is worth $2 times 64 + 4 times 8 + 7 = 167$.
    ]

    #solution([1.4])[
      + Split each even collection into pairs; the pairs of one together with the pairs of the other are pairs of the combined collection, so the total is even.
      + No: the average of $1$ and $2$ is $1.5$, which is not a natural number.
      + Counting is an act performed on objects and needs at least one object to begin; a count is an answer, and the answer for an empty collection is zero. "Zero" is not a step in counting, just as "nothing" is not a thing.
    ]

    #solution([1.5])[
      + The midpoint is $6.5$, at distance $2.5$ from each end.
      + You end at $6$, one step left of $7$.
      + $8 - 3 = 5$ counts steps leftward from $8$; $3 - 8$ would require walking left of $0$, where no natural number is placed.
    ]


#solution([2.1])[
      + What matters is disjointness. Two lists of pupils from different forms may be added; two lists that may overlap may not. A second obstacle is kind: the number of windows and the number of chairs are not counts of the same sort of thing, so their sum means nothing at all.
      + From $18$, five steps left to $13$, then nine steps right to $22$.
      + "5 and 3 make 8" claims a combined total, which is addition. "5 and 3 make 2" claims a comparison, the difference between the two numbers, which is subtraction. The words "and … make" hide which question was asked.
    ]

    #solution([2.2])[
      + Pair $38$ with $62$ and $17$ with $83$: commutativity allows the reordering, associativity licenses the brackets, and the sum is $100 + 100 = 200$.
      + Any order gives $186$, because addition is both commutative and associative; the sum is the count of one fixed collection, and no arrangement of the work changes that collection.
      + $d$ is commutative, since "larger minus smaller" never refers to order. Now $d(d(1, 2), 3) = d(1, 3) = 2$, while $d(1, d(2, 3)) = d(1, 1) = 0$. So $d$ is commutative but not associative: the two properties are genuinely independent.
    ]

    #solution([2.3])[
      + Removal: twelve eggs, seven eaten, five left. Comparison: twelve centimetres against seven, five more. Completion: seven more needed to reach twelve.
      + Subtraction answers "how many more marbles are in the jar?" ($14$) and "how many must be taken from the jar to leave fourteen?" ($26$). It does not answer "how many must be moved from jar to bag to make them equal?", because that is half of the difference, namely seven, and halving is not subtraction.
      + There is no natural number $c$ with $40 + c = 25$, since $40 + c$ is at least $40$. The situation, however, has an answer: the bag is fifteen short of the jar, a distance of $15$ in the opposite direction, written $-15$ in Section 5.
    ]

    #solution([2.4])[
      + $8$, $13$ and $19$.
      + $45 + 47 = 92$, not $82$, so the answer is wrong; correctly, $82 - 47 = 35$, and $35 + 47 = 82$.
      + In the first puzzle, six was added to the blank, and subtraction undoes addition. In the second, nine was subtracted from the blank, and addition undoes subtraction.
    ]

    #solution([2.5])[
      + $368 + 457 = 825$. The units column gave $8 + 7 = 15$, so $5$ was written and one ten carried.
      + $500 - 276 = 224$. There are no tens to exchange, so one hundred becomes ten tens ($500 = 4 times 100 + 10 times 10$), and one of those tens becomes ten units ($4 times 100 + 9 times 10 + 10$). Then $10 - 6 = 4$, $9 - 7 = 2$, $4 - 2 = 2$. (c) $249 + 99 = 348$ by adding $100$ and taking $1$ back; $500 - 298 = 202$ by taking $300$ and giving $2$ back; $76 + 38 = 114$ by adding $40$ and taking $2$ back.
    ]

  #solution([3.1])[
      + $7 times 8 = 56$ tins, and the seven counts the groups, since a row is a group of eight. Read by columns, the shelf holds eight groups of seven, that is $8 times 7 = 56$; the total is unchanged by commutativity, the grouping is not.
      +  people take $250$ g, so one person takes $250 div 4 = 62.5$ g; six people take $375$ g and ten take $625$ g, that is $250 times 1.5$ and $250 times 2.5$. Repeated addition cannot answer the first directly, because six people are one and a half copies of four, and half a copy is not a number of additions.
      + The pairs are $1 times 40$, $2 times 20$, $4 times 10$, $5 times 8$, so $40$ has eight factors: $1, 2, 4, 5, 8, 10, 20, 40$. And $0 times n = 0$ for every $n$, so the pairs of zero are endless.
    ]

    #solution([3.2])[
      + $25 times 13 times 4 = 13 times (25 times 4) = 13 times 100 = 1300$, by commutativity to bring $25$ and $4$ together and associativity to move the bracket.
      + $7 times 98 = 7 times (100 - 2) = 700 - 14 = 686$, using distributivity over a difference, which 3.2 proved from the law for sums and the definition of subtraction.
      + The correct value is $6 times 20 + 6 times 5 = 120 + 30 = 150$. The learner multiplied the first piece of the rectangle only; the uncounted piece is $6 times 5 = 30$, and the wrong answer falls short by $30 - 5 = 25$, the part of that piece not counted twice.
    ]
    #solution([3.3])[
       + "How many bags of six?" is $84 div 6 = 14$: the divisor is the size of a group and the quotient counts the groups. "How many each, shared among fourteen?" is $84 div 14 = 6$: the divisor is the number of groups and the quotient is the size of a group.
       + Since $24 times 16 = 384$ and $384 + 16 = 400$, we have $400 = 24 times 16 + 16$ with $16 < 24$: sixteen rows are filled and sixteen chairs remain, so seventeen rows are needed to seat everyone.
       + If the remainder were at least $b$, another complete group of $b$ could be formed, so $q$ would not be the largest number of complete groups; equivalently, the pair with $r >= b$ would violate the uniqueness proved in 3.3, since $b q + r = b (q + 1) + (r - b)$ with $r - b < b$.
    ]

    #solution([3.4])[
     + $6 times square = 48$ gives $square = 8$; $square times 7 = 49$ gives $square = 7$; $96 div square = 12$ asks how many twelves make ninety-six, so $square = 8$.
     + $42 times 100 + 18 = 4218$ and $18 < 42$, so both conditions hold and the check passes. Note that the first condition alone would also be satisfied by $42 times 99 + 60$, which is why the inequality is not optional.
     + $0 div 5 = 0$ because $5 times 0 = 0$: the definition is satisfied and the quotient is unique. For $0 div 0$ the defining equation $0 times c = 0$ holds for every $c$, so no single quotient exists; there is nothing to name.
    ]

    #solution([3.5])[
      + In columns, $63 times 7 = 441$ and $63 times 40 = 2520$, giving $2961$. The area breakdown is $60 times 40 + 60 times 7 + 3 times 40 + 3 times 7 = 2400 + 420 + 120 + 21 = 2961$. The two agree, as they must: the column rows are sums of area cells.
      + $1573 = 24 times 65 + 13$ with $13 < 24$; check $65 times 24 + 13 = 1560 + 13 = 1573$.
      + Each step consumes exactly one digit of the dividend, and a numeral has finitely many digits, so the process cannot continue beyond the last of them; and the remainder at every step is strictly smaller than the divisor, so the digit chosen next always exists and is at most nine. Neither termination nor correctness depends on the particular number.
    ]

  #solution([4.1])[
    + $sqrt(60)$ lies between $7$ and $8$, since $49 < 60 < 64$, so tests run from $1$ to $7$: $1, 2, 3, 4, 5, 6$ divide $60$ and $7$ does not. The partners are $60, 30, 20, 15, 12, 10$. Twelve divisors: $1, 2, 3, 4, 5, 6, 10, 12, 15, 20, 30, 60$.
    + $9 | 72$ is true, since $72 = 9 times 8$; $8 | 72$ is true; $72 | 9$ is false, since a divisor of a non-zero number cannot exceed it; $5 | 0$ is true, every number divides zero; $0 | 5$ is false, since $0 times q = 0$; $1 | 0$ is true.
    + If $d | n$ with $n >= 1$ then $d <= n$, so the divisors lie in a finite list. The multiples $n, 2 n, 3 n, dots$ are distinct and endless, each exceeding the last.
    + The divisors of $9$ are $1, 3, 9$ and those of $12$ are $1, 2, 3, 4, 6, 12$, and each divides $108$ by transitivity; so certainly $1, 2, 3, 4, 6$ and $9$ do.
  ]

  #solution([4.2])[
    + $51 = 3 times 17$, $57 = 3 times 19$ and $91 = 7 times 13$ are composite; $97$ is prime. For $51$ and $57$ we have $sqrt(51) < 8$ and $sqrt(57) < 8$, so the primes $2, 3, 5, 7$ sufficed, and the digit sum settled $3$. For $91$, $sqrt(91) < 10$ and $7$ divides it. For $97$, $sqrt(97) < 10$ and none of $2, 3, 5, 7$ divides it.
    + For example $90 = 9 times 10 = (3 times 3) times (2 times 5)$ and $90 = 6 times 15 = (2 times 3) times (3 times 5)$; both give $2 times 3^2 times 5$.
    + An even number $n >= 4$ has the divisor $2$ strictly between $1$ and $n$ and is therefore composite; $2$ has no such divisor.
    + Every number could be written with any number of extra factors of $1$, so no factorisation would be unique, and the identification of a number with its prime list would collapse.
  ]

  #solution([4.3])[
    + $7644$ is even, so $2$ divides it; its digit sum is $21$, so $3$ divides it and $9$ does not; its last two digits are $44$, so $4$ divides it; it ends in neither $0$ nor $5$, so neither $5$ nor $10$ does; and $2$ with $3$ gives $6$. Since $3$ and $4$ are coprime, $12$ divides it: $7644 = 12 times 637$.
    + The last digit does not determine the remainder on division by $3$: $12$ ends in $2$ and is divisible by $3$, while $22$ ends in $2$ and is not. Place value is the obstacle, since $10^k - 1$ is divisible by $3$, so every digit contributes. (c) No: $12$ is divisible by $4$ and by $6$, and not by $24$. The correct statement is divisibility by $"lcm"(4, 6) = 12$.
    + The digit sum is $4 + 5 + x + 2 = 11 + x$, which must be a multiple of $9$; with $0 <= x <= 9$ the only possibility is $x = 7$, giving $4572 = 9 times 508$.
  ]

  #solution([4.4])[
    + $84 = 2^2 times 3 times 7$ and $126 = 2 times 3^2 times 7$, so the gcd is $2 times 3 times 7 = 42$ and the lcm is $2^2 times 3^2 times 7 = 252$; and $42 times 252 = 84 times 126$.
    + $2310 = 2 times 1050 + 210$, then $1050 = 5 times 210 + 0$, so the gcd is $210$.
    + Since $18 = 2 times 3^2$ and $24 = 2^3 times 3$, the lcm is $2^3 times 3^2 = 72$ seconds.
    + $"gcd"(90, 126) = 18$ cm, giving $5$ squares across and $7$ down, so $35$ squares. The question asked for a common divisor, and the greatest one, so it required the gcd.
    + Here $"gcd"(4, 6) = 2$ and $"lcm"(4, 6) = 12$, and indeed $2 times 12 = 24 = 4 times 6$ by the product theorem. But divisibility by $4$ and by $6$ forces divisibility only by their lcm, $12$, since the two share the prime $2$; a factor $24$ would require a supply of $2$s that neither condition provides.
  ]

  #solution([4.5])[
    + $100 = 7 times 14 + 2$; $1000 = 24 times 41 + 16$; $4725 = 9 times 525 + 0$; $1024 = 7 times 146 + 2$.
    + The last digit of $7^k$ repeats $7, 9, 3, 1$ with period $4$, because $7^4 = 2401$ leaves remainder $1$; and $2023 = 4 times 505 + 3$, so the digit is the third of the cycle, namely $3$. The last digit of $4^k$ is $4$ for odd $k$ and $6$ for even $k$, since $4^2 = 16$ leaves remainder $6$ and $4 times 6$ leaves $4$; so $4^99$ ends in $4$.
    + $100 = 12 times 8 + 4$, so the twelve-hour clock advances four hours from $7$ and shows $11$. A twenty-four hour clock divides by $24$: $100 = 24 times 4 + 4$, and it shows $11$ as well.
    + $1795$ is wrong by $9$ and has the same digit sum as $1786$, namely $22$, so the check passes. It is worth doing because it costs a moment and catches most errors, but it is a filter, not a proof.
  ]

    // Section 5
    #solution([5.1])[
      Two steps left bring you to zero and three more to $-3$ °C. The second station lies two steps further left at $-5$ °C, so it is two degrees colder.
    ]

    #solution([5.2])[
      After allowing CHF 20 towards the debt, CHF 15 is still uncovered. The balance is CHF $-15$. The gift brings the balance to zero. Before repayment you can hold CHF 35 and owe exactly CHF 35.
    ]

    #solution([5.3])[
      The displacement is $-6$ floors. Four floors down reach ground level and two more reach floor $-2$.
    ]

    #solution([5.4])[
      The negative ones are $-3,-2,-1$, the positive ones $1,2$, and zero belongs to neither group. From any integer you can step one place further left, so there is no smallest integer.
    ]

    #solution([5.5])[
      $-8 < -6 < -1 < 0 < 3$. The missing mark between the first two is $-7$.
    ]

    #solution([5.6])[
      The opposites are $-9$, $12$ and $0$. Choosing $a=-12$ makes $-a=12$, which is positive. Choosing $a=0$ gives zero.
    ]

    #solution([5.7])[
      Five steps from zero gives two possibilities, $-5$ and $5$. Only zero has distance zero. A distance cannot be negative, so the last request has no solution.
    ]

    #solution([5.8])[
      Four steps left give $-6$ with displacement $-4$. Four steps right give $2$ with displacement $+4$. Going from one endpoint to the other takes $4+4=8$ steps.
    ]

    #solution([5.9])[
      The results are $-5$, $3$, $-3$, $-19$ and $-8$. For instance, starting at $-8$ and moving eleven places right takes eight steps to reach zero and leaves three steps to the right.
    ]

    #solution([5.10])[
      The missing integers are $18$ and $-23$. Since $-(-6)=6$, its additive inverse is $-6$.
    ]

    #solution([5.11])[
      The additions are $7+(-12)=-5$, $7+12=19$, $-7+(-12)=-19$ and $-7+12=5$. The checks give $-5+12=7$, $19+(-12)=7$, $-19+12=-7$ and $5+(-12)=-7$.
    ]

    #solution([5.12])[
      The outward displacement is $-6-(-17)=11$ m. The return displacement is $-17-(-6)=-11$ m. They add to zero, but their absolute values add to $22$ m.
    ]

    #solution([5.13])[
      Four changes give $(-7)+(-7)+(-7)+(-7)=-28$. Interchanging the factors gives $-28$ again. Zero changes give zero.
    ]

    #solution([5.14])[
      Under $2,1,0,-1,-2,-3,-4$ write $-10,-5,0,5,10,15,20$. Removing one copy of $-5$ increases the product by five.
    ]

    #solution([5.15])[
      The proposal gives $-28+(-28)=-56$, but the original expression equals $(-4) times 0=0$. The second product has to be $+28$ to restore the equality.
    ]

    #solution([5.16])[
      Two negative factors give a positive product, $30$. Three give a negative product, $-30$. The zero factor makes the last product zero.
    ]

    #solution([5.17])[
      $(-72) div 6=-12$, so each entry is a charge of CHF 12. Conversely, $(-72) div (-12)=6$ counts the entries. The check is $6 times (-12)=-72$.
    ]

    #solution([5.18])[
      The first two give integers, $4$ and $0$, since $(-6) times 4=-24$ and $9 times 0=0$. The third is undefined because zero times any number gives zero. The fourth needs a fraction because $-9$ lies between consecutive multiples $-12$ and $-8$ of four.
    ]

    // Section 6
    #solution([6.1])[
      The expression $(5 times 4)-2$ asks for multiplication followed by subtraction. Its value is $20-2=18$. Three rows of six cups give the same value, $3 times 6=18$, with a different arrangement.
    ]

    #solution([6.2])[
      Closing the parenthesis gives $12-(5+2)=5$. In $12-(-5)$ the first sign requests subtraction and the second marks a negative number. The result is $17$. The third expression has correct syntax but asks for division by zero.
    ]

    #solution([6.3])[
      Write $(30-6) div 4=24 div 4=6$. The division applies to the entire remainder. All three expressions now have value six.
    ]

    #solution([6.4])[
      The first diagram joins $4$ and $2$ under addition, then subtracts their sum from $10$, giving $4$. The second joins $10$ and $4$ under subtraction, then adds $2$, giving $8$. Two payments require the first diagram.
    ]

    #solution([6.5])[
      The usual reading is $15-(3 times 4)=3$. The alternative $(15-3) times 4$ gives $48$.
    ]

    #solution([6.6])[
      The user calculated $36 div (6 times 3)=2$ and $20-(8+5)=7$. Left to right gives $6 times 3=18$ and $12+5=17$.
    ]

    #solution([6.7])[
      The inner difference gives $4$, leaving $48 div (2 times 4)+(-5)$. Replace the entire product by $8$ before dropping its parentheses. Then $48 div 8+(-5)=6-5=1$.
    ]

    #solution([6.8])[
      Try $6$ and $-6$. Both quotients are $-1$. A law must work for every allowed pair. For example, $8 div 2=4$ but $2 div 8$ cannot equal $4$, since $8 times 4$ is not $2$.
    ]

    #solution([6.9])[
      $(18-6)-2=10$ but $18-(6-2)=14$. Also $(48 div 6) div 2=4$ but $48 div (6 div 2)=16$. One failure is enough to rule out a general law for each operation.
    ]

    #solution([6.10])[
      The products are $140+21=161$ and $140-7=133$. Removing one from each of seven groups removes seven altogether. Removing one from the total gives $139$.
    ]

    #solution([6.11])[
      The expression reduces to $-23$. Although $-23-0=-23$, we have $0-(-23)=23$. Zero only works on the right for subtraction.
    ]

    #solution([6.12])[
      Divide $-27$ by $-3$ to obtain $9$, then subtract $4$ to recover $5$. Multiplying by zero gives the same output for every input, so no unique starting value can be recovered.
    ]

    #solution([6.13])[
      The first order gives $6 times 7=42$ and the second $30+2=32$. Distributing gives $6 times n+12$ against $6 times n+2$. The second order is always ten short.
    ]

    #solution([6.14])[
      Commutativity gives $18 times 43=43 times 18$. Distributing in reverse gives $43 times (28-18)=43 times 10=430$.
    ]

    #solution([6.15])[
      Write $125+(-39)+(-25)+19$. Commutativity brings $-25$ next to $125$. Associativity gives $(125+(-25))+((-39)+19)=100+(-20)=80$.
    ]

    #solution([6.16])[
      At $n=1$ both give $2$. At $n=2$ the two sides give $6$ and $5$. Distributing the first factor gives $n times n+n$ for every integer $n$.
    ]

    #solution([6.17])[
      The first three results are $150$, $160$ and $-150$. Direct rounding gives $100$ because $149$ is below $150$. Rounding first to $150$ then to hundreds gives $200$. The intermediate rounding has moved the number onto a tie.
    ]

    #solution([6.18])[
      The estimate $30 times 50=1500$ suggests $1488$. One factor decreased and the other increased, so the directions alone give no guarantee. The exact total is $30 times 48+48=1440+48=1488$.
    ]

    #solution([6.19])[
      The cost lies between CHF 210 and CHF 280, so CHF 300 is sufficient. The bounds leave CHF 260 undecided. The exact cost is $40 times 7-2 times 7=266$, so CHF 260 falls short by CHF 6.
    ]

    #solution([6.20])[
      Adding back gives $346+467=813$, ten too many. Reduce the proposed result by ten to get $336$, and check $336+467=803$. Both $346$ and $336$ round to $300$, consistent with $800-500=300$.
    ]
  ]

]
