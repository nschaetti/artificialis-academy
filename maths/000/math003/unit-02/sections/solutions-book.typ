#import "../../../../../template/exercise-book.typ": ex-h1, ex-h2, solution

#block(breakable: false)[
  #ex-h1[Solutions for Unit 2]
  #ex-h2[Section 1 — The Nature of Mathematical Reasoning]
  #solution(link(<e2.1.1>)[2.1.1])[
    This generalises observations. A $1 times 6$ rectangle and a $2 times 3$ rectangle have area 6 but perimeters 14 and 10, so the claim fails.
  ]
] <s2.1.1>

#block(breakable: false)[
  #solution(link(<e2.1.2>)[2.1.2])[
    The rule and the measured weight are premises. Together they require a label. Exactly 2 kg does not meet the strict threshold, so the rule alone gives no decision.
  ]
] <s2.1.2>

#block(breakable: false)[
  #solution(link(<e2.1.3>)[2.1.3])[
    The fraction $1/3$ and the terminating decimal $0.333333$ round to the same six places. Multiplying the latter by 3 gives $0.999999$, proving they differ.
  ]
] <s2.1.3>

#block(breakable: false)[
  #solution(link(<e2.1.4>)[2.1.4])[
    We need every accepted code to be valid. The proposed converse permits an invalid code to be accepted too, so it does not suffice.
  ]
] <s2.1.4>

#block(breakable: false)[
  #solution(link(<e2.1.5>)[2.1.5])[
    It suffices to know $S subset.eq \{2,3,5\}$. Then every possible member was checked. Adding 4 gives a larger set containing a composite number.
  ]
] <s2.1.5>

#block(breakable: false)[
  #ex-h2[Section 2 — Patterns, Structures and Conjectures]
  #solution(link(<e2.2.1>)[2.2.1])[
    The products $n(n+1)$ give the list and then 42. A rule matching these five products and returning 0 thereafter also fits, so the continuation depends on the chosen rule.
  ]
] <s2.2.1>

#block(breakable: false)[
  #solution(link(<e2.2.2>)[2.2.2])[
    The first contributes 6. Each new one hides an old edge and contributes five exposed edges. The net gain is 4, giving $4n+2$ and counts 6, 10, 22.
  ]
] <s2.2.2>

#block(breakable: false)[
  #solution(link(<e2.2.3>)[2.2.3])[
    Multiplying a number by 7 gives a last digit determined by its previous last digit. From 1 we return to 7. Since $103=4 times 25+3$, take the third digit, 3.
  ]
] <s2.2.3>

#block(breakable: false)[
  #solution(link(<e2.2.4>)[2.2.4])[
    The values are 4, 9, 16. For starting integer $n$, expansion gives $n(n+2)+1=n^2+2n+1=(n+1)^2$.
  ]
] <s2.2.4>

#block(breakable: false)[
  #solution(link(<e2.2.5>)[2.2.5])[
    Each pair of moves adds 2. Position 41 follows 20 pairs, giving 44. The last move subtracted 1, so position 40 holds 45.
  ]
] <s2.2.5>

#block(breakable: false)[
  #ex-h2[Section 3 — Abstraction and Generalisation]
  #solution(link(<e2.3.1>)[2.3.1])[
    For distance $d>=0$, write $C(d)=b+r d$. The increase $C(d+1)-C(d)=r$ is the distance rate. The fixed charge cancels.
  ]
] <s2.3.1>

#block(breakable: false)[
  #solution(link(<e2.3.2>)[2.3.2])[
    For numbers $a<=b$, take $m=(a+b)/2$ and $d=(b-a)/2$. Substitution gives $m-d=a$ and $m+d=b$. Here $d=3$.
  ]
] <s2.3.2>

#block(breakable: false)[
  #solution(link(<e2.3.3>)[2.3.3])[
    The two factors give $(1+r)(1-r)=1-r^2$. A positive initial price $p$ loses $p r^2$, which at $r=0.1$ is one percent of $p$.
  ]
] <s2.3.3>

#block(breakable: false)[
  #solution(link(<e2.3.4>)[2.3.4])[
    The difference is 45. For digits $a,b$, subtracting gives $(10a+b)-(10b+a)=9(a-b)$. A zero tens digit leaves this identity valid.
  ]
] <s2.3.4>

#block(breakable: false)[
  #solution(link(<e2.3.5>)[2.3.5])[
    Start at centre $c$. Each pair $c-d,c+d$ sums to $2c$. With $k$ pairs the total is $(2k+1)c$ across $2k+1$ numbers, giving mean $c$.
  ]
] <s2.3.5>

#block(breakable: false)[
  #ex-h2[Section 4 — Examples and Counterexamples]
  #solution(link(<e2.4.1>)[2.4.1])[
    The counts for 1, 2 and 3 are 1, 2 and 2. The number 4 has divisors 1, 2 and 4. It is even with three divisors.
  ]
] <s2.4.1>

#block(breakable: false)[
  #solution(link(<e2.4.2>)[2.4.2])[
    Take $a=-1,b=2$. At least one number must be positive. If neither were positive their sum would be at most zero.
  ]
] <s2.4.2>

#block(breakable: false)[
  #solution(link(<e2.4.3>)[2.4.3])[
    Use $A=\{1\}$, $B=\{1,2\}$, $C=\{1,3\}$. Both intersections equal $A$. Under the subset restriction the intersections become $B$ and $C$, so equality forces $B=C$.
  ]
] <s2.4.3>

#block(breakable: false)[
  #solution(link(<e2.4.4>)[2.4.4])[
    Zero fails the hypothesis. A nonzero number is positive or negative. Squaring a positive gives a positive, and for negative $x$ use $x^2=(-x)^2$ with $-x>0$.
  ]
] <s2.4.4>

#block(breakable: false)[
  #solution(link(<e2.4.5>)[2.4.5])[
    Define $f(x)=x$ except at $1/2$, where $f(1/2)=2$. Every integer is unchanged, yet $1/2<1$ and $f(1/2)>f(1)$. No continuity assumption was given.
  ]
] <s2.4.5>

#block(breakable: false)[
  #ex-h2[Section 5 — Mathematical Problem-Solving Strategies]
  #solution(link(<e2.5.1>)[2.5.1])[
    Undo the steps in reverse. Double 11 to obtain 22, add 8 and divide by 3 to get 10. Indeed $(30-8)/2=11$.
  ]
] <s2.5.1>

#block(breakable: false)[
  #solution(link(<e2.5.2>)[2.5.2])[
    Twelve chickens would have 24 legs. Each replacement by a rabbit adds two. The excess 10 requires five rabbits, leaving seven chickens.
  ]
] <s2.5.2>

#block(breakable: false)[
  #solution(link(<e2.5.3>)[2.5.3])[
    Fill the 4 and pour it into the 7. Repeat until the 7 is full, leaving 1 in the 4. Empty the 7 and put the 1 into it. Add another 4, reaching 5. Fill the 4 again and pour 2 to fill the 7. The 4 holds 2.
  ]
] <s2.5.3>

#block(breakable: false)[
  #solution(link(<e2.5.4>)[2.5.4])[
    Weigh three against three. The heavier group, or the unweighed group on balance, contains the odd coin. Compare two from that group. The heavier wins or the third is odd. One weighing has just three outcomes for nine candidates.
  ]
] <s2.5.4>

#block(breakable: false)[
  #solution(link(<e2.5.5>)[2.5.5])[
    The number of heads changes by 2, 0 or $-2$, preserving parity. One cannot reach zero. From four, flip two pairs of heads to tails.
  ]
] <s2.5.5>

#block(breakable: false)[
  #ex-h2[Section 6 — Mathematical Arguments and Common Errors]
  #solution(link(<e2.6.1>)[2.6.1])[
    The argument affirms the consequent. A rectangle of sides 2 and 5 satisfies the premise but lacks four equal sides.
  ]
] <s2.6.1>

#block(breakable: false)[
  #solution(link(<e2.6.2>)[2.6.2])[
    The cancelled factor is zero. The equation becomes $0=0$, which cannot imply $6=3$. Cancellation requires a nonzero factor.
  ]
] <s2.6.2>

#block(breakable: false)[
  #solution(link(<e2.6.3>)[2.6.3])[
    Two teams with different sole captains suffice. One team would have a captain serving every team. The argument interchanges a universal and an existential quantifier.
  ]
] <s2.6.3>

#block(breakable: false)[
  #solution(link(<e2.6.4>)[2.6.4])[
    The claim $n^2>0$ holds in both listed cases. At the omitted integer 0, the square is 0. The two cases do not exhaust the domain.
  ]
] <s2.6.4>

#block(breakable: false)[
  #solution(link(<e2.6.5>)[2.6.5])[
    Inclusive “or” allows both faults together. Add that the faults cannot occur together. Then an empty battery excludes a broken switch, assuming working and broken exhaust the possibilities.
  ]
] <s2.6.5>

#block(breakable: false)[
  #ex-h2[Section 7 — Mathematical Modelling and Investigation]
  #solution(link(<e2.7.1>)[2.7.1])[
    The first cost minus the second is $h-6$. At 6 hours they agree. Below 6 the first costs less and above 6 the second costs less.
  ]
] <s2.7.1>

#block(breakable: false)[
  #solution(link(<e2.7.2>)[2.7.2])[
    For $t>=0$ use $V(t)=max(90-4t,0)$, assuming no refill. Solving $90-4t=45$ gives 11.25 minutes. The zero bound applies from 22.5 minutes.
  ]
] <s2.7.2>

#block(breakable: false)[
  #solution(link(<e2.7.3>)[2.7.3])[
    At a constant active rate it prints $180/4=45$ pages per minute. With one warm-up and no interruptions the job takes $2+450/45=12$ minutes.
  ]
] <s2.7.3>

#block(breakable: false)[
  #solution(link(<e2.7.4>)[2.7.4])[
    Choose the least integer $r>=0$ with $14r>=n$. Seven rows seat 98 exactly. One more guest needs eight rows. The count jumps in whole rows.
  ]
] <s2.7.4>

#block(breakable: false)[
  #solution(link(<e2.7.5>)[2.7.5])[
    The slope is $-6/2=-3$ items per franc, so $q=45-3p$. At 6 it gives 27. Above 15 it predicts negative demand, and two data points cannot establish linearity.
  ]
] <s2.7.5>
