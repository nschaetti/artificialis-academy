#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[The size and colour of the symbol have changed. The mathematical point is unchanged. Swapping the coordinates moves the point two units right and two units down, so it changes the object represented.]
    ]

    #block(breakable: false)[
      #solution([1.2])[The expressions differ in form. Expansion proves that the two functions agree for every real input, and their domains and target sets agree. After the restriction they are different functions. For instance, $g(-1)=4$ but the restricted $h$ has no value at $-1$.]
    ]

    #block(breakable: false)[
      #solution([1.3])[The set is $W=\{"L","E","V"\}$. The letters L and V belong. A does not occur. Although E and L are both members, the two-letter string EL is not a letter and is not a member.]
    ]

    #block(breakable: false)[
      #solution([1.4])[One rule selects books rated at least four out of five by Ada by a specified date, excluding unrated books. Another selects books acquired in 2025. A reproducible selection needs the same library catalogue at an agreed time, plus Ada's rating records or the acquisition dates. Other precise criteria are possible.]
    ]

    #block(breakable: false)[
      #solution([1.5])[The members are all integers whose square is less than 10. Mark exactly $-3,-2,-1,0,1,2,3$. Their squares are at most 9. Any integer with absolute value at least 4 has square at least 16. No integer squares to 10, so the non-strict inequality gives the same set.]
    ]

    #block(breakable: false)[
      #solution([1.6])[Enclose $d$ and $f$. Outside are $\{a,b,c,e\}$, the labels of cards with positive values in this collection. Moving the diagram preserves membership. A card worth zero would lie outside the negative oval too, so the positive description depends on which cards are present.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([1.7])[The integer inputs give squares $9,4,1,0,1,4,9$. Thus $B=\{0,1,4,9\}$. Zero belongs to $B$ alone. One repair is to use $1<=n<=3$. Another is to exclude zero from the original inputs.]
    ]

    #block(breakable: false)[
      #solution([1.8])[The points $(2,5)$ and $(5,2)$ lie on opposite sides of the line $y=x$, at reflected positions. The pair $(2,2)$ has two coordinates, but the set of its entries is $\{2\}$, of cardinality 1.]
    ]

    #block(breakable: false)[
      #solution([1.9])[The elements are the number 1, the singleton $\{1\}$ and the set $\{1,2\}$. Hence $1 in F$ and $\{1\} in F$. Neither 2 nor $\{2\}$ is an element of $F$. The number 2 occurs inside one of its members.]
    ]

    #block(breakable: false)[
      #solution([1.10])[Zero belongs to all four. The values $-1/2$ and $0.125=1/8$ belong to $QQ$ and $RR$ only. Of the four, only $RR$ contains $pi$. A nonempty finite list of negative integers has a smallest member. Subtracting 1 gives a smaller negative integer missing from the list, so the set is infinite.]
    ]

    #block(breakable: false)[
      #solution([1.11])[The interval $[2,5)$ is $\{x in RR "|" 2<=x<5\}$. Its integer members are 2, 3 and 4. With no upper bound use $[2,infinity)$. Infinity describes the absence of a bound and is never an endpoint we include.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 2]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([2.1])[Every member of $S$ has the form $6k=3(2k)$ for some integer $k$. Thus $S ⊆ T$. Since 3 belongs to $T$ but not to $S$, we have $S ⊊ T$. A finite sample alone leaves infinitely many integers unchecked.]
    ]

    #block(breakable: false)[
      #solution([2.2])[Take $G=\{2,3,\{2,3\}\}$. Inclusion requires the two numbers 2 and 3. Membership requires a third object, the set containing those numbers. Since the three objects are distinct, two members cannot suffice.]
    ]

    #block(breakable: false)[
      #solution([2.3])[Every integer strictly between $-2$ and 2 is one of $-1,0,1$, so $M ⊆ N$. Each listed integer satisfies the bounds, so $N ⊆ M$. With real inputs the first inclusion fails, since $1/2$ passes the bounds but is missing from $N$.]
    ]

    #block(breakable: false)[
      #solution([2.4])[The two lists contain $12+9-4=17$ distinct people. The other $20-17=3$ members do neither.]
    ]

    #block(breakable: false)[
      #solution([2.5])[Every integer is even or odd and none is both, so the union is $ZZ$ and the intersection is empty. The integers divisible by both 2 and 3 are the multiples of 6. For example, 5 is divisible by neither 2 nor 3 and lies outside the new union.]
    ]

    #block(breakable: false)[
      #solution([2.6])[The differences are $[0,2]$ and $(5,7)$. The number 2 belongs only to $I$, so it survives in the first difference. Both sets contain 5, so it survives in neither. Neither contains 7.]
    ]

    #block(breakable: false)[
      #solution([2.7])[In $RR$ the complement is $(-infinity,-1] ∪ (3,infinity)$. Within $[-2,5]$ the complement is $[-2,-1] ∪ (3,5]$. Only the first contains 10. In both cases the left endpoint $-1$ returns and 3 stays excluded.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([2.8])[The union contains $18+13-7=24$ people. Removing the seven who do both leaves 17 who use exactly one method. Equivalently, 11 cycle only and 6 walk only.]
    ]

    #block(breakable: false)[
      #solution([2.9])[With $C=\{3\}$ both expressions give $\{2,3\}$. With $C=\{4\}$ the first gives $\{2,3\}$ and the second $\{2,3,4\}$. An agreement for one choice does not justify regrouping a mixture of operations.]
    ]

    #block(breakable: false)[
      #solution([2.10])[The first becomes $A ∩ (A ∪ B)=A$. The second becomes $A ∪ emptyset=A$. Adding all of $U$ gives $A ∪ U=U$. No object can belong to the empty set, so $A ∩ emptyset=emptyset$.]
    ]

    #block(breakable: false)[
      #solution([2.11])[The combined list is $\{1,2,4\}$. Keeping students gives $\{1,2\}$. Filtering separately gives $\{1\} ∪ \{2\}=\{1,2\}$. The clerk's rule gives $\{1,2,4\}$ because reader 4 enters through $R$ without the student test.]
    ]

    #block(breakable: false)[
      #solution([2.12])[The applications needing correction form $(S ∩ D)^c=S^c ∪ D^c$. Checking $S^c ∩ D^c$ finds only those missing both items. It misses applications lacking just the date or just the signature.]
    ]

    #block(breakable: false)[
      #solution([2.13])[The only subset of $emptyset$ is itself, so $cal(P)(emptyset)=\{emptyset\}$ has size $2^0=1$. The singleton has one member to include or exclude. Its power set is $\{emptyset,\{emptyset\}\}$, of size $2^1=2$.]
    ]

    #block(breakable: false)[
      #solution([2.14])[The positive group is $\{a,b,c,e,g\}$ and the negative group is $\{d,f\}$. They form a partition. After adding $h$ they no longer cover every label, so include $\{h\}$ as a third group. An empty tray cannot be a block of a partition.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 3]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([3.1])[For instance, $(3,3)$ is unchanged. Equality of $(x,y)$ and $(y,x)$ requires and is guaranteed by $x=y$. The corresponding real points form the line $y=x$.]
    ]

    #block(breakable: false)[
      #solution([3.2])[The pairs are $(0,-1),(0,0),(0,1),(1,-1),(1,0),(1,1)$. They form two vertical columns of three points, one at each first coordinate. With no available second component the product is empty.]
    ]

    #block(breakable: false)[
      #solution([3.3])[The new relation is $\{(M,9),(M,11),(M,14)\}$. Tuesday remains in $D$. A relation may leave an element without an outgoing arrow because any subset of the product is allowed.]
    ]

    #block(breakable: false)[
      #solution([3.4])[The possible squares are 1, 4 and 9. To make 5 we need 1 and 4, so the circle gives $(1,2)$ and $(2,1)$. The disc also contains $(1,1)$. Every other pair gives a sum of at least 8.]
    ]

    #block(breakable: false)[
      #solution([3.5])[Every number is at most itself. Symmetry fails since $1<=2$ but $2<=1$ is false. Add $(2,1),(3,1),(3,2)$ to reverse all strict comparisons. The resulting relation is $S times S$.]
    ]

    #block(breakable: false)[
      #solution([3.6])[Take $\{(1,2),(2,1),(2,3)\}$. The first two violate antisymmetry. The last lacks a reverse, so symmetry fails. Two pairs cannot suffice. Violating antisymmetry already uses a pair and its reverse, which together are symmetric.]
    ]

    #block(breakable: false)[
      #solution([3.7])[The chain from 1 to 2 and back requires $(1,1)$. Starting from 2 requires $(2,2)$. Both are missing. Adding both gives the entire product, which contains every required pair.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([3.8])[Every square equals itself, equality works both ways and two successive equalities of squares give a third. The classes are $\{-3,3\}$, $\{-2,2\}$, $\{-1,1\}$ and $\{0\}$. Only the class of 0 is a singleton.]
    ]

    #block(breakable: false)[
      #solution([3.9])[The groups are $\{1,2\}$, $\{1,2,3\}$ and $\{2,3\}$. They overlap without being equal. The relation is reflexive and symmetric, but 1 is related to 2 and 2 to 3 while 1 is not related to 3. Transitivity fails.]
    ]

    #block(breakable: false)[
      #solution([3.10])[The usual order is total. Each positive integer divides itself. Two positive integers dividing each other must be equal. If $y=m x$ and $z=n y$ for positive integers $m,n$, then $z=(n m)x$. Thus divisibility is a partial order. Neither 2 nor 3 divides the other, so it is not total.]
    ]

    #block(breakable: false)[
      #solution([3.11])[Initially each input occurs exactly once as a first component, so the answer is yes. Adding $(2,1)$ assigns two outputs to the input 2. Enlarging the domain alone leaves 4 without an output. In each modified relation one requirement fails.]
    ]

    #block(breakable: false)[
      #solution([3.12])[The image is $\{0,4\}$. The preimages are $\{-2,2\}$ and $emptyset$ respectively. The range is $[0,infinity)$, since squares are nonnegative and each nonnegative real has a real square root.]
    ]

    #block(breakable: false)[
      #solution([3.13])[Originally $a$ and $b$ share a value and 0 is unused, so neither property holds. The reduced codomain gives surjectivity but leaves repeated outputs. Taking the domain $\{a,d,g\}$ supplies each target exactly once, giving a bijection.]
    ]

    #block(breakable: false)[
      #solution([3.14])[The inverse sends $y$ to $-sqrt(y)$. For instance $-sqrt((-3)^2)=-3$ and $(-sqrt(9))^2=9$. Allowing both signs destroys uniqueness for every positive target. The preimage of $\{9\}$ then has two members, $-3$ and 3.]
    ]
  ]
]
