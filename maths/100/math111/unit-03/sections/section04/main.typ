#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let readings(n, ..cells) = align(center, table(columns:n, align:center, stroke:none,
  inset:5pt, fill:(x,y)=>if y==0 or x==0 {rgb("#e4eff9")}, ..cells.pos()))
#let pair(a,b,left,right) = block(breakable:false)[
  #grid(columns:(1fr,1fr),gutter:7pt,
    image("figures/"+a+".svg",width:86%),image("figures/"+b+".svg",width:86%),
    align(center,left),align(center,right))
]

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Alternating Series and Absolute Convergence]
  #h2[Series with positive and negative terms]

  In Section 3 each new term could only increase the running total or leave it unchanged. What happens if we take the harmonic series and change every second sign?
  $ 1-1/2+1/3-1/4+1/5-1/6+... $

  Write $a_n=(-1)^(n-1)/n$ and $S_n=sum_(k=1)^n a_k$. The two graphs show the same calculation from different viewpoints. Blue dots have odd indices and orange dots have even indices.

  #pair("terms","totals",[Signed terms $a_n$],[Partial sums $S_n$])

  Each negative contribution cancels part of the preceding positive contribution. The totals move up and down. Look at the orange dots alone, then the blue ones alone.

  #example("4.1",title:"Two patterns in one list",solution:[
    We obtain
    $ S_1=1, quad S_2=1/2, quad S_3=5/6, quad S_4=7/12. $
    The fourth total lies $1/12$ above $S_2$ and $5/12$ below $S_1$. The even totals have started to rise while the odd totals have fallen.
  ])[Calculate the first four totals. Which of the first two totals is closer to the fourth?]

  #activity([4.1])[Find $S_5$ and $S_6$. Check that both lie between $S_4$ and $S_3$. How wide is the new interval from $S_6$ to $S_5$?]

  

  #pagebreak(weak:true)
  #h3[Recognising an alternating pattern]

  A series is *alternating* if successive nonzero terms alternate in sign. We will usually write it as
  $ sum_(n=1)^infinity (-1)^(n-1)b_n, quad b_n>0. $
  Here $b_n=abs(a_n)$ measures the size of the step. The sign factor starts at $+1$. Using $(-1)^n$ instead starts the series with a negative term. Multiplication by $-1$ reflects every partial sum about zero and preserves convergence.

  A series may contain both signs without alternating. For example, the list $1,1/2,-1/3,-1/4,1/5,1/6,...$ changes sign every two terms.

  #example("4.2",title:"What can cancellation achieve?",solution:[
    In the first series every even total is zero and every odd total is 1. The two lists stay apart. In the second series the ratio is $-1/2$. Section 2 gives
    $ S_n=2/3(1-(-1/2)^n) -> 2/3. $
    The difference between successive totals shrinks to zero in the second example.
  ])[Compare $1-1+1-1+...$ with $1-1/2+1/4-1/8+...$. Both alternate. Which converges?]

  #activity([4.2])[Write the first four terms of $sum_(n=0)^infinity (-1)^(n+1)/(2n+1)$. Rewrite it with first index 1, keeping the same terms in the same order.]

  #panel([First check])[A series can converge only if $a_n -> 0$. When signs alternate this requires $b_n -> 0$. We still need a reason why the running totals should settle down.]

  #pagebreak(weak:true)
  #h2[The alternating series test]

  #panel([Alternating series test])[Suppose $b_n>=0$, $b_(n+1)<=b_n$ and $b_n -> 0$. Then $sum_(n=1)^infinity (-1)^(n-1)b_n$ converges. It is enough for the inequalities to hold from some index onwards.]

  For the proof assume the conditions hold from the start. In each row below the orange endpoint is an even partial sum of the alternating harmonic series. The blue endpoint is the preceding odd one. The labels give their indices in chronological order.

  #image("figures/intervals.svg",width:96%)

  The picture suggests a general argument. For $m>=1$,
  $ S_(2m+2)-S_(2m)=b_(2m+1)-b_(2m+2)>=0, $
  $ S_(2m+1)-S_(2m-1)=-b_(2m)+b_(2m+1)<=0. $
  Thus the even totals rise and the odd totals fall, allowing equality. Since $S_(2m-1)-S_(2m)=b_(2m)>=0$, the intervals are nested. Both sequences are bounded and monotone. Their limits coincide because the gap tends to zero. Every partial sum belongs to one of these two sequences, so the full sequence converges.

  #example("4.3",title:"Applying the proof",solution:[
    The magnitudes $1/n$ decrease to zero. The test applies even though the sum of the magnitudes diverges.
  ])[Why does the alternating harmonic series converge?]

  #activity([4.3])[For $b_n=1/sqrt(n)$ verify the hypotheses and find the width of the interval with endpoints $S_99$ and $S_100$.]

  

  #pagebreak(weak:true)
  #h3[Checking the hypotheses]

  The word “eventually” matters. A finite initial segment contributes a fixed amount to every later total. If the magnitudes begin by growing, we can apply the test to a tail. A negative first term in that tail only reverses the signs.

  For a formula involving $n$, it is often easier to check the derivative of a continuous function $f$ with $f(n)=b_n$ than to subtract consecutive fractions.

  #example("4.4",title:"A delayed decrease",solution:[
    Write $b_n=(1/n)/(1+9/n^2)$. This tends to zero. For $f(x)=x/(x^2+9)$ we have
    $ f'(x)=(9-x^2)/(x^2+9)^2. $
    The derivative is non-positive for $x>=3$. Hence the magnitudes decrease from index 3 and the tail converges. Adding back the first two terms preserves convergence.
  ])[Does $sum_(n=1)^infinity (-1)^(n-1) n/(n^2+9)$ converge?]

  #activity([4.4])[Now define $a_(2k-1)=1/k$ and $a_(2k)=-1/(2k)$ for $k>=1$. Verify that the terms alternate and approach zero. Calculate $S_(2m)$ and explain why the test does not apply.]

  #panel([A failed hypothesis])[Failure of a sufficient condition leaves the question open. Here the calculation of the even totals supplies the separate argument proving divergence.]

  #pagebreak(weak:true)
  #h2[Alternating-series approximation errors]

  Suppose the alternating series test applies and let $S$ denote the sum. The proof places $S$ between any two consecutive totals once the decreasing pattern holds. Write $R_n=S-S_n$. Since the distance between $S_n$ and $S_(n+1)$ is $b_(n+1)$,
  $ abs(R_n)<=b_(n+1). $
  The error points in the direction of the first omitted term, unless it is zero. A positive next term gives a lower estimate and a negative next term an upper estimate. This bound controls the error from truncation.

  #example("4.5",title:"Choosing the number of terms",solution:[
    We require $1/(n+1)<=1/1000$, so $n>=999$. The first omitted term at that point is $-1/1000$. In particular
    $ S_999-1/1000<=S<=S_999. $
    To make the bound strictly smaller, require $n+1>1000$. This gives $n>=1000$. The actual error can be smaller than the guarantee.
  ])[For the alternating harmonic series, find the smallest number of terms for which the bound guarantees an error at most $0.001$. What if we want the bound itself strictly below $0.001$?]

  #activity([4.5])[Estimate the sum by the midpoint of $S_10$ and $S_11$. Use $S_10 approx 0.645635$ and $S_11 approx 0.736544$. Give an error bound before rounding.]

  When reporting rounded decimals, allow for the rounding of the partial sum as well. A tolerance on absolute error and a request for correctly rounded digits are different requirements.

  #pagebreak(weak:true)
  #h3[Getting a logarithm from a finite sum]

  We can identify the limit in the opening example using only a finite geometric sum and an integral. For $0<=t<=1$,
  $ 1/(1+t)=sum_(k=0)^(n-1) (-t)^k+(-t)^n/(1+t). $
  Integrate to $x$ with $0<=x<=1$. The sum is finite, so termwise integration gives
  $ ln(1+x)=sum_(k=1)^n (-1)^(k-1) x^k/k+R_n(x), $
  where $R_n(x)=integral_0^x (-t)^n/(1+t) dif t$. Since $1/(1+t)<=1$ on this interval,
  $ abs(R_n(x))<=integral_0^x t^n dif t=x^(n+1)/(n+1). $
  At $x=1$ the error tends to zero. Thus the alternating harmonic series sums to $ln 2$. The finite identity avoids any assumption about integrating an infinite sum.

  #example("4.6",title:"A faster calculation",solution:[
    Take $x=1/2$. The first ten terms give approximately $0.405434648$. The next term is positive and has size $1/(11 dot 2^11)<0.000045$. Even after rounding the estimate to $0.40543$, the error is below $0.0001$.
  ])[Approximate $ln(1.5)$ with an absolute error below $0.0001$.]

  #activity([4.6])[Would nine terms also suffice by the same test? Would eight? Explain why $x=1/2$ needs so many fewer terms than $x=1$.]

  

  #pagebreak(weak:true)
  #h2[Absolute and conditional convergence]

  Imagine moving along a straight track. A signed term records a step to the right or left. The partial sum gives your position relative to the start. Adding the absolute values instead gives the total distance travelled.

  #panel([Two kinds of convergence])[
    The series $sum a_n$ is *absolutely convergent* if $sum abs(a_n)$ converges. It is *conditionally convergent* if $sum a_n$ converges while $sum abs(a_n)$ diverges.
  ]

  Why does absolute convergence guarantee convergence? Separate the rightward and leftward distances. Write $p_n=max(a_n,0)$ and $q_n=max(-a_n,0)$. Then
  $ a_n=p_n-q_n, quad abs(a_n)=p_n+q_n. $
  Both $p_n$ and $q_n$ are non-negative and at most $abs(a_n)$. If the absolute series converges, comparison shows that both distance totals are finite. Subtracting them is legitimate by linearity and proves convergence of the signed series.

  #example("4.7",title:"Position and distance",solution:[
    The position tends to $ln 2$ by Section 4.3. The distance after $n$ steps is $H_n$, which grows without bound. Thus the series is conditionally convergent.
  ])[Classify the walk with steps $a_n=(-1)^(n-1)/n$. What happens to the position and the distance?]

  #activity([4.7])[Replace the step length by $1/n^2$ with the same signs. Without finding the limiting position, prove that it exists and give an upper bound for the total distance.]

  

  #pagebreak(weak:true)
  #h3[Classifying a whole family]

  For positive magnitudes it is tempting to apply the alternating series test immediately. That can prove convergence but still leave the classification undecided. Testing the absolute values first settles both questions whenever the absolute series converges.

  #example("4.8",title:"A boundary at each end",solution:[
    The series of magnitudes is the p-series. It converges for $p>1$, giving absolute convergence.

    For $0<p<=1$ the magnitudes decrease to zero, so the alternating series test gives convergence. The p-series diverges in this range. Hence convergence is conditional.

    At $p=0$ the magnitudes are all 1. For $p<0$ they increase without bound. In both cases the signed terms fail to approach zero.
  ])[Classify $sum_(n=1)^infinity (-1)^(n-1)/n^p$ for every real $p$.]

  #activity([4.8])[Classify $sum_(n=2)^infinity (-1)^n/(n ln n)$ and $sum_(n=2)^infinity (-1)^n/(n(ln n)^2)$. Use the logarithmic integrals from Section 3.]

  #readings(2,[Exponent in Example 4.8],[Conclusion],
    [$p>1$],[Absolute convergence],
    [$0<p<=1$],[Conditional convergence],
    [$p<=0$],[Divergence])

  The boundary values belong to different cases. Always test them explicitly when a parameter changes the behaviour of the terms.

  #pagebreak(weak:true)
  #h2[Rearrangement of series]

  A *rearrangement* changes the order of the terms while using every original index exactly once. If only finitely many terms move, choose an index beyond every affected position. All later partial sums agree with the original ones. This preserves convergence and the sum, even for conditional convergence.

  When infinitely many terms move there may be no such index. Absolute convergence supplies a different guarantee.

  #example("4.9",title:"Why a small absolute tail protects the sum",solution:[
    Choose $epsilon>0$. Take $N$ so that $sum_(k=N+1)^infinity abs(a_k)<epsilon/2$. The original partial sum $S_N$ is then within $epsilon/2$ of $S$.

    Each of the first $N$ original terms appears at a finite position in the new order. Let $M$ be the largest of those positions. For $m>=M$ the rearranged partial sum $T_m$ contains all of $S_N$ plus some terms from the original tail. By the triangle inequality,
    $ abs(T_m-S)<=abs(T_m-S_N)+abs(S_N-S)<epsilon. $
    This proves $T_m -> S$.
  ])[Suppose $sum a_k=S$ converges absolutely. Prove that any rearrangement has the same sum.]

  #activity([4.9])[In the geometric series $1-1/2+1/4-1/8+...$ swap every pair of neighbours. Write the first six terms in the new order. Why does the proof apply? What is the sum?]

  Rearranging terms differs from replacing or deleting them. A single replacement can change the sum.

  #pagebreak(weak:true)
  #h3[The same terms give half the sum]

  Take the positive terms of the alternating harmonic series in order, and likewise its negative terms. Use one positive term followed by two negative terms, repeating indefinitely.
  $ 1-1/2-1/4+1/3-1/6-1/8+1/5-1/10-1/12+... $
  Every odd denominator occurs once with a positive sign and every even denominator once with a negative sign.

  #pair("usual","new",[Original partial sums],[Rearranged partial sums])

  The dashed lines mark $ln 2$ and $(ln 2)/2$ respectively. We need a calculation to justify the second level.

  #example("4.10",title:"Calculating at block endpoints",solution:[
    Block $k$ contributes
    $ 1/(2k-1)-1/(4k-2)-1/(4k)
        =1/2(1/(2k-1)-1/(2k)). $
    Summing these finite identities gives $T_(3m)=S_(2m)/2$. Since $S_(2m)->ln 2$, the block endpoints tend to $(ln 2)/2$.
  ])[Let $T_n$ denote the rearranged totals. Express $T_(3m)$ in terms of the original totals $S_n$.]

  #activity([4.10])[Finish the proof for $T_(3m+1)$ and $T_(3m+2)$. Why would examining only $T_(3m)$ leave a gap?]

  

  #pagebreak(weak:true)
  #h3[Steering the totals towards a target]

  Why stop at half the original sum? In a conditionally convergent real series the total positive contribution and the total magnitude of the negative contribution must both be infinite. If both were finite we would have absolute convergence. If just one were infinite the signed totals could not converge.

  Each individual term still tends to zero. These two facts allow us to cross any chosen target repeatedly with smaller and smaller steps.

  #example("4.11",title:"A new order with sum 1",solution:[
    The first two positives give $1+1/3=4/3$. The first negative takes us down to $4/3-1/2=5/6$. Next add $1/5$ to reach $31/30$. Subtract $1/4$ to reach $47/60$.

    Continue switching direction at each crossing. Each crossing occurs after finitely many additions because both supplies have unbounded totals. The overshoot is at most the magnitude of the last term used, which tends to zero. Between crossings the totals move monotonically, so the intermediate totals approach 1 too.
  ])[Rearrange the alternating harmonic series to approach 1. Start by adding unused positive terms in order until the total is strictly above 1. Then use unused negatives until it is strictly below 1.]

  #activity([4.11])[Starting at $47/60$, find the next positive terms needed to exceed 1. Why can no original term be left unused forever?]

  #panel([Riemann rearrangement theorem])[For any conditionally convergent real series and any prescribed real number, there is a rearrangement converging to that number. The crossing argument explains the construction. Zero terms, if present, can be inserted without changing any total.]

  #pagebreak(weak:true)
  #h2[Selecting convergence tests]

  Start with the term itself. If it fails to tend to zero, the series diverges. Otherwise inspect the magnitudes. A convergent upper bound settles the signed series regardless of the sign pattern. When the absolute series diverges, return to the signs and look for a separate convergence argument.

  In particular, a series can have both positive and negative terms without following a strict alternating pattern. A positive comparison may still give a complete answer.

  #example("4.12",title:"Choosing a test that ignores the signs",solution:[
    The first three sines are all positive and the signs do not follow a regular alternation. Since $abs(sin n)<=1$,
    $ 0<=abs((sin n)/n^2)<=1/n^2. $
    The reciprocal-square series converges. Direct comparison gives absolute convergence. No detailed information about the signs is required.
  ])[Classify $sum_(n=1)^infinity (sin n)/n^2$. Would the alternating series test be a good starting point?]

  #activity([4.12])[Classify $sum_(n=1)^infinity (-1)^n n^2/3^n$ using the ratio of successive magnitudes. What would a signed ratio obscure?]

  #panel([A logical checkpoint])[If the absolute series diverges, the signed series might still converge. The two possibilities are conditional convergence and divergence. A full classification requires evidence that distinguishes them.]

  #pagebreak(weak:true)
  #h3[When the ratio test is inconclusive]

  Suppose an alternating series has rational magnitudes. Their successive ratio will often tend to 1. In that situation compare the magnitudes with a familiar p-series and check the sign pattern separately.

  #example("4.13",title:"Three tests, three different conclusions",solution:[
    The ratio of consecutive magnitudes is
    $ (n+1)/n dot (n^2+9)/((n+1)^2+9) -> 1. $
    This gives no conclusion. Next compare with $1/n$. The quotient of the two magnitudes at the same index is
    $ (n/(n^2+9))/(1/n)=n^2/(n^2+9) -> 1. $
    Limit comparison proves divergence of the absolute series because the harmonic series diverges.

    In Example 4.4 we checked that the magnitudes decrease for $n>=3$ and tend to zero. Alternation therefore proves convergence of the signed series. Together these facts establish conditional convergence.
  ])[Classify $sum_(n=1)^infinity (-1)^(n-1) n/(n^2+9)$. Explain what each test contributes.]

  #activity([4.13])[Replace $n^2+9$ by $n^3+9$. Which argument now settles the whole problem? Explain why the ratio test still gives no information.]

  #panel([What to record in a solution])[Name the series being tested, signed or absolute. Check the hypotheses, state what the test establishes and explain how this settles the classification. Two limits equal to 1 can have quite different implications.]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 4]

  #h3(numbered:false)[How signs affect convergence]

  The partial sums of a signed series can rise and fall. In an alternating series with non-increasing magnitudes tending to zero, the even and odd totals approach the same limit from opposite sides. A finite initial segment may be set aside when checking the conditions.

  #h3(numbered:false)[Controlling the error]

  Once the alternating pattern and decrease hold throughout the omitted tail, the sum lies between $S_n$ and $S_(n+1)$. For $R_n=S-S_n$,
  $ abs(R_n)<=abs(a_(n+1)). $
  The first omitted term gives the direction of the correction. Using the midpoint of the two totals halves the maximum error before rounding.

  #h3(numbered:false)[How to classify a series]

  #readings(2,[Evidence],[Conclusion],
    [$a_n$ fails to approach zero],[Divergence],
    [$sum abs(a_n)$ converges],[Absolute convergence],
    [$sum abs(a_n)$ diverges],[Investigate the signed series],
    [Only the signed series converges],[Conditional convergence])

  Absolute convergence guarantees that every rearrangement has the same sum. For conditional convergence, changing infinitely many positions can alter the limit. In our example one positive term followed by two negatives changed the sum from $ln 2$ to $(ln 2)/2$.

  #panel([Looking ahead])[The same formula $(-1)^(n-1)x^n/n$ gives different series as $x$ changes. In Exercise 4.12 you will see all three convergence outcomes. Section 5 studies how the choice of $x$ controls convergence for a whole family of series.]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 4]

  Give reasons for each classification. For an approximation, state the first omitted term and the error guarantee.

  #prompt([4.1])[Write the first four terms and partial sums of $sum_(n=1)^infinity (-1)^n/(2n)$. Find the sum using the alternating harmonic series.]

  #prompt([4.2])[Determine whether $sum_(n=1)^infinity (-1)^n (n+1)/(2n+3)$ converges. Which check settles the question?]

  #prompt([4.3])[Prove convergence of $sum_(n=1)^infinity (-1)^(n-1)/(2n-1)$. Enclose its sum between two consecutive partial sums using four and five terms.]

  #prompt([4.4])[For $sum_(n=1)^infinity (-1)^(n-1)/sqrt(n)$ find the smallest term count for which the alternating error bound is at most 0.01. Is the resulting partial sum above or below the limit?]

  #prompt([4.5])[Use six terms of the finite expansion in Section 4.3 with $x=1/2$. Find a two-sided bracket for $ln(1.5)$ using the first omitted term.]

  #prompt([4.6])[Classify $sum_(n=1)^infinity (-1)^n/(n^2+4)$ and $sum_(n=1)^infinity (-1)^n/sqrt(n+4)$.]

  #prompt([4.7])[For which real $p$ is $sum_(n=1)^infinity (-1)^n n/(n+1)^p$ absolutely convergent, conditionally convergent or divergent?]

  #prompt([4.8])[Let $a_(2k-1)=1/k$ and $a_(2k)=-1/k$. Classify the series by examining both parities of its partial sums.]

  #prompt([4.9])[Swap the first two terms of the alternating harmonic series. Then compare this with deleting its first term. Find the resulting sums.]

  #prompt([4.10])[For the rearrangement in Example 4.10, calculate $T_6$ directly and compare it with $S_4/2$. Which original indices occur in those six terms?]

  #prompt([4.11])[Determine whether $sum_(n=1)^infinity (cos(n pi/3))/2^n$ converges absolutely. Bound the absolute error after eight terms.]

  #prompt([4.12])[For real $x$ with $abs(x)<=1$, classify $sum_(n=1)^infinity (-1)^(n-1) x^n/n$. Check $x=1$ and $x=-1$ separately.]
]
