#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let readings(n, ..cells) = align(center, table(columns:n, align:center, stroke:none,
  inset:5pt, fill:(x,y)=>if y==0 or x==0 {rgb("#e4eff9")}, ..cells.pos()))
#let pair(a,b,left,right) = block(breakable:false)[
  #grid(columns:(1fr,1fr),gutter:7pt,
    image("figures/"+a+".svg",width:100%),image("figures/"+b+".svg",width:100%),
    align(center,left),align(center,right))
]

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Infinite Series]
  #h2[Understanding infinite sums]

  At step 10 of the ribbon experiment the new piece measures $1/1024$ metre. The total coloured length is $1023/1024$ metre. Which of these numbers belongs in an estimate of the infinite sum?

  Given terms $a_1,a_2,...$, we form the *series* $sum_(k=1)^infinity a_k$. To give this expression a meaning we first stop after a finite number of terms. The $n$th *partial sum* is
  $ S_n=sum_(k=1)^n a_k=a_1+a_2+...+a_n. $
  Here $k$ is a running index. The letter $n$ tells us where to stop. Set $S_0=0$ for the empty sum.

  #panel([Convergence of a series])[
    If the sequence $(S_n)$ has a finite limit $S$, the series *converges* and we write $sum_(k=1)^infinity a_k=S$. Otherwise the series *diverges*.
  ]

  #example("2.1",title:"Two limits from the same experiment",solution:[
    The terms form a geometric sequence with ratio $1/2$, so their limit is zero. For the series the ribbon gives $S_n=1-2^(-n)$. The limit of these totals is 1. The first answer describes one new piece. The second describes the whole ribbon.
  ])[Evaluate both $lim_(n->infinity) 2^(-n)$ and $sum_(n=1)^infinity 2^(-n)$.]

  #activity([2.1])[Use the partial sums to find the first step at which the total exceeds 0.99 metre. What fraction of a metre is still uncoloured then?]

  

  #pagebreak(weak:true)
  #h3[Reading a series in both directions]

  The new term takes the previous total to the next one. The same equation lets us recover a term from consecutive totals.
  $ S_n=S_(n-1)+a_n, quad a_n=S_n-S_(n-1). $
  Consider the alternating list $1,-1/2,1/4,-1/8,...$. Add one term at a time and compare the two rows.

  #readings(6,[$n$],[1],[2],[3],[4],[5],
    [$a_n$],[1],[$-1/2$],[$1/4$],[$-1/8$],[$1/16$],
    [$S_n$],[1],[$1/2$],[$3/4$],[$5/8$],[$11/16$])

  #pair("signs","sums",[Terms],[Partial sums])

  The dashed levels are 0 and $2/3$. The plots suggest two limits. We will prove the second one using a finite identity.

  #example("2.2",title:"Recovering an unknown term",solution:[
    We have $a_4=S_4-S_3=4/5-3/4=1/20$. The entire sum is $lim_(n->infinity) n/(n+1)=1$.
  ])[Another series has partial sums $S_n=n/(n+1)$ for $n>=0$. Find $a_4$ and the sum of the series.]

  #activity([2.2])[Find a formula for $a_n$ in this example. Check it at $n=1$ and $n=4$.]

  

  #pagebreak(weak:true)
  #h2[Geometric series]

  In a geometric series each term is obtained by multiplying the preceding one by a fixed ratio $r$. Write $a$ for the first term. With $n$ terms there are only $n-1$ multiplications after the first term.

  Multiply the finite sum by $r$ and compare the powers in the two lines.
  $ S_n &= a+a r+a r^2+...+a r^(n-1), \
    r S_n &= a r+a r^2+...+a r^(n-1)+a r^n. $
  Subtract. All the common powers disappear, leaving $(1-r)S_n=a(1-r^n)$. Hence
  $ S_n=a (1-r^n)/(1-r) quad "for" r!=1. $
  If $r=1$, each term is $a$ and $S_n=n a$. When $abs(r)<1$, Section 1 gives $r^n -> 0$, so the infinite sum is $a/(1-r)$.

  #example("2.3",title:"Proving the graphical prediction",solution:[
    Here $a=1$ and $r=-1/2$. Thus
    $ S_n=2/3 (1-(-1/2)^n) -> 2/3. $
    For odd $n$ the power $(-1/2)^n$ is negative, so the total lies above $2/3$. For even $n$ it lies below.
  ])[Find the sum of $1-1/2+1/4-1/8+...$ and explain why successive totals fall on opposite sides of it.]

  #activity([2.3])[Find the first term, ratio and sum of $sum_(k=2)^infinity 3(1/4)^k$. How many terms are included if we stop at $k=6$?]

  When a series is written as $sum_(k=0)^infinity a r^k$, the first term corresponds to $k=0$. Count the terms before using the finite formula.

  #pagebreak(weak:true)
  #h3[When the formula fails]

  The finite identity allows us to investigate ratios outside the convergence range. Assume $a!=0$. If $r=1$, the magnitude of $n a$ grows without bound. For $r=-1$, the partial sums alternate between $a$ and 0. When $abs(r)>1$, the magnitude of $r^n$ grows without bound, so the finite formula gives no finite limit.

  Thus for a nonzero first term the geometric series converges *exactly when* $abs(r)<1$. For $a=0$ all the terms vanish, regardless of the ratio.

  #example("2.4",title:"An attractive but invalid shortcut",solution:[
    Writing this equation for a real number $S$ already assumes a finite sum exists. Instead, take $n$ terms. Then
    $ S_n=1+2+...+2^(n-1)=2^n-1. $
    These positive totals grow without bound. The algebraic equation supplies a candidate under an assumption that fails.
  ])[A proposed solution sets $S=1+2+4+8+...$, observes that $S=1+2S$ and concludes that $S=-1$. Locate the error.]

  #activity([2.4])[Repeat the shortcut for $1-1+1-1+...$. What candidate does it suggest? Compute $S_(2m)$ and $S_(2m+1)$ and decide whether that candidate is an ordinary sum.]

   #panel([Keep the last term visible])[The term $a r^n$ in the subtraction records the effect of stopping. Dropping it before checking its limit can change the conclusion. The same warning applied to boundary terms in improper integrals.]

  #pagebreak(weak:true)
  #h3[How many terms are enough?]

  When a series has sum $S$, the *remainder* after $n$ terms is $R_n=S-S_n$. It is the signed amount still to come. For a geometric series with $abs(r)<1$ we can calculate it exactly.
  $ R_n=a/(1-r)-a (1-r^n)/(1-r)=(a r^n)/(1-r). $
  The numerator is the first omitted term. The denominator accounts for every subsequent term.

  #example("2.5",title:"An echo with repeated reflections",solution:[
    Count the direct pulse as the first one. The ratio is 0.4, so the total is $12/(1-0.4)=20$ units. The remainder after $n$ pulses is $20(0.4)^n$.

    At five pulses the remainder is 0.2048 unit. At six it is 0.08192 unit. Since the remainder decreases, six pulses suffice and five do not. This means counting the direct pulse and five echoes.
  ])[A direct pulse carries 12 units of energy. Each successive echo carries 40 percent of the energy of the preceding pulse. Find the total received energy and the smallest number of pulses needed to leave less than 0.1 unit uncounted.]

  #activity([2.5])[Write the repeating decimal $0.272727...$ as a geometric series. Find its exact value and the absolute error after retaining three blocks of digits.]

   #panel([Units and assumptions])[The echo model adds the energies of separately recorded pulses. It assumes the same fraction is retained at every reflection. A changing fraction would require a different sequence of terms.]

  #pagebreak(weak:true)
  #h2[Telescoping series]

  In Example 2.2 we started with a simple total and found a more complicated term. Can we reverse that process? Partial fractions from Unit 2 give
  $ 1/(k(k+1))=1/k-1/(k+1). $
  The second fraction in one term returns with the opposite sign in the next. This pattern is called *telescoping*.

  #example("2.6",title:"Keeping the two boundary terms",solution:[
    Write the finite sum, including its last pair.
    $ S_n &=(1-1/2)+(1/2-1/3)+... \
        &quad +(1/(n-1)-1/n)+(1/n-1/(n+1)). $
    Each interior fraction occurs once with each sign. Hence $S_n=1-1/(n+1)$. The sum is 1 and the remainder is $1/(n+1)$. This agrees with $S_n=n/(n+1)$ from Example 2.2.
  ])[Evaluate $sum_(k=1)^infinity 1/(k(k+1))$ and find its remainder after $n$ terms.]

  #activity([2.6])[How many terms are required to make the remainder strictly less than 0.001? Compare with the ribbon series, whose remainder is $2^(-n)$.]

  More generally, if $a_k=b_k-b_(k+1)$ then $S_n=b_1-b_(n+1)$. If $b_n -> B$, the sum is $b_1-B$. The final boundary term need not tend to zero.

  #pagebreak(weak:true)
  #h3[When the cancellation skips a term]

  The difference $b_k-b_(k+2)$ also produces cancellation. This time the negative part of the first term meets the positive part of the third. Write the two lists of indices before crossing anything out.

  #example("2.7",title:"Two terms survive at each end",solution:[
    Since the factors differ by 2, the partial fractions are
    $ 1/(k(k+2))=1/2 (1/k-1/(k+2)). $
    For $n>=2$ the positive denominators run from 1 to $n$. The negative ones run from 3 to $n+2$. Thus
    $ S_n=1/2(1+1/2-1/(n+1)-1/(n+2)). $
    Check at $n=2$. The original sum is $1/3+1/8=11/24$, as is the formula. Both final fractions tend to zero, giving the sum $3/4$.
  ])[Evaluate $sum_(k=1)^infinity 1/(k(k+2))$.]

  #activity([2.7])[Start the same series at $k=2$. Identify the first two surviving fractions inside the parentheses. Find the new sum and verify it by subtracting the original first term.]

   #panel([Recognising other telescoping forms])[The expression $ln((k+1)/k)$ equals $ln(k+1)-ln k$. From $k=1$ to $n$ it sums to $ln(n+1)$. Although intermediate logarithms cancel, the boundary value grows without bound. Telescoping simplifies the calculation without guaranteeing convergence.]

  #pagebreak(weak:true)
  #h2[The harmonic series]

  The *harmonic series* is the sum of reciprocal positive integers. Write $H_n$ for its $n$th partial sum.
  $ H_n=sum_(k=1)^n 1/k=1+1/2+1/3+...+1/n. $

  #pair("term","harmonic",[Terms $1/n$],[Partial sums $H_n$])

  The terms approach zero. The totals increase more and more slowly. An increasing sequence converges if it is bounded above, so the question is whether these totals stay below some fixed ceiling.

  #readings(6,[$n$],[10],[100],[1000],[10000],[100000],
    [$H_n$],[2.929],[5.187],[7.485],[9.788],[12.090])

  #example("2.8",title:"Testing a possible ceiling",solution:[
    The entry at 100000 disproves the bound 10. The table cannot disprove a bound of 20 or 100. To rule out convergence we need an argument that works however large the proposed bound is.
  ])[A calculator shows that the first ten thousand terms add up to less than 10. What does the table establish about 10 as an upper bound? Could it settle the question for every proposed ceiling?]

  #activity([2.8])[Calculate $H_4-H_2$ and $H_8-H_4$. In each difference replace every term by the smallest term of that block. What lower bound do you obtain both times?]

  The useful step here is to double the number of included terms. Adding just one more term hides the combined effect of many small contributions.

  #pagebreak(weak:true)
  #h3[A proof by grouping]

  Take any positive integer $m$. The block from $m+1$ through $2m$ contains $m$ terms. Each is at least $1/(2m)$. Consequently
  $ H_(2m)-H_m=sum_(k=m+1)^(2m) 1/k>=m dot 1/(2m)=1/2. $

  #image("figures/blocks.svg",width:100%)

  Each bar represents a term by its area. Within a block the bars have width $1/m$ and height $m/k$. The dark parts replace each term by the smallest one. Every block contains the same dark area.

  Starting at $H_1=1$ and doubling the index $j$ times gives
  $ H_(2^j)>=1+j/2. $
  The right side exceeds any fixed number for sufficiently large $j$. Since the partial sums increase, $H_n -> infinity$.

  #example("2.9",title:"A guaranteed crossing",solution:[
    Solve $1+j/2>10$. Taking $j=19$ gives $H_(2^19)>=10.5$. Thus 524288 terms suffice. The table already shows a smaller index that works. A lower bound can be quite conservative.
  ])[Use the proof to give an index at which the partial sum is certainly greater than 10.]

  #activity([2.9])[Suppose instead that $H_n$ approaches a finite limit $L$. What would the limit laws imply about $H_(2m)-H_m$? Explain the contradiction.]

  The harmonic terms tend to zero, yet their sum diverges. This answers the question at the end of Section 1.

  #pagebreak(weak:true)
  #h2[Fundamental properties of series]

  We can now state precisely what the size of an individual term tells us. Suppose $sum_(n=1)^infinity a_n$ converges to $S$. Then $S_n -> S$ and $S_(n-1) -> S$ because shifting the index by one does not change a limit. Taking the difference gives
  $ a_n=S_n-S_(n-1) -> S-S=0. $

  #panel([The divergence test])[
    If the terms tend to a nonzero limit or fail to have a finite limit, the series diverges. If the terms tend to zero, this test gives no verdict.
  ]

  #example("2.10",title:"Three outcomes of a first check",solution:[
    Divide the first numerator and denominator by $n$. The limit is $1/3$, so the first series diverges. The second list alternates between 1 and $-1$, so the second series diverges too.

    The third term tends to zero. The test stops here. We know from Example 2.6 that the third series converges, because we calculated the partial sums.
  ])[Apply the divergence test to series with terms $n/(3n+1)$, $(-1)^n$ and $1/(n(n+1))$.]

  #activity([2.10])[The two series with terms $1/n$ and $1/2^n$ pass the same necessary condition. Give the missing evidence that decides each case.]

  The test is useful at the start of an unfamiliar problem. If a single new contribution refuses to become small, there is no need to find a formula for the entire total.

  #pagebreak(weak:true)
  #h3[Combining series safely]

  Suppose $sum a_k=A$ and $sum b_k=B$ are convergent series starting at index 1. Let their partial sums be $A_n$ and $B_n$. For constants $c$ and $d$, finite sums satisfy
  $ sum_(k=1)^n (c a_k+d b_k)=c A_n+d B_n. $
  Taking limits gives $c A+d B$. This is the *linearity* of convergent series. The proof explains exactly where the convergence assumptions enter.

  #example("2.11",title:"Two familiar patterns in one sum",solution:[
    The geometric part without its coefficient has sum 1. The telescoping part without its coefficient also has sum 1. Both converge, so the answer is $3 dot 1-2 dot 1=1$.

    We can check the result directly. The partial sum is
    $ 3(1-2^(-n))-2(1-1/(n+1))=1-3/2^n+2/(n+1), $
    which tends to 1.
  ])[Evaluate $sum_(k=1)^infinity (3/2^k-2/(k(k+1)))$.]

  #activity([2.11])[A student splits $sum_(k=1)^infinity(1/k-1/(k+1))$ into two infinite sums and subtracts them. Why does linearity fail to justify this? Repair the calculation.]

   #panel([A link with improper integrals])[In Unit 2, partial fractions sometimes produced two logarithms that grew without bound. Keeping a common endpoint let us combine them before taking a limit. Here the common endpoint is an integer.]

  #pagebreak(weak:true)
  #h3[Changing the beginning of a series]

  What happens if the first few measurements in a long record are corrected? Suppose $a_k$ and $b_k$ agree for every $k>m$. Once $n>=m$, their partial sums differ by the fixed number
  $ B_n-A_n=sum_(k=1)^m (b_k-a_k). $
  Adding a fixed number cannot turn a divergent sequence into a convergent one, or the reverse. If the original series converges, its sum changes by exactly this number.

  #example("2.12",title:"Correcting two contributions",solution:[
    The first change adds $1-1/2=1/2$. Omitting the third term subtracts $1/8$. All later totals change by $1/2-1/8=3/8$, so the sum becomes $11/8$.
  ])[The series $sum_(k=1)^infinity 2^(-k)$ has sum 1. Replace the first term by 1 and omit the third. Find the corrected sum.]

  #activity([2.12])[Delete the first 1000 terms of the harmonic series. Write a finite sum of the next $n$ terms using harmonic numbers. Could the remaining series converge?]

   #panel([A warning about grouping])[In $1-1+1-1+...$, adding consecutive pairs gives only the even partial sums, which are all zero. The odd ones still equal 1. Grouping can hide divergence. In the harmonic proof, every term is positive, so the unbounded totals at block endpoints force the full sequence of totals to grow without bound.]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 2]

  #h3(numbered:false)[Start with a finite total]

  For a series starting at 1 write $S_0=0$ and $S_n=sum_(k=1)^n a_k$. The series converges precisely when $S_n$ tends to a finite limit $S$. The identities
  $ a_n=S_n-S_(n-1), quad R_n=S-S_n $
  describe two different quantities. The first gives the latest contribution. The second measures what remains after that contribution, assuming the series converges.

  #h3(numbered:false)[Recognise the structure]

  - For a geometric series with first term $a!=0$ and ratio $r$, the sum exists exactly when $abs(r)<1$. It equals $a/(1-r)$. After $n$ terms the remainder is $(a r^n)/(1-r)$.
  - For $a_k=b_k-b_(k+1)$, cancellation gives $S_n=b_1-b_(n+1)$. Keep all surviving boundary terms when the indices differ by more than one.
  - For the harmonic series, $H_(2m)-H_m>=1/2$. This forces the partial sums to grow without bound even though $1/n -> 0$.

  #h3(numbered:false)[Check what a test establishes]

  Convergence forces $a_n -> 0$. Failure of this condition proves divergence. When the terms do tend to zero we still need an argument about the partial sums. We may combine convergent series linearly. A finite change to the terms shifts all later totals by a constant.

  #panel([Looking ahead])[For non-negative terms, $S_(n+1)-S_n=a_(n+1)>=0$. Which property of this increasing sequence would be enough to prove convergence without finding a formula for $S_n$? Section 3 develops ways to establish that property.]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 2]

  Justify each conclusion. When using a geometric formula, identify the first term and the number of terms included.

  #prompt([2.1])[A series has $S_n=(2n)/(n+3)$ for $n>=0$. Find $a_1$, $a_2$, a formula for $a_n$ and the sum of the series.]

  #prompt([2.2])[Find the first four partial sums of $6-2+2/3-2/9+...$. Assuming the ratio stays constant, find the infinite sum.]

  #prompt([2.3])[Evaluate $sum_(k=3)^infinity 5(2/3)^k$. Check by subtracting the first three terms of the series starting at zero.]

  #prompt([2.4])[A ball drops 2 metres and rebounds to three quarters of its previous height after every impact. Find the total vertical distance in the idealised model.]

  #prompt([2.5])[For $sum_(k=0)^infinity (1/3)^k$ find the smallest number of terms giving absolute error below $10^(-4)$. State the last index used.]

  #prompt([2.6])[Express $0.16666...$ as a fraction by separating the initial digit from the repeating part.]

  #prompt([2.7])[Evaluate $sum_(k=1)^infinity 1/((k+1)(k+2))$ and give an exact formula for the remainder after $n$ terms.]

  #prompt([2.8])[Find $sum_(k=1)^infinity 1/(k(k+3))$. Show which boundary fractions remain after cancellation.]

  #prompt([2.9])[Determine whether $sum_(k=1)^infinity (sqrt(k+1)-sqrt(k))$ converges. Check the limit of its individual terms as well.]

  #prompt([2.10])[Use the block argument for the harmonic series to give a lower bound for $H_1024$. Give a lower bound for $H_8192-H_1024$.]

  #prompt([2.11])[Apply the divergence test to the terms $k^2/(2k^2+1)$, $cos(k pi)$ and $1/(k+1)$. Where necessary, finish using another argument.]

  #prompt([2.12])[Find the sum of $sum_(k=1)^infinity (4/(k(k+1))-3/2^k)$. What does the sum become if the first term is replaced by zero?]
]
