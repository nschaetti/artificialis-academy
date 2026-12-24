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
  #h1(new-page:false)[Sequences and Convergence]
  #h2[Sequences as mathematical functions]

  In the ribbon experiment, entering a step number gives two possible measurements. Let $a_n$ be the length added at step $n$, and let $S_n$ be the total length coloured by then. Measure both in metres.

  #readings(6,[$n$],[1],[2],[3],[4],[5],
     [$a_n$],[$1/2$],[$1/4$],[$1/8$],[$1/16$],[$1/32$],
     [$S_n$],[$1/2$],[$3/4$],[$7/8$],[$15/16$],[$31/32$])

  A real *sequence* is a function that assigns a real number to each integer in a list of consecutive indices continuing indefinitely. Usually we start at 1 or 0. We write $a_n$ for a single *term* and $(a_n)_(n>=1)$ for the whole sequence starting at 1. The subscript tells us which input to use.

  #example("1.1",title:"Reading the index",solution:[
    An explicit formula gives the term directly from its index. Here $a_n=2^(-n)$ and $S_n=1-2^(-n)$. Thus
    $ S_8-S_7=255/256-127/128=1/256=a_8. $
    We may also set $S_0=0$ to represent the blank ribbon. Then $a_n=S_n-S_(n-1)$ holds even at the first step.
  ])[Give explicit formulas for the two rows and find the length added at step 8 from two consecutive totals.]

  #activity([1.1])[A second record starts with $b_0=1/2$ and lists the same added lengths in the same order. Write $b_k$ in terms of $a_n$, give a formula in $k$ and identify the index of the eighth piece.]

  An index is a label. Before interpreting “the tenth term”, check where the counting starts.

  #pagebreak(weak:true)
  #h3[From a rule to a graph]

  A *recursive definition* gives a starting value and a rule for obtaining later terms from earlier ones. The ribbon gives two examples.
  $ a_1=1/2, quad a_(n+1)=a_n/2, quad n>=1, $
  $ S_0=0, quad S_(n+1)=S_n+(1-S_n)/2, quad n>=0. $
  The second rule says to add half the uncoloured length. Both plots below start at step 1.

  #pair("piece","total",[New length $a_n$],[Total length $S_n$])

  Each dot is a pair $(n,a_n)$ or $(n,S_n)$. There is no measurement at step 2.5. Joining the dots would introduce extra values that the sequence does not specify.

  #example("1.2",title:"Checking a proposed formula",solution:[
    At $n=0$ the formula gives zero. If it holds at step $n$, the next total is
    $ 1-2^(-n)+2^(-n)/2=1-2^(-(n+1)). $
    The starting value and the step agree. Induction therefore proves the formula for every $n>=0$.
  ])[Prove that $S_n=1-2^(-n)$ satisfies the recursive definition.]

  #activity([1.2])[Starting from $c_0=3$, use $c_(n+1)=2c_n+1$ to find $c_1,c_2,c_3$. Look at $c_n+1$ and propose an explicit formula. Check it by substitution.]

  

  #pagebreak(weak:true)
  #h2[Understanding convergence]

  Imagine measuring the coloured length to the nearest millimetre. At some point the display will show a full metre. Does the ribbon really have no blank part left?

  #readings(4,[Step $n$],[Total (m)],[Gap (mm)],[Display (m)],
    [8],[0.996094],[3.906],[0.996],
    [10],[0.999023],[0.977],[0.999],
    [11],[0.999512],[0.488],[1.000],
    [14],[0.999939],[0.061],[1.000])

  The entries are rounded. A sequence *converges* to a real number $L$ if, however small a positive tolerance we choose, all sufficiently late terms lie within that distance of $L$. We write $a_n -> L$ or $lim_(n->infinity) a_n=L$.

  #example("1.3",title:"Reaching a tolerance without reaching the limit",solution:[
    One millimetre is $1/1000$ metre. We need $2^n>1000$. Since $2^9=512$ and $2^10=1024$, step 10 is the first. The gap halves thereafter. It stays strictly positive at every finite step.
  ])[Find the first step at which the gap is less than one millimetre. Why does the same bound hold at every later step?]

  #activity([1.3])[How many steps are required for a gap strictly below $1/1024$ metre? Compare the total with a sequence that equals 1 at every step from step 5 onwards. Can both have the same limit?]

  The choice of tolerance comes first. A display with fixed precision checks just one scale of accuracy.

  #pagebreak(weak:true)
  #h3[What can oscillation tell us?]

  A sequence that has no finite real limit is *divergent*. There are several ways to diverge. The sequence $a_n=n$ eventually exceeds every fixed upper bound. The sequence $b_n=(-1)^n$ stays between $-1$ and 1, yet never settles near a single number.

  #pair("steady","damped",[$b_n=(-1)^n$],[$c_n=(-1)^n/n$])

  On the left the two rows of dots retain their separation. On the right the signs keep changing while the distance from zero shrinks.

  #example("1.4",title:"Following the even and odd terms",solution:[
    For $b_n$, every even term equals 1 and every odd term equals $-1$. An interval of radius $1/2$ around any proposed limit cannot contain both. Both values occur arbitrarily late.

    For $c_n$ the distance from zero is $1/n$. Once $n$ exceeds the reciprocal of a given positive tolerance, every later term lies within the tolerance.
  ])[Explain why the left sequence diverges and why the right sequence converges.]

  #activity([1.4])[Classify $p_n=2+(-1)^n/5$ and $q_n=2+(-1)^n/(5n)$. Give the even and odd values or formulas, and state what happens to the distance from 2.]

  Changing a finite number of terms cannot change a limit. Any threshold that worked before the change can be moved beyond the last altered index.

  #pagebreak(weak:true)
  #h2[The formal definition of sequence convergence]

  The phrase “all sufficiently late terms” contains two decisions. Someone chooses an accuracy $epsilon>0$. You must then give an integer $N$ beyond which your guarantee holds, including the term at $N$.

  #panel([Definition of convergence])[
    We say that $a_n -> L$ if for every $epsilon>0$ there exists a positive integer $N$ such that for every integer $n>=N$,
    $ abs(a_n-L)<epsilon. $
    Equivalently, the entire tail lies in $(L-epsilon,L+epsilon)$.
  ]

  #image("figures/band.svg",width:94%)

  For $a_n=1/n$, $L=0$ and $epsilon=0.2$, the shading shows the non-negative part of the allowed band. The orange point at $n=5$ lies on the excluded boundary.

  #example("1.5",title:"The order of the choices",solution:[
    For $n>=6$, $1/n<=1/6<0.2$. But if a fixed $N$ is announced first, choose $epsilon=1/(2N)$. Already at $n=N$ the distance is twice the tolerance.
  ])[Why does $N=6$ work for this band? Could one fixed $N$ work for every positive tolerance?]

  #activity([1.5])[For $a_n=1/n$, find the smallest valid $N$ when $epsilon=0.05$ and when $epsilon=0.03$. Could you use the larger threshold for both?]

  

  #pagebreak(weak:true)
  #h3[Building a proof from an error estimate]

  First work backwards on rough paper. Express the distance from the proposed limit in terms of $n$. Find a simple condition on $n$ that forces the error below $epsilon$. Then write the proof forwards, starting from an arbitrary tolerance.

  The floor $floor(x)$ is the greatest integer at most $x$. Hence $floor(x)+1>x$, even when $x$ is already an integer.

  #example("1.6",title:"Choosing a threshold that always works",solution:[
    Subtract the proposed limit before estimating.
    $ abs((3n+1)/(n+2)-3)=5/(n+2)<=5/n. $
    It is enough to have $n>5/epsilon$.

    Let $epsilon>0$ and choose $N=floor(5/epsilon)+1$. For every $n>=N$ we have $n>5/epsilon$. Consequently
    $ abs(a_n-3)<=5/n<epsilon. $
    This proves the claim for every positive tolerance.
  ])[Prove from the definition that $a_n=(3n+1)/(n+2)$ tends to 3 for $n>=1$.]

  #activity([1.6])[Prove that $(2n-7)/(n+1) -> 2$ in the same way. For $epsilon=0.1$ compare your sufficient threshold with the smallest possible one.]

   #panel([What would disprove a proposed limit?])[Find one positive tolerance for which every threshold fails. For example, if $a_n=(-1)^n$ and someone proposes 1, choose $epsilon=1$. After any threshold there is an odd term at distance 2 from 1.]

  #pagebreak(weak:true)
  #h2[Limit laws for sequences]

  Once a few basic limits are known, we can combine them. Suppose $a_n -> A$ and $b_n -> B$. For any real constant $c$ we have
  $ a_n+b_n -> A+B, quad a_n-b_n -> A-B, $
  $ c a_n -> c A, quad a_n b_n -> A B, quad
     a_n/b_n -> A/B quad "if" B!=0. $
  In the quotient law, $B!=0$ ensures that $b_n$ stays away from zero eventually. Indeed, take $epsilon=abs(B)/2$ in the definition for $b_n$.

  Why does the sum law work? Ask each sequence for an error less than $epsilon/2$. Use the larger of the two thresholds. For all later indices the triangle inequality gives
  $ abs((a_n+b_n)-(A+B))<=abs(a_n-A)+abs(b_n-B)<epsilon. $

  #example("1.7",title:"Dividing by the dominant power",solution:[
    Divide both parts by $n^2$ to get
    $ (4-3/n+1/n^2)/(2+5/n^2). $
    We know $1/n -> 0$, so its square also tends to zero. The numerator tends to 4 and the denominator tends to 2. The quotient law gives 2.
  ])[Find the limit of $(4n^2-3n+1)/(2n^2+5)$ and identify the condition needed for division.]

  #activity([1.7])[Find the limit of $(5n-3)/(n^2+1)$. Then consider $(1/n)/(2/n)$. Why can you simplify the second quotient even though the quotient law cannot be applied directly?]

  Repeated multiplication gives $a_n^k -> A^k$ for every positive integer $k$. For roots use continuity, with the sequence and its limit in the domain of the root.

  #pagebreak(weak:true)
  #h3[Sampling a function and squeezing a sequence]

  If $f(x)->L$ as $x->infinity$, then $f(n)->L$ along the positive integers. Every sufficiently large integer lies beyond the same real threshold. For example, $sqrt(4+1/n)->2$ by continuity of the square root at 4.

  The reverse inference can fail. Although $sin(pi n)=0$ at every integer, the function $sin(pi x)$ also takes the values 1 and $-1$ arbitrarily far along the real axis.

  What if a factor has no limit? The *squeeze theorem* says that if $l_n<=a_n<=u_n$ eventually and both outside sequences tend to $L$, then $a_n -> L$. Once both outside terms lie inside the same tolerance band, the middle one must be there too.

  #example("1.8",title:"An oscillation with a shrinking envelope",solution:[
    Since $-1<=sin n<=1$ and $n>0$,
    $ 1-1/n<=a_n<=1+1/n. $
    The two bounds tend to 1. Equivalently, $abs(a_n-1)<=1/n$, so the threshold from the reciprocal sequence works unchanged.
  ])[Find the limit of $a_n=(n+sin n)/n$ without assuming a limit for $sin n$.]

  #activity([1.8])[Use a squeeze to find the limit of $(cos(n^2))/sqrt(n)$. Then find the limit of $sqrt(9+(cos(n^2))/sqrt(n))$. Explain why both square roots are defined.]

   #panel([When subtraction hides the scale])[For $sqrt(n+1)-sqrt(n)$ both pieces grow. Multiply by the conjugate to obtain $1/(sqrt(n+1)+sqrt(n))$. This lies between 0 and $1/(2sqrt(n))$, so the difference tends to zero.]

  #pagebreak(weak:true)
  #h2[Monotone and bounded sequences]

  A sequence is *non-decreasing* if $a_(n+1)>=a_n$ for all its indices and *non-increasing* if $a_(n+1)<=a_n$. Either property makes it *monotone*. Strict inequalities give strict increase or decrease.

  A real number $U$ is an upper bound if $a_n<=U$ for every index. A lower bound $B$ satisfies $B<=a_n$ throughout. A sequence with both bounds is called *bounded*.

  #pair("upper","lower",[$2-1/n$],[$2+1/n$])

  The horizontal level 2 is an upper bound on the left and a lower bound on the right. Neither sequence ever takes the value 2.

  #example("1.9",title:"Testing a direction without a graph",solution:[
    Subtract consecutive terms.
    $ a_(n+1)-a_n=1/n-1/(n+1)=1/(n(n+1))>0. $
    The first term is 1, hence 1 is the greatest lower bound. The sequence tends to 2 from below. Any proposed upper bound smaller than 2 is eventually exceeded.
  ])[Show that $a_n=2-1/n$ increases strictly for $n>=1$. Find its greatest lower bound and least upper bound.]

  #activity([1.9])[Analyse $b_n=2+1/n$ in the same way. Give one example of a bounded sequence that diverges and one example of an increasing sequence that diverges.]

  

  #pagebreak(weak:true)
  #h3[Why a bound and a direction are enough]

  #panel([Monotone Convergence Theorem for sequences])[
    A non-decreasing real sequence bounded above converges to its least upper bound. A non-increasing real sequence bounded below converges to its greatest lower bound.
  ]

  Here is the proof for a non-decreasing sequence. The set of terms is nonempty and bounded above. The *completeness* of the real numbers ensures that this set has a real least upper bound $L$, also called its supremum.

  Choose $epsilon>0$. The smaller number $L-epsilon$ cannot be an upper bound. Hence some index $N$ satisfies $a_N>L-epsilon$. Monotonicity now keeps every subsequent term in the band
  $ L-epsilon<a_N<=a_n<=L quad (n>=N). $
  This proves convergence. Apply the same argument to $-a_n$ for a non-increasing sequence.

  #example("1.10",title:"Why the number system matters",solution:[
    Each extra digit leaves the truncation unchanged or increases it. All terms are bounded above by $sqrt(2)$. The error is less than $10^(-n)$, so the real limit is $sqrt(2)$. Every truncation is rational, yet no rational number is this limit. Completeness enters when we assert that the supremum exists in our number system.
  ])[Truncate $sqrt(2)$ after $n$ decimal places. What does the theorem say about the sequence $1.4,1.41,1.414,...$?]

  #activity([1.10])[Prove that $d_n=n/(n+1)$ is increasing and bounded above. Use the theorem to establish existence of a limit. Then identify it using a limit law.]

  An upper bound alone need not be the limit. For example, 10 is also an upper bound for the sequence in the activity.

  #pagebreak(weak:true)
  #h2[Recursive sequences and important limits]

  For a recursion $x_(n+1)=g(x_n)$, a *fixed point* is a number $L$ with $g(L)=L$. If $x_n -> L$ and $g$ is continuous at $L$, then $x_(n+1) -> L$ as well, so taking limits gives this equation. It supplies candidates. We still have to prove convergence.

  #example("1.11",title:"A square root repeated indefinitely",solution:[
    The first values are approximately $0,1.414,1.848,1.962$. They suggest an upper bound of 2.

    If $0<=x_n<=2$, then $0<=sqrt(2+x_n)<=2$. Since $x_0=0$, induction keeps all terms in this interval. Also $x_1>=x_0$. The square root is increasing, so $x_n>=x_(n-1)$ implies $x_(n+1)>=x_n$.

    The theorem now guarantees a limit $L$ in $[0,2]$. Continuity gives $L=sqrt(2+L)$. Squaring yields
    $ (L-2)(L+1)=0. $
    Only 2 lies in the established interval and satisfies the original equation.
  ])[Let $x_0=0$ and $x_(n+1)=sqrt(2+x_n)$. Prove convergence and determine the limit.]

  #activity([1.11])[For $y_0=0$ and $y_(n+1)=1-y_n$, solve the fixed point equation and list the first six terms. What happens if you start at the fixed point instead?]

   #panel([A proof in two stages])[First give a reason for the limit to exist. Then use continuity and the original domain restrictions to identify it. The two stages answer different questions.]

  #pagebreak(weak:true)
  #h3[Geometric sequences]

  For a geometric sequence $a_(n+1)=r a_n$ the ratio $r$ is constant. Starting at $a_0=A$ gives $a_n=A r^n$ for $n>=1$. Starting instead at $a_1=A$ shifts the exponent to $n-1$ for later terms.

  Why does $r^n$ tend to zero when $abs(r)<1$? For $0<abs(r)<1$, the positive sequence $abs(r)^n$ decreases and is bounded below by 0. Its limit $B$ must satisfy $B=abs(r)B$, so $B=0$. Since $abs(r^n)=abs(r)^n$, negative ratios work too. For $r=0$ every term after the initial one is zero.

  #example("1.12",title:"Sorting the remaining cases",solution:[
    Ratio 1 gives constant terms. Ratio $-1$ alternates between two values. Ratio 2 gives unbounded growth and ratio $-2$ gives alternating signs with unbounded magnitude.

    In general if $abs(r)>1$, then $(1/abs(r))^n -> 0$ through positive values. Its reciprocal therefore exceeds any fixed positive bound eventually.
  ])[For $A=1$, classify the sequences with ratios $1,-1,2,-2$. How does the argument extend to every $abs(r)>1$?]

  #activity([1.12])[A temperature sensor follows $T_0=28$ and $T_(n+1)=20+0.6(T_n-20)$ in degrees Celsius. Find an explicit formula and the first reading within 0.5 degree of 20.]

  The ribbon totals also fit this pattern. The remaining lengths $1-S_n$ form a geometric sequence with ratio $1/2$. This proves the convergence claimed in the introduction.

  #pagebreak(weak:true)
  #h3[A changing base and the number e]

  Consider an account with one unit of capital and a nominal annual interest rate of 100 percent, chosen to simplify the arithmetic. If interest is credited in $n$ equal periods at rate $1/n$ per period, the balance after one year is $b_n=(1+1/n)^n$.

  #readings(6,[$n$],[1],[2],[10],[100],[1000],
    [$b_n$],[2],[2.25],[2.59374],[2.70481],[2.71692])

  The base tends to 1 while the exponent grows. The power law for a fixed exponent does not settle this limit.

  #example("1.13",title:"Using an integral to identify a sequence limit",solution:[
    For $u>0$ integrate the decreasing function $1/t$ over $[1,1+u]$. Rectangles of width $u$ give
    $ u/(1+u)<=ln(1+u)<=u. $
    Set $u=1/n$ and multiply by $n$. Then
    $ n/(n+1)<=ln b_n<=1. $
    Both bounds tend to 1. Continuity of the exponential gives $b_n -> exp(1)=e$.
  ])[Show that $(1+1/n)^n -> e$ using the natural logarithm and a squeeze.]

  #activity([1.13])[Use the same inequalities with $u=2/n$ to find $lim_(n->infinity)(1+2/n)^n$. What happens if the exponent is $3n$ instead?]

   #panel([What changed from the geometric case?])[In a geometric sequence every new step multiplies the preceding term by the same number. Here increasing $n$ changes the interest rate for every period of the year. Each term describes a new calculation.]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 1]

  #h3(numbered:false)[From a list to a rule]

  A sequence assigns a number to each index. An explicit formula gives direct access to a term. A recurrence needs starting data and a rule for later terms. Draw individual points and check the first index before reading a graph.

  #h3(numbered:false)[What a limit guarantees]

  For every $epsilon>0$ we must be able to choose an integer $N$ so that $abs(a_n-L)<epsilon$ for every $n>=N$. The index $N$ may depend on the tolerance. The limit $L$ stays fixed. The sequence may cross $L$ infinitely often or never equal it.

  #h3(numbered:false)[Choosing an argument]

  #readings(2,[What you see],[What to try],
    [An explicit error],[Bound it and choose $N$],
    [A rational expression],[Divide by the leading power],
    [A difference of roots],[Multiply by the conjugate],
    [A bounded oscillation with decay],[Squeeze the error],
    [One direction and a bound],[Use monotone convergence],
    [A continuous recursion],[Prove convergence, then solve $L=g(L)$],
    [A changing base and exponent],[Consider the logarithm if positive])

  Completeness supplies a least upper bound for a nonempty real set bounded above. This is the step that allows an increasing bounded sequence to have a real limit even when no term reaches it.

  #panel([Looking ahead to infinite series])[
    For the ribbon, $a_n=2^(-n)$ tends to zero and $S_n=1-2^(-n)$ tends to 1. If every new contribution tends to zero, must the totals always settle down? Keep that question in mind as you start Section 2.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 1]

  Unless another starting index is specified, take $n>=1$. Support each limit with an argument.

  #prompt([1.1])[A sequence starts at $a_0=5$ and satisfies $a_(n+1)=a_n-3$. Give its first five terms, an explicit formula and its seventh term.]

  #prompt([1.2])[Plot the first six terms of $b_n=1+(-1)^n/(n+1)$ for $n>=1$. Which points lie above 1? Prove the limit you expect from the plot.]

  #prompt([1.3])[Suppose $a_n=0$ for the first million terms and $a_n=(-1)^n$ afterwards. Does it converge? Explain why looking at a finite plot can mislead.]

  #prompt([1.4])[Prove that $(4n-1)/(2n+3)->2$ from the definition. Find the least threshold for $epsilon=0.01$.]

  #prompt([1.5])[A student claims that $1/n -> 0$ because “for every $n$ I can find $epsilon>0$ such that $1/n<epsilon$”. Explain the mistake and repair the proof.]

  #prompt([1.6])[Find the limits of $(2n^2-1)/(5n^2+n)$ and $sqrt(n^2+3n)-n$. Justify the transformations.]

  #prompt([1.7])[Use a squeeze to evaluate $lim_(n->infinity)(3n+(-1)^n cos n)/(2n)$. Give an explicit bound for the error.]

  #prompt([1.8])[Show that $u_n=(n+3)/(n+1)$ for $n>=1$ is monotone and bounded. Find its least upper bound, greatest lower bound and limit.]

  #prompt([1.9])[Starting with $x_0=1$, let $x_(n+1)=sqrt(6+x_n)$. Prove convergence before solving for the limit.]

  #prompt([1.10])[Let $y_0=7$ and $y_(n+1)=6-y_n/2$. Find the fixed point, an explicit formula and the first index for which the error is less than 0.01.]

  #prompt([1.11])[Find the limits of $(1+1/n)^(2n+1)$ and $(1+1/(2n))^n$. Relate both to the sequence defining $e$.]

  #prompt([1.12])[On a new metre of ribbon, colour one third of what remains at each step. Find the added length at step $n>=1$ and the total after $n$ steps. Determine both limits.]
]
