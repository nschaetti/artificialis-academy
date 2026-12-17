#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let rust=rgb("#be562c")
#let gridcol=rgb("#d0e1da")
#let trend(n,levels,series,axis:[$n$],guide:none)=align(center,block(breakable:false,width:124mm,height:59mm,{
  let X(x)=(12+105*x/n)*1mm
  let Y(y)=(50 - 46*y/levels.last())*1mm
  let seg(a,b,c,dash:false)=place(top+left,line(start:a,end:b,stroke:if dash {(paint:c,thickness:0.8pt,dash:"dashed")} else {0.85pt+c}))
  for i in range(n+1) {
    seg((X(i),4mm),(X(i),50mm),if i==0 {ink} else {gridcol})
    place(top+left,dx:X(i) - 4mm,dy:52mm,block(width:8mm,align(center,text(size:9pt,str(i)))))
  }
  for y in levels {
    seg((X(0),Y(y)),(X(n),Y(y)),if y==0 {ink} else {gridcol})
    place(top+left,dy:Y(y) - 1.6mm,block(width:10mm,align(right,text(size:9pt,str(y)))))
  }
  if guide!=none {seg((X(0),Y(guide)),(X(n),Y(guide)),rust,dash:true)}
  for (f,col,kind) in series {
    if kind=="curve" {
      for i in range(200) {
        let a=n*i/200
        let b=n*(i+1)/200
        seg((X(a),Y(f(a))),(X(b),Y(f(b))),col)
      }
    } else {
      for i in range(n+1) {
        if kind=="square" {
          place(top+left,dx:X(i) - 1.45mm,dy:Y(f(i)) - 1.45mm,square(size:2.9mm,fill:white,stroke:1pt+col))
        } else {
          place(top+left,dx:X(i) - 1mm,dy:Y(f(i)) - 1mm,circle(radius:1mm,fill:col))
        }
      }
    }
  }
  place(top+left,dx:121mm,dy:52mm,axis)
}))
#let add(n)=100+20*n
#let mult(n)=100*calc.pow(1.2,n)

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Additive and Multiplicative Change]

  Both forecasts agree at month 1. At month 2 they give 140 GB and 144 GB. How quickly will this gap widen?

  #h2[Understanding additive change]

  Suppose the camera adds 20 GB each month and no files are removed. Month 0 is the start of the trial.

  #align(center,table(columns:7,stroke:0.45pt+ink,inset:5pt,
    [*Month $n$*],[0],[1],[2],[3],[4],[5],
    [*Size (GB)*],[100],[120],[140],[160],[180],[200]))

  Cover the second row. How could you find the size at month 50 without filling in every missing entry?

  #definition("Arithmetic sequence")[
    A sequence has *additive change* if the difference between consecutive terms is a constant $d$, called the *common difference*. With initial term $u_0$ we can write
    $ u_(n+1)=u_n+d, quad u_n=u_0+n d, quad n=0,1,2,dots $
    The first rule gives a step from one term to the next. The second gives the term at any chosen index directly.
  ]

  #block(breakable: false)[
    #example("1.1", title: "Counting the intervals", solution: [
      There have been eight additions, so $u_8=100+8 times 20=260$ GB. The readings have indices 0 through 8, giving nine readings. There is one fewer interval than there are readings.
    ])[What is the archive size at month 8? How many readings have been made if the technician records the starting size and every monthly check?]
  ]

  #block(breakable: false)[
    #activity([1.1])[A tank contains 85 litres at the start of a test. A pump removes 6 litres after each complete minute. Write both rules for the amount remaining. Find the amount after 12 minutes and the last whole minute at which a full 6-litre withdrawal can be made.]
  ]

  #pagebreak(weak:true)
  #h3[Recognising a constant absolute change]

  The signed difference “new value minus old value” measures the change in the original units. We call this the *absolute change* to distinguish it from a change expressed as a proportion. It can be negative. Its magnitude is the absolute value of that difference.

  #trend(6,(0,50,100,150,200,250),((add,ink,"dot"),))

  Each step to the right adds 20 GB. The dots lie on a straight line. The rule $A(t)=100+20t$ is an *affine function* of time, with initial value 100 and slope 20 GB per month. Evaluating it at whole months gives our arithmetic sequence. Drawing the entire line would additionally assume that the same rate applies within each month.

  #block(breakable: false)[
    #example("1.2", title: "Inferring a monthly change", solution: [
      The increase is $119-74=45$ GB over $5-2=3$ months. Hence $d=45/3=15$ GB per month. Step back twice from month 2 to get $u_0=74-2 times 15=44$ GB. Check that $44+5 times 15=119$.
    ])[Another archive contains 74 GB at month 2 and 119 GB at month 5. Assuming constant additive change, find the monthly increment and the initial size.]
  ]

  #block(breakable: false)[
    #activity([1.2])[A reservoir contains 410 litres at hour 3 and 290 litres at hour 7. Assume an affine model. Find the slope and the amount at hour 0. Predict the amount at hour 10. What would make the prediction of a negative amount unreasonable?]
  ]

  #pagebreak(weak:true)
  #h2[Understanding multiplicative change]

  Now suppose the archive grows by 20% of its current size each month. At a monthly check, let the current size be $v$ GB. The next size is
  $ v+0.20v=(1+0.20)v=1.20v. $
  The multiplier 1.20 includes the original amount. Multiplying by 0.20 alone would give only the extra files.

  #align(center,table(columns:6,stroke:0.45pt+ink,inset:5pt,
    [*Month*],[0],[1],[2],[3],[4],
    [*Size (GB)*],[100],[120],[144],[172.8],[207.36],
    [*Gain (GB)*],[–],[20],[24],[28.8],[34.56]))

  Divide each new size by the preceding size. The differences vary, but every quotient is 1.2. This observation takes us back to the sequences in Unit 1.

  #definition("Geometric sequence")[
    A *geometric sequence* is obtained by multiplying each term by the same factor $q$, the *common ratio*. Starting at $v_0$, the two forms of the rule are
    $ v_(n+1)=q v_n, quad v_n=v_0 q^n, quad n=0,1,2,dots $
    For the growth and decay models in this section we take $v_0>0$ and $q>0$.
  ]

  #block(breakable: false)[
    #example("1.3", title: "Counting multiplications", solution: [
      There are five successive multiplications by 1.2. The result is $100 times 1.2^5=248.832$ GB. The proposed calculation gives five copies of the month 1 amount, or 600 GB.
    ])[Find the forecast at month 5. A colleague proposes $100 times 1.2 times 5$. What does that calculation count?]
  ]

  #block(breakable: false)[
    #activity([1.3])[A display starts with 12 lit squares. At each stage every lit square is replaced by three smaller lit squares. Give the recursive and direct rules. How many squares are lit at stage 4? Is 30 ever a term?]
  ]

  #pagebreak(weak:true)
  #h3[Relative change and reduction factors]

  A gain of 20 GB is large for an archive of 40 GB and small for one of 2000 GB. Dividing by the starting amount puts the changes on a common scale.

  #definition("Relative change")[
    For an old value $u>0$ and new value $v$, the relative change is
    $ r=(v-u)/u=v/u-1. $
    The multiplier is $q=1+r$. Express the relative change as a percentage by multiplying $r$ by 100 and appending the percent sign.
  ]

  A 15% increase gives $q=1.15$. A 15% decrease gives $q=0.85$, since 85% remains. For positive quantities, $q>1$ gives growth, $0<q<1$ gives decay and $q=1$ leaves the value unchanged.

  #trend(6,(0,25,50,75,100),( (n=>100*calc.pow(0.75,n),ink,"dot"), ))

  The graph shows a signal starting at 100 units and losing 25% of its current strength per step. The first drop is 25 units. By the sixth step a smaller drop represents the same fraction.

  #block(breakable: false)[
    #example("1.4", title: "Reading a reduction from observations", solution: [
      The difference is $68-80=-12$ units. Relative to 80 the change is $-12/80=-0.15$, a 15% fall. The factor is $68/80=0.85$, so the next reading is $68 times 0.85=57.8$ units.
    ])[A signal falls from 80 units to 68 units in one step. Find the absolute change, relative change and factor. Predict the next value if the factor persists.]
  ]

  #block(breakable: false)[
    #activity([1.4])[A device reduces a file to 72% of its previous size on each pass. Starting with 250 MB, find the size after two passes. How different would the answer be if the device reduced the size *by* 72% on each pass?]
  ]

  #pagebreak(weak:true)
  #h2[Comparing additive and multiplicative behaviour]

  Compare the forecasts over equal time intervals. The squares show $A_n=100+20n$ and the dots show $B_n=100 times 1.2^n$, both in GB. The first two dots sit inside squares. The dashed line marks the drive capacity.

  #trend(8,(0,100,200,300,400,500),((add,rust,"square"),(mult,ink,"dot")),guide:300)

  The additive pattern is linear. Its monthly gain stays at 20 GB, so the relative gain $20/A_n$ gets smaller. The exponential pattern has a fixed relative gain of 0.20, so the monthly gain $0.20B_n$ increases as the archive grows.

  #block(breakable: false)[
    #example("1.5", title: "When will the drive overflow?", solution: [
      The additive forecast reaches exactly 300 GB at month 10 and exceeds it at month 11. For the other forecast, $B_6=298.5984$ and $B_7=358.31808$. The first excess is at month 7. From month 1, that leaves five more checks within capacity under this model, compared with nine for the additive model.
    ])[Find the first monthly check at which each forecast exceeds 300 GB.]
  ]

  #block(breakable: false)[
    #activity([1.5])[At month 5, compare the gains predicted for the next month, in GB and as percentages. Could a reading of 230 GB at month 5 agree exactly with either forecast?]
  ]

  #pagebreak(weak:true)
  #h3[Combining percentage changes]

  Suppose a supplier raises a price by 10% in each of two years. For every 100 francs originally charged, the first rise adds 10 francs. The second adds 11 francs because it applies to 110 francs. The two rises together give a 21% increase.

  More generally, after two changes with relative rates $r_1$ and $r_2$, the overall factor is
  $ (1+r_1)(1+r_2)=1+r_1+r_2+r_1 r_2. $
  Subtract 1 to find the overall relative change. The product term explains why adding the percentages can give a misleading answer.

  #block(breakable: false)[
    #example("1.6", title: "Can a discount undo a rise?", solution: [
      The new prices are $80 times 1.25=100$ and $100 times 0.75=75$ francs. The combined factor is $0.9375$, a loss of 6.25%. To return from 100 to 80 requires a discount of $20/100=20%$. The reversing factor is $1/1.25=0.8$.
    ])[A ticket costs 80 francs. Its price rises by 25% and then falls by 25%. Find the final price. What discount would have restored the original price?]
  ]

  #block(breakable: false)[
    #activity([1.6])[A sheet transmits 80% of the light reaching it. What percentage passes through three identical sheets? How many sheets first reduce transmission below half?]
  ]

  #pagebreak(weak:true)
  #h3[Looking further ahead]

  Imagine two ways of emptying a 64-litre tank. Remove 8 litres each time or remove half of what remains. The second method removes more at first. Will it also empty the tank sooner?

  #align(center,table(columns:7,inset:5pt,stroke:0.45pt+ink,
    [*Step*],[0],[1],[2],[3],[4],[8],
    [*Remove 8 L*],[64],[56],[48],[40],[32],[0],
    [*Halve*],[64],[32],[16],[8],[4],[0.25]))

  #block(breakable: false)[
    #example("1.7", title: "Getting close to zero", solution: [
      After $n$ steps the amount is $64/2^n$. Any finite number of halvings leaves a positive amount. It can fall below any chosen positive threshold, however small. The fixed withdrawal reaches zero at step 8, where that rule must stop.
    ])[Can repeated halving ever leave exactly zero litres in this model?]
  ]

  For growth the comparison runs the other way. A fixed gain can put an additive model ahead for several steps. With a positive starting value and a factor greater than 1, the multiplicative gains eventually exceed any fixed increment and keep growing. For instance, even a factor of 1.01 more than doubles a quantity in 100 steps since $1.01^100 approx 2.705$. Each further block of 100 steps multiplies by the same amount.

  #block(breakable: false)[
    #activity([1.7])[Start with 2 units. Compare adding 10 with doubling at each step. Find the first positive step when doubling gives more. Explain why it then stays ahead.]
  ]

  #pagebreak(weak:true)
  #h2[Exponents as variable quantities]

  In $x^3$ the base varies and the exponent is fixed. In $3^x$ the base is fixed and the exponent varies. At $x=3$ both expressions give 27. At $x=4$ the first gives 64 and the second gives 81. Follow the second expression backwards.

  #align(center,table(columns:7,stroke:0.45pt+ink,inset:6pt,
    [$x$],[$-2$],[$-1$],[0],[1],[2],[3],
    [$3^x$],[$1/9$],[$1/3$],[1],[3],[9],[27]))

  Each step to the right multiplies by 3. Each step to the left must therefore divide by 3. Stepping left from 3 gives 1, then a third, then a ninth.

  #definition("Integer powers")[
    For $a>0$ and a positive integer $m$, the power $a^m$ is the product of $m$ copies of $a$. To keep the same step rule through zero we set
    $ a^0=1, quad a^(-m)=1/a^m. $
  ]

  #block(breakable: false)[
    #example("1.8", title: "Reconstructing earlier readings", solution: [
      At hour $t$ relative to noon the reading is $54 times 3^t$. At 10 am, $t=-2$, so the reading was $54 times 3^(-2)=54/9=6$ units. Check by tripling twice, from 6 to 18 to 54.
    ])[A signal triples every hour. At noon it measures 54 units. Choose noon as time zero and find the reading at 10 am, assuming the same rule held earlier.]
  ]

  #block(breakable: false)[
    #activity([1.8])[A filter halves a signal at each pass. The reading after a particular pass is 12 units. Use that reading as the reference and evaluate $12(1/2)^n$ for $n=-2,0,3$. Explain why the negative exponent gives the largest result.]
  ]

  #pagebreak(weak:true)
  #h3[Dividing a step into equal parts]

  A culture quadruples in one day. Suppose that both half-days have the same positive multiplier $b$. Then $b times b=4$, so $b=2$. This explains the notation $4^(1/2)=sqrt(4)$. Three half-days give $4^(3/2)=2^3=8$.

  #definition("Fractional powers")[
    For a positive base $a$, an integer $m$ and a positive integer $k$, define
    $ a^(m/k)=(root(k,a))^m=root(k,a^m). $
    The denominator divides one step into $k$ equal parts. The numerator counts how many parts to take, with a negative sign for steps backwards.
  ]

  The usual power laws still hold for rational exponents $s$ and $t$. To see why the first works, write both exponents with a common denominator. You are then counting steps of the same size.
  $ a^s a^t=a^(s+t), quad a^s/a^t=a^(s-t), quad (a^s)^t=a^(s t). $

  #block(breakable: false)[
    #example("1.9", title: "Choosing a convenient root", solution: [
      A third of a step multiplies by $root(3,27)=3$. Two such steps backwards give $3^(-2)=1/9$. The check gives $(1/9) times 3^5=27$, as the exponents add to 1.
    ])[Evaluate $27^(-2/3)$ without a calculator. Check by multiplying your result by $27^(5/3)$.]
  ]

  #block(breakable: false)[
    #activity([1.9])[Evaluate $16^(3/4)$ in two ways, first by taking the fourth root and then by writing 16 as a power of 2. Simplify $16^(3/4)/16^(1/2)$ and interpret the result as a step.]
  ]

  #pagebreak(weak:true)
  #h2[From sequences to continuous functions]

  A sensor measures a growing colony once an hour. Its readings, in arbitrary units, are 50, 100, 200 and 400. Plot the four dots. What should you draw between them?

  #trend(3,(0,100,200,300,400),((t=>50*calc.pow(2,t),ink,"curve"),(n=>50*calc.pow(2,n),ink,"dot")),axis:[$t$])

  The dots describe the sequence $u_n=50 times 2^n$. The curve shows one possible extension, $C(t)=50 times 2^t$ for time $t>=0$ in hours. We assume equal time intervals give equal factors, even for parts of an hour.

  #block(breakable: false)[
    #example("1.10", title: "Halfway in time", solution: [
      The segment gives $(50+100)/2=75$. On the curve the two half-hour factors must multiply to 2, giving $C(0.5)=50 sqrt(2) approx 70.71$. The segment gives different factors $75/50=1.5$ and $100/75=4/3$ for the two halves.
    ])[Compare the curve with a straight segment between the first two dots. What does each predict after 30 minutes?]
  ]

  #block(breakable: false)[
    #activity([1.10])[Estimate the reading at 90 minutes using both methods. Would hourly measurements alone distinguish the models? Suggest an extra observation.]
  ]

  #pagebreak(weak:true)
  #h3[Choosing the time unit]

  A factor comes with a time interval. If a quantity triples every six hours, the exponent counts six-hour periods. For $t$ hours there are $t/6$ such periods, including any fraction of a period.

  #panel([A continuous model])[
    Let $Q_0>0$ be the initial quantity and let $q>0$ be the factor over a period of length $T>0$. Under the equal-factor assumption,
    $ Q(t)=Q_0 q^(t/T). $
    Measure $t$ and $T$ in the same units. Check that $Q(0)=Q_0$ and $Q(t+T)=q Q(t)$.
  ]

  #block(breakable: false)[
    #example("1.11", title: "A fading signal", solution: [
      There are $18/12=3/2$ periods. The strength is $96(1/2)^(3/2)=48/sqrt(2) approx 33.94$ units. Each six minutes multiplies the strength by $(1/2)^(1/2) approx 0.7071$. Applying this twice halves the strength.
    ])[An instrument records 96 units at time zero. Every 12 minutes the strength halves. Predict the strength at 18 minutes and find the factor over any six minutes.]
  ]

  #block(breakable: false)[
    #activity([1.11])[A machine makes a copy of every file instantaneously at the end of each four-hour period. It starts with 30 files. What does $30 times 2^(t/4)$ predict at hour 6? How many files actually exist then? Give the rule for the count between hours 4 and 8.]
  ]

  A continuous curve makes a claim about what happens between observations. For the harbour camera, a batch upload at midnight and a steady stream of data could produce identical daily totals.

  #pagebreak(weak:true)
  #h3[What could an irrational exponent mean?]

  For $2^(3/2)$ we can count three half-steps. There is no fraction of integers equal to $sqrt(2)$. How, then, can we place $2^sqrt(2)$ on the curve?

  We can trap the time between two finite decimals. Each decimal is a fraction, so we already know what its power means. Since the base 2 gives growth, the earlier time gives the smaller value.

  #block(breakable: false)[
    #example("1.12", title: "Narrowing the interval", solution: [
      The bounds are $2^1.414$ and $2^1.415$. A calculator gives approximately 2.664750 and 2.666597. Rounding the bounds outwards gives $2.6647<2^sqrt(2)<2.6666$. Using more digits of $sqrt(2)$ narrows the interval further. The value is about 2.66514.
    ])[Use $1.414<sqrt(2)<1.415$ to locate $2^sqrt(2)$.]
  ]

  #block(breakable: false)[
    #activity([1.12])[Use the same two times to bound $(1/2)^sqrt(2)$. Which time gives the lower bound? Explain using reciprocals before checking with a calculator.]
  ]

  Imagine repeating this process with as many decimal places as needed. The lower and upper estimates approach the same number. This is the intuition behind extending powers of a positive base to every real exponent. A proof that this procedure always works belongs to mathematical analysis.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 1]

  Start by checking that observations are equally spaced. For each pair of consecutive positive values $u,v$, calculate both $v-u$ and $v/u$.

  #align(center,table(columns:3,inset:5pt,stroke:0.45pt+ink,
    [*Question*],[*Additive*],[*Multiplicative*],
    [What stays fixed?],[Difference $d$],[Factor $q$],
    [Next value?],[$u+d$],[$q u$],
    [After $n$ steps?],[$u_0+n d$],[$u_0 q^n$],
    [Change per step?],[$d$ units],[$100(q-1)$ percent]))

  Two positive observations alone fit both patterns. A third can help distinguish them. A constant positive sequence fits both with $d=0$ and $q=1$.

  Multiply successive factors to combine percentage changes. Divide by a factor to reverse a step. For $a>0$, $a^0=1$, $a^(-m)=1/a^m$ and $a^(1/k)=root(k,a)$ for a positive integer $k$.

  If a factor $q$ applies over time $T$, the continuous exponential model gives $Q(t)=Q_0 q^(t/T)$. Check that the process can reasonably change between observations. Always distinguish reaching a threshold from exceeding it.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 1]

  #block(breakable: false)[
    #prompt([1.1])[Three series are recorded at equal intervals. Classify each as arithmetic, geometric, both or neither. Give a possible next term for each pattern you identify. (a) 24, 18, 12, 6. (b) 24, 18, 13.5, 10.125. (c) 7, 7, 7, 7.]
  ]

  #block(breakable: false)[
    #prompt([1.2])[An arithmetic sequence has $u_3=17$ and $u_8=2$. Find $u_0$, a rule for $u_n$ and the first index with a negative term.]
  ]

  #block(breakable: false)[
    #prompt([1.3])[A geometric sequence with positive factor has $v_2=36$ and $v_4=81$. Find the missing term and the initial value.]
  ]

  #block(breakable: false)[
    #prompt([1.4])[A price drops from 150 francs to 120 francs. Find the percentage decrease and the percentage increase needed to restore the price.]
  ]

  #block(breakable: false)[
    #prompt([1.5])[Two instruments start at 200 units. One loses 30 units per hour and the other loses 15% per hour. Plot the readings for hours 0 to 4 on the same axes. Explain why the second stays above the first after hour 1 while both rules remain valid.]
  ]

  #block(breakable: false)[
    #prompt([1.6])[A sample retains 90% of its mass on each wash. Find the first wash after which less than 70% remains. Give evidence from two consecutive washes.]
  ]

  #block(breakable: false)[
    #prompt([1.7])[Without a calculator, evaluate $81^(-3/4)$, $8^(2/3)$ and $5^(1/2) times 5^(-1/2)$.]
  ]

  #block(breakable: false)[
    #prompt([1.8])[At hours 0, 2 and 5 the readings are 10, 40 and 320. A student rejects exponential growth because the ratios are 4 and 8. Assess the argument and predict the reading at hour 6 under an exponential model.]
  ]

  #block(breakable: false)[
    #prompt([1.9])[A culture has mass 5 g and grows by a factor of 9 every 8 hours. Assume continuous exponential growth. Write a model in hours and find when the mass first reaches 135 g without using logarithms.]
  ]

  #block(breakable: false)[
    #prompt([1.10])[Return to the harbour. At month 3 the archive contains 160 GB. Which original forecast fits? From that point a new camera increases the total archive size by 10% each month. Find the first monthly check above 300 GB. State one limitation of your answer.]
  ]

]
