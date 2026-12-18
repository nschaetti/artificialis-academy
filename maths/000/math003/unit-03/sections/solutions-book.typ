#import "../../../../../template/exercise-book.typ": ex-h1, ex-h2, solution

#block(breakable: false)[
  #ex-h1[Solutions for Unit 3]
  #ex-h2[Section 1 — Fundamental Counting Principles]
  #solution(link(<e3.1.1>)[3.1.1])[
    The starter choices are disjoint, giving $3+2=5$. Each permits four mains and two drinks, so there are $5 times 4 times 2=40$ lunches.
  ]
] <s3.1.1>

#block(breakable: false)[
  #solution(link(<e3.1.2>)[3.1.2])[
    With repetition there are $3^2 times 10^2=900$. Without it there are $3 times 2 times 10 times 9=540$. Digits and letters cannot coincide.
  ]
] <s3.1.2>

#block(breakable: false)[
  #solution(link(<e3.1.3>)[3.1.3])[
    There are nine initial digits, ten choices for each middle digit and five possible endings. This gives 4500. Fixing the ending at zero gives 900.
  ]
] <s3.1.3>

#block(breakable: false)[
  #solution(link(<e3.1.4>)[3.1.4])[
    The two types are disjoint. Initially there are $3 times 5+2=17$. With two bridges available there are $2 times 5+2=12$.
  ]
] <s3.1.4>

#block(breakable: false)[
  #solution(link(<e3.1.5>)[3.1.5])[
    Subtract the $2^6$ strings without A from $3^6$, giving 665. A string with two As could be produced by designating either one as the first chosen position.
  ]
] <s3.1.5>

#block(breakable: false)[
  #ex-h2[Section 2 — Permutations and Combinations]
  #solution(link(<e3.2.1>)[3.2.1])[
    Treat the pair as one object, giving $5!$ orders and two internal orders. Thus 240 are together and $6!-240=480$ apart.
  ]
] <s3.2.1>

#block(breakable: false)[
  #solution(link(<e3.2.2>)[3.2.2])[
    Two Ls and two Es give $5!/(2!2!)=30$. Fixing the first L leaves four letters including two Es, giving $4!/2!=12$.
  ]
] <s3.2.2>

#block(breakable: false)[
  #solution(link(<e3.2.3>)[3.2.3])[
    There are $binom(8,3)=56$ groups. Each permits $3!=6$ orders, giving 336 programmes.
  ]
] <s3.2.3>

#block(breakable: false)[
  #solution(link(<e3.2.4>)[3.2.4])[
    For two, three or four seniors the counts are $binom(4,2)binom(5,2)=60$, $binom(4,3)binom(5,1)=20$ and 1. Their sum is 81.
  ]
] <s3.2.4>

#block(breakable: false)[
  #solution(link(<e3.2.5>)[3.2.5])[
    Choose the position of the one north step among the first three, then the two north steps among the remaining four. This gives $binom(3,1)binom(4,2)=18$.
  ]
] <s3.2.5>

#block(breakable: false)[
  #ex-h2[Section 3 — Understanding Probability]
  #solution(link(<e3.3.1>)[3.3.1])[
    The sectors are equally likely but the labels have probabilities $3/6,2/6,1/6$. Three sectors are not A, so the probability is $1/2$.
  ]
] <s3.3.1>

#block(breakable: false)[
  #solution(link(<e3.3.2>)[3.3.2])[
    The ordered pairs for 4 are $(1,3),(2,2),(3,1)$. Replacing each face $x$ by $7-x$ gives the three pairs for 10. Six pairs give 7, so its probability is twice theirs.
  ]
] <s3.3.2>

#block(breakable: false)[
  #solution(link(<e3.3.3>)[3.3.3])[
    Without replacement the probability is $(4/6)(3/5)=2/5$. Replacing and mixing restores the original proportions, giving $(4/6)^2=4/9$.
  ]
] <s3.3.3>

#block(breakable: false)[
  #solution(link(<e3.3.4>)[3.3.4])[
    Among eight equiprobable sequences, three have exactly two heads. Adding HHH gives four with at least two. The probabilities are $3/8$ and $1/2$.
  ]
] <s3.3.4>

#block(breakable: false)[
  #solution(link(<e3.3.5>)[3.3.5])[
    The observed proportion is $27/120=0.225$. A fair die can also produce this count with positive probability. The discrepancy alone does not prove bias.
  ]
] <s3.3.5>

#block(breakable: false)[
  #ex-h2[Section 4 — Probability Rules]
  #solution(link(<e3.4.1>)[3.4.1])[
    The union has probability $0.6+0.5-0.3=0.8$. Its complement has 0.2. Removing the overlap from the union gives 0.5 for exactly one.
  ]
] <s3.4.1>

#block(breakable: false)[
  #solution(link(<e3.4.2>)[3.4.2])[
    Failure requires all three failures. Independence gives $0.1^3=0.001$. Success has complementary probability 0.999.
  ]
] <s3.4.2>

#block(breakable: false)[
  #solution(link(<e3.4.3>)[3.4.3])[
    The union cannot exceed 1, so the overlap is at least $0.72+0.45-1=0.17$. The maximum is 0.45 by containment. The lower bound occurs when the union is certain.
  ]
] <s3.4.3>

#block(breakable: false)[
  #solution(link(<e3.4.4>)[3.4.4])[
    There are 13 hearts and four queens with one shared card. Thus $16/52=4/13$ satisfy at least one condition. Removing the shared card leaves 15 satisfying just one.
  ]
] <s3.4.4>

#block(breakable: false)[
  #solution(link(<e3.4.5>)[3.4.5])[
    The excluded cases are all odd and all even. These are disjoint, each with probability $(1/2)^4$. The required probability is $1-2/16=7/8$.
  ]
] <s3.4.5>

#block(breakable: false)[
  #ex-h2[Section 5 — Conditional Probability and Independence]
  #solution(link(<e3.5.1>)[3.5.1])[
    Among pass holders the proportion is $24/50=0.48$. Among daily travellers it is $24/32=0.75$. The same overlap is divided by different group sizes.
  ]
] <s3.5.1>

#block(breakable: false)[
  #solution(link(<e3.5.2>)[3.5.2])[
    Daily travel has probability $32/80=0.4$. Conditioning on a pass raises this to 0.48, so the events are dependent.
  ]
] <s3.5.2>

#block(breakable: false)[
  #solution(link(<e3.5.3>)[3.5.3])[
    The first condition leaves HH, HT, TH equally likely, giving $1/3$. The second leaves HH and HT, giving $1/2$.
  ]
] <s3.5.3>

#block(breakable: false)[
  #solution(link(<e3.5.4>)[3.5.4])[
    The red contributions are $(1/2)(3/4)=9/24$ and $(1/2)(1/3)=4/24$. Of the total $13/24$, the share from A is $9/13$.
  ]
] <s3.5.4>

#block(breakable: false)[
  #solution(link(<e3.5.5>)[3.5.5])[
    The unconditional second-green probability is $4/6$ by symmetry. Given first green it is $3/5$ without replacement and $4/6$ with replacement and mixing. Only the latter gives independence.
  ]
] <s3.5.5>

#block(breakable: false)[
  #ex-h2[Section 6 — Random Variables and Expected Values]
  #solution(link(<e3.6.1>)[3.6.1])[
    The four outcomes give probabilities $1/4,1/2,1/4$ at 0, 1, 2. The mean is $0+1/2+2/4=1$, attained by HT and TH.
  ]
] <s3.6.1>

#block(breakable: false)[
  #solution(link(<e3.6.2>)[3.6.2])[
    Total prizes are 150 francs. The mean payout and fair price are $150/200=0.75$ francs. Subtracting 2 gives an expected net gain of $-1.25$ francs.
  ]
] <s3.6.2>

#block(breakable: false)[
  #solution(link(<e3.6.3>)[3.6.3])[
    Normalisation gives $3p+1/4=1$, hence $p=1/4$. The mean is $-2/4+1/2+4/4=1$.
  ]
] <s3.6.3>

#block(breakable: false)[
  #solution(link(<e3.6.4>)[3.6.4])[
    Both means are 4, since $20/5=4$. The guaranteed payment never falls below 4. The other falls below 4 with probability $4/5$.
  ]
] <s3.6.4>

#block(breakable: false)[
  #solution(link(<e3.6.5>)[3.6.5])[
    The mean time is $0.5+0.6+1=2.1$ days. Only the five-day outcome incurs a fee, of 9 francs. Its expected cost is $9 times 0.2=1.8$ francs.
  ]
] <s3.6.5>

#block(breakable: false)[
  #ex-h2[Section 7 — Descriptive Statistics and Data]
  #solution(link(<e3.7.1>)[3.7.1])[
    The sum is 20, giving mean 4. Median and mode are both 3. The range is 6. The new mean is 8 and range 26. The middle value and most frequent value remain 3.
  ]
] <s3.7.1>

#block(breakable: false)[
  #solution(link(<e3.7.2>)[3.7.2])[
    The pooled total is $700+2460=3160$, so the mean is $3160/40=79$. The value 76 weights the classes equally despite unequal sizes.
  ]
] <s3.7.2>

#block(breakable: false)[
  #solution(link(<e3.7.3>)[3.7.3])[
    Both means are 4. In A every deviation vanishes. In B the squared deviations total $9+1+1+9=20$, giving variance $20/4=5$. Equal centres conceal different spread.
  ]
] <s3.7.3>

#block(breakable: false)[
  #solution(link(<e3.7.4>)[3.7.4])[
    The midpoint estimate is $(4 times 5+10 times 15+6 times 25)/20=16$ minutes. It is exact if every trip equals its class midpoint, but the counts alone do not guarantee this.
  ]
] <s3.7.4>

#block(breakable: false)[
  #solution(link(<e3.7.5>)[3.7.5])[
    Hot weather may increase both swimming and ice cream sales. Compare days within narrow temperature bands. Other factors such as weekends can still affect both, so this comparison cannot establish causation alone.
  ]
] <s3.7.5>
