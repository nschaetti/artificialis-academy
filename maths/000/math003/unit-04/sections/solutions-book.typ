#import "../../../../../template/exercise-book.typ": ex-h1, ex-h2, solution

#block(breakable: false)[
  #ex-h1[Solutions for Unit 4]
  #ex-h2[Section 1 — Understanding Mathematical Proofs]
  #solution(link(<e4.1.1>)[4.1.1])[
    Write $a=d r$ and $b=d s$ with integers $r,s$. The target is $a-b=d t$ for an integer $t$. Subtracting gives the witness $t=r-s$.
  ]
] <s4.1.1>

#block(breakable: false)[
  #solution(link(<e4.1.2>)[4.1.2])[
    A fixed value covers just one case. Take an arbitrary positive integer $n$. Of $n$ and $n+1$ one is even, so their product contains a factor of 2.
  ]
] <s4.1.2>

#block(breakable: false)[
  #solution(link(<e4.1.3>)[4.1.3])[
    Substitution proves $x=0$ implies $x^2=0$. Conversely $x x=0$ implies one of the factors is zero by the zero product property. Both factors are $x$.
  ]
] <s4.1.3>

#block(breakable: false)[
  #solution(link(<e4.1.4>)[4.1.4])[
    If $m>=3$, then $m^2>=9$, contradicting the hypothesis. Thus $m<3$. The converse fails at $m=-4$ since $16>=9$.
  ]
] <s4.1.4>

#block(breakable: false)[
  #solution(link(<e4.1.5>)[4.1.5])[
    The argument proves at most one solution. Existence would require $x=-4$, outside the natural numbers. There is no natural solution, although the integer solution exists and is unique.
  ]
] <s4.1.5>

#block(breakable: false)[
  #ex-h2[Section 2 — Direct Proof]
  #solution(link(<e4.2.1>)[4.2.1])[
    Write the integers as $5r+2,5s+2$. Their sum is $5(r+s)+4$. The quotient is an integer and $0<=4<5$, as required.
  ]
] <s4.2.1>

#block(breakable: false)[
  #solution(link(<e4.2.2>)[4.2.2])[
    Both denominators are positive. Cross multiplication preserves order and yields $a b+a<a b+b$, equivalent to the hypothesis. All steps are reversible.
  ]
] <s4.2.2>

#block(breakable: false)[
  #solution(link(<e4.2.3>)[4.2.3])[
    Take $x in A union C$. If it is in $A$, it is in $B$. If it is in $C$, it already belongs to $B union C$. In either case it belongs to the required union.
  ]
] <s4.2.3>

#block(breakable: false)[
  #solution(link(<e4.2.4>)[4.2.4])[
    If $5-3u=5-3v$, subtraction gives $-3u=-3v$ and $u=v$. For any real $t$, the input $(5-t)/3$ gives $5-(5-t)=t$.
  ]
] <s4.2.4>

#block(breakable: false)[
  #solution(link(<e4.2.5>)[4.2.5])[
    Write the factors as $a/b,c/d$ with integer entries and $b,d!=0$. The product $(a c)/(b d)$ has integer numerator and denominator. Since $b d!=0$, this is a rational representation.
  ]
] <s4.2.5>

#block(breakable: false)[
  #ex-h2[Section 3 — Proof by Cases and Exhaustion]
  #solution(link(<e4.3.1>)[4.3.1])[
    For $n=2k$ the expression is $2(2k^2+k)+1$. For $n=2k+1$ it is $2(2k^2+3k+1)+1$. Both have the required form.
  ]
] <s4.3.1>

#block(breakable: false)[
  #solution(link(<e4.3.2>)[4.3.2])[
    The bound gives $-4<=n<=4$. The only multiples of 3 from $-3$ through 5 are $-3,0,3$. Subtracting 1 gives $-4,-1,2$.
  ]
] <s4.3.2>

#block(breakable: false)[
  #solution(link(<e4.3.3>)[4.3.3])[
    For $x<0$ the sum is $2-2x>2$. On $0<=x<=2$ it equals $x+2-x=2$. For $x>2$ it is $2x-2>2$. Thus equality holds throughout $[0,2]$.
  ]
] <s4.3.3>

#block(breakable: false)[
  #solution(link(<e4.3.4>)[4.3.4])[
    Write $n=3k+r$ with $r=0,1,2$. Since $n^2=3(3k^2+2k r)+r^2$, the remainders are those of $0,1,4$, namely $0,1,1$. Exactly the multiples of 3 give zero.
  ]
] <s4.3.4>

#block(breakable: false)[
  #solution(link(<e4.3.5>)[4.3.5])[
    With tens digit $a$ and units digit $b$, $10a+b=4a+4b$ gives $b=2a$. The bounds $1<=a$ and $b<=9$ leave $a=1,2,3,4$. Each gives a solution, namely 12, 24, 36, 48.
  ]
] <s4.3.5>

#block(breakable: false)[
  #ex-h2[Section 4 — Proof by Contrapositive and Contradiction]
  #solution(link(<e4.4.1>)[4.4.1])[
    Suppose $n=2k$. Then $7n+4=2(7k+2)$ is even. This proves the contrapositive, hence the claim.
  ]
] <s4.4.1>

#block(breakable: false)[
  #solution(link(<e4.4.2>)[4.4.2])[
    If both factors were divisible by 3 they would be $3r,3s$ and their product $9r s$, contradicting the premise. Thus at least one lacks the factor 3.
  ]
] <s4.4.2>

#block(breakable: false)[
  #solution(link(<e4.4.3>)[4.4.3])[
    Suppose $m<0$ were the largest. Then $m/2<0$ and $m/2-m=-m/2>0$. Hence $m/2$ is a larger negative member, a contradiction.
  ]
] <s4.4.3>

#block(breakable: false)[
  #solution(link(<e4.4.4>)[4.4.4])[
    If $r=3+2sqrt(2)$ were rational, then $(r-3)/2$ would be rational by closure under subtraction and division by a nonzero rational. But it equals $sqrt(2)$, a contradiction.
  ]
] <s4.4.4>

#block(breakable: false)[
  #solution(link(<e4.4.5>)[4.4.5])[
    If every integer were below 9, each would be at most 8 and the sum at most 40. For reals take five copies of $41/5=8.2$, which sum to 41 without reaching 9.
  ]
] <s4.4.5>

#block(breakable: false)[
  #ex-h2[Section 5 — Existence, Uniqueness and Equivalence]
  #solution(link(<e4.5.1>)[4.5.1])[
    Write $n=5q+r$ with $0<=r<=4$. The choice $5(q+1)$ exceeds $n$ by $5-r$, between 1 and 5. Two different multiples differ by at least 5, whereas two numbers in $(n,n+5]$ differ by less than 5.
  ]
] <s4.5.1>

#block(breakable: false)[
  #solution(link(<e4.5.2>)[4.5.2])[
    Choose $x=(t-1)/2$. Both sides then equal $2t-1$. Conversely the equation forces $2x=t-1$, so every solution equals the chosen one.
  ]
] <s4.5.2>

#block(breakable: false)[
  #solution(link(<e4.5.3>)[4.5.3])[
    The difference between the expressions is $2b$. Subtracting $2b$ from an even sum gives an even difference. Adding it to an even difference gives an even sum.
  ]
] <s4.5.3>

#block(breakable: false)[
  #solution(link(<e4.5.4>)[4.5.4])[
    Negative $t$ is impossible. At 0 only $x=2$ works. For $t>0$, the two possibilities $x-2=t$ and $x-2=-t$ give distinct solutions. Thus only zero gives uniqueness.
  ]
] <s4.5.4>

#block(breakable: false)[
  #solution(link(<e4.5.5>)[4.5.5])[
    Equal sets have equal sizes. Conversely, $B$ consists of $A$ and the disjoint extra elements. Equal finite sizes leave zero extras. The positive evens form a proper subset of the positive integers yet $n mapsto 2n$ pairs the two sets bijectively.
  ]
] <s4.5.5>

#block(breakable: false)[
  #ex-h2[Section 6 — Mathematical Induction]
  #solution(link(<e4.6.1>)[4.6.1])[
    At 1 both sides are 1. Assume the formula at $k>=1$. Adding $4k+1$ gives $2k^2+3k+1=(k+1)(2k+1)$, the target at $k+1$.
  ]
] <s4.6.1>

#block(breakable: false)[
  #solution(link(<e4.6.2>)[4.6.2])[
    At 0 the difference is 0. If $8^k-1=7q$ for an integer $q$, then $8^(k+1)-1=8(7q+1)-1=7(8q+1)$. The quotient remains integral.
  ]
] <s4.6.2>

#block(breakable: false)[
  #solution(link(<e4.6.3>)[4.6.3])[
    At zero both sides equal 1. From $3^k>=2k+1$ we get $3^(k+1)>=6k+3$. This exceeds or equals $2k+3$ since $4k>=0$, proving the step.
  ]
] <s4.6.3>

#block(breakable: false)[
  #solution(link(<e4.6.4>)[4.6.4])[
    At zero $2+3=5$. Assuming the formula at $k$, substitution gives $u_(k+1)=2(2^(k+1)+3)-3=2^(k+2)+3$, completing induction.
  ]
] <s4.6.4>

#block(breakable: false)[
  #solution(link(<e4.6.5>)[4.6.5])[
    Start with $8=3+5$, $9=3+3+3$, $10=5+5$. Assume all cases through $k>=10$. Then $k+1-3$ lies between 8 and $k$. Append a 3 to its representation. Three consecutive starts cover all remainders.
  ]
] <s4.6.5>

#block(breakable: false)[
  #ex-h2[Section 7 — Constructing and Communicating Mathematical Proofs]
  #solution(link(<e4.7.1>)[4.7.1])[
    One factor is divisible by 3 and at least one by 2, so the product is divisible by 6 since 2 and 3 are coprime. The product $1 times 2 times 3=6$ rules out any larger universal divisor.
  ]
] <s4.7.1>

#block(breakable: false)[
  #solution(link(<e4.7.2>)[4.7.2])[
    A quadrilateral gives two and a pentagon three. Number the vertices in order starting at the fixed vertex. Each consecutive pair among vertices 2 through $n$ forms one triangle with vertex 1. Convexity keeps the fan inside without overlap of interiors. These $n-2$ triangles fill the polygon.
  ]
] <s4.7.2>

#block(breakable: false)[
  #solution(link(<e4.7.3>)[4.7.3])[
    Completing the square gives $(x-3)^2-9>=-9$, with equality only at 3. Alternatively, solving $x^2-6x-y=0$ requires discriminant $36+4y>=0$. The boundary $y=-9$ gives the double root 3.
  ]
] <s4.7.3>

#block(breakable: false)[
  #solution(link(<e4.7.4>)[4.7.4])[
    For largest member $k$, include $k$, exclude larger elements and choose freely among $k-1$ smaller ones. Each nonempty subset has one maximum. All binary choices except the empty set give $2^n-1$, so $sum_(k=1)^n 2^(k-1)=2^n-1$.
  ]
] <s4.7.4>

#block(breakable: false)[
  #solution(link(<e4.7.5>)[4.7.5])[
    Two steps give $-4,1,6$. With $r$ right moves the position is $3r-2(n-r)=5r-2n$. Thus the positions are exactly $5r-2n$ for integer $0<=r<=n$. Every listed value is attained by taking those $r$ right steps first and the remaining steps left.
  ]
] <s4.7.5>
