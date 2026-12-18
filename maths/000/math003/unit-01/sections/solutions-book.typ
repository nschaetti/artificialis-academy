#import "../../../../../template/exercise-book.typ": ex-h1, ex-h2, solution

#block(breakable: false)[
  #ex-h1[Solutions for Unit 1]
  Other arguments may be equally valid. Select a solution number to return to its question.
  #ex-h2[Section 1 — Mathematical Objects and Sets]
  #solution(link(<e1.1.1>)[1.1.1])[
    The set is $\{"red","blue","green"\}$ and has size 3. Adding another red counter leaves the set unchanged, so the total cannot be recovered.
  ]
] <s1.1.1>

#block(breakable: false)[
  #solution(link(<e1.1.2>)[1.1.2])[
    The interval gives $-2,-1,0,1,2,3,4$. Remove $-1,0,1$ to obtain $\{-2,2,3,4\}$. Only 4 of the two interval endpoints is included.
  ]
] <s1.1.2>

#block(breakable: false)[
  #solution(link(<e1.1.3>)[1.1.3])[
    The first two are listed members. The last is a singleton containing the empty set. It is neither empty nor the singleton containing 0, so it is absent.
  ]
] <s1.1.3>

#block(breakable: false)[
  #solution(link(<e1.1.4>)[1.1.4])[
    Since $3^2<10<4^2$, the condition is $abs(x)<=3$ for integers. The seven values are $-3,-2,-1,0,1,2,3$.
  ]
] <s1.1.4>

#block(breakable: false)[
  #solution(link(<e1.1.5>)[1.1.5])[
    The zero product rule gives $x=a$ or $x=3$. For real $a$ these coincide exactly at $a=3$. The root 3 is always present.
  ]
] <s1.1.5>

#block(breakable: false)[
  #ex-h2[Section 2 — Subsets and Set Operations]
  #solution(link(<e1.2.1>)[1.2.1])[
    The divisors are $1,2,5,10$. The even ones are 2 and 10. Removing all even numbers and also 1 and 5 leaves $\{3,7,9\}$.
  ]
] <s1.2.1>

#block(breakable: false)[
  #solution(link(<e1.2.2>)[1.2.2])[
    The subsets are $\{p\}$ and $\{p,r\}$. Each can now include or omit $s$, doubling the count to four.
  ]
] <s1.2.2>

#block(breakable: false)[
  #solution(link(<e1.2.3>)[1.2.3])[
    There are $32-5=27$ carrying at least one. Adding the two counts counts the overlap twice, so both number $35-27=8$. Compass only gives $16-8=8$.
  ]
] <s1.2.3>

#block(breakable: false)[
  #solution(link(<e1.2.4>)[1.2.4])[
    Take $A=\{1\}$, $B=\{1,2\}$ and $C=\{2\}$. Every member of $B$ missing from $A$ must be supplied by $C$. This also suffices because $A subset.eq B$.
  ]
] <s1.2.4>

#block(breakable: false)[
  #solution(link(<e1.2.5>)[1.2.5])[
    An element survives exactly when it belongs to $A$ and to neither removed set. Remove $B union C$. With $A=B=\{1\}$ and $C=emptyset$, removing the intersection would incorrectly keep 1.
  ]
] <s1.2.5>

#block(breakable: false)[
  #ex-h2[Section 3 — Relations and Functions]
  #solution(link(<e1.3.1>)[1.3.1])[
    The pairs are $(0,1),(0,2),(0,3),(1,2),(1,3)$. The input 0 alone has three outputs, so the relation fails uniqueness.
  ]
] <s1.3.1>

#block(breakable: false)[
  #solution(link(<e1.3.2>)[1.3.2])[
    The difference $a-a$ is 0. Reversing a pair negates a multiple of 5. Adding $a-b$ and $b-c$ produces $a-c$, also a multiple of 5. All three properties hold.
  ]
] <s1.3.2>

#block(breakable: false)[
  #solution(link(<e1.3.3>)[1.3.3])[
    The outputs are $0,1,4$. The inputs $-1,1$ both give 1, so injectivity fails. Missing 9 rules out surjectivity.
  ]
] <s1.3.3>

#block(breakable: false)[
  #solution(link(<e1.3.4>)[1.3.4])[
    At 2, $f(g(2))=5$ and $g(f(2))=1$. Equality requires $2x^2-3=(2x-3)^2$, or $x^2-6x+6=0$. Completing the square gives $x=3 plus.minus sqrt(3)$.
  ]
] <s1.3.4>

#block(breakable: false)[
  #solution(link(<e1.3.5>)[1.3.5])[
    Map two inputs to the first output and the third to the second. This is onto. Three distinct outputs would be needed for injectivity, but only two are available.
  ]
] <s1.3.5>

#block(breakable: false)[
  #ex-h2[Section 4 — Propositions and Truth]
  #solution(link(<e1.4.1>)[1.4.1])[
    A command has no truth value. The claim about 17 is a false proposition since 17 is prime. The equation has a free variable. Substituting $t=3$ gives a true proposition.
  ]
] <s1.4.1>

#block(breakable: false)[
  #solution(link(<e1.4.2>)[1.4.2])[
    Exactly one condition holds. The lamp is lit with the door closed, or the lamp is off with the door open. Both and neither are excluded.
  ]
] <s1.4.2>

#block(breakable: false)[
  #solution(link(<e1.4.3>)[1.4.3])[
    The file is unsigned or it is both undated and unstamped. A signed file missing both date and stamp makes the second alternative true.
  ]
] <s1.4.3>

#block(breakable: false)[
  #solution(link(<e1.4.4>)[1.4.4])[
    Both columns read T, F, T, T. The only failure is $P$ true and $Q$ false. De Morgan’s law changes the second formula into the first.
  ]
] <s1.4.4>

#block(breakable: false)[
  #solution(link(<e1.4.5>)[1.4.5])[
    If the second were true, both signs would be true, contradicting the first sign’s assertion. Thus the second is false. This makes the first true and the second’s claim false, as required.
  ]
] <s1.4.5>

#block(breakable: false)[
  #ex-h2[Section 5 — Implication and Logical Equivalence]
  #solution(link(<e1.5.1>)[1.5.1])[
    The converse says multiples of 5 end in 0, refuted by 15. The contrapositive says a number not divisible by 5 cannot end in 0. It holds because $10k=5(2k)$.
  ]
] <s1.5.1>

#block(breakable: false)[
  #solution(link(<e1.5.2>)[1.5.2])[
    Entry implies a badge, so it is necessary. A badge holder without the required appointment may be refused. Sufficiency does not follow.
  ]
] <s1.5.2>

#block(breakable: false)[
  #solution(link(<e1.5.3>)[1.5.3])[
    If the values differ, the implication from true to false fails. TT and FF both work. This is $P <=> Q$.
  ]
] <s1.5.3>

#block(breakable: false)[
  #solution(link(<e1.5.4>)[1.5.4])[
    If $P$ is false the first implication holds. If $P$ is true the second has a true conclusion. These cases exhaust the possibilities.
  ]
] <s1.5.4>

#block(breakable: false)[
  #solution(link(<e1.5.5>)[1.5.5])[
    The forward direction holds since squaring preserves order on positive inputs. At $-4$ the reverse fails. On $x>=0$, taking the non-negative square root gives the reverse.
  ]
] <s1.5.5>

#block(breakable: false)[
  #ex-h2[Section 6 — Quantifiers and Mathematical Language]
  #solution(link(<e1.6.1>)[1.6.1])[
    $forall n in ZZ, exists m in ZZ, m<n$. Choose $m=n-1$. A single $m$ below every integer is impossible since we could take $n=m$.
  ]
] <s1.6.1>

#block(breakable: false)[
  #solution(link(<e1.6.2>)[1.6.2])[
    Some shelf contains no blue book. An empty shelf qualifies since none of its books is blue.
  ]
] <s1.6.2>

#block(breakable: false)[
  #solution(link(<e1.6.3>)[1.6.3])[
    At $x=0$ every product is 0. Exclude zero from the domain of $x$ and choose $y=1/x$ for each remaining input.
  ]
] <s1.6.3>

#block(breakable: false)[
  #solution(link(<e1.6.4>)[1.6.4])[
    The first fails at 3 because there is no larger member. The second is true with witness 3, since equality is allowed.
  ]
] <s1.6.4>

#block(breakable: false)[
  #solution(link(<e1.6.5>)[1.6.5])[
    The universal statement has no counterexample, so it is true. The existential one requires an actual student and is false.
  ]
] <s1.6.5>
