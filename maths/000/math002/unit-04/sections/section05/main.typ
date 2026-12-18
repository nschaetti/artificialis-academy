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
#let growth(t)=(t,calc.exp(t))
#let inverse(t)=(calc.exp(t),t)
#let compounding=align(center,block(width:124mm,height:55mm,breakable:false,{
  let X(n)=(14+5*n)*1mm
  let Y(y)=(46 - 50*(y - 2))*1mm
  let seg(p,q,pen)=place(top+left,line(start:p,end:q,stroke:pen))
  for j in range(5) {
    let y=2+j/5
    seg((X(0),Y(y)),(X(20),Y(y)),0.5pt+rgb("#bfd4ce"))
    place(top+left,dy:Y(y) - 2mm,block(width:11mm,align(right,text(size:9pt,str(y)))))
  }
  seg((X(0),Y(2)),(X(0),Y(2.8)),0.8pt+black)
  seg((X(0),Y(calc.e)),(X(20),Y(calc.e)),(paint:orange,dash:"dashed",thickness:1pt))
  place(top+left,dx:116mm,dy:Y(calc.e) - 2mm,[$e$])
  for n in range(1,21) {
    let y=calc.pow(1+1/n,n)
    place(top+left,dx:X(n) - 1mm,dy:Y(y) - 1mm,circle(radius:1mm,fill:green))
    if n==1 or calc.rem(n,5)==0 {
      place(top+left,dx:X(n) - 4mm,dy:48mm,block(width:8mm,align(center,text(size:9pt,str(n)))))
    }
  }
  place(top+left,dx:119mm,dy:48mm,[$n$])
}))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[#show regex("The Natural Exponential and Logarithm"): it => context text(size:calc.min(18pt,text.size),it)
    The Natural Exponential and Logarithm]

  At the end of Section 4 we compared one increase of 10% with two increases of 5%. Starting with 1000 francs, the first arrangement gives 1100 francs. The second gives 1102.50 francs. Where do the extra 2.50 francs come from? What happens if we split the year into shorter and shorter intervals?

  #h2[Compound growth]

  After the first half-year the balance is 1050 francs. The second increase of 5% applies to all 1050 francs. It includes 50 francs on the original deposit and 2.50 francs on the first interest payment.

  #definition("Compound interest")[
    Interest is *compounded* when it is added to the balance and earns interest in later periods. With initial amount $P$ and a fixed rate $i$ per period, the balance after $m$ complete periods is
    $ A_m=P(1+i)^m. $
    We assume no withdrawals, extra deposits or fees. Use a decimal for the rate and round the final balance.
  ]

  #block(breakable: false)[
    #example("5.1", title: "Following the interest", solution: [
      The compound balances are 520, 540.80 and approximately 562.43 francs. With simple interest the annual payment stays at 20 francs, giving 560 francs. Compounding adds 2.43 francs over the three years, to the nearest centime.
    ])[A deposit of 500 francs earns 4% per year, compounded annually. Compare the balance after three years with a plan that pays 4% of the original deposit each year.]
  ]

  #block(breakable: false)[
    #activity([5.1])[A population of 800 plants increases by 5% in each of three growing seasons. Find the predicted population and the overall percentage increase. Why is the gain larger than 15%?]
  ]

  #pagebreak(weak:true)
  #h3[Nominal and effective rates]

  A nominal annual rate of 10% divided among four equal periods gives 2.5% each quarter. The annual multiplier is $1.025^4$, since each quarter begins with the balance produced by the previous one.

  #panel([Keeping the time units consistent])[
    For a nominal annual rate $r$ compounded $n$ times per year, each period has rate $r/n$. After $t$ years, with $n t$ complete periods, the balance is
    $ A=P(1+r/n)^(n t). $
    The *effective annual rate* is the actual fractional gain in one year, $(1+r/n)^n-1$.
  ]

  #align(center,table(columns:3,stroke:0.45pt+green,inset:5pt,
    [*Periods per year*],[*Rate per period*],[*Effective annual rate*],
    [1],[10%],[10%],
    [2],[5%],[10.25%],
    [4],[2.5%],[10.38129%],
    [12],[$(10/12)%$],[10.47131%]))

  #block(breakable: false)[
    #example("5.2", title: "Counting quarters", solution: [
      Each quarter earns $0.06/4=0.015$. There are eight quarters, giving $1200(1.015)^8 approx 1351.79$ francs. The effective annual rate uses four quarters, so it is $1.015^4-1 approx 0.061364$, or about 6.1364%.
    ])[Find the balance on 1200 francs after two years at a nominal annual rate of 6% compounded quarterly. Find the effective annual rate.]
  ]

  #block(breakable: false)[
    #activity([5.2])[Compare 8% nominal compounded quarterly with 8.2% compounded annually on 1000 francs over one year. Which gives the larger balance, and by how much?]
  ]

  #pagebreak(weak:true)
  #h2[Introducing the number $e$]

  To make the pattern easy to see, use an initial amount of one unit and a nominal rate of 100% for one year. This is a numerical experiment. With $n$ equal periods, the final amount is
  $ E_n=(1+1/n)^n. $
  Two changes compete. Each multiplier gets closer to 1, but we apply it more often. Before calculating, predict whether the result for 1000 periods will be closer to 1, 3 or 10.

  #align(center,table(columns:4,inset:5pt,stroke:0.45pt+green,
    [$n$],[$E_n$],[$n$],[$E_n$],
    [1],[2.000000],[10],[2.593742],
    [2],[2.250000],[100],[2.704814],
    [4],[2.441406],[1000],[2.716924],
    [8],[2.565785],[10000],[2.718146]))

  #definition("The number e")[
    As $n$ increases without bound, $(1+1/n)^n$ approaches a particular real number. We call this number $e$.
    $ e approx 2.718281828459. $
    The symbol stands for a fixed constant, like $pi$. The table suggests how the values settle down. A proof that they converge belongs to calculus.
  ]

  #block(breakable: false)[
    #example("5.3", title: "Rounding too early", solution: [
      The exact multiplier is 1.001. Rounding it to 1.00 gives $1^1000=1$. Keeping the full multiplier gives about 2.716924. A tiny change in a single factor matters when we repeat it a thousand times.
    ])[For $n=1000$ a student rounds the multiplier to two decimal places before raising it to the thousandth power. What goes wrong?]
  ]

  #block(breakable: false)[
    #activity([5.3])[Compute $E_20$ and $E_100$. Which is closer to $e$? Estimate the gap in each case. Does either calculation give the exact value of $e$?]
  ]

  #pagebreak(weak:true)
  #h3[Reading the approach to a constant]

  Each dot below shows one value of $E_n$ from $n=1$ to $n=20$. The dashed line shows the height $e$. The vertical scale starts at 2 to show the differences more clearly.

  #compounding

  The dots get closer together in height. Small successive changes alone do not guarantee that a sequence approaches a finite number. For example, the gaps between consecutive square roots shrink, yet $sqrt(n)$ eventually exceeds any fixed height.

  #block(breakable: false)[
    #example("5.4", title: "Comparing equal increases in frequency", solution: [
      The first gain is $2.25-2=0.25$. The second is $(1+1/11)^11-1.1^10 approx 2.604199-2.593742 approx 0.01046$. This explains why the vertical gaps look much smaller further to the right.
    ])[Compare the gain from 1 to 2 periods with the gain from 10 to 11 periods. What feature of the plot do your calculations explain?]
  ]

  #block(breakable: false)[
    #activity([5.4])[A student says that 10 000 periods must give a value above 3 because every new dot is higher. Use the table to test the prediction. Explain why increasing and remaining below a fixed height are compatible.]
  ]

  #pagebreak(weak:true)
  #h2[The natural exponential function]

  We now use the number we found by compounding as the base of an exponential function. Its input can be any real number.

  #definition("Natural exponential")[
    The natural exponential function is $exp(x)=e^x$. Its domain is $RR$ and its range is $(0,infinity)$. The two notations describe the same function.
  ]

  #graph(-3,5,((growth,green),))

  Since $e>1$, the graph rises strictly. It passes through $(0,1)$ and $(1,e)$. To the left it approaches the horizontal axis while remaining positive. A unit step to the right multiplies the height by $e$.

  #block(breakable: false)[
    #example("5.5", title: "Evaluating a negative input", solution: [
      Use the calculator function labelled $e^x$. It gives $exp(-1.5) approx 0.223130$ and $exp(1.5) approx 4.481689$. Their product is exactly $e^0=1$ before rounding.
    ])[Estimate $exp(-1.5)$ and check the answer using $exp(1.5)$.]
  ]

  #block(breakable: false)[
    #activity([5.5])[Locate $exp(0.5)$ between two consecutive integers using $exp(0.5)^2=e$. Then estimate it and find $exp(-0.5)$ using a reciprocal.]
  ]

  #pagebreak(weak:true)
  #h3[Combining intervals with exp]

  When the exponent takes up a whole line, the notation $exp$ makes it easier to see where the input ends. The rules from Section 4 become
  $ exp(u+v)=exp(u) exp(v), quad exp(u-v)=(exp(u))/(exp(v)). $
  In particular, $exp(0)=1$ and $exp(-u)=1/(exp(u))$. Multiplying the input by $r$ gives $exp(r u)=(exp(u))^r$.

  #block(breakable: false)[
    #example("5.6", title: "A factor independent of the starting time", solution: [
      Divide the later value by the earlier one. The 50s cancel, giving $exp(0.04(t+3)-0.04t)=exp(0.12) approx 1.127497$. The gain is about 12.75% of the starting value for those three hours.
    ])[A model has value $Q(t)=50 exp(0.04t)$ at time $t$ in hours. Find the factor over any three-hour interval without computing two large readings.]
  ]

  #block(breakable: false)[
    #activity([5.6])[Simplify $(exp(2s+1) exp(3-s))/(exp(s+4))$. A colleague claims that $exp(2s)=2 exp(s)$. Give a counterexample and a correct rule.]
  ]

  #panel([A calculator check])[
    A key labelled “EXP” or “EE” can be used for scientific notation on some calculators. Test the operation with input 1. The natural exponential should return about 2.71828. Entering a power of ten instead will change every prediction in the model.
  ]

  #pagebreak(weak:true)
  #h2[The natural logarithm]

  If $exp(t)$ is a multiplier, what value of $t$ produces a given positive multiplier $x$? We need the logarithm whose base is $e$.

  #definition("Natural logarithm")[
    For $x>0$, write $ln x=log_e x$. Equivalently,
    $ ln x=t quad <=> quad e^t=x. $
  ]

  #graph(-3,5,((growth,green),(inverse,orange)),diagonal:true)

  The orange graph of $y=ln x$ reflects the green graph of $y=e^x$ in $y=x$. It increases from left to right, has vertical asymptote $x=0$ and takes every real value. Swapping coordinates gives $ln 1=0$ and $ln e=1$.

  #block(breakable: false)[
    #example("5.7", title: "Reading a negative height", solution: [
      The point $(-2,e^(-2))$ on the exponential becomes $(e^(-2),-2)$ on the logarithm. Its first coordinate is about 0.1353. More negative heights give smaller positive inputs.
    ])[Find the point at height $-2$ on the orange graph. Why is it so close to the vertical axis?]
  ]

  #block(breakable: false)[
    #activity([5.7])[Evaluate $ln sqrt(e)$ and $ln (1/e)$ exactly. Place $ln 2$ between two consecutive integers without a calculator.]
  ]

  #pagebreak(weak:true)
  #h3[Using natural logarithms to change the base]

  The inverse identities take two forms.
  $ ln (e^t)=t quad (t in RR), quad e^(ln x)=x quad (x>0). $
  The second identity lets us express every positive base $a$ as $e^(ln a)$. Raising both sides to a real power gives
  $ a^t=(e^(ln a))^t=e^(t ln a). $
  The exponent $t ln a$ tells us how many natural exponential steps have the same effect as $t$ steps with base $a$.

  #block(breakable: false)[
    #example("5.8", title: "Returning to the harbour", solution: [
      The exact expression is $100 exp(t ln 1.2)$ with $ln 1.2 approx 0.182322$. At month 1 it gives 120 GB. The proposal gives $100e^0.2 approx 122.14$ GB. The logarithm converts the monthly multiplier 1.2 into the coefficient of time in the exponent.
    ])[Rewrite $B(t)=100 times 1.2^t$ using $exp$. A technician suggests $100 exp(0.2t)$. Check this proposal at month 1.]
  ]

  #block(breakable: false)[
    #activity([5.8])[A signal retains 85% of its strength each day. Write the rule $S(t)=80 times 0.85^t$ with base $e$. Explain the sign of the coefficient and check the value at day 2.]
  ]

  #panel([The same laws in a shorter notation])[
    For $x,y>0$ and real $r$,
    $ ln (x y)=ln x+ln y, quad ln (x/y)=ln x-ln y, $
    $ ln (x^r)=r ln x. $
    For instance, $ln (e^3/sqrt(e))=3-1/2=5/2$.
  ]

  #block(breakable: false)[
    #activity([5.9])[Simplify $ln ((e^2 x^3)/sqrt(y))$ for positive $x,y$. Check your answer at $x=e$ and $y=e^4$.]
  ]

  #pagebreak(weak:true)
  #h2[Why natural exponentials matter]

  Return to the nominal annual rate of 10%. Let the number of credits per year increase while we keep the nominal rate fixed. For 1000 francs over one year we obtain the following balances.

  #align(center,table(columns:4,inset:5pt,stroke:0.45pt+green,
    [*Credits*],[1],[12],[365],
    [*Francs*],[1100.00],[1104.71],[1105.16]))

  Why should $e$ appear here when we discovered it using 100%? Rewrite the one-year factor by imagining ten identical years, then taking a tenth root.
  $ (1+0.1/n)^n=((1+1/(10n))^(10n))^(1/10). $
  The expression inside the outer power is $E_(10n)$. As $n$ increases it approaches $e$, so the annual factor approaches $e^0.1$.

  #panel([Continuous compounding])[
    The same pattern for a fixed annual rate $r$ gives the continuous model $A(t)=P e^(r t)$, where $t$ is in years. Its effective annual rate is $e^r-1$. We will justify the general limiting argument in calculus.
  ]

  #block(breakable: false)[
    #example("5.9", title: "Comparing payment schedules", solution: [
      Continuous compounding gives $1000e^0.1 approx 1105.17$ francs. Monthly compounding gives $1000(1+0.1/12)^12 approx 1104.71$ francs. The difference is about 0.46 francs.
    ])[At 10% nominal, how much more does continuous compounding give on 1000 francs over one year than monthly compounding?]
  ]

  #block(breakable: false)[
    #activity([5.10])[For a rate of 5%, rewrite $(1+0.05/n)^n$ using $E_(20n)$. Predict the continuous annual multiplier and effective percentage increase.]
  ]

  #pagebreak(weak:true)
  #h3[Measuring relative change over a short interval]

  Suppose we sample a positive quantity $Q$ at times $t$ and $t+h$. To compare different starting sizes, divide the change by the reading at $t$. To compare different interval lengths, divide again by the time step $h$.
  $ R(h)=(Q(t+h)-Q(t))/(h Q(t)), quad h!=0. $
  For $Q(t)=a^t$, the factor $a^t$ cancels, leaving $R(h)=(a^h-1)/h$. The result is independent of the starting time. Does the choice of base matter?

  #align(center,table(columns:4,inset:5pt,stroke:0.45pt+green,
    [$h$],[$a=2$],[$a=e$],[$a=3$],
    [0.1],[0.717735],[1.051709],[1.161232],
    [0.01],[0.695555],[1.005017],[1.104669],
    [0.001],[0.693387],[1.000500],[1.099216],
    [$-0.001$],[0.692907],[0.999500],[1.098009]))

  A negative step compares the present reading with an earlier one. The three columns suggest different numbers, close to $ln 2$, $ln e$ and $ln 3$. The middle column approaches 1. For a short step $h$, the fractional change of $e^t$ is therefore close to $h$ itself.

  #block(breakable: false)[
    #example("5.10", title: "Estimating a small gain", solution: [
      The estimated gain is $200 times 0.01=2$. The exact gain is $200(e^0.01-1) approx 2.01003$. A small step makes the estimate useful, though it is still an approximation.
    ])[A reading follows $Q(t)=C e^t$ and currently equals 200. Estimate its gain over 0.01 time unit and check with the exact multiplier.]
  ]

  #block(breakable: false)[
    #activity([5.11])[Compute $(e^h-1)/h$ at $h=-0.01$ and compare with $h=0.01$. Why would substituting zero fail?]
  ]

  #pagebreak(weak:true)
  #h3[Growth, decay and the coefficient of time]

  For $Q(t)=Q_0 e^(k t)$ with $Q_0>0$, a time step $h$ multiplies the reading by $e^(k h)$. If $k h$ is close to zero, our investigation suggests
  $ (Q(t+h)-Q(t))/Q(t)=e^(k h)-1 approx k h. $
  So $k$ describes the relative change per unit time measured over very short intervals. If $t$ is in hours, $k$ is measured per hour. A positive $k$ gives growth, a negative $k$ gives decay and zero gives a constant.

  #block(breakable: false)[
    #example("5.11", title: "Interpreting a decay coefficient", solution: [
      The hourly multiplier is $e^(-0.15) approx 0.860708$. The loss is about 13.93%. Using 15% would apply the short-step approximation over an entire hour. At four hours the reading is $80 e^(-0.6) approx 43.90$.
    ])[An instrument reports $S(t)=80 e^(-0.15t)$ with time in hours. What percentage is lost in one hour? Estimate the reading after four hours.]
  ]

  #block(breakable: false)[
    #activity([5.12])[A culture has mass $M(t)=50e^(0.2t)$ grams, with time in hours. Estimate the gain in the first 0.1 hour using $k h$. Compare with the exact gain. Repeat for a full hour. When is the estimate better?]
  ]

  #panel([Looking ahead to calculus])[
    The average slope over a step $h$ is the change in $Q$ divided by $h$. Our estimate suggests that for a very short step this slope is close to $k Q(t)$. In particular, for $Q(t)=e^t$, the slope appears to approach the current height of the curve. Calculus will make this observation precise.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 5]

  The number $e approx 2.718281828459$ arises when the number of equal compounding periods grows without bound in $(1+1/n)^n$. We explored this pattern numerically. The number $e$ itself is independent of the units and of the initial balance.

  #align(center,table(columns:3,inset:5pt,stroke:0.45pt+green,
    [*Compounding*],[*Balance after $t$ years*],[*Effective annual rate*],
    [Annual],[$P(1+r)^t$],[$r$],
    [$n$ times per year],[$P(1+r/n)^(n t)$],[$(1+r/n)^n-1$],
    [Continuous],[$P e^(r t)$],[$e^r-1$]))

  For discrete compounding, count complete periods. For continuous compounding, $t$ can be any nonnegative real time. In each row, $r$ is the quoted annual rate expressed as a decimal.

  *The inverse pair.* The function $exp(t)=e^t$ maps all real numbers to positive numbers. Its inverse $ln x$ maps positive numbers to all real numbers. Their graphs are reflections in $y=x$.
  $ ln (exp(t))=t, quad exp(ln x)=x quad (x>0). $

  *Two ways to specify growth.* An exponential with multiplier $a>0$ per time unit can be written $Q_0 a^t=Q_0 e^(k t)$ with $k=ln a$. Its exact fractional change over one time unit is $e^k-1$. Over a short interval $h$ the fractional change is approximately $k h$ when $abs(k h)$ is small.

  #panel([Looking ahead])[
    At what time will a signal modelled by $80e^(-0.15t)$ reach 10 units? We know how to evaluate the signal at any time. In Section 6 we will work backwards from the observed value to the time.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 5]

  #block(breakable: false)[
    #prompt([5.1])[A starting amount of 500 units grows by 2% per period for six periods. Calculate the final amount and the overall percentage gain. Compare with six additions of 2% of the original amount.]
  ]

  #block(breakable: false)[
    #prompt([5.2])[A deposit of 1000 francs earns 6% nominal per year compounded monthly. Find the monthly rate, the effective annual rate and the balance after two years.]
  ]

  #block(breakable: false)[
    #prompt([5.3])[Find the quarterly rate that gives exactly 5% effective growth per year. What nominal annual rate does this imply?]
  ]

  #block(breakable: false)[
    #prompt([5.4])[Calculate $E_50=(1+1/50)^50$ and compare it with $E_100$ and $e$. Which approximation is closer? Why is a table alone insufficient to prove convergence?]
  ]

  #block(breakable: false)[
    #prompt([5.5])[Simplify $exp(-3) exp(5)$, $(exp(2x))/(exp(2x+1))$ and $sqrt(exp(6x))$.]
  ]

  #block(breakable: false)[
    #prompt([5.6])[Sketch $y=e^x$ and $y=ln x$ on the same axes. Label the points corresponding to $x=-1,0,1$ on the exponential and their images under reflection. Mark both asymptotes.]
  ]

  #block(breakable: false)[
    #prompt([5.7])[Simplify $ln (e^(3-x))$ and $e^(ln (3-x))$. State where each is defined.]
  ]

  #block(breakable: false)[
    #prompt([5.8])[For $u,v>0$, expand $ln ((e^4 sqrt(u))/v^3)$. Check your answer at $u=e^2$ and $v=e$.]
  ]

  #block(breakable: false)[
    #prompt([5.9])[A quantity grows by exactly 8% per day. Find $k$ in $Q(t)=Q_0 e^(k t)$ with $t$ in days. How much growth would $k=0.08$ give per day?]
  ]

  #block(breakable: false)[
    #prompt([5.10])[A signal follows $S(t)=200e^(-0.08t)$ for $t$ in minutes. Find its value at minute 3 and the percentage lost over any one minute.]
  ]

  #block(breakable: false)[
    #prompt([5.11])[For $Q(t)=e^(0.2t)$ evaluate $(Q(h)-Q(0))/(h Q(0))$ for $h=0.1,0.01,0.001$. Which number do the results suggest?]
  ]

  #block(breakable: false)[
    #prompt([5.12])[A camera archive occupies 300 GB and grows by a factor of 1.2 per month. Estimate the gain over the next 0.01 month using the short-step approximation. Compare with the continuous model's exact expression.]
  ]

]
