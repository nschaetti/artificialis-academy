#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises]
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
]
