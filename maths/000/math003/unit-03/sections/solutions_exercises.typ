#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[The pairs are $(3,6),(4,5),(5,4),(6,3)$. The first value must lie between 3 and 6 and fixes the second. Sorting leaves $(3,6)$ and $(4,5)$.]
    ]

    #block(breakable: false)[
      #solution([1.2])[With red larger we have $(3,1),(4,2),(5,3),(6,4)$. Exchanging coordinates gives four more with blue larger. The groups cannot overlap. There are eight outcomes.]
    ]

    #block(breakable: false)[
      #solution([1.3])[The low totals contribute $1+2+3=6$. Totals 10, 11 and 12 contribute $3+2+1=6$. No total satisfies both conditions, so the count is 12.]
    ]

    #block(breakable: false)[
      #solution([1.4])[There are $3+2=5$ first branches since exactly one food item is chosen. Each has four drink branches. The total is $5 times 4=20$.]
    ]

    #block(breakable: false)[
      #solution([1.5])[There are six captains to choose from. Removing the chosen person always leaves five possible deputies. Each appointment fixes both roles, giving $6 times 5=30$.]
    ]

    #block(breakable: false)[
      #solution([1.6])[There are $3 times 2^3=24$. With A at both ends, the middle two symbols must both differ from A and from each other. Only ABCA and ACBA work.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([1.7])[Ending in 0 gives $4 times 3=12$. Ending in 2 or 4 gives $2 times 3 times 3=18$, since the first digit cannot be zero or the chosen ending. There are 30 numbers.]
    ]

    #block(breakable: false)[
      #solution([1.8])[The two formats have different lengths. The first gives $4^2=16$ and the second $4 times 10^2=400$. The disjoint total is 416.]
    ]

    #block(breakable: false)[
      #solution([1.9])[There are $40-7=33$ who attended at least one. Thus $23+19-33=9$ attended both.]
    ]

    #block(breakable: false)[
      #solution([1.10])[There are 15, 10 and 6 multiples respectively. Multiples of 6, 10 and 15 contribute 5, 3 and 2 overlaps. Only 30 belongs to all three. The total is $31-10+1=22$.]
    ]

    #block(breakable: false)[
      #solution([1.11])[Of $6^3=216$ outcomes, $5^3=125$ have no 6. This leaves 91. For exactly one, choose its position in three ways and the other two values in five ways each, giving 75.]
    ]

    #block(breakable: false)[
      #solution([1.12])[Start with $10^4$. Subtract $9^4$ twice. Strings using neither 0 nor 1 were removed twice, so restore $8^4$. This gives $10000-13122+4096=974$.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 2]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([2.1])[There are $binom(5,2)=10$ pairs. Either member can chair, giving 20 assignments. Swapping the two names changes only the assignment with distinct roles.]
    ]

    #block(breakable: false)[
      #solution([2.2])[Cancel $9!$ to get $12 times 11 times 10=1320$. This counts the possible first, second and third places among twelve runners without ties.]
    ]

    #block(breakable: false)[
      #solution([2.3])[Treat the pair as a single block. The block and four other books have $5!$ orders. The pair has two internal orders, giving $2 times 5! = 240$. Each valid row determines its block uniquely.]
    ]

    #block(breakable: false)[
      #solution([2.4])[Choose one of four slots and fill the rest in $P(6,3)=120$ ways. This gives 480. Equivalently, subtract the schedules omitting the speaker to get $P(7,4)-P(6,4)=840-360=480$.]
    ]

    #block(breakable: false)[
      #solution([2.5])[There are $4^5=1024$ unrestricted codes. With unequal neighbours the first letter has four choices and each later letter has three. This gives $4 times 3^4=324$.]
    ]

    #block(breakable: false)[
      #solution([2.6])[Three As and two Ns give $6! slash (3! times 2!)=60$. Choose three A positions in $binom(6,3)=20$ ways, then two N positions in $binom(3,2)=3$ ways. The last position holds B.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([2.7])[There are $binom(10,4)=210$ committees. With both particular people included, two others come from eight, giving 28 exclusions. This leaves 182.]
    ]

    #block(breakable: false)[
      #solution([2.8])[Team first gives $binom(12,5) times 5$. Captain first gives $12 binom(11,4)$. Both count the same appointments, so $792 times 5=12 times 330=3960$.]
    ]

    #block(breakable: false)[
      #solution([2.9])[Teams of three including the player need two of the other seven, giving 21. Those excluding the player need three of seven, giving 35. Thus $binom(8,3)=21+35=56$.]
    ]

    #block(breakable: false)[
      #solution([2.10])[Row four gives $16x^4+32x^3 y+24x^2 y^2+8x y^3+y^4$. At $x=y=1$ the sum is $16+32+24+8+1=81=3^4$.]
    ]

    #block(breakable: false)[
      #solution([2.11])[Choose three of five factors to supply $-2x$. Each choice contributes $(-2)^3 x^3$, so the coefficient is $binom(5,3)(-2)^3=-80$. The odd number of negative factors gives the minus sign.]
    ]

    #block(breakable: false)[
      #solution([2.12])[Two choices per person give $2^8=256$. Grouping by size gives $sum_(k=0)^8 binom(8,k)$. Setting $a=b=1$ in the binomial theorem gives the same equality since each power of 1 equals 1.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 3]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([3.1])[The calculation has a fixed answer, 1024. Repeating it may reveal an error. The tosses produce two trials whose results may differ even when both are recorded correctly.]
    ]

    #block(breakable: false)[
      #solution([3.2])[The records are RR, RB and BR. Red counts are 1 and 2. Labelling the reds distinguishes six equally likely ordered draws. Each colour record occurs twice, so each has probability $1/3$.]
    ]

    #block(breakable: false)[
      #solution([3.3])[The sets are $\{3,5\}$, $\{1,3,4,5,6\}$ and $\{1,2\}$ respectively. Only $B^c$ occurs on a 2.]
    ]

    #block(breakable: false)[
      #solution([3.4])[For example, a total of 13 is impossible, a total between 2 and 12 inclusive is certain, and a total of 2 contains just $(1,1)$. An elementary event has one outcome, so it cannot contain two different pairs.]
    ]

    #block(breakable: false)[
      #solution([3.5])[The favourable numbers are 9, 12, 15 and 18, giving $4/20=1/5$. Checking 12 establishes membership for one card. We need all favourable cards and their weights.]
    ]

    #block(breakable: false)[
      #solution([3.6])[For 6 the pairs are $(1,5),(2,4),(3,3),(4,2),(5,1)$. For 10 they are $(4,6),(5,5),(6,4)$. The probabilities are $5/36$ and $3/36$ respectively.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([3.7])[There are $binom(5,3)=10$ teams. With Ana fixed we choose two from four, giving six teams and probability $6/10=3/5$. The $binom(4,3)=4$ teams without her account for the rest.]
    ]

    #block(breakable: false)[
      #solution([3.8])[The known weights total 0.65, so $x=0.35$. Only A is a vowel, giving 0.15. The fraction $1/4$ assumes equal weights, which the model does not assign.]
    ]

    #block(breakable: false)[
      #solution([3.9])[The weights sum to 1 but the third is negative. For example 0.6, 0.3 and 0.1 are non-negative and sum to 1. Other splits of the remaining 0.4 are possible.]
    ]

    #block(breakable: false)[
      #solution([3.10])[The proportions are $9/20=0.45$ and $15/30=0.50$. Overall $24/50=0.48$. The simple average 0.475 gives equal weight to blocks of unequal sizes.]
    ]

    #block(breakable: false)[
      #solution([3.11])[The last 500 trials contain $141-71=70$ eights. The relative frequency $70/500=0.14$ is slightly above $5/36 approx 0.1389$. Finite runs can fluctuate, so this discrepancy alone does not establish a fault.]
    ]

    #block(breakable: false)[
      #solution([3.12])[The reported proportion 0.48 describes selected evenings. The first games in that record are all wins, while evenings starting with losses are absent. Decide the observation period in advance and record every game under the same rules, including all losses.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 4]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([4.1])[The three known weights sum to 0.80, leaving $x=0.20$. The largest possible pair has probability $0.35+0.27=0.62$, so 0.70 is impossible.]
    ]

    #block(breakable: false)[
      #solution([4.2])[The extra part has probability $0.61-0.38=0.23$. Since $A union B=B$, neither event has probability $1-0.61=0.39$.]
    ]

    #block(breakable: false)[
      #solution([4.3])[The excluded pairs are $(5,6),(6,5),(6,6)$. Thus the probability is $1-3/36=11/12$.]
    ]

    #block(breakable: false)[
      #solution([4.4])[There are $binom(8,3)=56$ teams. Neither sibling occurs in $binom(6,3)=20$, so the answer is $36/56=9/14$. Exactly one gives $2 binom(6,2)=30$ teams and both give six more.]
    ]

    #block(breakable: false)[
      #solution([4.5])[The total 5 is odd and cannot be 6, so $A$ is disjoint from both other events. $B$ and $C$ share $(3,3)$. There are $4+6+5-1=14$ winning pairs, giving $14/36=7/18$.]
    ]

    #block(breakable: false)[
      #solution([4.6])[Their union has probability $0.12+0.33+0.40=0.85$. The missing region has probability 0.15, so the events cannot cover the whole space.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([4.7])[Concert only gives 0.40, workshop only 0.24 and both 0.18. The union has probability 0.82, leaving 0.18 for neither. Exactly one has probability $0.40+0.24=0.64$.]
    ]

    #block(breakable: false)[
      #solution([4.8])[The overlap is $0.48+0.57-0.81=0.24$. Removing it from $B$ leaves $0.57-0.24=0.33$.]
    ]

    #block(breakable: false)[
      #solution([4.9])[An overlap of 0.40 gives union probability 1.05. The minimum is 0.45, attained with regions 0.35, 0.45, 0.20 and 0 for first only, both, second only and neither. The maximum 0.65 occurs when the second event lies inside the first.]
    ]

    #block(breakable: false)[
      #solution([4.10])[Each split gives W with $4/6$ and B with $2/6$. In order WW, WB, BW, BB the weights are $16/36,8/36,8/36,4/36$. The two mixed paths give $16/36=4/9$.]
    ]

    #block(breakable: false)[
      #solution([4.11])[The first split is unchanged. After W the next W and B weights are $3/5,2/5$. After B they are $4/5,1/5$. The mixed paths give $8/30+8/30=8/15$, greater than $4/9$.]
    ]

    #block(breakable: false)[
      #solution([4.12])[The paths are G, SG and SSG. Their probabilities are $3/5$, $(2/5)(3/4)=3/10$ and $(2/5)(1/4)(3/3)=1/10$. They sum to 1. After two silvers only gold remains, so the last draw is certain to be gold.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 5]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([5.1])[The pairs are $(3,6),(4,5),(5,4),(6,3)$. Two of four have even red, giving $1/2$. With even red there are 18 pairs, of which the same two qualify, giving $2/18=1/9$.]
    ]

    #block(breakable: false)[
      #solution([5.2])[The remaining weight is 0.75, of which 0.25 belongs to B. The answer is $1/3$. If D had weight 1, its complement would have weight zero and the ratio would be undefined.]
    ]

    #block(breakable: false)[
      #solution([5.3])[The counts for both, quiz only, puzzle only and neither are 30, 42, 20 and 28. The joint probability is $30/120=1/4$. Among quiz entrants $30/72=5/12$ entered the puzzle contest. Among puzzle entrants $30/50=3/5$ entered the quiz.]
    ]

    #block(breakable: false)[
      #solution([5.4])[The product gives $0.60 times 0.35=0.21$. Dividing by 0.50 gives $P(A ∣ B)=0.42$. The union has probability $0.60+0.50-0.21=0.89$.]
    ]

    #block(breakable: false)[
      #solution([5.5])[The path has probability $(4/7)(3/6)=2/7$. Black second has probability $2/7+(3/7)(2/6)=3/7$. Hence white first given black second has probability $(2/7) slash (3/7)=2/3$.]
    ]

    #block(breakable: false)[
      #solution([5.6])[The paths WWB, WBW and BWW each have weight $(4 times 3 times 3)/(7 times 6 times 5)=6/35$. Their sum is $18/35$. Counting subsets gives $binom(4,2)binom(3,1) slash binom(7,3)=18/35$.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([5.7])[Among 5 and 6, one of two is even. Thus $P(A ∣ B)=1/2=P(A)$ and the pair is independent. Among 4, 5 and 6, two of three are even. Hence $A$ and $C$ are dependent.]
    ]

    #block(breakable: false)[
      #solution([5.8])[Disjoint events give 0.65. Independence gives overlap $0.40 times 0.25=0.10$, hence union 0.55. The overlap cannot be both zero and 0.10.]
    ]

    #block(breakable: false)[
      #solution([5.9])[The contributions are $0.50 times 0.01=0.005$, $0.30 times 0.02=0.006$ and $0.20 times 0.05=0.010$. Their sum is 0.021. The third machine contributes the most defects despite its smaller output.]
    ]

    #block(breakable: false)[
      #solution([5.10])[Divide each contribution by 0.021. The results are $5/21,6/21,10/21$, summing to 1. The third machine supplies about 47.6% of defective parts, although it makes only 20% of all parts.]
    ]

    #block(breakable: false)[
      #solution([5.11])[There are 125 unwanted and 2375 ordinary messages. The filter flags 100 unwanted and 95 ordinary messages. Among 195 flags the unwanted fraction is $100/195=20/39$, about 51.3%.]
    ]

    #block(breakable: false)[
      #solution([5.12])[The two contributions must agree, so $0.90p=0.10(1-p)$. This gives $p=0.10$. Of 100 unwanted messages 90 are flagged, and of 900 ordinary messages 90 are flagged. Exactly half of the 180 flags are genuine.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 6]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([6.1])[In order TT, TH, HT, HH the values of $X$ are 0, 1, 1, 2 and those of $Y$ are 1, 0, 0, 1. When $Y=1$, either zero or two heads occurred, so $X$ cannot always be recovered.]
    ]

    #block(breakable: false)[
      #solution([6.2])[The values are 1 through 6. Both dice must be at most 3, giving $9/36$. Four pairs have both values at most 2. Removing these gives $P(M=3)=5/36$.]
    ]

    #block(breakable: false)[
      #solution([6.3])[The total gives $3q+0.4=1$, so $q=0.2$. Draw separate bars of heights 0.2, 0.4 and 0.4 at $-1,0,2$. The last two masses give 0.8.]
    ]

    #block(breakable: false)[
      #solution([6.4])[The masses at 0, 2 and 6 are $3/6,2/6,1/6$. The mean is $(0+4+6)/6=5/3$ points. A fixed fee of $5/3$ points subtracts that amount from every award and makes the mean net gain zero.]
    ]

    #block(breakable: false)[
      #solution([6.5])[The prediction is $2(0.5)+3(0.3)+5(0.2)=2.9$ minutes. The record gives $(8+15+5)/10=2.8$ minutes. The observed average is 0.1 minute lower.]
    ]

    #block(breakable: false)[
      #solution([6.6])[Both means are 3. Game A has no spread. In B both deviations have magnitude 3, so the variance is 9 and the standard deviation is 3 points. Only B can pay at least 5, with probability $1/2$.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([6.7])[The mean is $0.50+1=1.5$. The weighted squared distances are 0.5625, 0.125 and 1.5625. They sum to 2.25, giving standard deviation 1.5. The largest contribution comes from 4.]
    ]

    #block(breakable: false)[
      #solution([6.8])[The values become 5, 6 and 9. The mean rises by five to 6.5. Each value and the mean move together, so all deviations are unchanged. The standard deviation remains 1.5 points.]
    ]

    #block(breakable: false)[
      #solution([6.9])[The mean is $p$. The variance is $(1-p)p^2+p(1-p)^2=p(1-p)(p+1-p)=p(1-p)$. At 0.20 the variance is 0.16 and the standard deviation is 0.40.]
    ]

    #block(breakable: false)[
      #solution([6.10])[The count ranges from 0 to 5. Choose the two hit positions in $binom(5,2)=10$ ways. The probability is $10(0.4)^2(0.6)^3=0.3456$. At least one hit has probability $1-(0.6)^5=0.92224$.]
    ]

    #block(breakable: false)[
      #solution([6.11])[The red count ranges from 0 to 4. The prediction is $(0.6)^4=0.1296$. After a red, the next red probability falls to $5/9$. The actual probability is $binom(6,4) slash binom(10,4)=15/210=1/14$.]
    ]

    #block(breakable: false)[
      #solution([6.12])[For 0, 1, 2 and 3 successes the masses are $27/64,27/64,9/64,1/64$. They sum to 1. The mean is $(27+18+3)/64=3/4$. Zero and one tie for the largest probability. The mean lies between them.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Exercises — Section 7]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([7.1])[The unit is a loan. The population is all loans that month and the sample consists of 40 Monday loans. Code is categorical, renewals discrete and duration continuous. Monday borrowers may have different borrowing habits from weekend borrowers.]
    ]

    #block(breakable: false)[
      #solution([7.2])[For 0, 1 and 2 the counts are 2, 4 and 2 and the proportions are 0.25, 0.50 and 0.25. A bar chart compares counts. A line graph in trial order reveals consecutive ones on trials 4 and 5.]
    ]

    #block(breakable: false)[
      #solution([7.3])[Divide by widths 2, 4 and 2 to obtain 3, 2 and 2 observations per minute. The first interval has the greatest density. The second contains more observations over twice the width.]
    ]

    #block(breakable: false)[
      #solution([7.4])[The mean is $42/6=7$, median 4.5 and mode 4 minutes. The revised mean is $30/6=5$ minutes, with median and mode unchanged. Only the mean always recovers the total when multiplied by the count.]
    ]

    #block(breakable: false)[
      #solution([7.5])[There are $12 times 7+8 times 12=180$ points for 20 players, giving 9 points each on average. The simple average 9.5 gives the smaller, higher-scoring room too much weight.]
    ]

    #block(breakable: false)[
      #solution([7.6])[The median is 6. Omitting it gives half medians 2.5 and 10. The range is $19-1=18$ and the interquartile range is 7.5. Rank $ceil(0.8 times 9)=8$ gives 11.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([7.7])[The mean is 3 minutes. Absolute deviations sum to 4 and squares to 8. The mean absolute deviation is 1 minute. Descriptive variance is 2 square minutes and standard deviation $sqrt(2)$ minutes. Corrected variance is $8/3$ square minutes.]
    ]

    #block(breakable: false)[
      #solution([7.8])[The first four dots lie on $y=2x$. The distant low point at $(9,1)$ weakens and reverses the direction of the linear association. Check the record and the circumstances. Its influence alone does not justify removal.]
    ]

    #block(breakable: false)[
      #solution([7.9])[Completers may differ from those who left. Self-reports do not measure a causal effect. Randomly assign new volunteers to training and comparison groups, use the same performance tests before and after, and track dropout in both groups.]
    ]

    #block(breakable: false)[
      #solution([7.10])[The gain is 12 percentage points, or $12/60=20%$ relative to the starting rate. The visible heights are 6 and 18 points, a ratio of 3. The real ratio is $72/60=1.2$.]
    ]

    #block(breakable: false)[
      #solution([7.11])[The ten pairs split into 1, 6 and 3 by $binom(2,2)$, $3 times 2$ and $binom(3,2)$. The model mean is 1.2. The data give $(32+28)/50=1.2$. One red occurred in $32/50=0.64$ of games against a model probability of 0.60.]
    ]

    #block(breakable: false)[
      #solution([7.12])[The eight sequences give masses $1/8,3/8,3/8,1/8$ by choosing head positions. The model mean is 1.5. The observed mean is $(28+68+30)/80=1.575$. A finite record can exceed 1.5 under the fair model. This difference alone proves no bias.]
    ]
  ]
]
