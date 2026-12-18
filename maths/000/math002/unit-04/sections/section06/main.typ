#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let green=rgb("#18654e")
#let orange=rgb("#bb5026")
#let graph(lo,hi,series,diagonal:false,guide:none)=align(center,block(width:86mm,height:79mm,breakable:false,{
  let X(x)=(9 + 68*(x - lo)/(hi - lo))*1mm
  let Y(y)=(72 - 68*(y - lo)/(hi - lo))*1mm
  let seg(p,q,s)=place(top+left,line(start:p,end:q,stroke:s))
  let dashed=(paint:rgb("#555555"),thickness:0.8pt,dash:"dashed")
  for t in range(lo,hi+1) {
    let pen=if t==0 {0.8pt+black} else {0.4pt+rgb("#bfd4ce")}
    seg((X(t),4mm),(X(t),72mm),pen)
    seg((9mm,Y(t)),(77mm,Y(t)),pen)
    place(top+left,dx:X(t) - 4mm,dy:73mm,block(width:8mm,align(center,text(size:9pt,str(t)))))
    place(top+left,dy:Y(t) - 1.7mm,block(width:7mm,align(right,text(size:9pt,str(t)))))
  }
  place(top+left,dx:79mm,dy:Y(0) - 2mm,[$x$])
  place(top+left,dx:X(0) - 1mm,dy:-2mm,[$y$])
  if diagonal {seg((9mm,72mm),(77mm,4mm),dashed)}
  if guide!=none {seg((X(guide),4mm),(X(guide),72mm),dashed)}
  for (f,col) in series {
    let last=none
    for i in range(501) {
      let (x,y)=f(lo+(hi - lo)*i/500)
      let p=if lo<=x and x<=hi and lo<=y and y<=hi {(X(x),Y(y))}
      if p!=none and last!=none {seg(last,p,1.2pt+col)}
      last=p
    }
  }
}))
#with-margin-notes(enabled:true)[
  #h1(new-page:false)[#show regex("Exponential and Logarithmic Equations"): it => context text(size:calc.min(17pt,text.size),it)
    Exponential and Logarithmic Equations]

  An instrument measures a signal of strength $80e^(-0.15t)$ after $t$ hours. At what time does it read 10? When is the reading below 10? The first question asks for a point on a time axis. The second asks for a set of times. We will use the same graph to understand both answers.

  #h2[Exponential equations with common bases]

  Imagine that the signal halves every hour instead. To go from 80 to 10 takes three halvings. In symbols, $(1/2)^t=1/8=(1/2)^3$. Why can we conclude that $t=3$?

  #panel([Matching exponents])[
    For $a>0$, $a!=1$ and real exponents $u,v$,
    $ a^u=a^v quad <=> quad u=v. $
    The function is strictly increasing when $a>1$ and strictly decreasing when $0<a<1$. In either case, two different inputs cannot produce the same output.
  ]

  #block(breakable: false)[
    #example("6.1", title: "Looking for a common base", solution: [
      Write 4 and 8 as powers of 2. Then $2^(2(x+1))=2^(3(x-1))$, so $2x+2=3x-3$ and $x=5$. At 5 both sides equal $2^12$. The linear equation has only one solution and every step is reversible.
    ])[Solve $4^(x+1)=8^(x-1)$ and check the answer without evaluating large powers.]
  ]

  #block(breakable: false)[
    #activity([6.1])[Solve $9^(2x-1)=(1/3)^(x+2)$. Check by substituting into the original equation. Would matching exponents work in $1^x=1^4$?]
  ]

  #pagebreak(weak:true)
  #h2[Exponential equations using logarithms]

  A common base may be hard to spot. For example, $2^x=7$ places $x$ between 2 and 3. A logarithm gives an exact answer, $x=log_2 7$. We can also take natural logarithms of both positive sides to obtain
  $ x ln 2=ln 7, quad x=(ln 7)/(ln 2) approx 2.807355. $

  #panel([Isolate the exponential first])[
    In $a^u=c$ with $a>0$ and $a!=1$, check the sign of $c$. If $c<=0$ there is no real solution. Otherwise,
    $ u=log_a c=(ln c)/(ln a). $
    A base matching the exponential simplifies the notation. Both natural and base-10 logarithms give the same quotient.
  ]

  #block(breakable: false)[
    #example("6.2", title: "Recovering the time of a reading", solution: [
      Divide by 80 to obtain $e^(-0.15t)=1/8$. Taking natural logarithms gives $-0.15t=ln(1/8)=-ln 8$. Thus $t=(ln 8)/0.15 approx 13.862944$ hours, or 13 hours 52 minutes. Substitution gives $80e^(-ln 8)=80/8=10$. The signal decreases strictly, so this happens only once.
    ])[Solve $80e^(-0.15t)=10$ for $t>=0$. Give an exact time and an estimate to the nearest minute.]
  ]

  #block(breakable: false)[
    #activity([6.2])[A sensor follows $R(t)=4+30e^(-0.2t)$ for $t>=0$. Find when it reads 10. Could it ever read 4 or 40? Distinguish a restriction on the exponential from a restriction on time.]
  ]

  #pagebreak(weak:true)
  #h3[When both sides vary]

  Two cultures start with different masses. Culture A starts at 2 grams and triples each day. Culture B starts at 6 grams and doubles each day. Suppose these factors apply continuously. The smaller culture grows faster. When will their masses agree?

  #align(center,table(columns:5,inset:5pt,stroke:0.45pt+green,
    [*Day*],[0],[1],[2],[3],
    [*A (g)*],[2],[6],[18],[54],
    [*B (g)*],[6],[12],[24],[48]))

  #block(breakable: false)[
    #example("6.3", title: "Dividing out the common growth", solution: [
      Divide by the positive quantity $2 times 2^t$ to obtain $(3/2)^t=3$. The ratio on the left increases strictly, so it can reach 3 only once. The time is $(ln 3)/(ln(3/2)) approx 2.710$ days, between the observations on days 2 and 3.
    ])[Solve $2 times 3^t=6 times 2^t$. Explain why there is only one crossing even though both curves rise.]
  ]

  Taking logarithms directly also works. We get
  $ ln 2+t ln 3=ln 6+t ln 2. $
  Collecting terms gives $t(ln 3-ln 2)=ln 6-ln 2$. The quotient law turns this into $t ln(3/2)=ln 3$, exactly as before.

  #block(breakable: false)[
    #activity([6.3])[Solve $5^(x+1)=2^(2x)$ by collecting all the terms in $x$ after taking logarithms. Predict whether the answer is positive or negative by rewriting the equation as a single power.]
  ]

  #pagebreak(weak:true)
  #h2[Elementary logarithmic equations]

  In an exponential equation the unknown often counts steps. In a logarithmic equation we may already know the number of steps and need to find the starting expression that produced the reading.

  #panel([Undoing a logarithm])[
    First require the argument $U(x)>0$. For a positive base $a!=1$,
    $ log_a U(x)=c quad <=> quad U(x)=a^c. $
    If two logarithms with the same base are equal, their arguments must be equal. Both arguments must still be positive.
  ]

  #block(breakable: false)[
    #example("6.4", title: "Reconstructing the argument", solution: [
      We need $5-x>0$, so $x<5$. Subtract 1 and divide by 2 to obtain $log_3 (5-x)=-2$. Thus $5-x=3^(-2)=1/9$, giving $x=44/9$. This is less than 5. The original left side is $2(-2)+1=-3$.
    ])[Solve $2 log_3 (5-x)+1=-3$. Give the domain before doing any algebra.]
  ]

  #block(breakable: false)[
    #activity([6.4])[Solve $ln(2x-1)=ln(x+4)$. Then try $ln(2x-1)=ln(x-4)$. Explain why the second equation has no solution even though the two arguments can be equal.]
  ]

  A negative value of a logarithm is possible, as the worked example shows. A negative argument rules out a real logarithm. Keeping these two roles separate prevents many unnecessary rejections.

  #pagebreak(weak:true)
  #h3[Combining logarithms before solving]

  A difference of two logarithms can measure the number of doubling steps between two readings. If that difference is 2 in base 2, the larger reading is four times the smaller one.

  #block(breakable: false)[
    #example("6.5", title: "Comparing two readings", solution: [
      Both arguments must be positive, giving $x>3$. The quotient law gives $log_2 ((x+6)/(x-3))=2$, so $(x+6)/(x-3)=4$. Multiply by $x-3$ to get $x+6=4x-12$. Hence $x=6$. The readings are 12 and 3, whose ratio is indeed 4.
    ])[Solve $log_2 (x+6)-log_2 (x-3)=2$.]
  ]

  #panel([What can be lost in a rewrite?])[
    The expression $(x+6)/(x-3)$ is also positive for $x< -6$. In that interval both original arguments are negative. The combined logarithm alone would allow inputs that the original equation excludes.
  ]

  #block(breakable: false)[
    #activity([6.5])[Solve $ln(x+2)-ln x=ln 3$. Then replace the right side by $ln(1/2)$. Explain the second result both algebraically and by comparing the two original arguments.]
  ]

  #pagebreak(weak:true)
  #h2[More complex equations]

  Combining two logarithms can produce a quadratic equation. Its roots are candidates. A candidate that fails the original equation is called an *extraneous solution*.

  #block(breakable: false)[
    #example("6.6", title: "One quadratic, two candidates", solution: [
      The domain is $x>3$. Combining the logarithms gives $(x-1)(x-3)=8$. Expand and factor to get $x^2-4x-5=(x-5)(x+1)=0$. At $x=5$ the original sum is $log_2 4+log_2 2=3$. At $x=-1$ the factors are $-2$ and $-4$. Their product is 8, but neither logarithm exists. Only 5 is admissible.
    ])[Solve $log_2 (x-1)+log_2 (x-3)=3$. Explain the fate of each root.]
  ]

  Could both roots ever survive? Compare that equation with $log_2 ((x-1)(x-3))=3$. Here the original argument is the whole product. Both 5 and $-1$ are solutions. The position of the parentheses changes the domain.

  #block(breakable: false)[
    #activity([6.6])[Solve $ln(x-2)+ln(x+2)=ln 5$. Then solve $ln(x^2-4)=ln 5$. Give the domain and solution set in each case.]
  ]

  #panel([Checking candidates])[
    When a new equation has more possible inputs than the old one, keep the original restrictions beside your working. Check each surviving candidate in the original equation before reporting it.
  ]

  #pagebreak(weak:true)
  #h3[Substituting for an exponential]

  A repeated expression can hide a familiar equation. In $e^(2x)-5e^x+6=0$, the identity $e^(2x)=(e^x)^2$ reveals a quadratic. Introduce a temporary variable and record its range immediately.

  #block(breakable: false)[
    #example("6.7", title: "Two different exponential heights", solution: [
      Set $u=e^x$, so $u>0$. Then $u^2-5u+6=(u-2)(u-3)=0$. Both 2 and 3 are positive. Returning to $x$ gives $x=ln 2$ or $x=ln 3$. Each height is reached exactly once. The quadratic allows two different heights.
    ])[Solve $e^(2x)-5e^x+6=0$. How can there be two solutions if the exponential is strictly increasing?]
  ]

  #graph(-2,5,((x=>(x,calc.exp(x)),green),(x=>(x,2),orange),(x=>(x,3),orange)))

  The orange lines represent the two possible values of $u$. The horizontal coordinates of their intersections with the green curve are the answers, about 0.693 and 1.099.

  #block(breakable: false)[
    #activity([6.7])[Solve $4^x+2^x-6=0$. Which part of the substitution prevents a second answer?]
  ]

  #pagebreak(weak:true)
  #h3[Substituting for a logarithm]

  Now consider $(ln x)^2+ln x-6=0$. The parentheses tell us to square the value of the logarithm. The power law for $ln(x^2)$ would change the equation.

  #block(breakable: false)[
    #example("6.8", title: "A negative root that must be kept", solution: [
      The original domain is $x>0$. Set $u=ln x$. The quadratic factors as $(u+3)(u-2)=0$. Both $u=-3$ and $u=2$ are possible because a logarithm can take any real value. The solutions are $x=e^(-3)$ and $x=e^2$. Both are positive, and the original left side becomes $9-3-6$ or $4+2-6$.
    ])[Solve $(ln x)^2+ln x-6=0$ for real $x$.]
  ]

  #align(center,table(columns:3,stroke:0.45pt+green,inset:5pt,
    [*Substitution*],[*Possible values*],[*Return to $x$*],
    [$u=e^x$],[$u>0$],[$x=ln u$],
    [$u=ln x$],[$u in RR$],[$x=e^u$]))

  The same quadratic appeared in the previous activity. There a negative root was impossible. Here it gives the solution between zero and one. The substitution decides which roots to keep.

  #block(breakable: false)[
    #activity([6.8])[Solve $(log_2 (x-1))^2=4$. A student keeps only $x=5$ because the logarithm requires a positive argument. Find the missing solution and explain the mistake.]
  ]

  #pagebreak(weak:true)
  #h2[Exponential and logarithmic inequalities]

  If we increase the input to $2^x$, its output increases. If we increase the input to $(1/2)^x$, its output decreases. This distinction matters when we compare heights instead of matching them.

  #panel([Order and the base])[
    For $a>1$, $a^u<a^v$ exactly when $u<v$. For $0<a<1$, $a^u<a^v$ exactly when $u>v$. The same comparisons hold for $log_a u$ and $log_a v$ provided both arguments are positive. With a non-strict inequality, include equality wherever the original expressions exist.
  ]

  #block(breakable: false)[
    #example("6.9", title: "Changing the direction", solution: [
      For base 2 we need $3x-1<=3$, so $x<=4/3$. For base one half we need $3x-1>=3$, so $x>=4/3$. At the shared boundary both inequalities hold with equality. At zero only the first holds, since $1/2<=8$ but $2>1/8$.
    ])[Solve $2^(3x-1)<=8$ and $(1/2)^(3x-1)<=1/8$.]
  ]

  #block(breakable: false)[
    #activity([6.9])[Solve $0.85^t<0.4$ for real $t$ using natural logarithms. Explain exactly where the direction changes. Find the first nonnegative integer that satisfies the inequality.]
  ]

  The two methods agree. Either compare exponents directly using the direction of the original function, or apply the increasing natural logarithm and then inspect the sign of the coefficient. Reversing the sign at both steps would give the wrong interval.

  #pagebreak(weak:true)
  #h3[Reading a threshold from a graph]

  The green curve shows $S(t)=80e^(-0.15t)$ for the first 24 hours. The horizontal line marks 10 units. The dashed line marks the time $T=(ln 8)/0.15$ found in Section 6.2.

  #align(center,block(width:124mm,height:62mm,breakable:false,{
    let X(t)=(12+4*t)*1mm
    let Y(s)=(52 - 0.6*s)*1mm
    let S(t)=80*calc.exp(-0.15*t)
    let T=calc.ln(8)/0.15
    let seg(a,b,c)=place(top+left,line(start:a,end:b,stroke:c))
    let grid=0.45pt+rgb("#bfd4ce")
    for t in range(0,25,step:4) {
      seg((X(t),4mm),(X(t),52mm),if t==0 {0.8pt+black} else {grid})
      place(top+left,dx:X(t) - 4mm,dy:54mm,block(width:8mm,align(center,text(size:9pt,str(t)))))
    }
    for s in (0,10,20,40,60,80) {
      seg((12mm,Y(s)),(108mm,Y(s)),if s==0 {0.8pt+black} else if s==10 {1pt+orange} else {grid})
      place(top+left,dy:Y(s) - 2mm,block(width:10mm,align(right,text(size:9pt,str(s)))))
    }
    for i in range(240) {
      let t=i/10
      seg((X(t),Y(S(t))),(X(t+0.1),Y(S(t+0.1))),1.2pt+green)
    }
    seg((X(T),4mm),(X(T),52mm),(paint:orange,dash:"dashed",thickness:0.8pt))
    place(top+left,dx:X(T) + 1mm,dy:5mm,[$T$])
    place(top+left,dx:110mm,dy:50mm,[$t$ (h)])
  }))

  #block(breakable: false)[
    #example("6.10", title: "Below or at most?", solution: [
      The signal falls below the line to the right of the crossing, so $t>T$. For a reading of at most 10 we include the crossing and get $t>=T$. The graph stops at 24 hours, but the model keeps decreasing for all later times.
    ])[Find all times for which the signal is below 10. How does the answer change if the reading must be at most 10?]
  ]

  #block(breakable: false)[
    #activity([6.10])[The instrument records one reading at each whole hour starting at zero. Which is the first reading below 10? Check the two readings on either side of the crossing. Would the first reading change if equality were allowed?]
  ]

  #pagebreak(weak:true)
  #h3[Intersecting the answer with the domain]

  The inequality $log_2 (x-1)<=2$ asks where a curve lies on or below a horizontal line. The line meets the curve at $x=5$. The curve increases, so we look to the left of 5. But how far left can we go?

  #graph(-2,6,((t=>(1+calc.pow(2,t),t),green),(t=>(t,2),orange)),guide:1)

  The vertical asymptote $x=1$ is excluded. The curve exists only to its right. The answer is $1<x<=5$, with the right endpoint included.

  #block(breakable: false)[
    #example("6.11", title: "A decreasing logarithm", solution: [
      The domain requires $x>1$. The base lies below 1, so the larger logarithmic values correspond to smaller arguments. Thus $x-1<=(1/2)^(-2)=4$. Intersecting with the domain gives $1<x<=5$. At 5 the logarithm is exactly $-2$.
    ])[Solve $log_(1/2) (x-1)>=-2$.]
  ]

  #block(breakable: false)[
    #activity([6.11])[Solve $ln(2x+1)<ln(7-x)$. Check an interior point and explain why neither endpoint belongs to your solution.]
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 6]

  Start with the original domain. Require each logarithmic argument to be positive and respect any restrictions in the model. Then look at the position of the unknown. Throughout the table $a>0$ and $a!=1$.

  #align(center,table(columns:2,stroke:0.45pt+green,inset:6pt,
    [*Form*],[*Useful next step*],
    [$a^u=a^v$],[Equate the exponents $u=v$.],
    [$a^u=c$],[For $c>0$, use $u=(ln c)/(ln a)$.],
    [$log_a u=c$],[Write $u=a^c$.],
    [$log_a u=log_a v$],[Equate $u$ and $v$ on the common domain.],
    [$e^(2x)$ and $e^x$],[Substitute $u=e^x$ with $u>0$.],
    [$(ln x)^2$ and $ln x$],[Substitute $u=ln x$ with $u in RR$.]))

  *After solving*, return to the original variable. Check each candidate in the original equation. Keep exact expressions until the last step, especially when a rounded value lies near a threshold.

  *For an inequality*, decide whether the function increases or decreases. An increasing function preserves order. A decreasing function reverses it. When dividing by a negative coefficient, reverse the inequality as usual. Intersect the resulting interval with the original domain.

  *On a graph*, equality corresponds to an intersection. For a strict inequality, look for the intervals where one graph lies above or below the other. An equality point can be included only for a non-strict comparison. An undefined endpoint is always excluded.

  #panel([From a solution to a decision])[
    The signal crosses 10 units after about 13.863 hours. An instrument sampling every hour first records a value below 10 at hour 14. In Section 7 we will use observations to build models and consider how far their predictions can be trusted.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 6]

  Give exact answers before rounding. For each logarithmic equation or inequality, state the domain. Check any candidates obtained by substitution.

  #block(breakable: false)[
    #prompt([6.1])[Solve $8^(x-1)=4^(x+2)$ and $(1/4)^(2x)=8$.]
  ]

  #block(breakable: false)[
    #prompt([6.2])[Solve $3 times 2^(2x-1)+4=25$. Give a decimal answer to three places. What if the right side were 4?]
  ]

  #block(breakable: false)[
    #prompt([6.3])[Two processes have values $3 times 5^t$ and $18 times 2^t$ for $t>=0$. When are they equal? Explain why they meet only once.]
  ]

  #block(breakable: false)[
    #prompt([6.4])[Solve $log_(1/2) (3x-2)=-3$ and $2 ln(4-x)=0$.]
  ]

  #block(breakable: false)[
    #prompt([6.5])[Solve $log_3 (x+5)-log_3 (x-1)=2$.]
  ]

  #block(breakable: false)[
    #prompt([6.6])[Solve $ln x+ln(x-3)=ln 10$. Identify any discarded root and explain why it fails.]
  ]

  #block(breakable: false)[
    #prompt([6.7])[Solve $e^(2x)-4e^x-5=0$. Explain why the quadratic has more real roots than the original equation.]
  ]

  #block(breakable: false)[
    #prompt([6.8])[Solve $(ln x)^2-4 ln x-5=0$. Compare your answers with Exercise 6.7.]
  ]

  #block(breakable: false)[
    #prompt([6.9])[Solve $3^(2x-1)>27$ and $(1/3)^(2x-1)>1/27$. Compare the two solution sets at $x=2$.]
  ]

  #block(breakable: false)[
    #prompt([6.10])[Solve $log_(1/2) (5-2x)<=-1$. Test a point inside and a point outside the solution within the domain.]
  ]

  #block(breakable: false)[
    #prompt([6.11])[Solve $ln(x+1)>=ln(5-x)$. Sketch the two curves near their meeting point and indicate the solution on the horizontal axis.]
  ]

  #block(breakable: false)[
    #prompt([6.12])[The harbour archive follows $B(t)=100(1.2)^t$ GB for $t>=0$ months. During which interval is the size at least 200 GB but strictly below 300 GB? Which whole-month checks fall inside it?]
  ]

]
