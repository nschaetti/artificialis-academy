#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[Write $m=10k$ with $k in ZZ$. Then $m=2(5k)$, where $5k$ is an integer. This proves evenness. The expression is $5k$. No step restricts the sign of $k$, so negative multiples are included.]
    ]

    #block(breakable: false)[
      #solution([1.2])[The number 9 fails the hypothesis because it is not divisible by 6. Take $54=6 times 9$. Since $54=4 times 13+2$, it satisfies the hypothesis and fails the conclusion.]
    ]

    #block(breakable: false)[
      #solution([1.3])[The definition gives $a=2r$ and $b=2s$ for integers $r,s$. Then $a+b=2(r+s)$ by distributivity. Since $r+s$ is an integer, the sum is even. This last assertion is a consequence of the definition and arithmetic.]
    ]

    #block(breakable: false)[
      #solution([1.4])[The outer terms sum to $2m$, so the mean is $(2m+m)/3=m$. For example, the mean of $-8,-7,-6$ is $-7$.]
    ]

    #block(breakable: false)[
      #solution([1.5])[For all integers $a,b$, assume $a=5r$ and $b=5s$ for integers $r,s$. The goal is $a-b=5t$ for some integer $t$. Here $t=r-s$ works since $a-b=5(r-s)$.]
    ]

    #block(breakable: false)[
      #solution([1.6])[The first is $forall x in ZZ, exists y in ZZ, x+y=0$. Choose $y=-x$. The second is $exists y in ZZ, forall x in ZZ, x+y=0$. Taking $x=0$ forces $y=0$, which then fails for $x=1$.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([1.7])[For integers take $x=2$. The required value $1/2$ is not an integer. In $QQ$, every non-zero $x$ has a rational reciprocal $y=1/x$, and $x y=1$.]
    ]

    #block(breakable: false)[
      #solution([1.8])[For instance $4=3+1$ is even. We must know that the part before the 1 is even. Here $4k^2+4k=2(2k^2+2k)$ with an integer in parentheses, which supplies the missing fact.]
    ]

    #block(breakable: false)[
      #solution([1.9])[If $a^2=b^2$, then $(a-b)(a+b)=0$, giving $a=b$ or $a=-b$. Conversely, if $a=b$ their squares agree. If $a=-b$, then $a^2=(-b)^2=b^2$. Both alternatives give the required equality.]
    ]

    #block(breakable: false)[
      #solution([1.10])[Both full strips include the corner. Subtract one copy, giving $2(n+1)-1=2n+1$. Subtracting areas gives $(n+1)^2-n^2=n^2+2n+1-n^2=2n+1$.]
    ]

    #block(breakable: false)[
      #solution([1.11])[They prove the claim for every integer from 0 to 7 inclusive. They leave open whether every non-negative integer gives a prime. At $n=40$ the output is $41^2$, which refutes the stronger claim.]
    ]

    #block(breakable: false)[
      #solution([1.12])[The parity argument works for negative integers too. If $c=2s+1$, then $n(n+1)+c=2(r+s)+1$ is odd. Conversely, taking $n=0$ shows that the expression equals $c$, so the requirement forces $c$ to be odd.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 2]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([2.1])[By the example, $n^2-1=4(k^2+k)$. Adding 4 gives $n^2+3=4(k^2+k+1)$. The required integer is $t=k^2+k+1$.]
    ]

    #block(breakable: false)[
      #solution([2.2])[Look for $a+b$ in the difference of squares. By hypothesis $a+b=5s$ for an integer $s$. Then $a^2-b^2=(a-b)5s=5((a-b)s)$, with integer multiplier $(a-b)s$. The sum supplies the factor of 5.]
    ]

    #block(breakable: false)[
      #solution([2.3])[Write $a=2r+1$, $b=2s+1$ with $r,s in ZZ$. Then $a b=2(2r s+r+s)+1$ is odd. For an odd integer $c$, the result applied to the odd integers $a b$ and $c$ shows that $(a b)c$ is odd.]
    ]

    #block(breakable: false)[
      #solution([2.4])[We have $8 times 22-5 times 35=1$. Any common divisor divides this integer linear combination, hence divides 1.]
    ]

    #block(breakable: false)[
      #solution([2.5])[Replace $b$ by $-b$ in the expansion to get $(a-b)^2=a^2-2a b+b^2$. Adding cancels $2a b$ with $-2a b$ and gives $2a^2+2b^2$. The expansions hold for all reals, including negative $b$.]
    ]

    #block(breakable: false)[
      #solution([2.6])[Subtracting 2 gives $x^2+6x+9=(x+3)^2>=0$. At $x=-3$ the expression is exactly 2. Any larger proposed lower bound fails at that input.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([2.7])[Subtract 2 and use the common denominator $a b$ to obtain $(a-b)^2 slash (a b)$. Since $a b>0$, the quotient is non-negative. Equality holds exactly when $a=b$.]
    ]

    #block(breakable: false)[
      #solution([2.8])[Let $x in A inter C$. Then $x in A$ and $x in C$, so the hypotheses give $x in B$ and $x in D$. Hence $x in B inter D$. If the starting set is empty, there is no element that could violate the inclusion, so it still holds.]
    ]

    #block(breakable: false)[
      #solution([2.9])[From the left, $x in A$, $x in B$ and $x in.not C$. The last two give $x in B without C$, hence membership on the right. Conversely the right gives $x in A$ and $x in B without C$. Thus $x in A inter B$ and $x in.not C$, giving the left side.]
    ]

    #block(breakable: false)[
      #solution([2.10])[Take $u=2$ and $v=-2$. Both give 5 although $u!=v$. Equality of absolute values still follows, but without the sign restriction we cannot infer equality of the inputs.]
    ]

    #block(breakable: false)[
      #solution([2.11])[For $y>=1$ the same calculation gives $h(g(y))=y$, so $h$ is surjective. But $g(h(-2))=g(5)=2$, which differs from $-2$. A selected preimage need not recover the original input when several inputs share an output.]
    ]

    #block(breakable: false)[
      #solution([2.12])[The difference is $(u-v) slash ((v+1)(u+1))$. The numerator is negative and both denominator factors are positive. Thus $h(v)<h(u)$ for every allowed pair, which proves strict decrease.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 3]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([3.1])[Use $x<0$ and $x>=0$, or use $x<0$, $x=0$ and $x>0$. The three-way split isolates zero, so division is available in each of the other two cases and its sign is known.]
    ]

    #block(breakable: false)[
      #solution([3.2])[A multiple $4k$ equals $2(2k)$ and a multiple $6k$ equals $2(3k)$, with integer multipliers. The premise covers both possibilities. The number 12 satisfies both, so either argument proves it even.]
    ]

    #block(breakable: false)[
      #solution([3.3])[We have $1234567=4 times 308641+3$. The remainder excludes a square. The number 5 leaves remainder 1 but lies strictly between $2^2$ and $3^2$, so the test cannot certify a square.]
    ]

    #block(breakable: false)[
      #solution([3.4])[Changing $b$ to $-b$ leaves us in the same parity row, so the sum column is unchanged. Alternatively $(a+b)-(a-b)=2b$. Adding an even integer preserves parity, so the two expressions have the same parity.]
    ]

    #block(breakable: false)[
      #solution([3.5])[For $x<0$, $|x|=-x$. For $x>=0$, $|x|=x>=-x$, with equality only at zero in this case. Altogether equality holds for $x<=0$. At zero, $x$, $-x$ and $|x|$ all coincide.]
    ]

    #block(breakable: false)[
      #solution([3.6])[Any real value works at zero because $0 times s(0)=0$. For instance $s(0)=1$ also works. With the original choice, $s(0)^2=0$, so the proposed square identity holds only away from zero.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([3.7])[The first formula gives $x=0$, valid since $0<1$. The middle gives the constant 3. The last gives $x=5$, valid since $5>=4$. The solution set is $\{0,5\}$. Between the stops the two distances always add to their separation.]
    ]

    #block(breakable: false)[
      #solution([3.8])[Reversing the pair changes the sign of its difference. A table of unordered products cannot establish this claim. In fact $1-3=-2$, so the claim is false.]
    ]

    #block(breakable: false)[
      #solution([3.9])[The student must justify that replacing $n$ by its remainder $r$ leaves the last digit of the square unchanged. The expansion above proves this. The last digit 8 excludes 2028. The digit 9 is allowed, so this test alone cannot rule out 2029.]
    ]

    #block(breakable: false)[
      #solution([3.10])[Factor $n^3-n=n(n-1)(n+1)$. Reorder the factors as $(n-1)n(n+1)$. They are consecutive integers starting at $n-1$, so the example applies.]
    ]

    #block(breakable: false)[
      #solution([3.11])[Exchanging the inputs reverses the sign of $a-b$ while leaving $|a-b|$ unchanged. For $a=1,b=3$ the two sides are $-2$ and 2. The equality holds exactly when $a>=b$.]
    ]

    #block(breakable: false)[
      #solution([3.12])[The first application gives $|a|<=|a-b|+|b|$, so $|a|-|b|<=|a-b|$. Exchanging the letters gives $|b|-|a|<=|b-a|=|a-b|$. Both a number and its negative are bounded above by $|a-b|$, so its absolute value is too.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 4]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([4.1])[The contrapositive is $x^2<=9 ==> x<=3$. At $-4$ its hypothesis is false, so this input cannot refute it. The converse is $x^2>9 ==> x>3$. At $-4$ the hypothesis holds and the conclusion fails.]
    ]

    #block(breakable: false)[
      #solution([4.2])[The negation is $exists x in RR, forall m in ZZ, m<=x$. We would need a single real upper bound for all integers. One unsuccessful choice of $m$ leaves the other integers untested.]
    ]

    #block(breakable: false)[
      #solution([4.3])[At least one factor is even. Write an even factor as $2k$ and the other as $m$. Then $a b=2(k m)$ is even, proving the contrapositive. We did not need both factors to be even.]
    ]

    #block(breakable: false)[
      #solution([4.4])[The squares of 1, 2 and 3 leave remainders 1, 0 and 1 on division by 4. The middle case breaks the proposed argument. Indeed $4 ∣ 2^2$ but 4 does not divide 2, so the statement is false.]
    ]

    #block(breakable: false)[
      #solution([4.5])[Suppose $s$ is the smallest positive real number. Then $s/2$ is real and $0<s/2<s$, contradicting minimality. For an integer $s$, the number $s/2$ need not be an integer. In particular, dividing 1 by 2 leaves the domain.]
    ]

    #block(breakable: false)[
      #solution([4.6])[If the conclusion fails, $a<=5$ and $b<=5$. Adding gives $a+b<=10$, contradicting the hypothesis. Assuming only one bound would still allow the other number to be arbitrarily large.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([4.7])[It has shown that the fraction can be reduced. For example $6/4$ has two even entries and represents the rational number $3/2$. Choose $a/b$ in lowest terms at the start so that a common factor of 2 contradicts the choice.]
    ]

    #block(breakable: false)[
      #solution([4.8])[Since $14=4 times 3+2$, adding 14 changes a remainder of 0 or 1 into 2 or 3. Neither can occur for $a^2$. The even difference 8 is possible since $3^2-1^2=8$.]
    ]

    #block(breakable: false)[
      #solution([4.9])[The product is 30030 and $N=30031=59 times 509$. Neither factor is on the list. In particular 59 is prime, as testing 2, 3, 5 and 7 shows. The proof requires a prime divisor outside the list. The number $N$ itself may be composite.]
    ]

    #block(breakable: false)[
      #solution([4.10])[A non-degenerate triangle must satisfy the strict triangle inequality, so $11<4+7$ would be required. This is false. On a line a point 4 cm from one endpoint and 7 cm from the other can split an 11 cm segment, but the three points are collinear.]
    ]

    #block(breakable: false)[
      #solution([4.11])[A direct proof suffices. Write $a=2k$ for an integer $k$. Then $a b=2(k b)$ is even. Assuming that $a b$ is odd would create a contradiction at the end but would play no part in the calculation.]
    ]

    #block(breakable: false)[
      #solution([4.12])[The claim about the decimal expansion needs justification. Even if established, non-termination alone is compatible with rationality. For example, $1/3=0.333 dots$. The parity argument in Example 4.7 avoids both gaps.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 5]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([5.1])[Both $5$ and $-5$ are integers, and each has square 25. Either one suffices for existence. Together they also show that the integer need not be unique.]
    ]

    #block(breakable: false)[
      #solution([5.2])[The calculation still proves existence. We must also show that every natural number whose double is ten equals 5. The calculation for 5 alone does not address other candidates.]
    ]

    #block(breakable: false)[
      #solution([5.3])[At $k=-3$ the proposal gives $-6$, which is too small. Take $2(|k|+1)$. It is twice an integer and is greater than $|k|$, hence greater than $k$.]
    ]

    #block(breakable: false)[
      #solution([5.4])[For 20, one pair $(4,5)$ suffices. For 22 the complete list up to order is $(1,22),(2,11)$. Both need a face greater than 6, so 22 is impossible.]
    ]

    #block(breakable: false)[
      #solution([5.5])[The distance between the fixed points is at most $4+7=11$, excluding 12. At 11 the rods lie along one straight segment, so there is no triangle of positive area.]
    ]

    #block(breakable: false)[
      #solution([5.6])[The chain $2u=11=2v$ would still imply $u=v$. This proves at most one solution. Example 5.3 rules out existence, so there are zero solutions.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([5.7])[The origin has distance 2 from each endpoint. The point $(0,1)$ has distance $sqrt(5)$ from each. Both are allowed in the plane, so existence survives and uniqueness fails.]
    ]

    #block(breakable: false)[
      #solution([5.8])[In the reverse direction, after constructing $k$, let $u$ be any solution. Then $2u=m=2k$, so $u=k$. In the forward direction a unique solution is in particular a solution, which already implies evenness.]
    ]

    #block(breakable: false)[
      #solution([5.9])[The calculation proves the forward implication for any integer $k$. The reverse fails at $n=2$, since 4 divides $2^2$ but does not divide 2.]
    ]

    #block(breakable: false)[
      #solution([5.10])[If $A union B=B$, every member of $A$ belongs to the union and hence to $B$. Conversely, if $A subset.eq B$, every member of the union belongs to $B$. The inclusion $B subset.eq A union B$ always holds, giving equality.]
    ]

    #block(breakable: false)[
      #solution([5.11])[There is an integer $m$ such that every integer $n$ satisfies $3n!=m$. Take $m=1$. Every $3n$ has remainder 0 on division by 3, whereas 1 has remainder 1. Two trials alone leave other integers unchecked.]
    ]

    #block(breakable: false)[
      #solution([5.12])[Take $x=1$. Every positive integer is at least 1, so none is smaller. The proposed repair gives $1/2$, which is outside the domain.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 6]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([6.1])[At each of 1, 2, 3 and 4 one factor vanishes. At 5 the rule predicts $25+24=49$, whereas adding 9 tiles to 16 gives 25.]
    ]

    #block(breakable: false)[
      #solution([6.2])[It reaches $0,2,4,dots$. Adding $P(1)$ starts a second chain through $1,3,5,dots$. Together these cover every non-negative integer.]
    ]

    #block(breakable: false)[
      #solution([6.3])[The rule gives $0+s(2)=s(0+2)$. The hypothesis $0+2=2$ gives $s(0+2)=s(2)$. Together they give $0+3=3$.]
    ]

    #block(breakable: false)[
      #solution([6.4])[At 1 both sides equal 2. Assuming the formula at $k>=1$, add $2(k+1)$ to get $k(k+1)+2(k+1)=(k+1)(k+2)$. This completes induction and agrees with twice $(n(n+1))/2$.]
    ]

    #block(breakable: false)[
      #solution([6.5])[The term $2k-1$ is the last border already included. At $k=3$ it adds 5 again, giving 14. The new border has $4+3=7$ tiles, giving 16.]
    ]

    #block(breakable: false)[
      #solution([6.6])[At zero, both sides equal $r-1$. From the identity at $k$, the new left side is $r^(k+1)-1+(r-1)r^(k+1)=r^(k+2)-1$. For $r=1$ we get only $0=0$. The sum has $n+1$ ones, hence equals $n+1$.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([6.7])[Start at 5 since $32>25$. If $2^k>k^2$ with $k>=5$, then $2^(k+1)>2k^2>=(k+1)^2$ by the same comparison. Equality at 4 excludes all smaller starts.]
    ]

    #block(breakable: false)[
      #solution([6.8])[At zero, $6^0-1=0$. Assuming $6^k-1=5q$ at $k>=0$, we get $6^(k+1)-1=6(6^k-1)+5=5(6q+1)$. The new quotient is $6q+1$, an integer.]
    ]

    #block(breakable: false)[
      #solution([6.9])[Writing $b_n=4 times 2^n-1$ gives $2b_n+1=4 times 2^(n+1)-1=b_(n+1)$. But $b_0=3$, whereas $a_0=2$. The initial condition distinguishes the two sequences.]
    ]

    #block(breakable: false)[
      #solution([6.10])[We have $x_(n+1)-x_n=(6-x_n)/2>0$. With only $x_n<=6$, we could conclude only that the difference is non-negative. Equality would be possible at 6.]
    ]

    #block(breakable: false)[
      #solution([6.11])[Use $P(7)$ and $P(12)$, giving $7 times 2 times 2 times 3$. In the second split, 1 is below the starting index and 84 is the very case still to be proved.]
    ]

    #block(breakable: false)[
      #solution([6.12])[A straight first break gives areas 2 and 4, or 3 and 3. No single square can be removed. Directly, we start with one piece and each break adds one. Ending with $n$ pieces therefore takes $n-1$ breaks.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 7]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([7.1])[At 0 the output 41 requires $q=20$. At 1 the output 43 requires $q=21$. The correct order is “for every integer $n>=0$ there exists an integer $q$ with $f(n)=2q+1$”.]
    ]

    #block(breakable: false)[
      #solution([7.2])[At $n=0$ the output is $c$, so $c$ must be odd. Conversely, $n(n+1)$ is even, so adding an odd $c$ always gives an odd output. Thus oddness of $c$ is necessary and sufficient.]
    ]

    #block(breakable: false)[
      #solution([7.3])[At 1 we get $t=0$, an integer but not positive. At 8 we get $t=7/2$, positive but not an integer. Allowing consecutive non-negative integers admits $1=1^2-0^2$.]
    ]

    #block(breakable: false)[
      #solution([7.4])[Suppose $t,t+1$ is another such pair. Then $2t+1=(t+1)^2-t^2=m=2k+1$. Subtracting 1 and dividing by 2 gives $t=k$, so both entries agree.]
    ]

    #block(breakable: false)[
      #solution([7.5])[Taking square roots gives $|x|=|y|$. For instance $-2$ and 2 disprove the proposed conclusion. If both numbers are non-negative, their absolute values equal the numbers themselves and the conclusion follows.]
    ]

    #block(breakable: false)[
      #solution([7.6])[Each odd term is twice its index minus 1, so $O_n=2T_n-n=n(n+1)-n=n^2$ by Example 6.4. We can omit the base case and inductive step already proved there.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([7.7])[The width is $(k+1)-k=1$. The length is $(k+1)+k=2k+1$. Thus the new border has area $2k+1$, exactly the next odd number of unit tiles.]
    ]

    #block(breakable: false)[
      #solution([7.8])[Adding 2 always works. Tripling fails at $-1$ because $-3<-1$. But a greatest odd integer would be at least 1 since 1 is odd. It would therefore be positive and the contradiction still works.]
    ]

    #block(breakable: false)[
      #solution([7.9])[Every odd integer greater than 1 works by Example 7.4, and $1=1^2-0^2$. Example 7.9 covers exactly the positive multiples of 4 among even targets. The excluded numbers are precisely $4k+2$ for integers $k>=0$.]
    ]

    #block(breakable: false)[
      #solution([7.10])[Two numbers at least 2 with sum 4 must both equal 2. Hence distinct inputs cannot agree in output. On $x>1$, the distinct inputs $3/2$ and $5/2$ sum to 4 and do agree.]
    ]

    #block(breakable: false)[
      #solution([7.11])[Choosing officers first gives $n(n-1)2^(n-2)$. Choosing the committee first gives $sum_(k=2)^n k(k-1) binom(n,k)$. The counts are equal. Swapping officers changes who holds each post, so we count ordered pairs.]
    ]

    #block(breakable: false)[
      #solution([7.12])[Three diameters form six sectors. All pass through the centre, so the third chord meets the first two at one point. Its two crossings are not distinct. It adds two regions instead of three.]
    ]
  ]
]
