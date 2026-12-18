#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[It establishes the first since 18 is even and divisible by 3. The second fails at 3. For the third, any multiple $6k$ equals $3(2k)$ with $2k$ an integer. The calculation with 18 alone does not prove this general claim.]
    ]

    #block(breakable: false)[
      #solution([1.2])[The number 15 is odd, so it fails a hypothesis. The number 6 is even and divisible by 3 but is not divisible by 12.]
    ]

    #block(breakable: false)[
      #solution([1.3])[The definition is $4k$ with $k$ an integer. The lemma is that such numbers are even. The main result concerns their sum, using closure of even numbers under addition. The numerical conclusion about $28+44$ is a corollary.]
    ]

    #block(breakable: false)[
      #solution([1.4])[The claim is $forall q in QQ, exists m in ZZ, m>q$. The reversal is $exists m in ZZ, forall q in QQ, m>q$. Any proposed $m$ is itself rational, so $q=m$ defeats the strict inequality.]
    ]

    #block(breakable: false)[
      #solution([1.5])[For integers either $x<=0$, giving two non-positive factors, or $x>=1$, giving two non-negative factors. The product is non-negative in both cases. This covers $ZZ$ and $NN$. In $RR$, take $x=1/2$, whose square is $1/4$.]
    ]

    #block(breakable: false)[
      #solution([1.6])[The shared $k$ forces $a=b$. Use $a=2r+1$ and $b=2s+1$ with integer $r,s$. Then $a+b=2(r+s+1)$, twice an integer.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([1.7])[Take $n in ZZ$. Divisibility gives an integer $k$. Associativity gives the regrouping, and $2k$ is an integer, so the definition applies again. The converse fails at 4.]
    ]

    #block(breakable: false)[
      #solution([1.8])[It proves $x=3 ==> x^2=9$. The other root is $-3$. The corrected statement is $x^2=9$ if and only if $x=3$ or $x=-3$. Factoring $(x-3)(x+3)=0$ gives the alternatives. Squaring either value gives 9.]
    ]

    #block(breakable: false)[
      #solution([1.9])[The remainders for 2, 3, 5 and 7 are 1, 1, 2 and 6 respectively. Divisibility by 4, 6 or 8 would imply divisibility by 2, and by 9 would imply divisibility by 3. Since $sqrt(97)<10$, the bound rules out any factorisation into two larger-than-one integers.]
    ]

    #block(breakable: false)[
      #solution([1.10])[The outputs are 11, 13, 17, 23 and 31. At $n=10$, $g(10)=10 times 11+11=11^2$. Any one counterexample suffices, so there is no need to show it is the first.]
    ]

    #block(breakable: false)[
      #solution([1.11])[Orient the old rectangle with width $n+1$ and height $n$. Add a row of width $n+1$, then a column of the new height $n+1$. Only the column includes the new corner. The increase is $2(n+1)$, also $(n+1)(n+2)-n(n+1)$.]
    ]

    #block(breakable: false)[
      #solution([1.12])[Choose $n=c-1$, which is non-negative since $c>=2$. Then $(c-1)c+c=c^2$, a product of two integers greater than 1. This includes $c=2$, for which $n=1$ gives 4.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 2]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([2.1])[Write $n=2k+1$ with $k in ZZ$. There is an integer $r$ with $k(k+1)=2r$. Hence $n^2+7=4k(k+1)+8=8(r+1)$. The multiplier is an integer.]
    ]

    #block(breakable: false)[
      #solution([2.2])[Write the middle odd integer as $2k+1$. The neighbours are $2k-1$ and $2k+3$. Their sum with the middle term is $6k+3=3(2k+1)$, three times the middle integer.]
    ]

    #block(breakable: false)[
      #solution([2.3])[There exist integers $r,s$ with $b=a r$ and $c=b s$. Substitution gives $c=a(r s)$. Since $r s$ is an integer, $a$ divides $c$. The divisor is $a$.]
    ]

    #block(breakable: false)[
      #solution([2.4])[Take three times the first expression minus the second. This gives $3(2a+b)-(a-3b)=5a+6b$. Since 7 divides both expressions, it divides this integer linear combination.]
    ]

    #block(breakable: false)[
      #solution([2.5])[Expanding gives $a^2+2a b+b^2-(a^2-2a b+b^2)=4a b$. Alternatively factor the difference as $((a+b)-(a-b))((a+b)+(a-b))=(2b)(2a)=4a b$.]
    ]

    #block(breakable: false)[
      #solution([2.6])[The difference $16-x(8-x)=x^2-8x+16=(x-4)^2$ is non-negative. Thus $x(8-x)<=16$. Equality occurs exactly when $x-4=0$, so only $x=4$ works.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([2.7])[Take $x in C without B$. Then $x in C$ and $x in.not B$. Since every element of $A$ belongs to $B$, we have $x in.not A$. Hence $x in C without A$. Removing the larger set leaves fewer or the same elements.]
    ]

    #block(breakable: false)[
      #solution([2.8])[From the left, $x in A$ and $x in B inter C$, so $x in A inter B$ and $x in C$, giving the right side. From the right, $x in A inter B$ and $x in C$, so $x in A$ and $x in B inter C$, giving the left side.]
    ]

    #block(breakable: false)[
      #solution([2.9])[If $3u-5=3v-5$, then $3u=3v$, hence $u=v$. For $y in RR$ take $g(y)=(y+5)/3 in RR$. Then $f(g(y))=y+5-5=y$, proving surjectivity, and $g(f(x))=(3x-5+5)/3=x$. Thus $g$ is the inverse.]
    ]

    #block(breakable: false)[
      #solution([2.10])[Equal outputs still imply equal inputs by cancellation. The candidate $(y+5)/3$ need not lie in $ZZ$. For $y=0$ it is $5/3$, so zero has no integer preimage. Thus $g$ is injective but fails to be surjective.]
    ]

    #block(breakable: false)[
      #solution([2.11])[Let $-1<=u<v$. Then $p(v)-p(u)=(v-u)(v+u+2)$. The first factor is positive. The second equals $(v+1)+(u+1)$, with $v+1>0$ and $u+1>=0$. Hence $p(v)>p(u)$.]
    ]

    #block(breakable: false)[
      #solution([2.12])[Take $u,v in A$ with $h(u)=h(v)$. Then $g(f(u))=g(f(v))$. Since $f(u),f(v) in B$, injectivity of $g$ gives $f(u)=f(v)$. Injectivity of $f$ now gives $u=v$, proving the claim.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 3]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([3.1])[They are disjoint but omit 5. Replace the last case by $x>=5$ for a disjoint cover. Also changing the middle case to $2<=x<=5$ gives an exhaustive cover with overlap at 5.]
    ]

    #block(breakable: false)[
      #solution([3.2])[Let $x in A union B$. If $x in A$, the first inclusion gives $x in C$. If $x in B$, the second gives $x in C$. Membership in the union guarantees at least one case. Both arguments work on the intersection.]
    ]

    #block(breakable: false)[
      #solution([3.3])[Every integer has the form $2k$ or $2k+1$. For the first, $n^2+n=2(2k^2+k)$. For the second, $n^2+n=2(2k^2+3k+1)$. Each multiplier is an integer.]
    ]

    #block(breakable: false)[
      #solution([3.4])[Squaring preserves parity by Example 3.3. In the even–even and odd–odd cases the squares have even sum. In the even–odd and odd–even cases their sum is odd. The table of possibilities proves both directions.]
    ]

    #block(breakable: false)[
      #solution([3.5])[If $x>=2$, the expression inside is non-negative, so equality holds. If $x<2$, then $|x-2|=2-x>0>x-2$. Hence equality holds exactly for $x>=2$.]
    ]

    #block(breakable: false)[
      #solution([3.6])[For $x>=3/2$, $2x-3=x$ gives 3. For $x<3/2$, $3-2x=x$ gives 1. Both meet their case restrictions and give $|6-3|=3$ and $|2-3|=1$ respectively.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([3.7])[For $x< -1$ the sum is $1-2x>3$. For $-1<=x<=2$ it is $x+1+2-x=3$. For $x>2$ it is $2x-1>3$. The equality set is $[-1,2]$.]
    ]

    #block(breakable: false)[
      #solution([3.8])[In increasing order the triples are 123, 124, 125, 134, 135, 145, 234, 235, 245, 345, with digits denoting entries. Their sums are 6, 7, 8, 8, 9, 10, 9, 10, 11, 12. The products in order are 6, 8, 10, 12, 15, 20, 24, 30, 40, 60. Only the first triple gives equality. The ten distinct triples exhaust $binom(5,3)=10$ choices.]
    ]

    #block(breakable: false)[
      #solution([3.9])[Write $n=3q+r$ with $r=0,1,2$. Since $n^2=3(3q^2+2q r)+r^2$, only the remainder of $r^2$ matters. The remainders are 0, 1, 1. Since $302=3 times 100+2$, it cannot be a square.]
    ]

    #block(breakable: false)[
      #solution([3.10])[The example shows at least one multiple in every triple. Two distinct multiples of 3 differ by a non-zero multiple of 3, with magnitude at least 3. Two members of the triple differ by at most 2 in magnitude. Thus at most one qualifies.]
    ]

    #block(breakable: false)[
      #solution([3.11])[Both sides are unchanged on exchanging $a,b$, so assume $a>=b$. Then $|a-b|=a-b$, giving $(a+b-a+b)/2=b=min(a,b)$. This includes equality.]
    ]

    #block(breakable: false)[
      #solution([3.12])[Interchanging the inputs preserves both sides since $|y-x|=|x-y|$. Assume $|x|>=|y|$. If $x>=0$, then $-x<=y<=x$, so both $x+y$ and $x-y$ are non-negative and the sum is $2x$. If $x<0$, then $x<=y<=-x$, so both are non-positive and the sum is $-2x$. Each answer equals $2|x|$.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 4]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([4.1])[The converse says every multiple of 3 is divisible by 12, false at 3. The contrapositive says an integer not divisible by 3 cannot be divisible by 12, true since $12k=3(4k)$. The negation asserts some multiple of 12 fails divisibility by 3, which is false.]
    ]

    #block(breakable: false)[
      #solution([4.2])[The negation asserts a real $x$ such that every positive real $y$ satisfies $y<=x$. For any $x$, take $y=|x|+1$. It is positive and exceeds $x$, ruling out such a bound.]
    ]

    #block(breakable: false)[
      #solution([4.3])[Suppose $n$ is even. Then $n=2k$ for some integer $k$, so $n^2=2(2k^2)$ is even. This proves the contrapositive.]
    ]

    #block(breakable: false)[
      #solution([4.4])[Suppose the parities agree. If both are even their sum is $2r+2s=2(r+s)$. If both are odd the sum is $2(r+s+1)$. In either case the sum is even, as required.]
    ]

    #block(breakable: false)[
      #solution([4.5])[Suppose $r$ is the smallest such rational. Then $(r+2)/2$ is rational by closure under addition and division by 2. Since $r>2$, we have $2<(r+2)/2<r$, contradicting minimality.]
    ]

    #block(breakable: false)[
      #solution([4.6])[If neither is negative then $x>=0$ and $y>=0$, so $x+y>=0$, contradicting the hypothesis. Strict positivity omits the possibilities in which either input is zero.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([4.7])[Suppose $sqrt(3)=a/b$ in lowest terms with positive integers $a,b$. Then $a^2=3b^2$. Example 4.4 gives $3 ∣ a$, so write $a=3k$. Then $b^2=3k^2$. Applying the example again gives $3 ∣ b$. This contradicts lowest terms.]
    ]

    #block(breakable: false)[
      #solution([4.8])[Take $a=2$. Then 4 divides its square but not 2. The proposed implication fails. In fact $sqrt(4)=2=2/1$, so the assumption of rationality is true.]
    ]

    #block(breakable: false)[
      #solution([4.9])[Suppose a solution exists. Each square has remainder 0 or 1, so the sum has remainder 0, 1 or 2. The right side has remainder 3, an impossibility.]
    ]

    #block(breakable: false)[
      #solution([4.10])[Choose a prime divisor $q$ of $m!+1>1$. If $q<=m$, then $q$ also divides $m!$ and hence 1, impossible. Thus $q>m$. For $m=5$, $5!+1=121=11^2$ is composite.]
    ]

    #block(breakable: false)[
      #solution([4.11])[If all angles exceeded $60 degree$, their sum would exceed $180 degree$. If all were smaller, the sum would be below $180 degree$. Both contradict the angle sum. In an equilateral triangle every angle is $60 degree$.]
    ]

    #block(breakable: false)[
      #solution([4.12])[Adding fractions proves the converse, that two rational numbers have rational sum. Take $a=sqrt(2)$ and $b=-sqrt(2)$. Their sum is zero, yet $a$ is irrational by Example 4.7. This refutes the claim.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 5]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([5.1])[Take $-3$, whose square is 9. This proves existence. The only other candidates are $-2$ and $-1$, whose squares are 4 and 1. Neither works, so the witness is unique.]
    ]

    #block(breakable: false)[
      #solution([5.2])[Take $y=3x/2$. Both gaps equal $x/2>0$. A fixed positive $y$ fails when $x=y$, and a non-positive $y$ never exceeds a positive $x$.]
    ]

    #block(breakable: false)[
      #solution([5.3])[The left side is $2(3k+2)$, even for every integer $k$, whereas 15 is odd. The rational number $11/6$ works since $6(11/6)+4=15$.]
    ]

    #block(breakable: false)[
      #solution([5.4])[The two remaining lengths sum to $16-8=8$. They must sum to more than the longest side by the strict triangle inequality. No such triangle exists.]
    ]

    #block(breakable: false)[
      #solution([5.5])[Existence follows by taking $(b+2)/3$, since substitution gives $b+2-2=b$. For uniqueness, if $3u-2=3v-2=b$, then $3u=3v$, so $u=v$.]
    ]

    #block(breakable: false)[
      #solution([5.6])[Subtracting the equations gives $5(u-v)=0$, so at most one solution exists. Existence is missing and false. The only real candidate is $2/5$, which is not an integer.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([5.7])[If $n=2k+1$, then $n+1=2(k+1)$. Conversely, if $n+1=2r$, then $n=2(r-1)+1$ is odd. The reverse direction proves sufficiency.]
    ]

    #block(breakable: false)[
      #solution([5.8])[The reverse holds since $3^2=9$. The forward fails at $-3$. Since $(x-3)(x+3)=0$ exactly when one factor vanishes, $x^2=9 <=> (x=3 or x=-3)$.]
    ]

    #block(breakable: false)[
      #solution([5.9])[If the intersection is empty, a member of $A$ cannot belong to $B$, since it would belong to both. Conversely, if every member of $A$ lies outside $B$, no element belongs to both, so the intersection is empty.]
    ]

    #block(breakable: false)[
      #solution([5.10])[The negation says that for every real $x$ some positive real $y$ satisfies $y<=x$. This fails for $x=0$. Indeed 0 is a witness for the original statement.]
    ]

    #block(breakable: false)[
      #solution([5.11])[Take 2 and 3. Their product is 6, yet neither is divisible by 6. The converse is true. If one factor is $6k$ and the other is $r$, their product is $6(k r)$.]
    ]

    #block(breakable: false)[
      #solution([5.12])[Exactly when $a!=0$. If $a!=0$, dividing by $a$ forces $x=1$, which works. Conversely, if the solution is unique, $a$ cannot be zero since then both 0 and 1 would solve the equation.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 6]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([6.1])[At 1, $u_1=1=3-2$. The target is $u_(k+1)=3(k+1)-2$. Assuming $u_k=3k-2$ for $k>=1$, we get $u_(k+1)=3k-2+3=3(k+1)-2$. This proves the claim.]
    ]

    #block(breakable: false)[
      #solution([6.2])[The chain begins $2,5,8,11$. Add $P(3)$ and $P(4)$ to start the other two chains. Every integer from 2 onwards is 2, 3 or 4 plus a non-negative multiple of 3.]
    ]

    #block(breakable: false)[
      #solution([6.3])[At 1 both sides equal 2. Assume the identity at $k>=1$. Adding $3k+2$ gives $(3k^2+7k+4)/2=((k+1)(3k+4))/2$, as required at $k+1$.]
    ]

    #block(breakable: false)[
      #solution([6.4])[At zero, $(3-1)/2=1$. Assuming the formula at $k>=0$, add $3^(k+1)$. The new total is $(3 times 3^(k+1)-1)/2=(3^(k+2)-1)/2$, proving the step.]
    ]

    #block(breakable: false)[
      #solution([6.5])[At zero, $1=1$. Assuming $2^k>=k+1$, we get $2^(k+1)>=2k+2>=k+2$. The last difference is $k$, non-negative by the index condition.]
    ]

    #block(breakable: false)[
      #solution([6.6])[At zero the expression is 0. If $3^(2k)-1=8q$ for an integer $q$ at $k>=0$, then $3^(2(k+1))-1=9(8q+1)-1=8(9q+1)$, the required multiple.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([6.7])[At zero the formula gives $2-1=1$. Assume it at $k>=0$. Then $b_(k+1)=3(2 times 3^k-1)+2=2 times 3^(k+1)-1$, completing induction.]
    ]

    #block(breakable: false)[
      #solution([6.8])[Initially $0<1<4$. If $0<y_k<4$ at $k>=0$, then $0<8/3<y_(k+1)<12/3=4$. Hence the bounds hold by induction. Also $y_(n+1)-y_n=(8-2y_n)/3>0$.]
    ]

    #block(breakable: false)[
      #solution([6.9])[We have $0<=1$ and $1<=2$. Assume all bounds through $k>=1$. Then $f_(k+1)<=2^k+2^(k-1)<=2^(k+1)$. Both preceding indices are needed, so this step first applies to $f_2$.]
    ]

    #block(breakable: false)[
      #solution([6.10])[Use $4+4+4$, $4+4+5$, $4+5+5$ and $5+5+5$. Assume all cases from 12 through $k>=15$. Then $12<=k+1-4<=k$. Append a 4 to a representation of this earlier number to obtain $k+1$.]
    ]

    #block(breakable: false)[
      #solution([6.11])[For $k=1$ the two subgroups are disjoint singletons. No shared person connects their birthdays. The step from 1 to 2 fails, so the induction cannot start propagating.]
    ]

    #block(breakable: false)[
      #solution([6.12])[One stone scores 0. Assume the formula through $k>=1$. For $a+b=k+1$ both sizes lie between 1 and $k$. Doubling the total gives $2a b+a(a-1)+b(b-1)=(a+b)(a+b-1)$. Halving gives the required score.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 7]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([7.1])[At $n=0$ the output is $c$, so $c$ must be even. Conversely, $n$ and $n+3$ have opposite parity, hence $n(n+3)$ is even. Adding any even $c$ gives an even output.]
    ]

    #block(breakable: false)[
      #solution([7.2])[Given any integer $n$, choose $m=n+1$, an integer exceeding $n$. The reversed claim requires one integer $m$ exceeding every integer $n$. Taking $n=m$ refutes it, including the choice 100.]
    ]

    #block(breakable: false)[
      #solution([7.3])[Writing the triple as $k-1,k,k+1$ gives sum $3k$. Conversely, any multiple $3k$ is obtained from that triple. The sum fixes its middle term at one third of the sum, so the triple is unique.]
    ]

    #block(breakable: false)[
      #solution([7.4])[At $-3<-2$ the conclusion fails. Since $y^2-x^2=(y-x)(y+x)$ and $y-x>0$, strict increase holds exactly when $y+x>0$. Equality holds when $y+x=0$ and the order reverses for a negative sum.]
    ]

    #block(breakable: false)[
      #solution([7.5])[Take $A=\{1\}$, $B=\{2\}$ and $C=\{3\}$. The intersections are empty. With both equalities, any element in $C$ has the same membership in $A$ and $B$ by the intersections. Outside $C$ this follows from the unions. Hence $A=B$.]
    ]

    #block(breakable: false)[
      #solution([7.6])[Adding $2n+1$ and $2n+3$ to $n^2$ gives $(n+2)^2$. Starting at 1 reaches only odd indices. Check $1+3=4=2^2$ to start the even chain. The two chains cover all positive indices.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([7.7])[For $n=0,1,2$ the remainders are 0, 1, 4. If $n=2k$, then $4k^2$ has remainder 0 or 4 according as $k$ is even or odd. If $n=2k+1$, then $n^2=4k(k+1)+1$ has remainder 1 since $k(k+1)$ is even.]
    ]

    #block(breakable: false)[
      #solution([7.8])[For example, 2 and $1/2$ give $5/2$. For $u,v>0$, $h(u)-h(v)=(u-v)(u v-1)/(u v)$. For distinct inputs equality is equivalent to $u v=1$. Neither can equal 1, so one lies below 1 and the other above. Neither side contains both.]
    ]

    #block(breakable: false)[
      #solution([7.9])[With one element there is one of each. Fix an element and toggle its membership in each subset. This changes parity and repeating it restores the subset. Thus the subsets pair off, one of each parity. At zero only the empty subset remains, of even size.]
    ]

    #block(breakable: false)[
      #solution([7.10])[A pentagon has five diagonals. From each vertex exclude itself and both neighbours, leaving $n-3$ choices. Each diagonal has two ends, giving $(n(n-3))/2$. Alternatively, remove the $n$ sides from $binom(n,2)$ unordered pairs to get the same result.]
    ]

    #block(breakable: false)[
      #solution([7.11])[The terms $0,3,8,15$ suggest $(n+1)^2-1$. At zero this is 0. Adding $2n+3$ to the proposed term gives $(n+2)^2-1$, proving the step. Geometrically, the borders from side 2 through side $n+1$ fill the square except for its first tile.]
    ]

    #block(breakable: false)[
      #solution([7.12])[At $n=3$ there are six outcomes. Choose an unordered pair and any subset of the rest, giving $binom(n,2)2^(n-2)$. Equally, choose the group then its pair, giving $sum_(k=2)^n binom(n,k)binom(k,2)$. These are equal since each outcome fixes both the group and the pair.]
    ]
  ]
]
