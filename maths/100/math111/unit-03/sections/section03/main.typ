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
  #h1(new-page:false)[Convergence Tests for Non-Negative Series]
  #h2[Non-negative series and bounded partial sums]

  Compare the first 24 partial sums. Can we prove that the second graph stays below 2?

  #pair("harmonic","square",[$sum_(k=1)^n 1/k$],[$sum_(k=1)^n 1/k^2$])

  Recall that $S_(n+1)-S_n=a_(n+1)>=0$ whenever the terms are non-negative. Apply the Monotone Convergence Theorem from Section 1.

  #panel([Bounded partial sums])[
    A series of non-negative terms converges if and only if there is a single real number $M$ such that $S_n<=M$ for every $n$. If there is no such bound, $S_n -> infinity$.
  ]

  #example("3.1",title:"Proving the bound in the graph",solution:[
    Keep the first term separate. For $k>=2$,
    $ 1/k^2<=1/((k-1)k)=1/(k-1)-1/k. $
    The right side telescopes. Thus for $n>=2$,
    $ S_n<=1+(1-1/n)=2-1/n<2. $
    Also $S_1=1$. The bound proves convergence.
  ])[Show that $S_n=sum_(k=1)^n 1/k^2$ stays below 2.]

  #activity([3.1])[Why would $S_n<=n$ fail to settle the question? Find a divergent series whose partial sums also satisfy this inequality.]

  

  #pagebreak(weak:true)
  #h2[Direct comparison]

  The previous argument used a series whose partial sums were easier to control. Suppose that for every $k>=m$ we have $0<=a_k<=b_k$. Adding the inequalities gives
  $ 0<=sum_(k=m)^n a_k<=sum_(k=m)^n b_k. $
  If the larger series converges, its bounded totals give an upper bound for the smaller totals. If the smaller series diverges, its totals grow without bound and force the larger ones to do the same. The finitely many terms before $m$ cannot affect either conclusion.

  #example("3.2",title:"Finding a useful upper bound",solution:[
    The numerator lies between 1 and 3. Dropping 4 from the denominator makes the fraction larger. Hence
    $ 0< (2+sin k)/(k^2+4)<=3/k^2. $
    Example 3.1 bounds the sum of the reciprocal squares by 2. Linearity and direct comparison therefore bound the given sum by 6. We have established convergence without calculating the sum.
  ])[Does $sum_(k=1)^infinity (2+sin k)/(k^2+4)$ converge? Give a numerical upper bound for its sum.]

  #activity([3.2])[For $k>=2$ compare $1/(2^k-1)$ with $2/2^k$. Use a geometric sum to bound the series starting at $k=2$. Can you include $k=1$ too?]

  #panel([Check the direction])[With a positive numerator, increasing the denominator makes the term smaller. Decide whether you need an upper bound or a lower bound before simplifying a fraction.]

  #pagebreak(weak:true)
  #h3[Proving divergence from below]

  Consider $1/(k+5)$. It is smaller than $1/k$. Since the harmonic series diverges, does this settle the question? The reciprocal squares are smaller than $1/k$ too, and we have just proved that they form a convergent series.

  For divergence, try to keep the proposed term *above* a known divergent one. When $k>=5$, we have $k+5<=2k$. Now the useful inequality is $1/(k+5)>=1/(2k)$.

  #example("3.3",title:"Making a denominator larger",solution:[
    The numerator suggests comparison with $1/k$. For $k>=3$ the inequality $9<=k^2$ gives
    $ k/(k^2+9)>=k/(2k^2)=1/(2k). $
    The harmonic series still diverges after removing its first two terms and multiplying by $1/2$. The given series therefore diverges as well.
  ])[Classify $sum_(k=1)^infinity k/(k^2+9)$ by comparison. Specify the first index from which your estimate holds.]

  #activity([3.3])[A student writes $1/(k^2+k)<=1/k$ and concludes that the smaller series diverges. Explain the gap and find a comparison that decides the question.]

  #readings(2,[Given $0<=a_k<=b_k$ eventually],[Conclusion],
    [$sum b_k$ converges],[$sum a_k$ converges],
    [$sum a_k$ diverges],[$sum b_k$ diverges],
    [$sum b_k$ diverges],[No conclusion about $sum a_k$],
    [$sum a_k$ converges],[No conclusion about $sum b_k$])

  #pagebreak(weak:true)
  #h2[Limit comparison]

  Sometimes the dominant powers suggest a comparison immediately, but a convenient inequality is harder to see. For eventually positive $a_k$ and $b_k$, consider their ratio.

  #panel([Limit comparison test])[
    If $lim_(k->infinity) a_k/b_k=L$ with $0<L<infinity$, then the two series either both converge or both diverge.
  ]

  To see why, use the tolerance $L/2$ in the definition of the limit. For all sufficiently large $k$,
  $ L/2 < a_k/b_k < (3L)/2. $
  Multiplying by $b_k$ puts $a_k$ between two positive constant multiples of $b_k$. The upper bound transfers convergence and the lower bound transfers divergence.

  #example("3.4",title:"Choosing the comparison term",solution:[
    The leading powers give $k/k^3=1/k^2$. Choose $b_k=1/k^2$. Multiplying the given term by $k^2$ and dividing through by $k^3$ gives
    $ a_k/b_k=(5+3/k)/(2+1/k^2+1/k^3) -> 5/2. $
    The limit is finite and positive. The reciprocal squares give convergence.
  ])[Determine whether $sum_(k=1)^infinity (5k+3)/(2k^3+k+1)$ converges.]

  #activity([3.4])[Replace the numerator by $5k^2+3$. Select a new comparison term. What changes even though the ratio limit can still equal $5/2$?]

  The ratio limit describes relative sizes far along the sequence. It does not give the ratio of the two infinite sums.

  #pagebreak(weak:true)
  #h3[When the ratio tends to zero or infinity]

  Suppose $a_k/b_k -> 0$ with positive terms. Eventually the ratio is less than 1, so $a_k<=b_k$. This is enough to transfer convergence from $sum b_k$ to $sum a_k$. There is no positive constant lower bound for the ratio to $b_k$.

  Similarly, if $a_k/b_k -> infinity$, then $a_k>=b_k$ eventually. Divergence of $sum b_k$ forces divergence of $sum a_k$.

  #example("3.5",title:"An unhelpful benchmark",solution:[
    The ratio $k/(k^2+1)$ tends to zero. This only tells us that the terms are eventually smaller than the harmonic terms. Try $c_k=1/k^2$ instead. Now
    $ a_k/c_k=k^2/(k^2+1) -> 1. $
    Since $sum c_k$ converges, so does $sum a_k$. Direct comparison with $c_k$ would also work.
  ])[A first attempt compares $a_k=1/(k^2+1)$ with $b_k=1/k$. Interpret the ratio and then improve the comparison.]

  #activity([3.5])[For $a_k=1/k$ and $b_k=1/k^2$, the ratio tends to infinity. Why does that fact alone fail to prove divergence? Find two convergent series with the same ratio $k$.]

  #panel([A useful choice of scale])[Look for a comparison that leaves a finite, positive constant after division. With a rational expression, subtract the degree of the denominator from that of the numerator to predict the power of $k$. Verify the ratio afterwards.]

  #pagebreak(weak:true)
  #h2[The integral test]

  The terms of a series can be read as heights of rectangles of width 1. Suppose $f$ is continuous, positive and non-increasing on $[1,infinity)$, with $a_k=f(k)$. The graphs use $f(x)=1/x$.

  #pair("left","right",[Left endpoints],[Right endpoints])

  On $[k,k+1]$ we have $f(k+1)<=f(x)<=f(k)$. Integrate and add from $k=1$ to $n-1$ to obtain
  $ S_n-f(1)<=integral_1^n f(x) dif x<=S_(n-1). $
  If the improper integral is finite, the left inequality bounds $S_n$. If the integral grows without bound, the right inequality forces the sums to do likewise. Thus the integral and the series have the same convergence behaviour.

  #example("3.6",title:"Checking the harmonic series by area",solution:[
    The left inequality gives $H_n<=1+ln n$. Applying the right inequality with $n+1$ gives $ln(n+1)<=H_n$. The latter tends to infinity, proving divergence again.
  ])[Use the rectangles to bound $H_n$ from both sides.]

  #activity([3.6])[Apply the test to $f(x)=e^(-x)$ on $[1,infinity)$. Check the assumptions and compare the numerical value of the integral with the geometric sum.]

  The assumptions need only hold from some integer onwards. Begin both the sum and the integral there, treating the finite initial part separately.

  #pagebreak(weak:true)
  #h3[How much of the sum is still missing?]

  Assume the integral test gives convergence. If we have added the first $n$ terms, the first missing height is $f(n+1)$. Place its rectangle on $[n,n+1]$ and it lies below the curve. Move it to $[n+1,n+2]$ and it lies above the curve.

  Repeat with each missing term up to a finite cutoff, then let that cutoff tend to infinity. The two placements give
  $ integral_(n+1)^infinity f(x) dif x<=R_n=sum_(k=n+1)^infinity f(k)<=integral_n^infinity f(x) dif x. $
  The upper estimate starts one step earlier because it must include enough area to cover the first missing rectangle.

  #example("3.7",title:"Using ten terms to enclose an infinite sum",solution:[
    The function $1/x^2$ is continuous, positive and decreasing for $x>=1$. Since $integral_b^infinity 1/x^2 dif x=1/b$ for $b>0$, we have
    $ S_10+1/11<=S<=S_10+1/10. $
    Adding the first ten fractions gives $S_10 approx 1.549767731$. Rounding the endpoints outwards gives
    $ 1.64067<S<1.64977. $
    The width before rounding is just $1/110$. Using $S_10$ alone would leave an error of at least $1/11$.
  ])[For $S=sum_(k=1)^infinity 1/k^2$, compute an interval containing $S$ using $S_10$.]

  #activity([3.7])[Take the midpoint of the two exact bounds. Give a maximum error and compare it with the error from using the partial sum alone.]

  The area estimate improves the approximation without requiring any additional terms of the series.

  #pagebreak(weak:true)
  #h2[The p-series]

  A *p-series* has the form $sum_(k=1)^infinity 1/k^p$ for a real number $p$. We know that $p=1$ gives divergence and $p=2$ gives convergence. What happens between them?

  For $p>0$, the function $x^(-p)$ is continuous, positive and decreasing for $x>=1$. When $p!=1$ the power rule gives
  $ integral_1^R x^(-p) dif x=(R^(1-p)-1)/(1-p). $
  If $p>1$, the power of $R$ tends to zero and the integral tends to $1/(p-1)$. If $0<p<1$, the power grows without bound. At $p=1$ the integral is $ln R$. For $p<=0$ the terms fail to tend to zero, so we need no integral.

  #panel([The threshold])[The series $sum_(k=1)^infinity 1/k^p$ converges exactly when $p>1$.]

  #example("3.8",title:"A convergent series with a large remainder",solution:[
    We have
    $ R_n<=integral_n^infinity x^(-3/2) dif x=2/sqrt(n). $
    Requiring $2/sqrt(n)<=0.01$ gives $sqrt(n)>=200$. Thus 40000 terms suffice. Convergence alone says little about the cost of reaching a given accuracy.
  ])[For $p=3/2$, how many terms suffice to guarantee $R_n<=0.01$ using the upper integral estimate?]

  #activity([3.8])[Repeat for $p=3$. Find the smallest integer meeting the upper-bound requirement. Does the estimate prove that all smaller counts fail?]

  

  #pagebreak(weak:true)
  #h3[Finding the exponent in a less familiar term]

  When $a_k$ contains powers and roots, reduce the largest powers first. If the term behaves like $C k^(-p)$ with $C>0$, test the guess by dividing by $1/k^p$. A positive finite ratio transfers the p-series conclusion.

  #example("3.9",title:"How much growth can the numerator tolerate?",solution:[
    For $k>=1$ we can take $k^2$ outside the root.
    $ k^s/sqrt(k^4+3)=k^(s-2)/sqrt(1+3/k^4). $
    Dividing by $k^(s-2)$ leaves a factor tending to 1. The comparison exponent is $p=2-s$. Thus convergence requires $2-s>1$, or $s<1$. At $s=1$ the comparison is harmonic, so the boundary is excluded.
  ])[For which real values of $s$ does $sum_(k=1)^infinity k^s/sqrt(k^4+3)$ converge?]

  #activity([3.9])[Determine the values of $s$ for which $sum_(k=1)^infinity sqrt(k)/(k^s+1)$ converges. Consider $s<=0$ separately.]

  #panel([The boundary deserves its own check])[Compare $1/k$ with $1/(k(ln k)^2)$ for $k>=2$. The extra logarithm matters. The second function is positive and decreasing there, and substitution $u=ln x$ turns its integral into $integral_(ln 2)^infinity 1/u^2 dif u=1/(ln 2)$. The second series therefore converges.]

  #pagebreak(weak:true)
  #h2[Ratio and root tests]

  A positive geometric sequence with ratio below 1 shrinks by a fixed factor at every step. A series can still be bounded by a geometric series if its terms eventually shrink by *at least* a fixed proportion.

  Suppose $a_n>0$ eventually and $a_(n+1)/a_n -> L<1$. Choose $q$ with $L<q<1$. Beyond some index $N$ every ratio is at most $q$. Applying the inequality repeatedly gives
  $ a_(N+j)<=a_N q^j quad (j>=0). $
  The geometric upper bound proves convergence. If the ratio tends to a value greater than 1 or to infinity, the positive terms eventually increase and cannot tend to zero. This is the *ratio test*. At $L=1$ the argument gives no verdict.

  #example("3.10",title:"Factorials and exponential growth",solution:[
    Recall that $n! = 1 dot 2 dot ... dot n$ and $(n+1)! = (n+1)n!$. Cancellation gives
    $ a_(n+1)/a_n=5^(n+1)/((n+1)!) dot (n!)/5^n=5/(n+1) -> 0. $
    The series converges. For $n>=9$ the ratio is at most $1/2$. In particular the sum starting at $a_9$ is at most $2a_9$.
  ])[Decide whether $sum_(n=1)^infinity 5^n/(n!)$ converges. Find an index after which each new term is at most half the preceding term.]

  #activity([3.10])[Reverse the fraction to form $a_n=(n!)/5^n$. What happens to the ratio? Why could inspecting only the first four terms be misleading?]

  The comparison begins at a fixed index $N$. Early growth is compatible with eventual convergence.

  #pagebreak(weak:true)
  #h3[Taking an nth root]

  When the whole term is raised to the power $n$, taking its $n$th root often removes the main complication. For $a_n>=0$ consider $L=lim_(n->infinity) root(n,a_n)$.

  If $L<1$, choose $L<q<1$. Eventually $root(n,a_n)<=q$, so $a_n<=q^n$. This geometric comparison proves convergence. If $L>1$ or the roots tend to infinity, eventually $a_n>1$, so the series diverges. This is the *root test*. As for the ratio test, $L=1$ is inconclusive.

  #example("3.11",title:"A changing base",solution:[
    Taking the positive root gives
    $ root(n,a_n)=(2+5/n)/(3+1/n) -> 2/3. $
    The series converges. For $n=1,2,3$ the base exceeds 1. To see the eventual geometric bound explicitly, solve $(2n+5)/(3n+1)<=3/4$. This gives $n>=17$, so $a_n<=(3/4)^n$ from that point onwards.
  ])[Classify the series with terms $a_n=((2n+5)/(3n+1))^n$. Why do the first few terms look unpromising?]

  #activity([3.11])[What if the numerator is $4n+5$ instead? What if it is $3n+4$? In the second case use a direct check on the terms after trying the root test.]

  The root test also makes sense when some terms are zero. The ratio test above needs nonzero denominators eventually.

  #pagebreak(weak:true)
  #h3[What to do when a test gives 1]

  For $a_n=1/n^p$ with fixed $p>0$, the ratio satisfies
  $ a_(n+1)/a_n=(n/(n+1))^p -> 1. $
  The root is $n^(-p/n)$. Its logarithm is $-p(ln n)/n$, which tends to zero by the familiar function limit $lim_(x->infinity)(ln x)/x=0$. Hence the root tends to 1 too.

  Both tests give exactly the same output for the divergent harmonic series and the convergent reciprocal squares. We need a comparison sensitive to the power $p$.

  #example("3.12",title:"Changing methods",solution:[
    The ratio is
    $ (n+1)/n dot (n^3+1)/((n+1)^3+1) -> 1. $
    The leading powers suggest $1/n^2$. Dividing the original term by $1/n^2$ gives $n^3/(n^3+1)->1$. This time the limit 1 proves convergence by limit comparison with a convergent series.
  ])[Investigate $sum_(n=1)^infinity n/(n^3+1)$. Try the ratio test first, then choose a test that decides the question.]

  #activity([3.12])[Explain why the two limits of 1 in this calculation mean different things. Then classify $sum_(n=1)^infinity n^2/(n^3+1)$ by the more useful method.]

  #panel([Before doing any algebra])[Check whether the terms tend to zero. Then look for a familiar comparison, a decreasing function you can integrate, a factorial that cancels in a ratio or an exponent that disappears under a root.]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 3]

  #h3(numbered:false)[What must be proved?]

  For non-negative terms the partial sums are non-decreasing. A finite upper bound for all partial sums is enough to establish convergence. If there is no such bound, the partial sums tend to infinity. Changing finitely many terms preserves the convergence decision.

  #h3(numbered:false)[How to choose a test]

  - *Direct comparison.* To prove convergence, find a larger summable sequence of terms. To prove divergence, find a smaller non-negative sequence whose series diverges.
  - *Limit comparison.* For eventually positive terms, a ratio $a_n/b_n$ tending to a positive finite number gives the same convergence behaviour for both series.
  - *Integral test.* If $a_n=f(n)$ and $f$ is eventually continuous, positive and non-increasing, the integral and series converge or diverge together. In particular $sum 1/n^p$ converges exactly when $p>1$.
  - *Ratio and root tests.* For eventually positive terms use $a_(n+1)/a_n$. For non-negative terms one may use $root(n,a_n)$. A limit below 1 gives convergence, a limit above 1 gives divergence and a limit equal to 1 leaves the question open.

  #h3(numbered:false)[How accurate is a partial sum?]

  Under the integral test assumptions, once convergence is established and $n$ is in the decreasing range,
  $ integral_(n+1)^infinity f(x) dif x<=S-S_n<=integral_n^infinity f(x) dif x. $
  Add $S_n$ to both bounds to obtain an interval for the sum.

  #panel([Looking ahead])[What if some terms are negative? The partial sums may move in either direction. In Section 4 we will investigate the effect of cancellation and ask what happens when we replace each term by its absolute value.]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 3]

  Give a reason for each choice of test. State where the required inequalities or monotonicity hold.

  #prompt([3.1])[Suppose $a_n>=0$ and every partial sum satisfies $S_n<=4-1/n$. What follows about convergence and the sum? Must the sum be 4?]

  #prompt([3.2])[Prove convergence of $sum_(n=1)^infinity (sin^2 n)/n^2$ and give an upper bound for its sum.]

  #prompt([3.3])[Decide whether $sum_(n=1)^infinity 1/sqrt(n^2+4)$ converges by finding a lower bound for $n>=2$.]

  #prompt([3.4])[Choose a comparison series for $sum_(n=1)^infinity (n+2)/sqrt(n^5+1)$. Compute the ratio limit.]

  #prompt([3.5])[For which real numbers $s$ does $sum_(n=1)^infinity (n^s+1)/n^3$ converge? Check the boundary.]

  #prompt([3.6])[Apply the integral test to $sum_(n=2)^infinity 1/(n ln n)$. Check all assumptions and compare the result with the logarithmic example in Section 3.5.]

  #prompt([3.7])[For $sum_(n=1)^infinity 1/n^3$, give both integral bounds for $R_10$. Use them to decide whether the error is below 0.004.]

  #prompt([3.8])[Use the midpoint of the two integral bounds for the reciprocal-square tail after $n$ terms. Find the smallest $n$ for which this method guarantees error at most 0.0001.]

  #prompt([3.9])[Classify $sum_(n=1)^infinity n^2/3^n$. Find an index beyond which each term is at most half its predecessor.]

  #prompt([3.10])[Decide whether $sum_(n=1)^infinity (n!)/n^n$ converges. Use the limit defining $e$ from Section 1.]

  #prompt([3.11])[For $c>0$ classify $sum_(n=1)^infinity ((c n)/(n+1))^n$. Treat the boundary value separately.]

  #prompt([3.12])[Set $a_n=0$ for odd $n$ and $a_n=2^(-n)$ for even $n$. Explain why the ratio test is awkward. Prove convergence and find the sum.]
]
