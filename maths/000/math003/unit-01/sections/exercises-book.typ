#import "../../../../../template/exercise-book.typ": ex-h1, ex-h2, exercise

#block(breakable: false)[
  #ex-h1[Exercises for Unit 1]
  Work on paper. Give a reason for every answer. Select an exercise number to see the worked solution.
  #ex-h2[Section 1 — Mathematical Objects and Sets]
  #exercise(link(<s1.1.1>)[1.1.1])[
    A tray holds red, blue, red and green counters. Give the set of colours and its size. Can the set tell you how many counters there are?
  ]
] <e1.1.1>

#block(breakable: false)[
  #exercise(link(<s1.1.2>)[1.1.2])[
    List the integers $x$ with $-3<x<=4$ and $x^2>=4$. Which boundary values survive both tests?
  ]
] <e1.1.2>

#block(breakable: false)[
  #exercise(link(<s1.1.3>)[1.1.3])[
    Let $S=\{0,\{0\},emptyset\}$. Decide whether $0$, $\{0\}$ and $\{emptyset\}$ are members. Treat 0 as a number distinct from the empty set.
  ]
] <e1.1.3>

#block(breakable: false)[
  #exercise(link(<s1.1.4>)[1.1.4])[
    Describe all integers with $x^2<10$ using a list and a single inequality involving absolute value. How many are there?
  ]
] <e1.1.4>

#block(breakable: false)[
  #exercise(link(<s1.1.5>)[1.1.5])[
    For a real parameter $a$, a set contains exactly the real roots of $(x-a)(x-3)=0$. When does it have just one member? Explain why it can never be empty.
  ]
] <e1.1.5>

#block(breakable: false)[
  #ex-h2[Section 2 — Subsets and Set Operations]
  #exercise(link(<s1.2.1>)[1.2.1])[
    In $U=\{1,2,dots,10\}$ let $A$ contain the even numbers and $B$ the divisors of 10. List $A inter B$ and the complement of $A union B$.
  ]
] <e1.2.1>

#block(breakable: false)[
  #exercise(link(<s1.2.2>)[1.2.2])[
    List the subsets of $\{p,q,r\}$ containing $p$ but excluding $q$. How does adding a fourth element $s$ change the count?
  ]
] <e1.2.2>

#block(breakable: false)[
  #exercise(link(<s1.2.3>)[1.2.3])[
    Among 32 walkers, 19 carry a map, 16 a compass and 5 neither. Find the numbers carrying both and carrying just a compass.
  ]
] <e1.2.3>

#block(breakable: false)[
  #exercise(link(<s1.2.4>)[1.2.4])[
    Can $A$ be a proper subset of $B$ while $A union C=B union C$? Find an example and describe what $C$ must contain.
  ]
] <e1.2.4>

#block(breakable: false)[
  #exercise(link(<s1.2.5>)[1.2.5])[
    A student removes $B$ and then $C$ from $A$. Is this equivalent to removing $B inter C$? Give the correct rule and justify it.
  ]
] <e1.2.5>

#block(breakable: false)[
  #ex-h2[Section 3 — Relations and Functions]
  #exercise(link(<s1.3.1>)[1.3.1])[
    List the ordered pairs in $\{0,1\} times \{1,2,3\}$ with first entry smaller than the second. Does this relation define a function of the first entry?
  ]
] <e1.3.1>

#block(breakable: false)[
  #exercise(link(<s1.3.2>)[1.3.2])[
    On the integers put $a R b$ when $a-b$ is a multiple of 5. Test reflexivity, symmetry and transitivity.
  ]
] <e1.3.2>

#block(breakable: false)[
  #exercise(link(<s1.3.3>)[1.3.3])[
    Map $\{-2,-1,0,1,2\}$ to $\{0,1,4,9\}$ by squaring. Give the image and the inputs mapping to 1. Is the map onto or one-to-one?
  ]
] <e1.3.3>

#block(breakable: false)[
  #exercise(link(<s1.3.4>)[1.3.4])[
    For $f(x)=2x-3$ and $g(x)=x^2$ on the reals, compute both compositions at 2. Find every input where the compositions agree.
  ]
] <e1.3.4>

#block(breakable: false)[
  #exercise(link(<s1.3.5>)[1.3.5])[
    Can a function from three elements to two elements be onto? Can it be one-to-one? Explain with a mapping or a counting argument.
  ]
] <e1.3.5>

#block(breakable: false)[
  #ex-h2[Section 4 — Propositions and Truth]
  #exercise(link(<s1.4.1>)[1.4.1])[
    Classify “Close the gate”, “17 is composite” and “$t+1=4$” as propositions or otherwise. Explain how to turn the last into a true proposition.
  ]
] <e1.4.1>

#block(breakable: false)[
  #exercise(link(<s1.4.2>)[1.4.2])[
    Let $P$ mean “the lamp is lit” and $Q$ mean “the door is open”. Translate $(P or Q) and not (P and Q)$ and list its true cases.
  ]
] <e1.4.2>

#block(breakable: false)[
  #exercise(link(<s1.4.3>)[1.4.3])[
    Negate “The file is signed and either dated or stamped.” Give a situation in which your negation holds even though the file is signed.
  ]
] <e1.4.3>

#block(breakable: false)[
  #exercise(link(<s1.4.4>)[1.4.4])[
    For inputs $(P,Q)$ ordered TT, TF, FT, FF, tabulate $not P or Q$ and $not (P and not Q)$. Explain the match.
  ]
] <e1.4.4>

#block(breakable: false)[
  #exercise(link(<s1.4.5>)[1.4.5])[
    A sign says “At least one of these two signs is false.” A second sign says “Both signs are true.” Find a consistent assignment of truth values and show it is unique.
  ]
] <e1.4.5>

#block(breakable: false)[
  #ex-h2[Section 5 — Implication and Logical Equivalence]
  #exercise(link(<s1.5.1>)[1.5.1])[
    Write the converse and contrapositive of “If an integer ends in 0, it is divisible by 5.” Decide each.
  ]
] <e1.5.1>

#block(breakable: false)[
  #exercise(link(<s1.5.2>)[1.5.2])[
    Entry requires a badge. Is a badge necessary, sufficient or both according to this rule? Explain using a visitor who also needs an appointment.
  ]
] <e1.5.2>

#block(breakable: false)[
  #exercise(link(<s1.5.3>)[1.5.3])[
    Which pairs of truth values make $(P ==> Q) and (Q ==> P)$ true? Express the result with one connective.
  ]
] <e1.5.3>

#block(breakable: false)[
  #exercise(link(<s1.5.4>)[1.5.4])[
    Is $(P ==> Q) or (Q ==> P)$ always true? Explain without drawing a full table.
  ]
] <e1.5.4>

#block(breakable: false)[
  #exercise(link(<s1.5.5>)[1.5.5])[
    A real number satisfies $x>3$ only if $x^2>9$. Is “only if” reversible? Find a domain on which it is.
  ]
] <e1.5.5>

#block(breakable: false)[
  #ex-h2[Section 6 — Quantifiers and Mathematical Language]
  #exercise(link(<s1.6.1>)[1.6.1])[
    Write “Every integer has a smaller integer” symbolically and prove it. Then interchange the quantifiers and decide the new statement.
  ]
] <e1.6.1>

#block(breakable: false)[
  #exercise(link(<s1.6.2>)[1.6.2])[
    Negate “Every shelf contains at least one blue book.” Does a shelf with no books count as a witness?
  ]
] <e1.6.2>

#block(breakable: false)[
  #exercise(link(<s1.6.3>)[1.6.3])[
    Decide $forall x in RR, exists y in RR, x y=1$. Change just the domain of $x$ to make the assertion true.
  ]
] <e1.6.3>

#block(breakable: false)[
  #exercise(link(<s1.6.4>)[1.6.4])[
    On $S=\{1,2,3\}$ compare “every member is below some member” and “some member is at least every member”. Justify both answers.
  ]
] <e1.6.4>

#block(breakable: false)[
  #exercise(link(<s1.6.5>)[1.6.5])[
    A class has no students. Evaluate “Every student submitted a report” and “Some student submitted a report”. Explain why the answers differ.
  ]
] <e1.6.5>
