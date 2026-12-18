#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[There are four inscriptions and one number. Dividing 3 by 4 gives 0.75, as does dividing 75 by 100. The trailing zero leaves the value unchanged. A fifth inscription is $6/8$.]
    ]

    #block(breakable: false)[
      #solution([1.2])[They are a function, the number 8, the point $(3,8)$ on the graph, and the singleton $\{8\}$. The last object has cardinality 1.]
    ]

    #block(breakable: false)[
      #solution([1.3])[One rule is $0<n<5$ for integer $n$. Another is $0<n<=5$. The first excludes 5 and the second includes it. The word “small” supplies no threshold by itself.]
    ]

    #block(breakable: false)[
      #solution([1.4])[The set is $\{"B","A","N"\}$ and its cardinality is 3. Both BANANA and BAN have this set of letters, so neither the order nor the number of occurrences can be recovered.]
    ]

    #block(breakable: false)[
      #solution([1.5])[The square condition leaves $-2,-1,0,1,2$, all within the stated bounds. Mark those five points. These are the integers from $-2$ to 2 inclusive.]
    ]

    #block(breakable: false)[
      #solution([1.6])[Only $A=B$ holds between different named sets. The member $-1$ is missing from $C$. All three have cardinality 3, since the repeated 1 in $B$ contributes no new member.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([1.7])[The first three are precisely the displayed elements, so $|T|=3$. The singleton containing the empty set is absent. It differs from $\{0\}$ because its sole element is the empty set rather than the number zero.]
    ]

    #block(breakable: false)[
      #solution([1.8])[Real squares are nonnegative, so the first set is $emptyset$, of size 0. The second is $\{1\}$, of size 1. The third is $\{-1,1\}$, of size 2, by factoring $x^2-1$.]
    ]

    #block(breakable: false)[
      #solution([1.9])[The value $-2$ belongs to $ZZ, QQ, RR$. The value 4 belongs to all four. The number $0.03=3/100$ belongs to $QQ, RR$ only. The irrational number $sqrt(2)$ belongs only to $RR$ among these sets.]
    ]

    #block(breakable: false)[
      #solution([1.10])[The real interval is $(-1,3]$. Restricting to rationals removes $sqrt(2)$, for example. Infinitely many members remain, since $1/n$ is in the interval and rational for every positive integer $n$, with different values for different $n$.]
    ]

    #block(breakable: false)[
      #solution([1.11])[The points form $\{(0,1),(1,0),(1,1)\}$, of size 3. The first coordinates form $\{0,1\}$, of size 2. Reversing the route preserves both sets but changes the final point. Neither set determines the finish.]
    ]

    #block(breakable: false)[
      #solution([1.12])[The value set becomes $\{-2,2,3\}$, of size 3. The next 3 leaves this set unchanged. The label set gains a new element and grows from seven to eight members.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 2]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([2.1])[All except the second are true. The number 2 is a member, so its singleton is a subset. The singleton itself is absent. The empty set is always a subset. All members of $B$ lie in $U$ and 5 lies in $U$ alone.]
    ]

    #block(breakable: false)[
      #solution([2.2])[Place 6 and 8 in $A$ alone, 2 and 4 in the overlap, 1 and 3 in $B$ alone, and 5 and 7 outside. The union is $\{1,2,3,4,6,8\}$ and the intersection is $\{2,4\}$.]
    ]

    #block(breakable: false)[
      #solution([2.3])[The sets are $\{6,8\}$, $\{1,3\}$, $\{1,3,6,8\}$ and $\{1,3,5,7\}$. Only the complement changes. It gains 9.]
    ]

    #block(breakable: false)[
      #solution([2.4])[The union misses 5 and 7. The complements are $\{1,3,5,7\}$ and $\{5,6,7,8\}$, meeting at $\{5,7\}$. An element lies outside a union precisely when it belongs to neither set.]
    ]

    #block(breakable: false)[
      #solution([2.5])[If $x^2<=1$, taking the nonnegative square root gives $abs(x)<=1$, so $-1<=x<=1$. Conversely, a number in that interval has absolute value at most 1, so its square is at most 1.]
    ]

    #block(breakable: false)[
      #solution([2.6])[The union is $(-2,6)$ and the intersection is $\{3\}$, so the intervals are not disjoint. Removing the common point leaves $I ∖ J=(-2,3)$ and $J ∖ I=(3,6)$.]
    ]

    #block(breakable: false)[
      #solution([2.7])[The union has $32-5=27$ students. The overlap has $19+15-27=7$. Subtracting those seven from the union leaves 20 studying exactly one.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([2.8])[Distribute to get $A ∩ (B ∪ B^c)=A ∩ U=A$. Each member of $A$ either belongs to $B$ or lies outside it. The two pieces collect all of $A$ and nothing else.]
    ]

    #block(breakable: false)[
      #solution([2.9])[Take $A=\{1\}$ and $B=\{2\}$. The differences are distinct singletons. In general the differences are disjoint, so equality requires both to be empty. This is equivalent to mutual inclusion, hence to $A=B$.]
    ]

    #block(breakable: false)[
      #solution([2.10])[The subsets are $emptyset$, $\{a\}$, $\{b\}$, $\{c\}$, $\{a,b\}$, $\{a,c\}$, $\{b,c\}$ and $\{a,b,c\}$. Four contain $a$, since each of the other two elements can be included or excluded independently.]
    ]

    #block(breakable: false)[
      #solution([2.11])[The groups are $\{3,6,9\}$, $\{1,4,7\}$ and $\{2,5,8\}$. Each is nonempty. Every integer in the list has exactly one remainder among 0, 1 and 2, giving coverage and pairwise disjointness.]
    ]

    #block(breakable: false)[
      #solution([2.12])[One group gives $\{\{a,b,c\}\}$. Two groups require one singleton, giving $\{\{a\},\{b,c\}\}$, $\{\{b\},\{a,c\}\}$ or $\{\{c\},\{a,b\}\}$. Three groups give $\{\{a\},\{b\},\{c\}\}$. More groups are impossible because each must contain an element. There are five partitions.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 3]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([3.1])[Matching components gives $x=4$ and $y=5$. Reversal would require $y+3=7$ and $2x-1=2x$. The latter is impossible, so there is no solution to the reversed equation.]
    ]

    #block(breakable: false)[
      #solution([3.2])[The pairs are $(a,1),(a,2),(a,3),(b,1),(b,2),(b,3)$. The reverse product also has six pairs, all starting with numbers. For instance $(a,1)$ occurs only in the first product.]
    ]

    #block(breakable: false)[
      #solution([3.3])[Plot $(1,4),(2,3),(3,2),(4,1)$ on $y=5-x$. Every input has exactly one partner in $S$, so the relation defines a function.]
    ]

    #block(breakable: false)[
      #solution([3.4])[It lacks $(1,1)$, so reflexivity fails. Swapping the summands preserves the sum, giving symmetry. The distinct elements 1 and 4 are related both ways, violating antisymmetry. They also give a chain requiring the missing pair $(1,1)$, so transitivity fails.]
    ]

    #block(breakable: false)[
      #solution([3.5])[Add $(a,a),(b,b),(c,c)$ for reflexivity and $(a,c)$ for transitivity. All further chains already have their required pairs. No distinct elements are related both ways, so the result is antisymmetric.]
    ]

    #block(breakable: false)[
      #solution([3.6])[The classes are $\{0,3,6\}$, $\{1,4,7\}$ and $\{2,5\}$. Each remainder equals itself. Equality of remainders works in either direction and passes along a chain. This gives all three properties.]
    ]

    #block(breakable: false)[
      #solution([3.7])[Place 1 below 2 and 3, then 6 above both, then 12 above 6. Join successive levels wherever the lower number divides the higher. Only 2 and 3 are incomparable.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([3.8])[Remove $(a,2)$ and add $(c,1)$, for instance. Each input now has one output and both targets are reached. Three inputs cannot reach distinct targets in a set of size two, so a bijection is impossible.]
    ]

    #block(breakable: false)[
      #solution([3.9])[The image is $\{1,4,9\}$. The integer inputs producing 1 or 9 are $-3,-1,1,3$. No integer square is 2, so the preimage is $\{-3,-1,1,3\}$.]
    ]

    #block(breakable: false)[
      #solution([3.10])[Equal outputs give $2m+1=2n+1$, hence $m=n$. The map is injective but misses all even integers. With the odd integers as codomain it is bijective. The inverse sends an odd integer $y$ to $(y-1)/2$.]
    ]

    #block(breakable: false)[
      #solution([3.11])[For any $x in S$, the output $f(x)$ belongs to $f(S)$, so $x$ belongs to its preimage. For real squaring and $S=\{2\}$, the image is $\{4\}$ and the preimage is $\{-2,2\}$.]
    ]

    #block(breakable: false)[
      #solution([3.12])[Reflexivity and transitivity follow from $<=$ on numbers. Antisymmetry fails because $a$ and $c$ are distinct but both have value 2. Each class has a single shared value. Sorting by that value gives the total order $[d]$, then $[a]$, then $[g]$, corresponding to $-2,2,3$.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 4]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([4.1])[The first three are an expression, a question and a command. The last is a false proposition. The square root symbol denotes the non-negative root, 4.]
    ]

    #block(breakable: false)[
      #solution([4.2])[The die has a fixed outcome, so the first is a proposition whose truth we may not know. The second is open. Its truth set is $\{6\}$.]
    ]

    #block(breakable: false)[
      #solution([4.3])[The length is $5-(-1)=6$, so the first is true. The midpoint $(2,2)$ makes the second false. The negations are “the length differs from 6” and “the midpoint is off the $y$-axis”.]
    ]

    #block(breakable: false)[
      #solution([4.4])[Factoring gives $x(x-1)=0$. The real truth set is $\{0,1\}$ and the positive integer set is $\{1\}$. Dividing by $x$ loses 0 in the real domain.]
    ]

    #block(breakable: false)[
      #solution([4.5])[With $x=1$, we need $y^2=4$, giving $-2$ and 2. The pair $(2,2)$ gives 8, so the claim is false.]
    ]

    #block(breakable: false)[
      #solution([4.6])[The negation is $3x-1>8$, giving $x>3$. At 3 the left side is 8, making the original true and its negation false.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([4.7])[At least one card shows a value other than 2. The values 2 and 3 meet both requirements. The 3 confirms the negation and the 2 refutes “no card shows 2”.]
    ]

    #block(breakable: false)[
      #solution([4.8])[The lists are $\{2,4,6\}$ and $\{3,6\}$. Both tests pass at 6. At least one passes on $\{2,3,4,6\}$. Removing 6 gives $\{2,3,4\}$ for exactly one.]
    ]

    #block(breakable: false)[
      #solution([4.9])[The first column is F, F, F, T. The second is T, F, T, T. At TT the first is false while the second is true because $Q$ holds.]
    ]

    #block(breakable: false)[
      #solution([4.10])[The parts give T,F,F,F and F,T,F,F. Their OR gives T,T,F,F. When $P$ is true, one part succeeds whatever $Q$ is. When $P$ is false, both fail.]
    ]

    #block(breakable: false)[
      #solution([4.11])[Both open or both closed gives $(P ∧ Q) ∨ (¬P ∧ ¬Q)$. On 11, 10, 01, 00 the outputs are 1, 0, 0, 1.]
    ]

    #block(breakable: false)[
      #solution([4.12])[At $-1$ the first test fails and the second passes. At $-4$ the first passes because the value is even, while the second fails. Agreement on the original cards did not cover all integers.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 5]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([5.1])[Only $g$ is odd and its value is 3. The converse fails at $a$, with value 2. The original fails on the integers at $-1$.]
    ]

    #block(breakable: false)[
      #solution([5.2])[In the stated order TT, TF, FT and FF are possible statuses. Only TF violates the rule. FT describes a read-only file that is not archived, so this is allowed.]
    ]

    #block(breakable: false)[
      #solution([5.3])[The number 6 is divisible by 6 but not by 4, so the condition is unnecessary. The number 4 is divisible by 4 but not by 6, so it is insufficient.]
    ]

    #block(breakable: false)[
      #solution([5.4])[We have $x>0 → x^2>0$ since a product of positive numbers is positive. The converse fails at $-1$, whose square is 1.]
    ]

    #block(breakable: false)[
      #solution([5.5])[The converse $x<3 → x<1$ and inverse $x>=1 → x>=3$ fail at 2. The contrapositive $x>=3 → x>=1$ holds by the order of the real numbers, as does the original.]
    ]

    #block(breakable: false)[
      #solution([5.6])[If at least one factor is even, write it as $2k$ and the other as $m$. The product $2(k m)$ is even. This proves the contrapositive.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([5.7])[Factoring $x^2-4$ gives $x=2$ or $x=-2$, so $abs(x)=2$. Conversely, square $abs(x)=2$ and use $abs(x)^2=x^2$ to obtain $x^2=4$.]
    ]

    #block(breakable: false)[
      #solution([5.8])[We need $x>=0$. Squaring gives $(x-3)(x+2)=0$. The candidate $-2$ gives $2!=-2$ in the original. The value 3 works since $sqrt(9)=3$.]
    ]

    #block(breakable: false)[
      #solution([5.9])[The hypothesis must hold and the conclusion must fail. This gives $x>0 ∧ x>=5$, with truth set $[5,infinity)$.]
    ]

    #block(breakable: false)[
      #solution([5.10])[De Morgan gives $¬(P ∨ ¬Q) ∨ ¬R$. Applying it again and cancelling the double negation gives $(¬P ∧ Q) ∨ ¬R$.]
    ]

    #block(breakable: false)[
      #solution([5.11])[In order TT, TF, FT, FF the implication gives T,F,T,T. The inner conjunction gives F,T,F,F, so its negation matches the implication. The biconditional is a tautology.]
    ]

    #block(breakable: false)[
      #solution([5.12])[The first is a tautology since a true conjunction guarantees its first part. The second requires both $P$ and $¬P$, so it is a contradiction. The last is contingent, true at TT and false at TF.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 6]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([6.1])[For integers, either $x<=0$ or $x>=1$. In both cases $x(x-1)>=0$, so $x^2>=x$. Over the reals $x=1/2$ fails since $1/4<1/2$.]
    ]

    #block(breakable: false)[
      #solution([6.2])[The truth set is $\{-2,2\}$. It is nonempty, so existence holds. Zero prevents universality and the two distinct witnesses prevent uniqueness.]
    ]

    #block(breakable: false)[
      #solution([6.3])[The number $-3$ works since $5-2(-3)=11$. Any solution must satisfy $-2x=6$ and hence $x=-3$. This proves both parts.]
    ]

    #block(breakable: false)[
      #solution([6.4])[Some point on the graph has $y<=0$. The origin works. Excluding 0 removes it and leaves only points with $x^2>0$.]
    ]

    #block(breakable: false)[
      #solution([6.5])[Write $¬(∃ n in ZZ, 4<n<5)$ or $∀ n in ZZ, (n<=4 ∨ n>=5)$. An integer larger than 4 is at least the next integer, 5.]
    ]

    #block(breakable: false)[
      #solution([6.6])[The universal claim has no counterexample and is true. The existential claim has no witness and is false. The first asserts nothing about whether $D$ has members.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([6.7])[For each $x$ take $y=-x$. A fixed $y$ cannot work for all $x$. The negation is $∀ y in RR, ∃ x in RR, x+y!=0$. Choose $x=1-y$, giving sum 1.]
    ]

    #block(breakable: false)[
      #solution([6.8])[The member 5 bounds the interval above. There is no minimum. For any member $m$, the number $(2+m)/2$ lies strictly between 2 and $m$ and also belongs to the interval.]
    ]

    #block(breakable: false)[
      #solution([6.9])[The claim is $∀ x in ZZ, (x in A → x in B)$. Its negation is $∃ x in ZZ, (x in A ∧ x in.not B)$. The difference is $\{1\}$, so 1 is the only witness.]
    ]

    #block(breakable: false)[
      #solution([6.10])[The pairs are $(0,0),(0,1),(0,2),(1,0),(1,1),(2,0)$. The choice $y=0$ works for every input. The relation fails uniqueness at 0 and 1, so it is not a function.]
    ]

    #block(breakable: false)[
      #solution([6.11])[The claim is $∀ x in L, ∀ y in L, (v(x)=v(y) → x=y)$. Its negation is $∃ x in L, ∃ y in L, (v(x)=v(y) ∧ x!=y)$. Take $a,b$. Their common class is $\{a,b,c,e\}$ since these are exactly the labels showing 2.]
    ]

    #block(breakable: false)[
      #solution([6.12])[The first claim is false. Four labels attain 2. Write $∃! m in v(K), ∀ y in K, v(y)<=m$. The image is $\{-2,2\}$. Only 2 bounds both values above, so the new claim is true.]
    ]
  ]
]
