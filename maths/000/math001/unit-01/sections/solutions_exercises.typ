#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled: false)[

  #h1(numbered: false)[Solutions to Exercises]

  #columns(
    theme.solutions-columns,
    gutter: theme.solutions-column-gap,
  )[
  
    #solution([1.1])[
      Seat each person; the hall is full exactly when every seat is paired with a person and nobody is left standing. The pairing is itself the proof. The numeral $312$ may serve as a check but is never consulted.
    ]

    #solution([1.2])[
      + $1987$ is MCMLXXXVII, and MCMXLIV is $1944$. 
      + $64 = 1000000$ in base two and $1000$ in base four. 
      + Each column of our numeral holds digits of a single weight, so the sum of two numerals is a sum of column sums, and a carry moves a complete group of ten into the next column. Roman symbols carry their values with them, so no alignment is possible and every addition becomes a rewriting problem.
    ]
    
    #solution([1.3])[
      + $2 times 1 000 000 + 0 times 100 000 + 0 times 10 000 + 4 times 1000 + 0 times 100 + 7 times 10 + 0$, read as "two million four thousand and seventy". 
      + 70 502. 
      + The value of a digit is the digit times the weight of its position, and each position leftwards is ten times heavier: $3000$, $300$, $30$, $3$. The numeral 3047 is unreadable in base four because the digit $7$ does not exist there; only $0, 1, 2, 3$ are available.
    ]

    #solution([1.4])[
      + Write the odd numbers as one more than even: $a = 2m + 1$ and $b = 2n + 1$. Then $a + b = 2m + 2n + 2 = 2(m + n + 1)$, twice a natural number, hence even. 
      + No: $4 - 7$ has no natural answer, so the negative integers must be added. 
      + A finite check excludes nothing beyond the cases checked. The polynomial $n^2 + n + 41$ is prime for every $n$ from $0$ to $39$, and at $n = 40$ it equals $1681 = 41 times 41$. Checking five values would not even have reached the first failure.
    ]
    
    #solution([1.5])[
      + $8$. 
      + $16$, because $16$ is $4$ from each end. 
      + Each jump is $2$, since $8 = 4 times 2$; this illustrates the division of a length into equal parts, which Section 3 treats systematically.
    ]
  
    #solution([2.1])[
      + The six pupils who study both languages appear in each list, so $25$ counts them twice; the correct number is $19$.
      + $5 + 4 - 7 + 3 = 5$ aboard at the end. The highest count was $9$, after the first stop, so the limit of twelve was never reached. 
      + A collection with nothing in it adds nothing to a union, so the count of the combined collection is the original count. The rule $a + 0 = a$ is that fact in symbols.
    ]

    #solution([2.2])[
      + $(38 + 62) + (17 + 83) = 100 + 100 = 200$; commutativity reorders, associativity brackets.
      + $d$ is commutative because its description mentions no order. Also $d(d(1, 2), 3) = d(1, 3) = 2$ and $d(1, d(2, 3)) = d(1, 1) = 0$, so $d$ is not associative. The two properties are independent, and neither transfers automatically from one operation to another.
      + The reasoning is correct: $38$ is re-described as $30 + 8$, and associativity permits regrouping. It helps a little, since $47 + 30 = 77$ and $77 + 8 = 85$.
    ]
    
    #solution([2.3])[
      + Twelve eggs, seven used, five left; twelve books against seven, five more; seven and five more make twelve.
      + They are equal, both $401$: subtracting one less from a number one less leaves the same remainder, since both numbers have been reduced by one.
      + The learner subtracted the smaller digit from the larger in each column: $7 - 3 = 4$ in the units and $4 - 1 = 3$ in the tens, giving $34$. That is impossible on two counts: $43 - 17$ must be less than $43 - 10 = 33$, and $34 + 17 = 51$ is not $43$. The correct value is $26$.
    ]

    #solution([2.4])[
      + $6$, $13$ and $7$.
      + $49 + 25 = 74$, not $64$, so the answer is wrong; the correct value is $39$, since $39 + 25 = 64$.
      + In the first, seven was added to the blank, and subtraction undoes addition. In the second, four was subtracted from the blank, and addition undoes subtraction.
    ]
    
    #solution([2.5])[
      + $478 + 265 = 743$. The units column gave $8 + 5 = 13$, so $3$ was written and one ten carried into the tens column, where $7 + 6 + 1 = 14$ produced a second carry.
      + $903 - 458 = 445$. The units column needs $3 - 8$ and the tens column is empty, so one hundred becomes ten tens and one of them becomes ten units, giving $903 = 8 times 100 + 9 times 10 + 13$. Then $13 - 8 = 5$, $9 - 5 = 4$, $8 - 4 = 4$. 
      + $249 + 99 = 348$ by adding $100$ and taking $1$ back; $500 - 298 = 202$ by taking $300$ and giving $2$ back; $76 + 38 = 114$ by adding $40$ and taking $2$ back.
    ]
  
      #solution([3.1])[
      + $12 times 15 = 180$ spaces, the twelve counting the groups since a row is a group of fifteen; fifteen rows of twelve hold the same number, by commutativity, because both readings count the same rectangular array. 
      + The enlargement multiplies the width by $3$, giving $45$ cm; areas are multiplied by $3 times 3 = 9$, since scaling both sides by three fills nine copies of the original rectangle. 
      + $1 times 48$, $2 times 24$, $3 times 16$, $4 times 12$, $6 times 8$: ten factors. And $1 | n$ for every $n$ because $n = 1 times n$, while $0 | n$ would need $0 times q = n$ with $n >= 1$, which no $q$ supplies since $0 times q = 0$.
    ]
  
    #solution([3.2])[
      + $8 times 23 times 125 = 23 times (8 times 125) = 23 times 1000 = 23000$: commutativity brings $8$ and $125$ together, associativity moves the bracket.
      + The block of cubes has $2 times 3$ columns of $4$ layers, or $2$ slabs each of $3 times 4$; the cubes have not moved, so the two counts agree. The general argument is the same sentence with $a$, $b$, $c$ in place of the numbers, and that is what makes it a proof rather than an example.
      + The second term was not multiplied: the rectangle was cut in two and one piece only was counted. Correctly $5 times 34 = 170$; the wrong answer $154$ differs by $16$, the part $5 times 4 = 20$ of the second piece left out, less the $4$ that was added in its place.
    ]
  
    #solution([3.3])[
      + The dividend is $96$, the divisor $12$, the quotient $8$, and the packing is confirmed by $12 times 8 = 96$.
      + $250 = 52 times 4 + 42$ with $42 < 52$, so four coaches are filled and forty-two pupils remain; five coaches are needed. The remainder does not answer the question because the pupils it counts still have to travel, and a coach holds all fifty-two or none.
      + $0 div 7 = 0$ because $7 times 0 = 0$, the definition being satisfied exactly once. $7 div 0$ would require $0 times c = 7$, and $0 times c = 0$ for every $c$; no candidate exists, so the expression names nothing.
    ]
  
    #solution([3.4])[
      + $8 times square = 72$ gives $square = 9$; $square times 6 = 54$ gives $square = 9$; $84 div square = 7$ puts the unknown in the divisor, so ask how many sevens make eighty-four: $square = 12$.
      + $47 times 38 = 1786$, so the first claim stands. For the second, $65 times 24 + 13 = 1573$ and $13 < 24$, so both conditions of the division theorem hold and the check is conclusive.
      + Cancelling a common factor is dividing both sides by it, and dividing by zero has no value: the step would license $9 times 0 = 12 times 0$ to be divided by $0$. The earlier result that forbids it is $0 times c = 0$ for every $c$, derived in 3.2 from the distributive law and the identity, and used again in 3.4.
    ]
  
    #solution([3.5])[
      + $368 times 47 = 17296$. The six area products are $300 times 40 = 12000$, $300 times 7 = 2100$, $60 times 40 = 2400$, $60 times 7 = 420$, $8 times 40 = 320$ and $8 times 7 = 56$. The column method needs two rows because the multiplier has two digits, so it forms two partial products, $368 times 7$ and $368 times 40$; each row is a sum of three area cells.
      + $4218 = 42 times 100 + 18$. The first two digits form exactly one divisor, so the first quotient digit is $1$; then one is smaller than $42$ and eighteen is smaller than $42$, so the next two digits are $0$. Omitting them would give the quotient $1$, which fails the check. (c) $8624 = 37 times 233 + 3$ with $3 < 37$. Had the remainder come out as $40$, the check would have shown $40 >= 37$: another complete group of thirty-seven was available, so the quotient was too small by one, and the true 
    ]
  
    #solution([4.1])[
      + $sqrt(84)$ lies between $9$ and $10$, so tests run from $1$ to $9$; the divisors found are $1, 2, 3, 4, 6, 7$ with partners $84, 42, 28, 21, 14, 12$. Twelve divisors in all.
      + $13 | 0$ is true; $0 | 13$ is false; $1 | 1$ is true; $5 | 1$ is false, since $5 q = 1$ has no natural solution; and a sum of two multiples of $8$ is a multiple of $8$ by the sum property.
      + Every divisor of $24$, namely $1, 2, 3, 4, 6, 8, 12$ and $24$, by transitivity.
    ]

    #solution([4.2])[
      + $87 = 3 times 29$ and $91 = 7 times 13$ are composite; $89$ and $101$ are prime. For $87$ the digit sum is $15$; for $89$, $sqrt(89) < 10$ and $2, 3, 5, 7$ all fail; for $91$, $7$ succeeds; for $101$, $sqrt(101) < 11$ and $2, 3, 5, 7$ fail.
      + $90 = 9 times 10$ gives $3 times 3 times 2 times 5$ and $90 = 6 times 15$ gives $2 times 3 times 3 times 5$; both read $2 times 3^2 times 5$.
      + A prime is meant to be a building block, and $1$ builds nothing: admitting it would allow any number of extra ones in every factorisation.
      + Every divisor is $2^i$ with $0 <= i <= 10$, giving $11$ divisors.
    ]
  
    #solution([4.3])[
      + For $4716$: divisible by $2$ (even), by $3$ and by $9$ (digit sum $18$), by $4$ (last two digits $16$), and by $6$ (since $2$ and $3$ share no prime); not by $5$ or $10$. For $4715$: divisible by $5$ only.
      + Because $10^k - 1$ is a multiple of $9$ for every $k$, every digit contributes to the remainder modulo $9$; but $10$ is itself a multiple of $2$, so only the last digit does.
      + $x = 7$, as computed in 4C.
      + $1246$ is even, but its digit sum is $13$, so $3$ does not divide it and hence neither does $6$; the overlooked condition was divisibility by $3$.
    ]

    #solution([4.4])[
      + $168 = 2^3 times 3 times 7$ and $180 = 2^2 times 3^2 times 5$, so the gcd is $2^2 times 3 = 12$ and the lcm is $2^3 times 3^2 times 5 times 7 = 2520$; and $12 times 2520 = 168 times 180$.
      + $2431 = 2 times 935 + 561$, $935 = 1 times 561 + 374$, $561 = 1 times 374 + 187$, $374 = 2 times 187 + 0$, so the gcd is $187$.
      + $"lcm"(12, 18) = 36$ minutes, so they next ring together at half past twelve.
      + $"gcd"(90, 126) = 18$ cm, $5$ by $7$ squares, $35$ in all; the question required the gcd.
    ]
  
    #solution([4.5])[
      + $271 = 8 times 33 + 7$; $1000 = 13 times 76 + 12$.
      + $2^3 = 8$ leaves remainder $1$ on division by $7$, so the remainders cycle with period $3$; and $100 = 3 times 33 + 1$, so $2^100$ leaves remainder $2$.
      + $100 = 12 times 8 + 4$, so the clock shows $12$.
      + An answer wrong by $9$ has the same digit sum as the right one, so it passes; the check detects only errors that change the remainder modulo $9$.
    ]

    // Section 5
    #solution([5.1])[
      + The readings are $-3$ cm and $+5$ cm. The rise is $5-(-3)=8$ cm.
      + The new zero is lower, so each reading increases by two. The readings become $-1$ cm and $+7$ cm. Their difference is still $7-(-1)=8$ cm.
      + The same level lies $4+2=6$ cm above the new zero. The threshold is $+6$ cm.
    ]

    #solution([5.2])[
      + Reflecting $-3$ gives $3$, so $-9 < -2 < 0 < 3 < 6$.
      + The list becomes $9,2,0,-3,-6$, in decreasing order. Reflection swaps left and right.
      + The candidates are $-3,-2,-1,0,1,2$. Only $-3$ has its opposite outside the range, leaving $-2,-1,0,1,2$.
    ]

    #solution([5.3])[
      + The displacements are $4-(-7)=11$ and $-2-4=-6$.
      + The distance is $11+6=17$ units. The displacement is $11+(-6)=5$ units, also $-2-(-7)=5$. The six units retraced count in both directions for distance and cancel for displacement.
      + Move nine units each way from the endpoint. The possible starts are $-2-9=-11$ and $-2+9=7$.
    ]

    #solution([5.4])[
      + The results are $-5,-23,-5,23$. The checks are $-5+(-9)=-14$ and $23+(-14)=9$.
      + Removing the debit gives $-26-(-40)=14$. Removing the credit gives $14-12=2$. The corrected balance is CHF 2. Restoring the two entries gives $2-40+12=-26$.
      + The calculation $-14-(-9)=-5$ is a counterexample. Subtracting a negative number always increases the starting number, which can still remain below zero.
    ]

    #solution([5.5])[
      + Distribute in $0=(-6) times (8+(-8))=-48+(-6) times (-8)$. The only number that cancels $-48$ is $48$.
      + At 9 am the time relative to noon is $-3$ hours. The reading was $-4+(-3) times (-3)=-4+9=5$ °C. At 5 pm it is $-4+5 times (-3)=-19$ °C.
      + The proposed quotient gives $(-7) times (-12)=84$, the wrong sign. The quotient is $12$ since $(-7) times 12=-84$.
      + The factor pairs of $15$ are $1,15$ and $3,5$. Both signs work for each divisor, so $k$ can be $-15,-5,-3,-1,1,3,5,15$. Every possible magnitude occurs in a factor pair, and zero is excluded.
    ]

    // Section 6
    #solution([6.1])[
      + The expression $(5 times 12)-8$ ends with subtraction.
      + Removing eight screws from one tray leaves four in it. Hence $4 times 12+4=48+4=52$.
      + Write $5 times 12-8=60-8=52$. The original first equality claimed $60=52$.
    ]

    #solution([6.2])[
      + First $72 div 6=12$, then $12 times 2=24$. The remaining calculation gives $24-5+3=19+3=22$.
      + Grouping the factors gives $72 div (6 times 2)-5+3=6-5+3=4$.
      + The inner difference is $3$, so the divisor is $8-3=5$. The result is $12-4=8$. Without the inner parentheses the divisor would be $8-5-2=1$.
    ]

    #solution([6.3])[
      + Commutativity swaps $17$ and $4$. Associativity groups $25 times 4$, giving $100 times 17=1700$.
      + The left side gives $40-9=31$. The right gives $28-3=25$. On the left the amount removed is three smaller than twelve. On the right three more are removed.
      + Undo the subtraction to get $-3+9=6$, then halve to get $3$. Check $2 times 3-9=-3$.
      + The additive identity is $0$ and the multiplicative identity is $1$, since $a+0=a$ and $a times 1=a$.
    ]

    #solution([6.4])[
      + Swap the second pair of factors. Combining the products gives $37 times (48+52)=3700$.
      + Group the signed addends to get $(84+16)+((-37)+(-13))=100-50=50$.
      + Distributing on the left gives $4 times n+12-n$. Removing one copy of $n$ leaves $3 times n+12$. Distributing on the right gives that same expression for every integer.
    ]

    #solution([6.5])[
      + The estimate is $50 times 200=10 000$. Both positive factors are below $60$ and $200$ respectively, giving a strict upper bound of $12 000$.
      + The note is close to the estimate, but the order is $52 times 200-52 times 3=10 400-156=10 244$.
      + The difference is $20$ pencils. Adding back gives $10 224+20=10 244$.
      + From $10 224$ pencils, $400$ packs use $10 000$. Eight more use $200$, leaving $24$. Thus $408 times 25+24=10 224$. The remainder is smaller than $25$, so no further pack can be filled.
    ]
  ]
]
