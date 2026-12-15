#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3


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

