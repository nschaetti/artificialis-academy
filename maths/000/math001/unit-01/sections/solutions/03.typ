#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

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