#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[The row uses $3(6)+1=19$, so it establishes existence alone. A two-by-three rectangle uses seventeen, answering both remaining questions in the negative.]
    ]

    #block(breakable: false)[
      #solution([1.2])[The side lengths are positive integers with product 12. The shorter side is at most $sqrt(12)<4$. The possibilities 1, 2 and 3 give $1 times 12$, $2 times 6$ and $3 times 4$.]
    ]

    #block(breakable: false)[
      #solution([1.3])[A straight row with neighbouring cells sharing sides suffices. A three-by-three block has four horizontal runs of three and four vertical runs of three, giving 24.]
    ]

    #block(breakable: false)[
      #solution([1.4])[Assume the line meets the midpoint of the base. The two triangles have equal corresponding sides, so the adjacent angles there are equal and sum to $180°$. Both are right angles. Pythagoras gives $sqrt(25-9)=4$.]
    ]

    #block(breakable: false)[
      #solution([1.5])[Solving $3n+1=47$ gives $n=46/3$, between 15 and 16. The counts for these consecutive lengths are 46 and 49. The count increases by three at each step.]
    ]

    #block(breakable: false)[
      #solution([1.6])[The inference is valid because it applies the general premise to one of its cases. The premise is false and so is the conclusion, since $15=3 times 5$. The argument is unsound.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([1.7])[The real number $-4$ has square 16. On the non-negative reals only the positive root is available, so the restricted inference holds.]
    ]

    #block(breakable: false)[
      #solution([1.8])[Take $2x+1$ and $2x+1+(x-1)(x-2)(x-3)$. The product vanishes on the given inputs. At 4 the predictions are 9 and 15. An exact result can exclude one or both rules, but cannot determine an unrestricted function.]
    ]

    #block(breakable: false)[
      #solution([1.9])[A three-by-eight rectangle also works. The proposed perimeters are $2(4+6)=20$ and $2(3+8)=22$. Measuring the perimeter distinguishes them.]
    ]

    #block(breakable: false)[
      #solution([1.10])[Pythagoras gives $sqrt(8)=2 sqrt(2)$ cm. Since $2.825^2<8<2.835^2$, it rounds to 2.83 cm. The square of 2.83 is 8.0089, so the rounded value differs from the exact length.]
    ]

    #block(breakable: false)[
      #solution([1.11])[The checks establish the claim on the tested set. In $n(n+1)$ one of the consecutive factors is even, so the product is even for every integer, including zero and negative integers.]
    ]

    #block(breakable: false)[
      #solution([1.12])[At least $18+r+c$ matches are needed. If $r+c<=5$, the possible maximal grids are $1 times 4$, $2 times 3$ and their rotations. None holds nine cells. Thus $r+c>=6$. A three-by-three block uses 24, attaining the bound.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 2]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([2.1])[The ratio is $2/3$, giving $16/3$ and $32/9$. The difference is $-6$, giving 0 and $-6$.]
    ]

    #block(breakable: false)[
      #solution([2.2])[From exponent 1 the digits are 7, 9, 3, 1. Multiplying the last digit by 7 determines the next one, so the cycle repeats. Since $53=4 times 13+1$, the powers end in 7 and 3. Their sum ends in 0.]
    ]

    #block(breakable: false)[
      #solution([2.3])[Draw two rows with one, two and three columns. The counts are 7, 12 and 17. There are $3n$ horizontal and $2(n+1)$ vertical matches, so $T_n=5n+2$. Start at $T_1=7$ and add 5 for each extra column.]
    ]

    #block(breakable: false)[
      #solution([2.4])[Fourteen cells have the area of seven dominoes. But the removed corners have the same colour, leaving six cells of one colour and eight of the other. Every domino covers one of each, so no tiling exists.]
    ]

    #block(breakable: false)[
      #solution([2.5])[Start with $T_1=1$ and use $T_n=T_(n-1)+n$ for $n>=2$. Each row of length $k$ pairs with one of length $n+1-k$. The two copies form an $n$ by $n+1$ rectangle, giving $T_n=n(n+1)/2$.]
    ]

    #block(breakable: false)[
      #solution([2.6])[There are three starts in each direction for side 3, giving nine squares. Counting by side length gives $25+16+9+4+1=55$.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([2.7])[A three-by-three grid has nine cells. For positive integer $n$, the count $n^2$ is even exactly when $n$ is even. Two odd factors give an odd product, while an even factor makes the product even.]
    ]

    #block(breakable: false)[
      #solution([2.8])[The top and bottom give $2w$ cells and the remaining sides $2(h-2)$, making $2w+2h-4$. At $(1,5)$ this predicts 8, counting interior side cells twice. A single column has exactly $h$ boundary cells.]
    ]

    #block(breakable: false)[
      #solution([2.9])[Take $n=16$. Then $n(n+1)+17=16 times 17+17=17^2$, a composite number. One admissible input refutes the conjecture.]
    ]

    #block(breakable: false)[
      #solution([2.10])[Use $n^2$ and $n^2+(n-1)(n-2)(n-3)(n-4)$. One factor vanishes at each recorded index. At 5 the predictions are 25 and 49.]
    ]

    #block(breakable: false)[
      #solution([2.11])[Stage 6 uses $2(6)(7)=84$. Stage 7 uses 112. The totals increase strictly, so 100 cannot occur between these consecutive stages. Both numbers are divisible by 4, so that condition is necessary but insufficient.]
    ]

    #block(breakable: false)[
      #solution([2.12])[Internal matches number $2n(n+1)-4n=2n(n-1)$. Comparing with $4n$ and dividing by $2n>0$ gives $n-1>2$. Thus the claim holds exactly from stage 4 onwards. At stage 3 the counts are equal.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 3]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([3.1])[The formula covers pairs starting with an even integer. Pairs starting with an odd integer give $(2k+1)(2k+2)$ for $k in ZZ$. The first product has an even first factor and the second has an even second factor.]
    ]

    #block(breakable: false)[
      #solution([3.2])[The sum equals $2n+d$, which has the parity of $d$. Thus every odd $d$ works and no even $d$ works.]
    ]

    #block(breakable: false)[
      #solution([3.3])[Use $f(x)=5+2x$. Visits are counted by non-negative integers. With constant flow, elapsed minutes may take non-negative real values while the tank has capacity. The input $1/2$ makes sense for the tank.]
    ]

    #block(breakable: false)[
      #solution([3.4])[Label the row in order. Its links are 12, 23 and 34, where 12 denotes the pair $(1,2)$. For the T, label the top row 1, 2, 3 and the lower cell 4. The links are 12, 23 and 24. Both use thirteen matches. Only the T has a vertex with three neighbours.]
    ]

    #block(breakable: false)[
      #solution([3.5])[For integers $r,s$, the sum and difference of $3r$ and $3s$ are $3(r+s)$ and $3(r-s)$. Both are multiples of 3. An identity $e$ would satisfy $3e=3$, forcing $e=1$, which is absent.]
    ]

    #block(breakable: false)[
      #solution([3.6])[The total is $(1,2)$, so use $(-1,-2)$. The sum in each coordinate is independent of order by commutativity and associativity.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([3.7])[Within rows there are $h(w-1)$ shared sides. Between rows there are $w(h-1)$. Subtract their sum from $4w h$ to obtain $2w h+w+h$.]
    ]

    #block(breakable: false)[
      #solution([3.8])[For $n>=1$, $4n-(3n+1)=n-1>=0$. The first bound implies the second. They agree at 1 and the first gives a strictly smaller upper limit for every $n>1$.]
    ]

    #block(breakable: false)[
      #solution([3.9])[Both have area six square units and one connected component. The block uses seventeen matches and the row nineteen. These moves preserve the match count, so the transformation is impossible.]
    ]

    #block(breakable: false)[
      #solution([3.10])[Switch $(2,3)$, $(3,4)$ and $(4,5)$. The middle lamps change twice, leaving 2 and 5 lit. Three lit lamps are impossible since the parity of the count stays even.]
    ]

    #block(breakable: false)[
      #solution([3.11])[Both moves preserve parity, excluding 15. Add 6 three times to reach 20 and subtract 4 once to reach 16.]
    ]

    #block(breakable: false)[
      #solution([3.12])[The value $3x+y$ stays 10 because each exchange changes it by $-3+3$ or $3-3$. Non-negative solutions are $(3,1),(2,4),(1,7),(0,10)$. Successive forward exchanges reach every listed state.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 4]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([4.1])[A 1 by 9 rectangle and a 4 by 6 rectangle both have perimeter 20, yet the areas are 9 and 24. The perimeter alone does not determine the area.]
    ]

    #block(breakable: false)[
      #solution([4.2])[The positive numbers with that remainder begin 1, 8, 15. The first fails divisibility by 4 and $8=4 times 2$ works. Thus 8 is the smallest.]
    ]

    #block(breakable: false)[
      #solution([4.3])[Use $a(x-2)(x-5)$. At 1 the value is $4a$, so take $a=3$. The two factors vanish at 2 and 5 respectively, and $3(-1)(-4)=12$.]
    ]

    #block(breakable: false)[
      #solution([4.4])[The base has length 5, so the height must be 4. Take $(1,6)$ or $(1,-2)$. Each lies four units from $y=2$, giving area $5 times 4/2=10$.]
    ]

    #block(breakable: false)[
      #solution([4.5])[Take $\{(1,1),(2,2),(1,2)\}$. Both diagonal pairs are present. Adding $(2,1)$ supplies the missing reverse and makes the relation symmetric.]
    ]

    #block(breakable: false)[
      #solution([4.6])[The empty subset has no member to serve as its smallest. Every nonempty subset has a smallest member. It is 1 if present and otherwise 2.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([4.7])[The strict inequalities give $3<t<11$, so 5 works. The endpoints 3 and 11 give collinear configurations. With 12 the two shorter sides cannot span the longest.]
    ]

    #block(breakable: false)[
      #solution([4.8])[The converse holds. For final digits 0 through 9 of the absolute value, the square ends in 0, 1, 4, 9, 6, 5, 6, 9, 4, 1 respectively. Only 0 produces 0. The number 5 fails the hypothesis since its square is 25.]
    ]

    #block(breakable: false)[
      #solution([4.9])[Take $a=1$ and $b=-1$. The two sides are 0 and 2. For positive inputs all quantities inside absolute values are positive, so both sides reduce to $a+b$.]
    ]

    #block(breakable: false)[
      #solution([4.10])[Zero is excluded and the reciprocal would be undefined. At $x=1$ both sides equal 1, so the strict inequality fails inside the domain.]
    ]

    #block(breakable: false)[
      #solution([4.11])[Take 2 and $-2$. For non-negative $a,b$, taking the non-negative square root of both sides of $a^2=b^2$ gives $a=b$.]
    ]

    #block(breakable: false)[
      #solution([4.12])[Four horizontal dominoes cover the shape, three above and one below. This refutes the claim. If either lower cell is paired vertically, the other must be too. The first cell in the top row then has no partner. Hence no tiling uses a vertical domino.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 5]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([5.1])[A cover needs six dominoes because there are twelve cells. Six vertical pieces give a tiling, so ten are enough. Using all ten would require twenty cells and is impossible without overlap.]
    ]

    #block(breakable: false)[
      #solution([5.2])[Solve $v+2h=7$ to obtain $(7,0),(5,1),(3,2),(1,3)$. Each pair can be realised by placing all Vs first. Horizontal dominoes come in pairs, so three are impossible.]
    ]

    #block(breakable: false)[
      #solution([5.3])[The total is $T_7+T_6=21+13=34$. Removing a fixed H and V leaves width $8-2-1=5$. Any of the eight tilings of this width can fill the gap.]
    ]

    #block(breakable: false)[
      #solution([5.4])[With zero Hs there is one code. With one H there are five positions. With two Hs choose two of four positions, giving $4 times 3/2=6$. Three Hs give one code. The sum is 13, equal to $T_5+T_4=8+5$.]
    ]

    #block(breakable: false)[
      #solution([5.5])[The first values are 7 and 8. From 7 we get 10 or 14, from 8 we get 11 or 16. The last move needs 17 or 10. Only 10 occurs, giving the unique route $4 → 7 → 10 → 20$.]
    ]

    #block(breakable: false)[
      #solution([5.6])[We need $x^2-4=5$ or $x^2-4=-5$. The latter gives $x^2=-1$, impossible over the reals. The first gives $x=3$ or $x=-3$. Both yield $abs(9-4)=5$.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([5.7])[Write the pair as $7-d,7+d$ with $d$ a non-negative integer. Then $49-d^2>=45$ gives $d<=2$. The pairs are $(7,7),(6,8),(5,9)$ with products 49, 48 and 45.]
    ]

    #block(breakable: false)[
      #solution([5.8])[The sides sum to 15. The closest integers to 7.5 are 7 and 8, giving 56 square metres. The next pair, 6 and 9, gives 54. Any greater deviation reduces the product further.]
    ]

    #block(breakable: false)[
      #solution([5.9])[Stage 16 needs $2(16)(17)=544$ and stage 17 needs $2(17)(18)=612$. The counts increase strictly, so 16 is the largest side. The supply is 12 short of the next stage.]
    ]

    #block(breakable: false)[
      #solution([5.10])[The square decreases as $n$ rises from 2 to 5. Failure at 2 does not exclude larger inputs. The condition is $-2<=n-5<=2$, giving $\{3,4,5,6,7\}$.]
    ]

    #block(breakable: false)[
      #solution([5.11])[Encode each single step by V and each double step by H. A climb totalling five steps gives one width-five code and conversely. There are eight such codes.]
    ]

    #block(breakable: false)[
      #solution([5.12])[Each group contains $T_4=5$ tilings. Those with V at both ends have three columns free, so $T_3=3$ occur twice. Subtract one copy to get $5+5-3=7$.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 6]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([6.1])[If $n=18k$, then $n=6(3k)$, so 6 divides $n$. If $n=6j$, then $n=3(2j)$, so 3 divides $n$. Both new multipliers are integers.]
    ]

    #block(breakable: false)[
      #solution([6.2])[A tiling would cover equal numbers of the two colours. Since $11!=9$, the necessary condition fails. By modus tollens no tiling exists, even though the total area is even.]
    ]

    #block(breakable: false)[
      #solution([6.3])[Oddness eliminates 12 and 18. The remaining squares are $15^2=225$ and $21^2=441$. Only 15 meets both requirements. The original list is exhaustive by assumption.]
    ]

    #block(breakable: false)[
      #solution([6.4])[This affirms the consequent. The value $-5$ also has square 25. If $x>=0$, only the positive root is admissible, so the conclusion follows with this extra information.]
    ]

    #block(breakable: false)[
      #solution([6.5])[This denies the antecedent. A rectangle with sides 2 and 3 is a rectangle but fails the equal-side condition for a square.]
    ]

    #block(breakable: false)[
      #solution([6.6])[The first step assumes exactly what is required. Write the numbers as $r,r+1,r+2$. Then $m=3r+3=3(r+1)$, supplying the integer $k=r+1$ independently.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([6.7])[A square of side 4 has perimeter 16 and area 16. A 1 by 9 rectangle has perimeter 20 and area 9. The larger perimeter accompanies a smaller area. The sample cannot establish the universal claim.]
    ]

    #block(breakable: false)[
      #solution([6.8])[Cancellation assumes $x!=1$. Factoring the difference gives $(x-1)(x+2)=0$. Both 1 and $-2$ work. The lost solution is 1.]
    ]

    #block(breakable: false)[
      #solution([6.9])[For $t!=0$ the expression is $t+4/t$. Agreement requires $4/t=4$, hence $t=1$. The exact set is $\{1\}$.]
    ]

    #block(breakable: false)[
      #solution([6.10])[Squaring gives $(x-2)(x+1)=0$. The candidate $-1$ fails because $sqrt(1)=1$, whereas the right side is negative. The value 2 works since $sqrt(4)=2$.]
    ]

    #block(breakable: false)[
      #solution([6.11])[The denominator requires $x!=3$. With that condition cancellation is valid, but $x+3=6$ gives only the excluded value 3. The solution set is empty.]
    ]

    #block(breakable: false)[
      #solution([6.12])[The sum $4+5=9$ is composite. The examples do suggest a true parity claim. For every integer $k$, $k+(k+1)=2k+1$ is odd.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 7]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([7.1])[The outside has $2(3+5)=16$ panels. The complete grid needs $30+3+5=38$. The missing 22 consist of two runs of five and four runs of three.]
    ]

    #block(breakable: false)[
      #solution([7.2])[At most three plots fit across 5 metres and five along 8 metres. A three-by-five grid fits, using $30+3+5=38$ panels for 15 plots.]
    ]

    #block(breakable: false)[
      #solution([7.3])[The cost is $24+8(3n+1)=24n+32$ francs. Doubling $n$ gives $48n+32$, which is 32 francs less than twice the original cost.]
    ]

    #block(breakable: false)[
      #solution([7.4])[The pairs up to rotation are $(1,18),(2,9),(3,6)$. No larger smaller factor works since $4$ does not divide 18 and $5^2>18$. Adding 36 to each pair sum gives 55, 47 and 45. Three by six wins.]
    ]

    #block(breakable: false)[
      #solution([7.5])[The requirement is $9c+4$. Six columns cost 58 and seven cost 67. The budgets are all integers from 58 through 66 inclusive.]
    ]

    #block(breakable: false)[
      #solution([7.6])[The strip may be as short as 10.03 metres and the panels together as long as 10.05 metres. A fit is possible but the worst case is short by 0.02 metres.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([7.7])[The joined grid uses $48+4+6=58$. The row cut duplicates six edges and the column cut duplicates four. The cuts meet at a vertex of the original grid, so no edge is duplicated twice. Any such pair of cuts gives 68 panels.]
    ]

    #block(breakable: false)[
      #solution([7.8])[For each shape put the longer side against the wall. Subtracting 12, 6 and 4 from 37, 32 and 31 gives 25, 26 and 27 respectively. A single row along the wall wins. The three factor pairs exhaust the options.]
    ]

    #block(breakable: false)[
      #solution([7.9])[Take $r<=c$. Five rows require at least 60 panels. For $r=1,2,3,4$ the largest column counts are 13, 7, 5 and 4. The plot counts are 13, 14, 15 and 16. A four-by-four square attains the maximum of 16.]
    ]

    #block(breakable: false)[
      #solution([7.10])[The products are 9, 16, 21, 24 and 25 up to rotation. The gain $(r+1)(c-1)-r c=c-r-1$ is positive whenever $c>=r+2$. Repeating gives the greatest product when the dimensions differ by at most one.]
    ]

    #block(breakable: false)[
      #solution([7.11])[A pair in a row gives $(N,p,F)=(2,6,7)$ and a two-by-two square gives $(4,8,12)$. With $s$ shared edges, $4N=2s+p$ and $F=s+p$. Eliminating $s$ gives $F=2N+p/2$.]
    ]

    #block(breakable: false)[
      #solution([7.12])[Removing a corner from three by four gives 11 plots and 29 panels. In general each occupied row exposes at least two ends, and each column at least two more. Thus $F>=2N+r+c$. For $N>=13$ we need $r c>=13$, so $r+c>=8$ since a sum of seven allows at most $3 times 4=12$. Hence at least 34 panels are needed. Twelve remains optimal.]
    ]
  ]
]
