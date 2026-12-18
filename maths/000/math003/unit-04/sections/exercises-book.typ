#import "../../../../../template/exercise-book.typ": ex-h1, ex-h2, exercise

#block(breakable: false)[
  #ex-h1[Exercises for Unit 4]
  #ex-h2[Section 1 — Understanding Mathematical Proofs]
  #exercise(link(<s4.1.1>)[4.1.1])[
    For “If $d$ divides $a$ and $b$, then $d$ divides $a-b$”, state the assumptions and target using integer witnesses. Complete the proof for $d>0$.
  ]
] <e4.1.1>

#block(breakable: false)[
  #exercise(link(<s4.1.2>)[4.1.2])[
    A proof starts “Let $n=12$” and concludes that $n(n+1)$ is even for all positive integers. Explain the gap and replace the opening argument.
  ]
] <e4.1.2>

#block(breakable: false)[
  #exercise(link(<s4.1.3>)[4.1.3])[
    Which direction of “$x=0$ if and only if $x^2=0$” is proved by substitution? Prove the other direction over the reals.
  ]
] <e4.1.3>

#block(breakable: false)[
  #exercise(link(<s4.1.4>)[4.1.4])[
    A writer claims every integer $m$ with $m^2<9$ is less than 3 and cites $m=2$. Replace the example with a proof. Does the converse hold?
  ]
] <e4.1.4>

#block(breakable: false)[
  #exercise(link(<s4.1.5>)[4.1.5])[
    A student proves that two solutions of $x+7=3$ must coincide and claims a unique natural solution. Distinguish the two proof obligations and settle the claim.
  ]
] <e4.1.5>

#block(breakable: false)[
  #ex-h2[Section 2 — Direct Proof]
  #exercise(link(<s4.2.1>)[4.2.1])[
    Prove that the sum of two integers each leaving remainder 2 on division by 5 leaves remainder 4.
  ]
] <e4.2.1>

#block(breakable: false)[
  #exercise(link(<s4.2.2>)[4.2.2])[
    If $a,b$ are positive and $a<b$, prove $a/(a+1)<b/(b+1)$. Explain why clearing denominators is legitimate.
  ]
] <e4.2.2>

#block(breakable: false)[
  #exercise(link(<s4.2.3>)[4.2.3])[
    For subsets $A subset.eq B$, prove $A union C subset.eq B union C$ using an arbitrary element.
  ]
] <e4.2.3>

#block(breakable: false)[
  #exercise(link(<s4.2.4>)[4.2.4])[
    Let $f(x)=5-3x$ on the reals. Prove that equal outputs require equal inputs. Find the input for an arbitrary real target $t$.
  ]
] <e4.2.4>

#block(breakable: false)[
  #exercise(link(<s4.2.5>)[4.2.5])[
    Prove that the product of two rational numbers is rational. Identify exactly where a nonzero condition is needed.
  ]
] <e4.2.5>

#block(breakable: false)[
  #ex-h2[Section 3 — Proof by Cases and Exhaustion]
  #exercise(link(<s4.3.1>)[4.3.1])[
    Show that $n^2+n+1$ is odd by considering the two possible parities of the integer $n$.
  ]
] <e4.3.1>

#block(breakable: false)[
  #exercise(link(<s4.3.2>)[4.3.2])[
    Find every integer $n$ with $n^2<=16$ and $3$ dividing $n+1$. Explain why your search is exhaustive.
  ]
] <e4.3.2>

#block(breakable: false)[
  #exercise(link(<s4.3.3>)[4.3.3])[
    Prove $abs(x)+abs(x-2)>=2$ for real $x$ by cases. Determine where equality holds.
  ]
] <e4.3.3>

#block(breakable: false)[
  #exercise(link(<s4.3.4>)[4.3.4])[
    Show that every integer square leaves remainder 0 or 1 on division by 3. State which inputs give remainder 0.
  ]
] <e4.3.4>

#block(breakable: false)[
  #exercise(link(<s4.3.5>)[4.3.5])[
    A two-digit number equals four times its digit sum. Find all possibilities, allowing a units digit of zero.
  ]
] <e4.3.5>

#block(breakable: false)[
  #ex-h2[Section 4 — Proof by Contrapositive and Contradiction]
  #exercise(link(<s4.4.1>)[4.4.1])[
    Prove by contraposition that if $7n+4$ is odd then the integer $n$ is odd.
  ]
] <e4.4.1>

#block(breakable: false)[
  #exercise(link(<s4.4.2>)[4.4.2])[
    Prove that if a product of two integers is not divisible by 9 then at least one factor is not divisible by 3.
  ]
] <e4.4.2>

#block(breakable: false)[
  #exercise(link(<s4.4.3>)[4.4.3])[
    Prove by contradiction that the set of negative real numbers has no largest member. Check that your new candidate stays in the set.
  ]
] <e4.4.3>

#block(breakable: false)[
  #exercise(link(<s4.4.4>)[4.4.4])[
    Assume $sqrt(2)$ is irrational. Prove that $3+2sqrt(2)$ is irrational by identifying a rational number that would otherwise equal $sqrt(2)$.
  ]
] <e4.4.4>

#block(breakable: false)[
  #exercise(link(<s4.4.5>)[4.4.5])[
    Five integers have sum 41. Prove that some integer is at least 9. Would the same conclusion follow for five real numbers?
  ]
] <e4.4.5>

#block(breakable: false)[
  #ex-h2[Section 5 — Existence, Uniqueness and Equivalence]
  #exercise(link(<s4.5.1>)[4.5.1])[
    For each integer $n$, construct a multiple of 5 strictly greater than $n$ and at most $n+5$. Prove uniqueness.
  ]
] <e4.5.1>

#block(breakable: false)[
  #exercise(link(<s4.5.2>)[4.5.2])[
    Show that for every real $t$ there is exactly one real $x$ with $4x+1=2x+t$.
  ]
] <e4.5.2>

#block(breakable: false)[
  #exercise(link(<s4.5.3>)[4.5.3])[
    For integers $a,b$, show that $a+b$ is even exactly when $a-b$ is even. Avoid splitting into four parity cases.
  ]
] <e4.5.3>

#block(breakable: false)[
  #exercise(link(<s4.5.4>)[4.5.4])[
    Determine all real $t$ for which $abs(x-2)=t$ has exactly one real solution. Explain the other cases.
  ]
] <e4.5.4>

#block(breakable: false)[
  #exercise(link(<s4.5.5>)[4.5.5])[
    For finite sets $A,B$ with $A subset.eq B$, prove that equal cardinalities are equivalent to equality of sets. Show why finiteness matters.
  ]
] <e4.5.5>

#block(breakable: false)[
  #ex-h2[Section 6 — Mathematical Induction]
  #exercise(link(<s4.6.1>)[4.6.1])[
    Prove by induction that $sum_(j=1)^n (4j-3)=n(2n-1)$ for $n>=1$.
  ]
] <e4.6.1>

#block(breakable: false)[
  #exercise(link(<s4.6.2>)[4.6.2])[
    Prove $7$ divides $8^n-1$ for every integer $n>=0$. Make the new quotient explicit.
  ]
] <e4.6.2>

#block(breakable: false)[
  #exercise(link(<s4.6.3>)[4.6.3])[
    Prove $3^n>=2n+1$ for all integers $n>=0$. Identify the comparison needed after multiplying the hypothesis by 3.
  ]
] <e4.6.3>

#block(breakable: false)[
  #exercise(link(<s4.6.4>)[4.6.4])[
    A sequence satisfies $u_0=5$ and $u_(n+1)=2u_n-3$. Prove $u_n=2^(n+1)+3$ for every $n>=0$.
  ]
] <e4.6.4>

#block(breakable: false)[
  #exercise(link(<s4.6.5>)[4.6.5])[
    Prove by strong induction that every integer at least 8 is a sum of threes and fives. Explain your starting cases.
  ]
] <e4.6.5>

#block(breakable: false)[
  #ex-h2[Section 7 — Constructing and Communicating Mathematical Proofs]
  #exercise(link(<s4.7.1>)[4.7.1])[
    Investigate the product of three consecutive integers. Find the greatest positive integer dividing every such product. Prove both divisibility and maximality.
  ]
] <e4.7.1>

#block(breakable: false)[
  #exercise(link(<s4.7.2>)[4.7.2])[
    A polygon has $n>=3$ vertices in convex position. Draw the diagonals from one fixed vertex. Conjecture and prove the number of triangles formed.
  ]
] <e4.7.2>

#block(breakable: false)[
  #exercise(link(<s4.7.3>)[4.7.3])[
    For $f(x)=x^2-6x$ on the reals, determine the smallest output. Give two arguments and identify all inputs attaining it.
  ]
] <e4.7.3>

#block(breakable: false)[
  #exercise(link(<s4.7.4>)[4.7.4])[
    Count the ways to choose a nonempty subset of $\{1,dots,n\}$ by its largest member and by inclusion or exclusion of each element. Deduce a sum identity for $n>=1$.
  ]
] <e4.7.4>

#block(breakable: false)[
  #exercise(link(<s4.7.5>)[4.7.5])[
    A robot starts at 0 and moves either 3 units right or 2 left per step. Investigate exactly which positions are reachable after $n>=0$ steps. Test your rule at $n=2$ and prove both directions.
  ]
] <e4.7.5>
