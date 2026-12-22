#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": poles, slant
#let data(n, ..cells) = align(center,table(columns:n,align:center,stroke:none,inset:5pt,
  fill:(x,y)=>if x==0 or y==0 {rgb("#e4eff9")},..cells.pos()))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Infinite Limits and Limits at Infinity]
  #h2[Understanding infinity]

  A pump fills a one-litre bottle. At a constant flow of $x$ litres per minute, the filling time is $T(x)=1/x$ minutes. Read the table twice, starting at the middle column each time. First move left, then move right.

  #data(6,[Flow (L/min)],[0.01],[0.1],[1],[10],[100],
    [Time (min)],[100],[10],[1],[0.1],[0.01])

  Slowing the pump makes the waiting time longer. Increasing the flow makes it shorter. In this idealised model the same formula gives two different statements.
  $ lim_(x -> 0^+) 1/x=+infinity, quad lim_(x -> +infinity) 1/x=0. $

  In the first statement, infinity describes the *output*. In the second, it describes the direction in which we take the *input*. Read the part under the limit sign first.

  #definition("Unbounded above and below")[
    A quantity is *unbounded above* if it can exceed every proposed real upper bound. It is *unbounded below* if it can fall below every proposed real lower bound. The symbols $+infinity$ and $-infinity$ describe directions of unbounded change. Neither is a real number.
  ]

  #example("4.1",title:"Can you make the wait longer?",solution:[
    A flow of $1/1000$ L/min gives exactly 1000 minutes. For a longer wait choose a smaller positive flow, say $1/2000$ L/min. More generally, for any proposed maximum $M>0$ minutes, a flow of $1/(2M)$ gives a wait of $2M$ minutes.
  ])[Can the model give a filling time longer than 1000 minutes? Could a larger finite number be an upper bound?]

  #activity([4.1])[A real pump has a minimum operating flow of 0.002 L/min. Find the longest filling time while it is running. Which assumption of the idealised model has changed?]

  #pagebreak(weak:true)
  #h2[Infinite limits]

  Watching a quantity exceed a threshold once tells us little about what happens afterwards. An infinite limit makes a stronger claim. Once the input is close enough, *every* admissible input in the specified approach must put the output beyond the threshold.

  #definition("Infinite limits at a finite input")[
    We write $lim_(x -> a) f(x)=+infinity$ if, for each $M>0$, there is a distance $d>0$ such that
    $ 0<abs(x-a)<d quad ==> quad f(x)>M. $
    For $lim_(x -> a) f(x)=-infinity$, replace the last inequality by $f(x)< -M$. For a right-hand approach use $0<x-a<d$ and for a left-hand approach use $0<a-x<d$.
  ]

  #poles

  Follow the blue curves towards the vertical axis. On the left graph the two branches point in opposite directions. On the right graph both rise. Squaring the denominator has removed the sign change.

  #example("4.2",title:"A threshold on each side",solution:[
    When $0<x<0.01$, $1/x>100$. When $-0.01<x<0$, $1/x< -100$. Replacing 0.01 by $1/M$ works for every $M>0$. Thus the right-hand limit is $+infinity$ and the left-hand limit is $-infinity$. There is no common two-sided limit.
  ])[How close to zero does $x$ have to be for $1/x$ to exceed 100 on the right or fall below $-100$ on the left?]

  #activity([4.2])[For the right graph, find a distance that forces the output above 100 on both sides. Generalise to a threshold $M>0$.]

  #pagebreak(weak:true)
  #h3[Finding vertical asymptotes]

  A line $x=a$ is a *vertical asymptote* if at least one one-sided limit at $a$ is $+infinity$ or $-infinity$. Both graphs on the preceding page have the same vertical asymptote. For a rational function, start by finding the zeros of the denominator. Check each candidate separately.

  #example("4.3",title:"One hole and one asymptote",solution:[
    The denominator vanishes at 1 and 3. For $x != 1,3$ we have
    $ F(x)=((x-1)(x+1))/((x-1)(x-3))=(x+1)/(x-3). $
    At 1 the simplified expression approaches $2/(-2)=-1$. The original graph has a hole at $(1,-1)$. Near 3 the numerator approaches 4 and stays positive. Only the denominator changes sign.
  ])[Investigate the graph of $F(x)=(x^2-1)/((x-1)(x-3))$ near each excluded input.]

  #data(3,[Near 3],[Left of 3],[Right of 3],
    [$x+1$],[positive],[positive],
    [$x-3$],[negative],[positive],
    [$F(x)$],[$-> -infinity$],[$-> +infinity$])

  The line $x=3$ is therefore a vertical asymptote. To see why the magnitude must grow, restrict $x$ to the interval $(2,4)$, excluding 3. Then $x+1>3$, so
  $ abs(F(x))>3/abs(x-3). $
  Taking $0<abs(x-3)<min(1,3/M)$ forces the magnitude above $M$. The sign table tells us which direction applies.

  #activity([4.3])[Replace the denominator of $F$ by $(x-1)(x-3)^2$. Locate the hole and the vertical asymptote. Determine both one-sided limits at the asymptote. What effect did the extra factor have?]

  #pagebreak(weak:true)
  #h2[Limits at infinity]

  A workshop spends 600 francs setting up a production run, then 4 francs per item. Making $n$ items costs $600+4n$ francs. The average cost per item is
  $ A(n)=(600+4n)/n=4+600/n. $
  The setup charge is spread more thinly as production grows. The total cost grows without bound while the average cost approaches 4 francs.

  #definition("A finite limit at infinity")[
    We write $lim_(x -> +infinity) f(x)=L$ if, for every positive tolerance $epsilon$, there is a threshold $N>0$ such that
    $ x>N quad ==> quad abs(f(x)-L)<epsilon. $
    For $x -> -infinity$, require the same accuracy for all $x< -N$. In both cases we consider inputs in the domain extending in the indicated direction.
  ]

  #example("4.4",title:"A cost target",solution:[
    The distance from 4 is $600/n$. We need
    $ 600/n < 0.05 quad <==> quad n>12 000. $
    The first acceptable whole number is 12 001. At 12 000 items the error is exactly five centimes. For an arbitrary tolerance $epsilon>0$, every $n>600/epsilon$ works.
  ])[How many items must the workshop make for the average cost to be strictly within five centimes of four francs?]

  There is a useful reversal here. For an infinite limit at a finite point, we chose a *small input distance* to exceed a large output threshold. Here we choose a *large input threshold* to achieve a small output error.

  #activity([4.4])[A different process has average cost $B(n)=6+450/n$ francs. Find its limiting cost and the first production size for which the average is strictly within three centimes of that limit. Can the average ever equal its limit?]

  #pagebreak(weak:true)
  #h3[Horizontal asymptotes and the two ends of a graph]

  The horizontal line $y=L$ is an *asymptote* if $f(x)$ approaches $L$ as $x -> +infinity$ or as $x -> -infinity$. Each end of the graph deserves a separate calculation.

  #example("4.5",title:"A square root hides a sign",solution:[
    For $x != 0$, factor $x^2$ inside the square root. Since $sqrt(x^2)=abs(x)$, we obtain
    $ x/sqrt(x^2+1)=x/(abs(x)sqrt(1+1/x^2)). $
    The factor $1/sqrt(1+1/x^2)$ approaches 1 in both directions. The factor $x/abs(x)$ is 1 for positive inputs and $-1$ for negative inputs. The right end approaches $y=1$ and the left end approaches $y=-1$.
  ])[Find the horizontal asymptotes of $f(x)=x/sqrt(x^2+1)$.]

  A horizontal asymptote can be crossed. For instance, $g(x)=2+sin(x)/x$ satisfies
  $ abs(g(x)-2)<=1/abs(x). $
  The bound approaches zero in both directions. The curve crosses $y=2$ at every non-zero integer multiple of $pi$, even arbitrarily far from the origin.

  #activity([4.5])[For $h(x)=(2x+1)/sqrt(x^2+4)$, divide the numerator and denominator by $abs(x)$. Find the two horizontal asymptotes. Which answer would be wrong if you used $sqrt(x^2)=x$ throughout?]

  #h3[When both input and output grow]

  We write $lim_(x -> +infinity) f(x)=+infinity$ when for every $M>0$ we can find $N>0$ such that $x>N$ implies $f(x)>M$. For example, choose $N=sqrt(M)$ for $f(x)=x^2$. At the negative end, $x< -sqrt(M)$ also gives $x^2>M$. For $x^3$, however, the left end falls below every negative threshold.

  #activity([4.6])[Find a positive $N$ such that $x< -N$ guarantees $x^3< -1000$. Generalise your answer to $-M$ for any $M>0$.]

  #pagebreak(weak:true)
  #h2[Limits of rational functions]

  Does $x^2+1000x$ behave more like $x^2$ or $1000x$? At $x=10$, the linear term is a hundred times the quadratic term. But dividing by $x^2$ gives $1+1000/x$, which approaches 1 at both ends. A large coefficient can delay the point at which the higher power dominates.

  #example("4.6",title:"Dividing through by the highest power",solution:[
    Divide every term above and below the fraction bar by $x^2$. For large $abs(x)$ this gives
    $ (6x^2-x+4)/(3x^2+5x-7)
      = (6-1/x+4/x^2)/(3+5/x-7/x^2). $
    Each reciprocal power tends to zero at both ends. The denominator approaches 3, so the quotient approaches $6/3=2$. The horizontal asymptote is $y=2$.
  ])[Determine the limits of $(6x^2-x+4)/(3x^2+5x-7)$ as $x -> plus.minus infinity$.]

  #h3[Where the degree rule comes from]

  Let $P$ and $Q$ be non-zero polynomials of degrees $m$ and $n$, with leading coefficients $a$ and $b$. Factoring out the highest power in each gives
  $ (P(x))/(Q(x))=x^(m-n) (P(x)/x^m)/(Q(x)/x^n). $
  The last fraction tends to $a/b$, since all lower powers become reciprocal powers. This leaves just three possibilities.

  - If $m<n$, the power $x^(m-n)$ tends to zero. The limit is 0.
  - If $m=n$, the power is 1. The limit is $a/b$.
  - If $m>n$, the magnitude grows without bound. Use the sign of $a/b$ and the parity of $m-n$ to determine each direction.

  #activity([4.7])[Find both end limits for $(2x-1)/(x^2+4)$, $(1-3x^2)/(2x^2+1)$ and $(-2x^4+1)/(x+3)$. Identify every horizontal asymptote.]

  #pagebreak(weak:true)
  #h3[Oblique asymptotes]

  The degree rule tells us when a rational function grows without bound. It leaves open a more precise question. Can we find a straight line that predicts the height of the graph with an error that tends to zero?

  #definition("Oblique asymptote")[
    A line $y=m x+b$, with $m != 0$, is an *oblique asymptote* at an end of a graph if $f(x)-(m x+b) -> 0$ at that end.
  ]

  #example("4.7",title:"Measuring the gap from a line",solution:[
    Divide each term by $x$ to get $f(x)=x+1+1/x$. Subtracting $x+1$ leaves $1/x$, which approaches zero at both ends. Hence the line $y=x+1$ is an oblique asymptote. The curve lies above it for $x>0$ and below it for $x<0$.
  ])[Find an oblique asymptote of $f(x)=(x^2+x+1)/x$.]

  #slant
  #align(center,text(size:9pt)[The vertical gap between the blue curve and the dashed line is $1/abs(x)$.])

  When the numerator degree exceeds the denominator degree by one, polynomial division gives a linear quotient plus a remainder divided by the denominator. The remainder has smaller degree than the denominator, so this last fraction tends to zero.

  #activity([4.8])[Divide $x^2+2x+5$ by $x+1$. Find the oblique asymptote of the quotient function. Where is the vertical gap strictly less than 0.1?]

  #pagebreak(weak:true)
  #h2[Comparing growth rates]

  Two programs take $n^3$ and $2^n$ steps respectively on an input of size $n$. At size 10, the step counts are remarkably close. Should we expect that agreement to persist?

  #data(5,[$n$],[5],[10],[15],[20],
    [$n^3$],[125],[1 000],[3 375],[8 000],
    [$2^n$],[32],[1 024],[32 768],[1 048 576])

  Both counts grow without bound. To compare their *relative* sizes, examine their ratio. Subtracting the counts would answer a different question. For example, the difference between $n^2+n$ and $n^2$ grows without bound, even though their ratio approaches 1.

  #definition("Slower growth")[
    For eventually positive functions $f$ and $g$ that both grow to positive infinity, we say $f$ grows more slowly than $g$ if
    $ lim_(x -> +infinity) (f(x))/(g(x))=0. $
    Equivalently, the ratio eventually stays below any positive fraction we specify.
  ]

  #example("4.8",title:"An early lead can disappear",solution:[
    The ratio of the first cost to the second is $1000x^2/x^3=1000/x$. At $x=100$ the first cost is ten times the second. At $x=1000$ they agree. Beyond that the cubic is larger. Since $1000/x -> 0$, the quadratic cost eventually becomes a negligible fraction of the cubic cost.
  ])[Compare the growth of $1000x^2$ and $x^3$ for positive inputs.]

  #activity([4.9])[Compare $5x^4$ with $x^5$. When does the first become less than one per cent of the second? Does the difference between the two functions approach zero?]

  A finite table can suggest a change in relative size. To establish a limit we need an argument that covers all sufficiently large inputs. The next page gives one using the binomial theorem.

  #pagebreak(weak:true)
  #h3[Why an exponential eventually wins]

  Start with a specific question. Why should $n^3/2^n$ tend to zero? In the expansion of $(1+1)^n$, all terms are positive. Keeping just the term that counts selections of four objects gives a useful lower bound.

  #example("4.9",title:"A single term is enough",solution:[
    For $n>=6$ each of $n,n-1,n-2,n-3$ is at least $n/2$. Thus
    $ 2^n >= (n(n-1)(n-2)(n-3))/24 >= n^4/384. $
    Taking reciprocals and multiplying by $n^3$ gives
    $ 0 <= n^3/2^n <= 384/n. $
    The upper bound tends to zero. The Squeeze Theorem settles the comparison for all positive integer input sizes.
  ])[Use the fourth-degree term in the binomial expansion to bound $n^3/2^n$.]

  #h3[From integer steps to real inputs]

  For a large real $x$, choose the integer $n$ with $n<=x<n+1$. Then $x^3<=(n+1)^3<=8n^3$ and $2^x>=2^n$. Thus $0<=x^3/2^x<=8n^3/2^n$, which also tends to zero.

  The same reasoning works for $b^x$ with any fixed $b>1$ and any positive integer power $k$. Write $b=1+c$ with $c>0$. Keep the term $binom(n,k+1)c^(k+1)$ in the expansion of $(1+c)^n$. For $n>=2k$, each of the $k+1$ numerator factors in the binomial coefficient is at least $n/2$. Consequently
  $ 0 <= n^k/b^n <= (2^(k+1)(k+1)!)/(c^(k+1)n). $
  The multiplier of $1/n$ is fixed. Passing to real inputs as above only adds a factor of $2^k$ to the bound.

  #activity([4.10])[Keep the quadratic term in $(1+1)^n$ to show $n/2^n<=2/(n-1)$ for $n>=2$. Explain why this proves more than checking a thousand rows of a table.]

  #pagebreak(weak:true)
  #h3[How slowly does a logarithm grow?]

  Every doubling of a positive input adds exactly one to its base-two logarithm. Repeated doubling makes the logarithm arbitrarily large, but the input itself grows much faster.

  #data(5,[$x$],[16],[256],[65 536],[$2^32$],
    [$log_2 x$],[4],[8],[16],[32],
    [$(log_2 x)/x$],[$1/4$],[$1/32$],[$1/4096$],[$1/2^27$])

  #example("4.10",title:"Turning a logarithm into an exponential",solution:[
    Put $t=log_2 x$, so $x=2^t$. As $x$ grows without bound, so does $t$. The ratio becomes
    $ (log_2 x)/sqrt(x)=t/(2^t)^(1/2)=t/(sqrt(2))^t. $
    Since $sqrt(2)>1$, the exponential comparison on the preceding page gives a limit of zero.
  ])[Which grows faster as $x -> +infinity$, $log_2 x$ or $sqrt(x)$?]

  For any base $b>1$ and power $p>0$, the same substitution $t=log_b x$ gives $t/(b^p)^t -> 0$. Also, choose an integer $k>p$. For $x>=1$, $x^p<=x^k$, so $x^p/b^x -> 0$ by squeezing.

  #activity([4.11])[Order $x^(1/3)$, $log_10 x$, $1.01^x$ and $x^4$ from slowest to fastest growth. For each adjacent pair, explain why the ratio of the slower to the faster tends to zero.]

  #h2(numbered:false)[Summary of Section 4]

  - Read the input direction and the output behaviour separately. An infinite limit requires every sufficiently close or distant input to pass the chosen threshold.
  - Check both sides of a vertical asymptote and both ends of a graph. For an oblique asymptote, subtract the proposed line.
  - Compare leading terms of rational functions. For positive growth rates, use a ratio. Logarithms grow more slowly than positive powers, which grow more slowly than exponentials with base greater than 1.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 4]

  Give reasons for your answers. Where a limit is infinite, include its sign. Use algebra to support any conclusions drawn from sketches.

  #prompt([4.1])[For $V(t)=12/t$ with $t>0$, find a condition on $t$ that ensures $V(t)>600$. Then find a condition that ensures $V(t)<0.02$. Write the two corresponding limit statements.]

  #prompt([4.2])[A student claims that an unbounded function must tend to positive infinity. Test this claim with $f(x)=x^2 sin^2 x$ as $x -> +infinity$. Consider multiples of $pi$ and odd multiples of $pi/2$.]

  #prompt([4.3])[Determine all holes and vertical asymptotes of $(x^2-4)/((x-2)(x+1)^2)$. Give the one-sided limits at each excluded point.]

  #prompt([4.4])[Find the limits of $(3-x)/(x-1)$ as $x$ approaches 1 from either side. Show that the magnitude exceeds 50 whenever $0<abs(x-1)<0.02$.]

  #prompt([4.5])[Find both end limits of $(3x-2)/sqrt(4x^2+1)$. Sketch the horizontal asymptotes and explain the signs.]

  #prompt([4.6])[Find the limits at both ends of the real line for each expression.
    $ (4x^2-1)/(x^3+2), quad (1-5x^4)/(2x^4+x), quad (2x^5-1)/(3-x^2). $
  ]

  #prompt([4.7])[Find all vertical and oblique asymptotes of $(2x^2-3x+7)/(x-2)$. Determine on which side of the oblique line each branch lies.]

  #prompt([4.8])[A workshop has fixed costs of 1 200 francs and a variable cost of 7.50 francs per item. Find the limiting average cost and the smallest production size that brings it strictly within ten centimes of that limit.]

  #prompt([4.9])[Compare $x^2+100x$ and $x^2$ as $x -> +infinity$. Find both their difference and their ratio. Does either grow more slowly in the sense of Section 4.5?]

  #prompt([4.10])[Set $t=ln x$ to determine $lim_(x -> +infinity)(ln x)^3/sqrt(x)$. Identify the exponential base that appears after substitution.]
]
