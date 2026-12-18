#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[For instance, how many matches are used? There are $5+5+6=16$. Why are there six uprights? Five gaps need four internal dividers and two ends. Can five squares use fewer than sixteen matches? The row alone cannot decide this.]
    ]

    #block(breakable: false)[
      #solution([1.2])[Each uses $12-2=10$ matches because two sides are shared. Equal counts can give different shapes. One possible question is whether all connected shapes with $n$ cells use the same number of matches. The four-cell drawings already show that the answer can be no.]
    ]

    #block(breakable: false)[
      #solution([1.3])[The count needs the row length in cells and the usual sharing rule. It is $8+8+9=25$. The perimeter also needs the match length. The outside rectangle measures 32 cm by 4 cm, giving 72 cm. Colour is irrelevant to both.]
    ]

    #block(breakable: false)[
      #solution([1.4])[Pythagoras gives $A B^2=A D^2+B D^2$ and $A C^2=A D^2+D C^2$. Equal left sides and the common term $A D^2$ give $B D^2=D C^2$. Lengths are non-negative, so $B D=D C$.]
    ]

    #block(breakable: false)[
      #solution([1.5])[The boundary gives $2n+2=30$, hence $n=14$. The total is $3(14)+1=43$. There are 13 internal dividers, and $30+13=43$ confirms the count.]
    ]

    #block(breakable: false)[
      #solution([1.6])[All three statements are true, since $12=4(3)$. But 6 is even without being a multiple of 4. The pattern infers the hypothesis from the conclusion. The calculation $12=4(3)$ supplies a separate justification for the true conclusion.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([1.7])[Start with a bend of three cells and complete the two-by-two block. The fourth cell shares two sides and needs only two more. The first two increases came from sharing one side on each addition.]
    ]

    #block(breakable: false)[
      #solution([1.8])[Both give 4 and 9 at 2 and 3. At 0 the predictions are 0 and $-6$. A measurement can distinguish these candidates. Other rules can still agree on all three inputs and differ elsewhere, for example by adding $x(x-2)(x-3)$ to the matching rule.]
    ]

    #block(breakable: false)[
      #solution([1.9])[The diagonal is $sqrt(18)$. Since $4.2^2=17.64$ and $4.3^2=18.49$, it lies between them. The midpoint gives $4.25^2=18.0625>18$, so the diagonal is below 4.25 and nearer 4.2.]
    ]

    #block(breakable: false)[
      #solution([1.10])[The differences $n^2-(2n-1)$ are $0,1,4,9,16$. These cover every member of $D$. For any real $n$ the difference equals $(n-1)^2$, which is non-negative.]
    ]

    #block(breakable: false)[
      #solution([1.11])[The possible pair counts are $0,4,6,6,4,0$, so there are at most six shared sides. This gives at least $20-6=14$ matches. The argument only limits the number of pairs. It does not show that all six pairs can share sides at once.]
    ]

    #block(breakable: false)[
      #solution([1.12])[At least $6+r$ vertical and $6+c$ horizontal matches are needed. As before, $r+c<=4$ leaves room for at most four cells. Hence the total is at least 17. A rectangle with two rows of three cells uses $2 times 4=8$ vertical matches and $3 times 3=9$ horizontal ones.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 2]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([2.1])[Addition gives $6,9,12,15$. Multiplication gives $6,9,27/2,81/4$. They first differ at the third term. The first change alone fits both rules.]
    ]

    #block(breakable: false)[
      #solution([2.2])[The digits are 2, 4, 8, 6, 2, 4. Repeated doubling determines the next digit. Exponent 0 gives 1, outside this cycle. Since $37=4 times 9+1$, the two powers end in 2 and 3. Their sum ends in 5, so it is odd and divisible by 5.]
    ]

    #block(breakable: false)[
      #solution([2.3])[Three horizontal lines give $3 times 3=9$ matches. Four vertical lines give $4 times 2=8$. A quarter turn exchanges the unequal dimensions. Reflection in either the horizontal or the vertical centre line preserves the grid.]
    ]

    #block(breakable: false)[
      #solution([2.4])[The smaller board has five dark cells and four light cells. Dominoes cover equal numbers of each. On the larger board pair columns 1 and 2, then 3 and 4, in every row. For any even width the columns can be paired successively in this way.]
    ]

    #block(breakable: false)[
      #solution([2.5])[The horizontal count is $w(h+1)$ and the vertical count is $h(w+1)$. Thus $H(w,h)=2w h+w+h$. It gives $H(3,2)=17$ and $H(w,1)=3w+1$, the row count from Section 1.]
    ]

    #block(breakable: false)[
      #solution([2.6])[We have $C_n=n^2$ and $C_1=1$, $C_n=C_(n-1)+2n-1$ for $n>=2$. Stage 5 gives $5^2=25$, or $16+9=25$.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([2.7])[A two-by-one row uses seven matches. For rows with $w=4k+1$, where $k$ is a non-negative integer, the count is $3(4k+1)+1=4(3k+1)$. This gives a family including widths 1, 5 and 9.]
    ]

    #block(breakable: false)[
      #solution([2.8])[For integers $1<=k<=n$ there are $n-k+1$ possible starting columns and as many starting rows. This gives $(n-k+1)^2$. At $k=1$ it gives $n^2$ cells and at $k=n$ it gives one frame.]
    ]

    #block(breakable: false)[
      #solution([2.9])[For $n>=2$ the top and bottom rows are distinct and contribute $2n$ cells. Each remaining side adds $n-2$ cells. Hence $B_n=2n+2(n-2)=4n-4$ for $n>=2$, with $B_1=1$ separately.]
    ]

    #block(breakable: false)[
      #solution([2.10])[Take $n=11k$ for any positive integer $k$. Then $F(n)=11(k(11k+1)+1)$, with both factors greater than 1. For every non-negative $n$, $n(n+1)$ is even. Adding 11 always gives an odd number.]
    ]

    #block(breakable: false)[
      #solution([2.11])[Use $(n-1)(n-2)(n-3)(n-4)$ as the extra term. It vanishes at indices 1 to 4. At 5 it contributes $4 times 3 times 2 times 1=24$, so the fifth term becomes $60+24=84$.]
    ]

    #block(breakable: false)[
      #solution([2.12])[The bottom and right edges contribute $2n$ and the two extensions add 2. Each new strip has $n-1$ internal dividers. The total is $(2n+2)+2(n-1)=4n$, the perimeter count. The numbers agree even though the collections differ.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 3]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([3.1])[The products $n(n+1)$ are 6 and 0. The first expression gives 12 and 0, both multiples of 4. The second gives 17 and 11, both odd. Neither input is a positive grid width. The algebra has a wider domain than the drawing.]
    ]

    #block(breakable: false)[
      #solution([3.2])[An odd $d$ makes the factors opposite in parity, so it suffices. If the product is even for every $n$, set $n=1$. Then $1+d$ is even, forcing $d$ to be odd. This also proves necessity.]
    ]

    #block(breakable: false)[
      #solution([3.3])[The panel count at zero is 0. The connector already costs 1, so the cost is $f(0)=1$. The shared formula works for positive inputs. The panel model needs a separate value at zero.]
    ]

    #block(breakable: false)[
      #solution([3.4])[Place four vertices at the corners of a square and link successive corners, including the last to the first. There are four links, so twelve matches suffice. Each vertex has two neighbours. In the chain the end vertices have only one.]
    ]

    #block(breakable: false)[
      #solution([3.5])[The extra link closes the chain into the four-link cycle of the block. Adjacent rooms need one door and opposite rooms need two. The greatest shortest distance is two.]
    ]

    #block(breakable: false)[
      #solution([3.6])[The sum and product of positive integers are positive integers. Subtraction fails, for example $2-5=-3$. Even equal inputs give 0, which is outside this set.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([3.7])[The identity is $(0,0)$ because adding zero in each coordinate changes nothing. The reverse of $(3,-5)$ is $(-3,5)$. In general $(a,b)+(-a,-b)=(0,0)$.]
    ]

    #block(breakable: false)[
      #solution([3.8])[The counts are $12-2=10$, $12-1=11$ and $12-0=12$. A row has $n-1$ shared sides, giving $4n-(n-1)=3n+1$. A common corner shares an endpoint but no match.]
    ]

    #block(breakable: false)[
      #solution([3.9])[The four-cell bend has three shared sides, giving thirteen matches. Two separated cells use eight, exceeding $3(2)+1=7$. For any arrangement $M<=4n$ because each cell needs at most four matches. Separated cells attain this bound.]
    ]

    #block(breakable: false)[
      #solution([3.10])[Both use thirteen matches, so this count cannot decide. The four cell centres in a row lie on one line. Those of the bend do not. All allowed moves preserve straight lines, so the change is impossible.]
    ]

    #block(breakable: false)[
      #solution([3.11])[Number the lamps from left to right. Switch pairs $(1,2)$, $(2,3)$, $(3,4)$ and $(4,5)$ in order. Each interior lamp changes twice and each end once. Even parity permits the target but does not by itself provide a way to reach it.]
    ]

    #block(breakable: false)[
      #solution([3.12])[We have $0<=x<=4$ and $y=8-2x$. The states are $(4,0),(3,2),(2,4),(1,6),(0,8)$. Each is one forward move from the previous state. The left box still contains a counter whenever the next move is needed.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 4]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([4.1])[Pair the cells across each row or down each column. The top left cell has just two possible partners. Either choice forces the remaining pair, so there are exactly two tilings.]
    ]

    #block(breakable: false)[
      #solution([4.2])[Use three vertical dominoes for the first tiling. For the second, keep the leftmost vertical domino and cover each remaining row with a horizontal one. This establishes that a rectangle can admit a tiling using both orientations.]
    ]

    #block(breakable: false)[
      #solution([4.3])[The odd multiples of 7 below 50 are 7, 21, 35 and 49. Their digit sums are 7, 3, 8 and 13. Only 35 works. The complete list establishes uniqueness.]
    ]

    #block(breakable: false)[
      #solution([4.4])[Choose $C=(2,3)$ and $D=(6,3)$. Both areas are $4 times 3/2=6$. For $C$ the two sloping sides have squared length 13. For $D$ the three squared lengths are 16, 45 and 13, all different.]
    ]

    #block(breakable: false)[
      #solution([4.5])[Take $\{(1,1),(2,2),(1,2),(2,1)\}$. Every pair has its reverse. Only $(3,3)$ is missing from the diagonal. Adding it repairs reflexivity and preserves symmetry because it is its own reverse.]
    ]

    #block(breakable: false)[
      #solution([4.6])[In the stated order the universal answers are true, true, false. The last set contains $-1$. The existential answers are all false. The empty set supplies neither a counterexample to the universal claim nor a witness to the existential one.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([4.7])[The first gives an ordinary triangle, the second a degenerate configuration and the third cannot close. All three round to 5.0. The rounded value alone cannot settle the question.]
    ]

    #block(breakable: false)[
      #solution([4.8])[The block uses twelve matches, so the claim makes no prediction about it. The T has four cells and three shared sides, hence $16-3=13$ matches. It is connected and cannot be tiled, so it refutes the claim.]
    ]

    #block(breakable: false)[
      #solution([4.9])[The converse says that every multiple of 6 is a multiple of 12. Take 6. More generally, $12k+6=6(2k+1)$ for every integer $k>=0$. These numbers leave remainder 6 on division by 12.]
    ]

    #block(breakable: false)[
      #solution([4.10])[At $x=-1$ the left side is 1. The square root selects the non-negative root, so $sqrt(x^2)=abs(x)$. This equals $x$ precisely on $[0,infinity)$.]
    ]

    #block(breakable: false)[
      #solution([4.11])[At 1 both sides are 2. The difference is $(x-1)^2/x$, positive for every other positive $x$. For negative $x$ the difference is negative, so all negative inputs fail. Zero remains inadmissible.]
    ]

    #block(breakable: false)[
      #solution([4.12])[The six top cells give three of each colour. The bottom cells are five columns apart and have opposite colours. Put a vertical domino at each end, then pair columns 2 and 3 and columns 4 and 5 along the top. Equal colour counts are compatible with either outcome.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 5]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([5.1])[The original convention ignores colours, so the answer stays the same. Under the revised convention each tiling has five possible positions for the blue domino. The count is multiplied by five.]
    ]

    #block(breakable: false)[
      #solution([5.2])[The lengths are positive integers, $2(5+7)=24$ and $5 times 7=35>=32$. We still need all other possibilities and a reason the list is complete. For the largest area we must exhibit a design and show that no admissible design has greater area.]
    ]

    #block(breakable: false)[
      #solution([5.3])[The first has a vertical domino at the left end and two horizontal pairs after it. The second has the vertical domino at the right end. The top left cell has different partners. Each uses $1+2+2=5$ columns and five dominoes.]
    ]

    #block(breakable: false)[
      #solution([5.4])[The set is $\{x in ZZ mid 1<=x<=6 ∧ x(12-x)>=32\}$. A strict inequality removes 4 because its area is exactly 32. The new set is $\{5,6\}$.]
    ]

    #block(breakable: false)[
      #solution([5.5])[Starting with V gives VVVV, VVH and VHV. Starting with H gives HVV and HH. Thus there are $3+2=5$ tilings. The groups cannot overlap because their first letters differ.]
    ]

    #block(breakable: false)[
      #solution([5.6])[The counts are $T_6=8+5=13$ and $T_7=13+8=21$. Two fixed end columns leave five complete columns. Every tiling of these fits between the two Vs, so there are eight possibilities.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([5.7])[From 6 we obtain 12 and 11. From 8 we obtain 16 and 13. To reach 20 on the last move we would need 10 or 15. Neither occurs in $\{11,12,13,16\}$, so there is no solution.]
    ]

    #block(breakable: false)[
      #solution([5.8])[For 5 solve $2x+1=5$ and $2x+1=-5$, giving 2 and $-3$. Zero requires $2x+1=0$, giving only $-1/2$. A negative display is impossible because absolute values are non-negative.]
    ]

    #block(breakable: false)[
      #solution([5.9])[Two horizontal dominoes form one H. With four Vs this gives five positions for H. Two H blocks leave two Vs. The six orders are HHVV, HVHV, HVVH, VHHV, VHVH and VVHH.]
    ]

    #block(breakable: false)[
      #solution([5.10])[Stage 25 uses 1300. Stage 26 uses 1404 and stage 27 uses 1512. The largest side is 26 and 96 matches remain. Strict increase rules out any stage using exactly 1500.]
    ]

    #block(breakable: false)[
      #solution([5.11])[The inequality alone permits them. But $d$ was defined as a non-negative distance. Substituting $-2$ or $-1$ simply gives 8 by 4 or 7 by 5, repeating two designs with their sides exchanged.]
    ]

    #block(breakable: false)[
      #solution([5.12])[Write the sides as $s/2-d$ and $s/2+d$. Their product is $(s/2)^2-d^2$, largest at the smallest possible $d$. For $s=2k$ choose $d=0$ and sides $k,k$. For $s=2k+1$ choose $d=1/2$ and sides $k,k+1$.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 6]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([6.1])[Assume a domino tiling exists. Its $m$ dominoes cover one dark cell each, giving $m$ dark cells. A T made from three cells in a row and one below the middle has a three-to-one colour split despite having four cells.]
    ]

    #block(breakable: false)[
      #solution([6.2])[If $n=12k$ with $k$ an integer, then $n=6(2k)$, so 6 divides $n$. If $n=6j$ with $j$ an integer, then $n=2(3j)$, so $n$ is even. Together the steps show that every multiple of 12 is even.]
    ]

    #block(breakable: false)[
      #solution([6.3])[Since $40=8(5)$, it is divisible by 4. Since 14 is not divisible by 4, it cannot be divisible by 8. Divisibility by 4 alone leaves both possibilities open, as 8 and 12 show.]
    ]

    #block(breakable: false)[
      #solution([6.4])[If 8 divides the number, then 4 divides it. If $n=4k$, then $n^2=16k^2$. Since 16 does not divide the square, 8 cannot divide the number. This excludes 24. Of 18 and 30 only 30 is divisible by 5, and $900=16(56)+4$ confirms the square condition.]
    ]

    #block(breakable: false)[
      #solution([6.5])[Affirming the consequent gives “6 is even, so it is a multiple of 10”. Denying the antecedent gives “6 is not a multiple of 10, so it is odd”. Both conclusions are false. The original implication remains true.]
    ]

    #block(breakable: false)[
      #solution([6.6])[Writing $n=2k$ already asserts evenness. If, for example, we know $n=6j$ for some integer $j$, then $k=3j$ supplies the required integer without assuming the conclusion.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([6.7])[The four values 11, 13, 17 and 23 are all prime. The wider claim covers infinitely many further inputs. At 10 the output is $100+10+11=121=11^2$, so the universal statement is false.]
    ]

    #block(breakable: false)[
      #solution([6.8])[At $x=1$ both expressions are 4. At $x=3$ the fraction is 4 but $x+3=6$. The original domain is $RR without \{0\}$. The term 3 in the numerator lacks a factor of $x$.]
    ]

    #block(breakable: false)[
      #solution([6.9])[The root is $abs(x-2)$. Thus $x-2=3$ or $x-2=-3$, giving 5 or $-1$. Using $x-2$ alone loses $-1$, for which $x-2$ is negative.]
    ]

    #block(breakable: false)[
      #solution([6.10])[The denominator excludes $-1$. For every other real input factoring gives $((x-1)(x+1))/(x+1)=x-1$. The solution set is $RR without \{-1\}$. Cancellation cannot define the original fraction at the excluded point.]
    ]

    #block(breakable: false)[
      #solution([6.11])[Now $a-b=1$, so cancellation by this factor would be allowed in a true equality. But line 1 already gives $4=2$, which is false. The changed inputs remove the original premise that justified line 1.]
    ]

    #block(breakable: false)[
      #solution([6.12])[Write the triple as $m-1,m,m+1$ with $m$ any integer. The sum is $3m$, a multiple of 3. The calculation holds without a sign restriction, so it also covers zero and negative entries.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 7]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([7.1])[The outside takes $3+3+2=8$ panels. Two dividers bring the total to ten. Use the outside length, $8 times 2=16$ metres. For a uniform border, ask for the cost per metre and check whether any openings must be left clear.]
    ]

    #block(breakable: false)[
      #solution([7.2])[We need $2r<=7$ and $2c<=11$. Integer values give $r<=3$ and $c<=5$. Three rows of five fit, giving 15 plots. A metre remains in each direction.]
    ]

    #block(breakable: false)[
      #solution([7.3])[There are eight outside panels and four dividers. Alternatively count three horizontal runs of two and three vertical runs of two. Both give 12, whereas the rule gives 13. The last corner plot can share two sides with plots already in place.]
    ]

    #block(breakable: false)[
      #solution([7.4])[The old bottom edge becomes a divider. We add four panels below and five upright, giving nine. In general we add $c+(c+1)=2c+1$. Subtracting the formulas gives $2(r+1)c+r+1+c-(2r c+r+c)=2c+1$.]
    ]

    #block(breakable: false)[
      #solution([7.5])[For $c=1$ we get $3r+1$, the familiar row count after rotation. With $r=0$ the expression gives $c$. The grid count would retain a single line of panels. A garden with no plots needs no enclosure, and zero rows lie outside the stated domain.]
    ]

    #block(breakable: false)[
      #solution([7.6])[With two rows $5c+2<=30$, so five columns fit, using 27 panels for ten plots. A sixth column needs five extra panels, bringing the total to 32.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([7.7])[The minimum available length is 8.03 metres. Four panels could span $4 times 2.01=8.04$ metres. They might exceed the available length by 0.01 metres. Measuring the actual four panels would reduce the uncertainty.]
    ]

    #block(breakable: false)[
      #solution([7.8])[Adding $F(a,c)+F(r-a,c)$ gives $2r c+r+2c$, an increase of $c$. We need the path width $w$ in metres. The required distance across the rows is now $2r+w$ metres, ignoring posts.]
    ]

    #block(breakable: false)[
      #solution([7.9])[Two rows of seven give 14 plots with 37 panels. Three rows of five give 15 with 38, so both fit. Thirteen would require 40. This refutes the conjecture that every smaller positive count must also be feasible.]
    ]

    #block(breakable: false)[
      #solution([7.10])[Four rows remain impossible with $r<=c$. For one, two and three rows the largest column counts are 9, 5 and 3. The unique optimum up to rotation is two by five with ten plots. The three-by-three square has nine. Minimising the difference between dimensions alone can miss the best use of a budget.]
    ]

    #block(breakable: false)[
      #solution([7.11])[With shared dividers and no paths, 31 panels can enclose twelve plots in three rows of four, the maximum for a filled rectangle. Before inviting the families, check whether the site can accommodate the plan and whether everyone can reach their plot.]
    ]

    #block(breakable: false)[
      #solution([7.12])[Start with a three-by-three plan using $18+3+3=24$ panels. Remove its centre plot. Each of its four edges borders a remaining plot, so all 24 panels stay. We require a fence around the hole wherever it touches a plot.]
    ]
  ]
]
