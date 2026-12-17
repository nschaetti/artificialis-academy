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
#let pow(t)=calc.pow(2,t)
#let lg(t)=(pow(t),t)

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Logarithmic Functions]

  #h2[The problem of recovering an exponent]

  The harbour camera has a 300 GB drive. Suppose the archive grows continuously according to $B(t)=100 times 1.2^t$, where $t$ is measured in months. To find when the drive fills, divide both sides of $100 times 1.2^t=300$ by 100. We are left with
  $ 1.2^t=3. $

  Compare this with $1.2t=3$ and $t^2=3$. In the first equation division undoes multiplication. In the second, a square root gives the positive solution. In our equation the unknown counts how many growth periods have elapsed. Dividing 3 by 1.2 would undo just one period.

  #align(center,table(columns:5,inset:5pt,stroke:0.45pt+green,
    [*Months*],[6.02],[6.025],[6.026],[6.03],
    [*GB*],[299.689],[299.963],[300.017],[300.236]))

  #block(breakable: false)[
    #example("3.1", title: "Narrowing down the time", solution: [
      At 6.025 months the size is below 300 GB and at 6.026 months it is above. The curve is continuous, so it crosses 300 somewhere between these times. Strict increase rules out a second crossing.
    ])[Use the table above to locate the filling time as precisely as the readings allow. Why can we rule out a second solution?]
  ]

  #block(breakable: false)[
    #activity([3.1])[A culture doubles every hour. How long does it take to grow by a factor of 5? Test 2.3, 2.32 and 2.33 hours. Explain why $5/2$ hours is too long.]
  ]

  Testing powers produces estimates. We would also like an exact way of writing the unique input that gives a chosen output. This is the job of an inverse function.

  #pagebreak(weak:true)
  #h2[Defining logarithms]

  #definition("Logarithm")[
    Let $a>0$ and $a!=1$. For $x>0$, the *logarithm of $x$ to base $a$* is the unique real number $y$ for which $a^y=x$. We write
    $ log_a x=y quad <=> quad a^y=x. $
    Read $log_2 8$ as “the power to which 2 must be raised to obtain 8”.
  ]

  The base stays in place when we switch forms. The logarithm's *argument* is the output of the exponential. Its *value* is the exponent. For instance, $log_2 8=3$ because $2^3=8$.

  Why these restrictions? Every positive number occurs exactly once as an output of $a^y$ for an allowed base. Zero and negative numbers never occur. A base of 1 would give infinitely many answers for the argument 1 and none for 2. A nonpositive base does not give a real exponential on the whole real line.

  #block(breakable: false)[
    #example("3.2", title: "An exact filling time", solution: [
      The exact answer is $t=log_(1.2) 3$. Its decimal value is approximately 6.025685 months. Raising 1.2 to this rounded exponent gives approximately 3. The first monthly check above capacity is month 7. If your calculator has no base entry, the table in Section 3.1 already confirms the time to within 0.001 month.
    ])[Write the solution to $1.2^t=3$ using a logarithm. Use a calculator with a base entry to check the estimate. Which monthly check first reports an excess?]
  ]

  #block(breakable: false)[
    #activity([3.2])[Write $5^(-2)=1/25$ in logarithmic form and $log_(1/3) 9=-2$ in exponential form. Explain separately why $log_1 9$, $log_3 0$ and $log_(-2) 4$ are excluded.]
  ]

  #pagebreak(weak:true)
  #h3[Undoing a function in both directions]

  Imagine two keys on a calculator. One raises 2 to the displayed number. The other asks which exponent of 2 produced the displayed number. Start at $-3$, press the first key and then the second. The display goes from $-3$ to $1/8$ and back to $-3$. Starting with the other key would fail because $-3$ is outside the logarithm’s domain.

  #panel([Inverse identities])[
    For any allowed base $a$,
    $ log_a (a^t)=t quad "for every real" t, $
    $ a^(log_a x)=x quad "for" x>0. $
    The first process starts with an exponent. The second starts with a positive argument.
  ]

  #block(breakable: false)[
    #example("3.3", title: "Keeping track of the input", solution: [
      The first gives $2x-1$ for every real $x$, since the power inside the logarithm is always positive. The second also gives $2x-1$, but only when $2x-1>0$, or $x>1/2$. At $x=0$ the first gives $-1$ and the second is undefined.
    ])[Simplify $log_3 (3^(2x-1))$ and $3^(log_3 (2x-1))$. Do the simplified expressions have the same domain?]
  ]

  #block(breakable: false)[
    #activity([3.3])[A student simplifies $2^(log_2 (x^2))$ to $x^2$ and draws a complete parabola. Which point needs to be removed? Compare with the domain of $log_2 (2^(x^2))$.]
  ]

  Do not confuse an inverse function with a reciprocal. At 8 the inverse of $x mapsto 2^x$ gives 3, whereas the reciprocal of the exponential gives $1/2^8=1/256$.

  #pagebreak(weak:true)
  #h2[Fundamental logarithmic values]

  Write a row of powers and read it upwards. Each entry in the lower row is an argument. The entry directly above it is the logarithm.

  #align(center,table(columns:8,inset:5pt,stroke:0.45pt+green,
    [$t$],[$-2$],[$-1$],[$0$],[$1/2$],[$1$],[$2$],[$3$],
    [$4^t$],[$1/16$],[$1/4$],[1],[2],[4],[16],[64]))

  The two most useful landmarks are $log_a 1=0$ and $log_a a=1$, since $a^0=1$ and $a^1=a$. More generally, identify the argument as a power of the base and read off its exponent.

  #block(breakable: false)[
    #example("3.4", title: "A negative fractional answer", solution: [
      Since $sqrt(4)=2$, cubing gives $4^(3/2)=8$. Taking the reciprocal gives $4^(-3/2)=1/8$, so the answer is $-3/2$. The argument lies between $1/16$ and $1/4$, and powers of 4 increase with the exponent.
    ])[Find $log_4 (1/8)$ without a calculator. Why is the result between $-2$ and $-1$?]
  ]

  #block(breakable: false)[
    #activity([3.4])[Find $log_9 1$, $log_9 9$, $log_9 729$, $log_9 3$ and $log_9 (1/27)$. Check each by raising 9 to your answer.]
  ]

  #pagebreak(weak:true)
  #h3[Predicting the sign]

  A negative logarithm is perfectly possible. The restriction on sign applies to the argument. To decide the sign of the answer, start at exponent zero and ask which way you need to move to reach the argument.

  #align(center,table(columns:4,inset:6pt,stroke:0.45pt+green,
    [*Base*],[$0<x<1$],[$x=1$],[$x>1$],
    [$a>1$],[Negative],[Zero],[Positive],
    [$0<a<1$],[Positive],[Zero],[Negative]))

  #block(breakable: false)[
    #example("3.5", title: "An exponent that runs backwards", solution: [
      The ratio to the present value is $(1/2)^t$. To obtain 8 we need $t=log_(1/2) 8=-3$, since $(1/2)^(-3)=8$. The negative time means three hours ago. The signal strength itself is positive.
    ])[A signal halves every hour. At what time relative to the present was it eight times as strong, assuming the model held in the past?]
  ]

  #block(breakable: false)[
    #activity([3.5])[Without using a logarithm key, place $log_(1/2) 6$ between consecutive integers. Then locate $log_(1/2) (1/6)$ in the same way. Explain why the signs differ.]
  ]

  #panel([A useful check])[
    If you obtain a negative answer for $log_(1/2) (1/6)$, substitute it back. A negative power of one half exceeds 1, so it cannot give one sixth.
  ]

  #pagebreak(weak:true)
  #h2[Graphs of logarithmic functions]

  For each point $(t,2^t)$ on the exponential, swap the coordinates. The new point $(2^t,t)$ lies on $y=log_2 x$. The dashed line $y=x$ acts as a mirror.

  #graph(-3,5,((t=>(t,pow(t)),orange),(lg,green)),diagonal:true)

  The orange curve passes through $(0,1)$ and $(2,4)$. The green inverse passes through $(1,0)$ and $(4,2)$. Its domain is $(0,infinity)$ and its range is $RR$. It has no vertical intercept since zero is outside its domain.

  #block(breakable: false)[
    #example("3.6", title: "Following the curve to the left", solution: [
      At inputs $1/2$, $1/4$ and $1/8$ the heights are $-1$, $-2$ and $-3$. We can keep halving, making the height as negative as we please. The line $x=0$ is a *vertical asymptote*. It is the reflection of the exponential's horizontal asymptote.
    ])[What happens to the green curve as its input approaches zero from the right?]
  ]

  #block(breakable: false)[
    #activity([3.6])[Use the points $(-2,1/9)$, $(0,1)$ and $(1,3)$ on $y=3^x$ to sketch its inverse. Mark the asymptote and predict the input at height $-4$.]
  ]

  #pagebreak(weak:true)
  #h3[Comparing logarithmic bases]

  For $a>1$, larger outputs of $a^t$ require larger exponents. For $0<a<1$, larger outputs require smaller exponents. The inverse keeps the direction of change of the original function.

  #graph(-4,4,((lg,green),(t=>(pow(-t),t),orange)))

  The green curve is $y=log_2 x$. The orange curve is $y=log_(1/2) x$. Since $(1/2)^(-t)=2^t$, the same argument gives opposite heights. The graphs are reflections in the horizontal axis.

  #block(breakable: false)[
    #example("3.7", title: "Which base needs more steps?", solution: [
      To reach 4 requires two doublings or one multiplication by 4. The heights are 2 and 1. To reach $1/4$ requires the corresponding steps backwards, giving $-2$ and $-1$. The order reverses at 1.
    ])[Compare $log_2 4$ with $log_4 4$, then compare $log_2 (1/4)$ with $log_4 (1/4)$.]
  ]

  #block(breakable: false)[
    #activity([3.7])[Add $y=log_4 x$ to a copy of the graph. Use the inputs $1/4$, 1 and 4. Explain why its height is half the green height at every positive input.]
  ]

  #pagebreak(weak:true)
  #h2[Transformations of logarithmic functions]

  Start with $y=log_2 x$. Translate the graph two units right, then one down. This gives $y=log_2 (x-2)-1$. Before plotting any points, check where the argument is positive.

  #graph(-3,6,((lg,green),(t=>(2+pow(t+1),t),orange)),guide:2)

  The orange curve is defined when $x-2>0$, so its domain is $(2,infinity)$. Its vertical asymptote is $x=2$. The shift down leaves this line unchanged. The range is still all real numbers.

  #block(breakable: false)[
    #example("3.8", title: "Moving the intercept", solution: [
      The point moves to $(3,-1)$. To find height zero, solve $log_2 (x-2)=1$. Hence $x-2=2$, giving the intercept $(4,0)$. Translating a point on the axis can move it off the axis.
    ])[Where does the original point $(1,0)$ go? Find the new horizontal intercept.]
  ]

  #block(breakable: false)[
    #activity([3.8])[Sketch $y=log_2 (x+1)+2$. Give its domain, asymptote and both intercepts. Which part of the graph has negative inputs?]
  ]

  #pagebreak(weak:true)
  #h3[Reflections and changes of scale]

  Compare $-log_2 x$ with $log_2 (-x)$. The first reverses heights. The second reverses the side of the vertical axis on which the curve lies. The argument $-x$ is positive precisely when $x<0$.

  #graph(-4,4,((t=>(-pow(t),t),orange),(t=>(pow(-t),t),green)))

  The orange graph passes through $(-2,1)$ and the green graph through $(2,-1)$. Both have asymptote $x=0$, approached from opposite sides.

  #block(breakable: false)[
    #example("3.9", title: "Stretching in two directions", solution: [
      To recover argument 4, solve $-2x=4$, giving $x=-2$. Multiply the height by 3 to get 6. The image is $(-2,6)$. The graph is reflected horizontally and compressed to half its width, then stretched vertically. The domain is $x<0$.
    ])[How does $(4,2)$ on $y=log_2 x$ move when the rule becomes $y=3 log_2 (-2x)$? Give the domain.]
  ]

  #block(breakable: false)[
    #activity([3.9])[Track $(4,2)$ and $(1,0)$ under $y=-2 log_2 (x/3)$. Give the domain and direction of change.]
  ]

  #pagebreak(weak:true)
  #h3[Reading a transformed graph]

  #panel([Start with the argument])[
    For $F(x)=k+A log_a (b(x-h))$ with $A$ and $b$ nonzero and an allowed base, solve $b(x-h)>0$. If $b>0$, the curve lies to the right of $x=h$. If $b<0$, it lies to the left. In both cases $x=h$ is the vertical asymptote and the range is $RR$.
  ]

  Set the argument equal to 1 to get a point at height $k$. Set it equal to $a$ to get a point at height $k+A$. These two points tell you the direction of change without having to remember a separate rule for every combination of signs.

  #block(breakable: false)[
    #example("3.10", title: "Recovering a rule from landmarks", solution: [
      The asymptote gives $h=5$. At $x=4$ the argument is 1, so $k=3$. At $x=3$ the argument is 2, so $3+A=1$ and $A=-2$. Thus $F(x)=3-2 log_2 (5-x)$ for $x<5$. As $x$ approaches 5 from the left, the logarithm falls without bound, so the curve rises without bound.
    ])[A curve has the form $F(x)=k+A log_2 (h-x)$. It approaches the line $x=5$ and passes through $(4,3)$ and $(3,1)$. Find its rule and describe what happens near the asymptote.]
  ]

  #block(breakable: false)[
    #activity([3.10])[A measuring device displays $D(s)=1+2 log_2 ((s-4)/3)$ for a sensor reading $s$. Find the lowest boundary of the allowed readings. Which readings give displays of 1 and 3? What must double for the display to rise by two units?]
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 3]

  A logarithm answers a question about an exponent. For $a>0$, $a!=1$ and $x>0$,
  $ log_a x=y quad <=> quad a^y=x. $

  #align(center,table(columns:3,inset:5pt,stroke:0.45pt+green,
    [*Feature*],[$y=a^x$],[$y=log_a x$],
    [Domain],[$RR$],[$(0,infinity)$],
    [Range],[$(0,infinity)$],[$RR$],
    [Intercept],[$(0,1)$],[$(1,0)$],
    [Asymptote],[$y=0$],[$x=0$],
    [When $a>1$],[Increasing],[Increasing],
    [When $0<a<1$],[Decreasing],[Decreasing]))

  The graphs reflect into each other in $y=x$. Interchanging the coordinates of any point gives a point on the inverse. The two rules undo each other on their respective domains.
  $ log_a (a^t)=t quad (t in RR), quad a^(log_a x)=x quad (x>0). $

  *For an exact value*, try to write the argument as a power of the base. Remember that $log_a 1=0$ and $log_a a=1$. A negative answer means a negative exponent. A negative argument is outside the real logarithm's domain.

  *For a sketch*, find the inputs that keep the argument positive. For a nonconstant affine argument, the boundary where it vanishes gives the vertical asymptote. Locate points by setting the argument equal to 1 and then to the base.

  #panel([Back to the harbour])[
    The time needed to triple the archive is $log_(1.2) 3$ months. Suppose the technician gives us two successive growth factors instead. We can multiply the factors, but how do we combine the corresponding times? Section 4 explores this connection.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 3]

  #block(breakable: false)[
    #prompt([3.1])[Rewrite $7^(-2)=1/49$ and $16^(3/4)=8$ as logarithmic statements. Rewrite $log_(1/5) 25=-2$ and $log_3 sqrt(3)=1/2$ as exponential statements.]
  ]

  #block(breakable: false)[
    #prompt([3.2])[Which of $log_2 (-8)$, $log_(-2) 4$, $log_1 1$, $log_(1/2) 1$ and $log_5 0$ exist as real logarithms? Justify each answer.]
  ]

  #block(breakable: false)[
    #prompt([3.3])[Evaluate $log_3 81$, $log_8 2$, $log_4 (1/32)$ and $log_(1/3) 27$ exactly.]
  ]

  #block(breakable: false)[
    #prompt([3.4])[Place $log_3 20$ and $log_(1/3) 20$ between consecutive integers. Explain the connection between the answers.]
  ]

  #block(breakable: false)[
    #prompt([3.5])[Simplify $log_5 (5^(4-x))$ and $5^(log_5 (4-x))$. State the original domain of each expression and compare their values at 4.]
  ]

  #block(breakable: false)[
    #prompt([3.6])[Sketch $y=log_3 x$ and $y=log_(1/3) x$ using the inputs $1/3$, 1 and 3. Label the common intercept and asymptote.]
  ]

  #block(breakable: false)[
    #prompt([3.7])[Find the domain, asymptote and intercepts of $y=2-log_3 (x+2)$. Give the direction of change.]
  ]

  #block(breakable: false)[
    #prompt([3.8])[For $y=2 log_2 (6-3x)$, find the domain and the inputs giving heights 0, 2 and 4. Sketch the curve.]
  ]

  #block(breakable: false)[
    #prompt([3.9])[Find the inverse of $f(t)=5+2^t$. Give its domain and range and check both compositions.]
  ]

  #block(breakable: false)[
    #prompt([3.10])[A signal starts at 80 units and halves every hour. Under continuous exponential decay, when does it reach 12 units? Give an exact answer and a one-hour interval containing it.]
  ]

  #block(breakable: false)[
    #prompt([3.11])[The harbour drive is replaced by a 500 GB drive at the start of the trial. Keep the 100 GB starting size and 20% monthly growth. Find the exact filling time under continuous growth and the first monthly check above capacity.]
  ]

]
