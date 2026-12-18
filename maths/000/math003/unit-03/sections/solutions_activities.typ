#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[The list is $(2,6),(3,5),(4,4),(5,3),(6,2)$. A red 1 would require a blue 7. Exchanging the two equal coordinates leaves $(4,4)$ unchanged. There are five outcomes.]
    ]

    #block(breakable: false)[
      #solution([1.2])[The first pair appears twice. The three distinct pairs occupy every cell containing 10. Sorting each pair merges $(4,6)$ and $(6,4)$, leaving just $(4,6)$ and $(5,5)$.]
    ]

    #block(breakable: false)[
      #solution([1.3])[Totals 2, 3 and 4 contribute 1, 2 and 3 cells. Red values 1, 2 and 3 contribute 3, 2 and 1 cells respectively. Both counts give six. Each grouping puts every winner into exactly one part.]
    ]

    #block(breakable: false)[
      #solution([1.4])[Keep the six doubles. The second case consists of pairs totalling 8 with unequal entries. Excluding $(4,4)$ leaves four pairs. There are ten winners.]
    ]

    #block(breakable: false)[
      #solution([1.5])[There are three initial branches, each with two endings. The groups are A1 and B1, A2 and B2, A3 and B3. The count is $3 times 2=6$. Changing the order of the decisions leaves the printed badges unchanged.]
    ]

    #block(breakable: false)[
      #solution([1.6])[There are $3 times 5 times 2=30$ badges. With the square fixed and the digit chosen from 0, 2 and 4, there are $3 times 3 times 1=9$.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([1.7])[The first digit has three non-zero choices. The second can be zero but cannot repeat the first, leaving three. The third has two choices. There are $3 times 3 times 2=18$ numbers.]
    ]

    #block(breakable: false)[
      #solution([1.8])[The last digit is 1 or 3. Either leaves two non-zero first digits and then two middle digits. There are $2 times 2 times 2=8$ odd numbers. Adding the ten even numbers gives all 18 distinct-digit numbers.]
    ]

    #block(breakable: false)[
      #solution([1.9])[The first intersection contains only $(6,2)$. There are $6+5-1=10$ pairs. A red 6 cannot give a total of 5, so the second intersection is empty. The count is $6+4=10$ again.]
    ]

    #block(breakable: false)[
      #solution([1.10])[The counts for exactly two are $5-2=3$, $4-2=2$ and $3-2=1$, giving six. Of the 14 chess players, three played only chess and cards, two only chess and puzzles, and two all three. Seven played chess alone.]
    ]

    #block(breakable: false)[
      #solution([1.11])[A first zero in position one leaves $4 times 4=16$ choices. In position two it gives $3 times 4=12$. In position three it gives $3 times 3=9$. The sum is 37. Without “first”, 000 would occur in all three groups.]
    ]

    #block(breakable: false)[
      #solution([1.12])[Of the six doubles, only $(4,4)$ lies on either diagonal. It already wins with a total of 8. Thus there are $11+6-1=16$ winners and $36-16=20$ losers.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 2]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([2.1])[The records are ABC, ABD, ACD and BCD. Each team omits exactly one player, respectively D, C, B and A. Every possible omission occurs once.]
    ]

    #block(breakable: false)[
      #solution([2.2])[There are four choices of captain. Omit one of the three remaining people to determine the two teammates. This gives $4 times 3=12$. Either teammate can become deputy, giving $12 times 2=24$.]
    ]

    #block(breakable: false)[
      #solution([2.3])[There are $5! = 120$ orders. Fixing the book at the left leaves $4! = 24$ orders. The right gives another 24. One book cannot occupy both ends, so the total is 48.]
    ]

    #block(breakable: false)[
      #solution([2.4])[Eight objects take 40320 seconds, or 11 hours 12 minutes. Nine take $9 times 40320=362880$ seconds, or 100 hours 48 minutes. One extra object multiplies the time by nine.]
    ]

    #block(breakable: false)[
      #solution([2.5])[There are $6 times 5=30$ programmes. Each extends to $4!$ full orders, so $6! slash 4! = 30$. With no slots, $P(6,0)=6! slash 6! = 1$ counts the empty programme.]
    ]

    #block(breakable: false)[
      #solution([2.6])[LEVEL contains two Ls, two Es and one V. There are $5! slash (2! times 2!)=30$ arrangements. Free choice gives $3^5=243$ strings, including strings such as VVVVV.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([2.7])[There are $binom(7,2)=7 times 6 slash 2=21$ pairs. Each has two possible first servers, giving 42 assignments. Equivalently, choose a server in seven ways and a partner in six.]
    ]

    #block(breakable: false)[
      #solution([2.8])[Remove two of twelve, giving $binom(12,2)=66$. If a photograph is protected, both removals come from the other eleven. There are $binom(11,2)=55$ choices.]
    ]

    #block(breakable: false)[
      #solution([2.9])[The row is $1,7,21,35,35,21,7,1$. With Ana there are $binom(6,2)=15$ teams and without her $binom(6,3)=20$. The next entry counts selections of four, the complements of selections of three.]
    ]

    #block(breakable: false)[
      #solution([2.10])[Use $a=x$ and $b=-2$. The expansion is $x^3-6x^2+12x-8$. The term in $x$ contains $(-2)^2$, so its coefficient is positive. At 2 the result is $8-24+24-8=0$, as required.]
    ]

    #block(breakable: false)[
      #solution([2.11])[The first digit excludes zero. The second excludes the first digit but allows zero. The third excludes two digits. Thus $9 times 9 times 8=648$ codes are available, giving $504 times 648=326592$ registrations.]
    ]

    #block(breakable: false)[
      #solution([2.12])[A team with two experienced players has two possible first choices, and one with three has three. The product counts teams with one designated experienced leader. It gives $60+2 times 45+3 times 6=168$ such appointments.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 3]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([3.1])[There is one roll and there are two observations of its result. Covering the die hides information but leaves the face unchanged. To obtain a second trial, roll the die again and record the new upper face.]
    ]

    #block(breakable: false)[
      #solution([3.2])[The ordered space is $\{"HH","HT","TH","TT"\}$. The count space is $\{0,1,2\}$. A count of one could come from HT or TH, so the order cannot be recovered.]
    ]

    #block(breakable: false)[
      #solution([3.3])[In the pair space, total 7 contains six pairs and is compound. Total 12 contains only $(6,6)$ and is elementary. In the total space the events are the singletons $\{7\}$ and $\{12\}$, so both are elementary.]
    ]

    #block(breakable: false)[
      #solution([3.4])[The first means at least one test fails, giving $\{1,2,3,5\}$. The second means both tests fail, giving $\{1,3\}$. For example, 2 passes the evenness test but fails the size test, so it belongs only to the first event.]
    ]

    #block(breakable: false)[
      #solution([3.5])[For 5 the remainder is 1, although $5>3$. For 6 it is zero and $6>3$, so 6 qualifies. Checking two winners proves that they qualify. To exclude every other face, observe that the only even faces are 2, 4 and 6 and that 2 fails the size test.]
    ]

    #block(breakable: false)[
      #solution([3.6])[The winning numbers are 4, 6, 8, 10 and 12. Each has weight $1/12$, giving $5/12$. Changing the sample space changes both the number of qualifying outcomes and the weight of each one.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([3.7])[The record $(1,3,5)$ has no win. Under the stated assumption that earlier rolls do not affect the next one, the probability on the third roll is still $1/3$.]
    ]

    #block(breakable: false)[
      #solution([3.8])[Only $(1,1)$ gives 2, so its probability is $1/36$. The pairs $(5,6)$ and $(6,5)$ give 11, so its probability is $2/36=1/18$. The friend assumes that the totals have equal weights. Counting their cells disproves this under our model.]
    ]

    #block(breakable: false)[
      #solution([3.9])[For example, exchange the weights of 4 and 6 to give 0.30 and 0.25. Another choice is 0.35 and 0.20. Leave the other four weights unchanged in each case. The combined probability alone cannot determine the individual weights.]
    ]

    #block(breakable: false)[
      #solution([3.10])[The second row contains one 8, giving $1/10=0.10$ for that block. The first row has two more, giving $3/20=0.15$ for the full record. The trial sets and denominators differ.]
    ]

    #block(breakable: false)[
      #solution([3.11])[There were $71-29=42$ sevens and $71-30=41$ eights in those 300 trials. The extra seven cancelled the one-roll lead held by eight after 200 trials.]
    ]

    #block(breakable: false)[
      #solution([3.12])[The last row and last column contain eleven different cells, including $(6,6)$ once. Only $(1,6)$ and $(6,1)$ give 7. The retained rolls favour a proportion of $2/11$ rather than $6/36$. A longer filtered record still omits the other 25 cells.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 4]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([4.1])[The total is 1 but the third weight is negative. Changing only one weight would change the total. One repair is to lower 0.65 to 0.60 and raise the last weight to zero.]
    ]

    #block(breakable: false)[
      #solution([4.2])[Take $A=\{u\}$ and $B=\{u,w\}$. Adding $w$ leaves the probability unchanged. With positive weights, every strict enlargement adds at least one positive amount, so equality would be impossible.]
    ]

    #block(breakable: false)[
      #solution([4.3])[The pairs $(1,3),(2,2),(3,1)$ now lose. There are six losses, so the probability of winning is $1-6/36=5/6$. The new winning set is smaller, as the decrease from $11/12$ confirms.]
    ]

    #block(breakable: false)[
      #solution([4.4])[There are $6^3=216$ triples. Avoiding 6 gives $5^3=125$, so at least one has probability $91/216$. Exactly one has probability $3 times 5^2 slash 216=75/216$. The difference $16/216$ covers two or three sixes.]
    ]

    #block(breakable: false)[
      #solution([4.5])[$A=\{1,2\}$ is disjoint from both $B=\{5,6\}$ and $C=\{3,4,5,6\}$. Only $A$ and $C$ are complementary. Since $B subset.eq C$, those two overlap. The requested probability is $2/6+2/6=2/3$.]
    ]

    #block(breakable: false)[
      #solution([4.6])[There are $binom(6,2)=15$ pairs. The counts for zero, one and two reds are 3, 9 and 3. The probabilities are $3/15,9/15,3/15$. Matching has probability $6/15=2/5$, unchanged from $4/10$.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([4.7])[The two outer parts of the circles give $0.25+0.15=0.40$. At least one has probability 0.70. The difference 0.30 is the intersection, where both games were played.]
    ]

    #block(breakable: false)[
      #solution([4.8])[A double has total $2k$, which is even. It cannot give 7. The intersection is empty, so the probability is $6/36+6/36=1/3$.]
    ]

    #block(breakable: false)[
      #solution([4.9])[The intersection is contained in the smaller event, so it has probability at most 0.60. Place that event inside the larger one, with 0.10 in the larger event alone and 0.30 outside. Subtracting overlaps from 1.30 gives union probabilities from 0.70 to 1 inclusive.]
    ]

    #block(breakable: false)[
      #solution([4.10])[The counts in tree order are 9, 6, 6 and 4, summing to 25. RB and BR give $12/25$. The four colour sequences have unequal weights, so their number alone cannot determine the answer.]
    ]

    #block(breakable: false)[
      #solution([4.11])[RR and BB give $6/20+2/20=8/20=4/10$. Each unordered pair of distinct counters occurs in exactly two orders. Both the favourable and total counts double, preserving the proportion.]
    ]

    #block(breakable: false)[
      #solution([4.12])[With replacement RR has probability $9/25=0.36$. Without replacement it has probability $6/20=0.30$. Returning the counter gains six percentage points. Now a first red is essential, and putting it back restores a red that would otherwise be missing.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 5]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([5.1])[A total of 5 leaves $(1,4),(2,3),(3,2),(4,1)$. None has red 6, so the answer is 0. A total of 12 leaves only $(6,6)$, so the answer is 1.]
    ]

    #block(breakable: false)[
      #solution([5.2])[On the left only $(6,2)$ works, giving $1/6$. On the right both $(6,2)$ and $(2,6)$ work, giving $2/11$. Since $2 times 6>11$, the second probability is larger.]
    ]

    #block(breakable: false)[
      #solution([5.3])[Below 3 the total weight is 0.50, so the answer is $0.30/0.50=3/5$. Above 3 the total weight is zero. Division by zero is undefined, so the formula gives no conditional probability.]
    ]

    #block(breakable: false)[
      #solution([5.4])[The 23 visitors who played neither give $23/80$ overall. Among the 35 who played no cards the fraction is $23/35$. Among the 50 who played no chess it is $23/50$.]
    ]

    #block(breakable: false)[
      #solution([5.5])[Given an attempt, the probability of failure is $2/3$. The joint probability is $0.60 times 2/3=0.40$. Of 90 who tried, 30 solved the puzzle and 60 did not, giving $60/150$.]
    ]

    #block(breakable: false)[
      #solution([5.6])[After RB there are two reds and one blue left. The complete sequence has probability $3/5 times 2/4 times 2/3=1/5$. Given RB, only the final branch remains, so the answer is $2/3$.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([5.7])[The probabilities are $3/6$ and $2/6$. Only 6 belongs to both, giving $1/6=(3/6)(2/6)$. The events are independent. Of the two multiples 3 and 6, one is even, preserving the original probability $1/2$.]
    ]

    #block(breakable: false)[
      #solution([5.8])[Take $B=\{2,4\}$. It overlaps $A$, but $P(A ∣ B)=1$ differs from $1/2$. For the second choice use $emptyset$. Both the intersection probability and the product vanish. No positive-probability disjoint event works.]
    ]

    #block(breakable: false)[
      #solution([5.9])[The probability is $(1/4)(2/5)+(3/4)(4/5)=14/20=0.70$. A weighted average with non-negative weights summing to one lies between the two rates. Here the higher rate has more weight.]
    ]

    #block(breakable: false)[
      #solution([5.10])[The blue path through A has weight $(3/4)(3/5)=9/20$. Through B it has weight $(1/4)(1/5)=1/20$. Thus $P(A ∣ "blue")=9/10$, above the prior $3/4$.]
    ]

    #block(breakable: false)[
      #solution([5.11])[Among defective parts the miss rate is $10/100=10%$. Among unflagged parts the defect rate is $10/9415 approx 0.00106$, about $0.106%$. The same ten missed defects are compared with different groups.]
    ]

    #block(breakable: false)[
      #solution([5.12])[Out of 2000 parts, 100 are defective and 1900 sound. The flagged group contains 90 defective and 95 sound parts. Its defect fraction is $90/185=18/37$, just below one half.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 6]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([6.1])[In the stated order the values are 2, 1, 1 and 0. Every draw is either red or blue, so $X+Y=2$ and $Y=2-X$.]
    ]

    #block(breakable: false)[
      #solution([6.2])[BB, BR, RB and RR score 0, 1, 2 and 3 respectively. The event $S>=2$ means the first counter is red. Each score has just one colour record, so the score determines the order.]
    ]

    #block(breakable: false)[
      #solution([6.3])[For scores 0, 1, 2 and 3 the masses are respectively 0.10, 0.30, 0.30 and 0.30. They sum to 1. The last two give $P(S>=2)=0.60$. No record gives 4, so $P(S=4)=0$.]
    ]

    #block(breakable: false)[
      #solution([6.4])[The first gives $q=1-0.16-0.36=0.48$. The second would require $q=-0.05$, which violates non-negativity. A sum of 1 alone is insufficient.]
    ]

    #block(breakable: false)[
      #solution([6.5])[The mean is $0(0.16)+1(0.48)+2(0.36)=1.20$. The first shift reduces the mean by 0.06 points and the second increases it by 0.06. The changes cancel.]
    ]

    #block(breakable: false)[
      #solution([6.6])[The total is $7+5=12$, giving 1.2 points per game. There are two zeros, four ones and four twos. The proportions 0.20, 0.40 and 0.40 differ from 0.10, 0.60 and 0.30 despite the equal means.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([6.7])[For $Z$ the signed average is $-0.192-0.096+0.288=0$. The absolute distances give $0.12+0.12+0.24=0.48$ for $X$ and $0.192+0.096+0.288=0.576$ for $Z$. Replacement gives the larger average distance.]
    ]

    #block(breakable: false)[
      #solution([6.8])[Both games have mean 1.2 and the same possible scores. Thus the squared distances are unchanged. The sum is $1.44(0.16)+0.04(0.48)+0.64(0.36)=0.2304+0.0192+0.2304=0.48$ square points.]
    ]

    #block(breakable: false)[
      #solution([6.9])[The mean doubles to 2.4. Every deviation doubles, so every squared distance is multiplied by four. The variance is $4 times 0.36=1.44$ square points. Its square root is 1.2 points, twice the old standard deviation.]
    ]

    #block(breakable: false)[
      #solution([6.10])[The new success probability is 0.60, so the mean is 0.60. The variance is $(0-0.60)^2(0.40)+(1-0.60)^2(0.60)=0.24$. Scores 0 and 2 both become failures.]
    ]

    #block(breakable: false)[
      #solution([6.11])[The numerators sum to $8+36+54+27=125$. At least two reds have probability $81/125$. The mean is $(36+108+81)/125=225/125=1.8$, equal to $3 times 0.60$.]
    ]

    #block(breakable: false)[
      #solution([6.12])[One trial is a complete two-draw game. Each has success probability 0.60. The four games are independent, so the required probability is $binom(4,3)(0.60)^3(0.40)=0.3456$. Dependence within a game does not prevent independence between games.]
    ]
  ]

  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 7]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([7.1])[Room and colour are categorical. Player count is discrete numerical. Changing room labels from names to numbers does not give the differences between codes any physical meaning, so an average code would be uninformative.]
    ]

    #block(breakable: false)[
      #solution([7.2])[The bar counts stay fixed. The new line starts at $(1,2),(2,1),(3,0)$. Joining room categories would suggest an order that the room names do not supply. Separate bars would show their counts.]
    ]

    #block(breakable: false)[
      #solution([7.3])[The counts are 3, 6, 0 and 1. The second bar combines 4, 5, 6 and 7 minutes. We cannot recover the count at 4 from the grouped data.]
    ]

    #block(breakable: false)[
      #solution([7.4])[The total falls to 40, giving a mean of 4. The median and mode stay at 4. A verified error warrants correction. A genuine long game should remain in a description of all ten games.]
    ]

    #block(breakable: false)[
      #solution([7.5])[The total is $50+15 times 6=140$ minutes, giving $140/25=5.6$ minutes. The group means do not determine the ordered observations. For instance, fifteen sixes and a group of eight fours, six eights and one ten both total 90 but give pooled medians of 6 and 4 respectively.]
    ]

    #block(breakable: false)[
      #solution([7.6])[The ranks are $ceil(9)=9$ and $ceil(9.5)=10$. The times are 6 and 14 minutes. The sample is small and the last two observations are separated by eight minutes.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([7.7])[The mean is 4 and the squared deviations sum to 8. The descriptive variance is $8/3$ and its square root is about 1.63. The corrected variance is $8/2=4$. The positive numerator is divided by a smaller number.]
    ]

    #block(breakable: false)[
      #solution([7.8])[One player practised five rounds and solved six puzzles. Sorting each column gives 1 through 7, so all new points lie on $y=x$. The procedure has given some players other people's scores, manufacturing a perfect straight line.]
    ]

    #block(breakable: false)[
      #solution([7.9])[Experienced players might both choose more practice and solve more puzzles. Check that zero was a real score rather than a code for absence. If genuine, retain it and describe how the conclusion depends on it.]
    ]

    #block(breakable: false)[
      #solution([7.10])[Select visitors at random from a complete entry list and offer the same timed puzzle. Record refusals. Both 4 minutes 50 seconds and 5 minutes 10 seconds round to 5, but only the first meets the limit. Record finer times near the boundary.]
    ]

    #block(breakable: false)[
      #solution([7.11])[Successes rose from 80 to 90, but the success rate fell from 40% to $90/250=36%$, a fall of four percentage points or 10% relative to the original rate.]
    ]

    #block(breakable: false)[
      #solution([7.12])[The last 800 rolls include $157-29=128$ sevens and $141-30=111$ eights. Their relative frequencies are 0.16 and 0.13875. Under the independent-roll model the later dice have no obligation to correct an earlier imbalance.]
    ]
  ]
]
