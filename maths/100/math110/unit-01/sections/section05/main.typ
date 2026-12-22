#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": bands

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[The Formal Definition of a Limit]
  #h2[From intuition to mathematical precision]

  A technician sets a dial to 2. The output of the instrument is given by $f(x)=3x+1$, so the target reading is 7. The dial is difficult to set precisely. How much can the setting differ from 2?

  “Keep it close to 2” leaves the technician guessing. Suppose the output must differ from 7 by less than 0.06. Now we can calculate an acceptable range. The key is to measure both errors in the same way, whether the setting is too high or too low.

  #definition("Distance and neighbourhoods")[
    The distance between $x$ and $a$ on the real line is $abs(x-a)$. For $r>0$, the open *neighbourhood* of radius $r$ about $a$ consists of all points satisfying
    $ abs(x-a)<r quad <==> quad a-r<x<a+r. $
    Removing the centre gives a *punctured neighbourhood*, described by $0<abs(x-a)<r$.
  ]

  #example("5.1",title:"Specifying a setting",solution:[
    The output error is
    $ abs(f(x)-7)=abs(3x+1-7)=3abs(x-2). $
    We need $3abs(x-2)<0.06$, so $abs(x-2)<0.02$. The acceptable settings form the open interval $(1.98,2.02)$. At either endpoint the error is exactly 0.06, which fails the strict requirement.
  ])[Which settings give a reading less than 0.06 away from 7?]

  #activity([5.1])[The permitted output error is reduced to 0.009. Find the new interval. Which of the settings 1.997, 2 and 2.002 are acceptable? Which also belong to the punctured interval?]

  In the workshop an exact setting is welcome. When studying a limit, we deliberately set aside the central input so that we can investigate nearby behaviour even if the instrument has no reading there.

  #pagebreak(weak:true)
  #h2[Understanding epsilon and delta]

  Give the permitted output error a name, $epsilon$ (epsilon). Call the distance we allow on the input side $delta$ (delta). Both are positive numbers. For the dial we found $abs(f(x)-7)=3abs(x-2)$, so $delta=epsilon/3$ works for any requested $epsilon$.

  #bands

  Read the diagram from the output back to the input. The orange band extends 1.5 units above and below 7. Where its boundaries meet the line, project down to the input scale. The blue strip extends 0.5 units either side of 2. The green segment shows the readings inside both bands. Open circles mark the two settings at the error threshold.

  #example("5.2",title:"Is there just one correct answer?",solution:[
    With $delta=0.4$ the output error is below $3(0.4)=1.2$, so the requirement is met. With $delta=0.6$, the setting $x=2.55$ is allowed, yet the output error is $3(0.55)=1.65$. This one input disproves the guarantee.
  ])[For $epsilon=1.5$, would $delta=0.4$ work? How about $delta=0.6$?]

  #activity([5.2])[For $epsilon=0.12$, decide which of $delta=0.02$, $0.04$ and $0.05$ work. For any choice that fails, exhibit an input strictly inside its proposed interval.]

  #pagebreak(weak:true)
  #h3[Who chooses first?]

  Imagine two people checking the instrument. One specifies the required accuracy and the other must supply a setting rule. Then the first person may test any setting allowed by that rule.

  #panel([The order of play])[
    + The inspector chooses any $epsilon>0$.
    + The technician chooses a $delta>0$ knowing $epsilon$.
    + The inspector chooses any $x$ with $0<abs(x-2)<delta$.
    + The technician wins this round if $abs(f(x)-7)<epsilon$.
  ]

  The claim that the limit is 7 means that the technician has a rule that wins every round. Testing a few settings can find a fault, but passing those tests alone cannot certify every allowed setting.

  #example("5.3",title:"Changing the order changes the claim",solution:[
    Suppose the technician announces a fixed $delta>0$. The inspector can choose $epsilon=delta$ and $x=2+delta/2$. That input lies strictly inside the interval. Its output error is $3delta/2$, larger than $epsilon$. This defeats every fixed positive choice.
  ])[Could the technician announce one $delta$ before hearing the requested accuracy and still win every round for $f(x)=3x+1$?]

  If the order is reversed, a fixed input interval must work for every possible output tolerance. Any point in that interval with a positive output error would fail a smaller tolerance. Thus the reversed order demands that the output equal the target throughout the punctured interval.

  #activity([5.3])[Consider a different instrument with $g(x)=7$ whenever $abs(x-2)<1$, and $g(x)=10$ otherwise. Can you announce a fixed $delta$ before hearing $epsilon$? Would your answer change if the reading at 2 were 12?]

  Notice that $delta$ may depend on the function, the point and the requested accuracy. It must be chosen before the test input. A proposed rule such as $delta=epsilon/abs(x+2)$ leaves the technician waiting for the very input that the rule is supposed to restrict.

  #pagebreak(weak:true)
  #h2[The epsilon-delta definition]

  Let $f$ be a real-valued function with domain $D$. Assume that there are points of $D$ arbitrarily close to $a$ on both sides. This ensures that there really are inputs on which to test the proposed limit.

  #definition("Finite limit at a finite point")[
    We write $lim_(x -> a) f(x)=L$ if for every $epsilon>0$ there exists a $delta>0$ such that, for every $x in D$,
    $ 0<abs(x-a)<delta quad ==> quad abs(f(x)-L)<epsilon. $
  ]

  In the notation of MATH003 the full statement is
  $ forall epsilon>0 quad exists delta>0 quad forall x in D quad
    (0<abs(x-a)<delta ==> abs(f(x)-L)<epsilon). $

  Read $forall$ as “for every” and $exists$ as “there exists”. The implication $==>$ says what must hold whenever the input condition is satisfied. An input outside the interval cannot disprove the implication. Inside it, just one bad reading is enough to disprove a proposed choice of $delta$.

  #example("5.4",title:"A missing reading",solution:[
    Given $epsilon>0$, choose $delta=epsilon$. If $0<abs(x-2)<delta$, then $x != 2$, so we can cancel $x-2$. Hence
    $ abs((x^2-4)/(x-2)-4)=abs(x+2-4)
        =abs(x-2)<delta=epsilon. $
    This proves the claim. The strict lower bound on the input distance made the cancellation legitimate.
  ])[Use the definition to prove that $(x^2-4)/(x-2)$ approaches 4 as $x -> 2$.]

  #activity([5.4])[Suppose $k(x)=x+2$ for $x != 2$ and $k(2)=100$. Prove the same limit using the definition. What would go wrong if the input condition were simply $abs(x-2)<delta$?]

  #pagebreak(weak:true)
  #h3[What does it take to disprove a limit?]

  In Example 5.2 a bad input defeated one proposed radius. A smaller radius still worked. To disprove a proposed *limit*, we need a single accuracy requirement that defeats every positive radius.

  #panel([Negating the definition])[
    A proposed limit $L$ fails if there exists an $epsilon_0>0$ such that for every $delta>0$ there is an $x in D$ with
    $ 0<abs(x-a)<delta quad "and" quad abs(f(x)-L)>=epsilon_0. $
  ]

  The last inequality includes equality because an error exactly equal to the tolerance already fails the strict test. The bad input can depend on $delta$. The tolerance $epsilon_0$ must remain fixed.

  #example("5.5",title:"A reading that jumps",solution:[
    Choose $epsilon_0=1$. Given any $delta>0$, take $x=2-delta/2$. This is to the left of 2 and its distance from 2 is $delta/2$. The reading is 2, so its distance from the proposed limit 4 is $2>=1$. The proposed limit fails for every radius.
  ])[A meter reads 2 when $x<2$ and 4 when $x>=2$. Disprove the claim that its limit at 2 is 4.]

  To exclude *every* candidate $L$, observe that at least one of $abs(2-L)$ and $abs(4-L)$ is at least 1. If both were less than 1, the first would require $L<3$ and the second $L>3$. Choose the side with the larger error and use $2-delta/2$ or $2+delta/2$ on that side. Thus no finite two-sided limit exists.

  #activity([5.5])[A student claims $lim_(x -> 0) x^2=1$. Fix $epsilon_0=1/2$. For each proposed $delta>0$, try $x=min(delta/2,1/2)$. Check the input and output inequalities separately.]

  #pagebreak(weak:true)
  #h2[Constructing elementary limit proofs]

  When constructing a proof it helps to separate two tasks. First work backwards from the output error to discover a sufficient input restriction. Then write the proof forwards, starting with an arbitrary tolerance. The reader should be able to check the proof without guessing how you found the restriction.

  #h3[Constant and affine functions]

  For the constant function $f(x)=c$, the output error relative to $c$ is always zero. Given any $epsilon>0$, we may choose $delta=1$. Whenever $0<abs(x-a)<1$, we have $abs(f(x)-c)=0<epsilon$. This proves $lim_(x -> a)c=c$ for every real $a$.

  For an affine function $f(x)=m x+b$ with $m != 0$, start with the target $L=m a+b$. Subtract it before trying to choose a radius.
  $ abs(f(x)-L)=abs(m(x-a))=abs(m) abs(x-a). $
  The intercept disappears. The absolute slope tells us how strongly an input error is magnified.

  #example("5.6",title:"Writing the argument forwards",solution:[
    *Search.* The error is $abs(-4x+3-11)=4abs(x+2)$. It will be below $epsilon$ if $abs(x+2)<epsilon/4$.

    *Proof.* Let $epsilon>0$ and choose $delta=epsilon/4>0$. For any $x$ satisfying $0<abs(x+2)<delta$,
    $ abs((-4x+3)-11)=4abs(x+2)<4delta=epsilon. $
    Therefore $lim_(x -> -2)(-4x+3)=11$.
  ])[Prove that $-4x+3$ approaches 11 as $x$ approaches $-2$.]

  #activity([5.6])[Prove $lim_(x -> 3)(5-2x)=-1$. Then write a general rule for $delta$ for any non-constant affine function. Explain why the constant case was treated separately.]

  #pagebreak(weak:true)
  #h3[Quadratic functions and a local bound]

  Try to prove $lim_(x -> 2)x^2=4$. Factoring the error gives
  $ abs(x^2-4)=abs(x-2) abs(x+2). $
  The first factor is the input distance. The second changes with $x$. We need a fixed upper bound for that factor before we can choose $delta$.

  #example("5.7",title:"Making two restrictions work together",solution:[
    *Search.* Temporarily require $abs(x-2)<1$. Then $1<x<3$, so $3<x+2<5$. Consequently
    $ abs(x^2-4)<5abs(x-2) quad (x != 2). $
    We also need $abs(x-2)<epsilon/5$. Choosing the smaller radius enforces both restrictions.

    *Proof.* Given $epsilon>0$, put $delta=min(1,epsilon/5)$. Both entries are positive, so $delta>0$. Suppose $0<abs(x-2)<delta$. Since $delta<=1$, we have $abs(x+2)<5$. Since $delta<=epsilon/5$,
    $ abs(x^2-4)=abs(x-2)abs(x+2)
      <5delta<=epsilon. $
    This proves the limit.
  ])[Find a rule for $delta$ that works for every positive $epsilon$.]

  Why keep the 1 in the minimum? For $epsilon=0.1$ we obtain $delta=0.02$. For $epsilon=100$ the rule gives $delta=1$. Taking $epsilon/5=20$ alone would allow $x=15$, where the error is 221. A proof must handle generous tolerances too.

  #activity([5.7])[Prove $lim_(x -> -3)x^2=9$. Factor the error and first require $abs(x+3)<1$. Which factor needs a bound? Give a complete proof using the smaller of two radii.]

  At zero a shorter argument works. To guarantee $abs(x^2)<epsilon$, simply require $abs(x)<sqrt(epsilon)$. A useful choice of radius depends on the form of the error.

  #pagebreak(weak:true)
  #h2[Proving elementary limit properties]

  We can now justify several rules used in Section 3. The key estimate is the *triangle inequality*. For any real $u$ and $v$,
  $ abs(u+v)<=abs(u)+abs(v). $
  To see why, add $-abs(u)<=u<=abs(u)$ and $-abs(v)<=v<=abs(v)$. Their sum lies between $-(abs(u)+abs(v))$ and $abs(u)+abs(v)$. In terms of distances, travelling via an intermediate point cannot shorten a straight journey.

  #example("5.8",title:"Two proposed limits",solution:[
    If a reading $y$ is within 0.2 of both numbers, then
    $ 0.6=abs(4.6-4)<=abs(4.6-y)+abs(y-4)<0.4. $
    This is impossible. If both limit claims were true, taking the smaller of the two input radii would force precisely this impossible reading at any nearby admissible input.
  ])[Could the same function have limits 4 and 4.6 at the same point? Test an output tolerance of 0.2.]

  #h3[Uniqueness of a finite limit]

  *Proof.* Suppose $f(x)$ has two distinct limits $L$ and $K$ at $a$. Their distance $d=abs(L-K)$ is positive. Choose $epsilon=d/3$. Each limit supplies a positive radius, say $delta_1$ and $delta_2$. Pick an input in the domain satisfying
  $ 0<abs(x-a)<min(delta_1,delta_2). $
  Such an input exists by our assumption about the domain. Both error estimates hold at this same $x$. The triangle inequality gives
  $ d<=abs(L-f(x))+abs(f(x)-K)<2d/3. $
  Since $d>0$, this is a contradiction. The two limits must agree.

  #activity([5.8])[Would the proof also work with $epsilon=d/2$? Write out the last inequality. Explain why choosing $epsilon=d$ does not give the same contradiction.]

  #pagebreak(weak:true)
  #h3[Sharing an error between two functions]

  Suppose $f(x) -> L$ and $g(x) -> K$ as $x -> a$, on a common domain with points arbitrarily close to $a$ on both sides. We want to prove the sum law using just the definition. First express the total error in terms of the two errors we can control.
  $ abs((f(x)+g(x))-(L+K))
    &=abs((f(x)-L)+(g(x)-K)) \
    &<=abs(f(x)-L)+abs(g(x)-K). $

  #example("5.9",title:"The sum law",solution:[
    Let $epsilon>0$. Since $f(x) -> L$, there is a $delta_f>0$ for which $0<abs(x-a)<delta_f$ implies $abs(f(x)-L)<epsilon/2$. Similarly choose $delta_g>0$ for $g$ with tolerance $epsilon/2$.

    Choose $delta=min(delta_f,delta_g)$. Whenever $0<abs(x-a)<delta$, both estimates hold. The inequality above gives
    $ abs((f(x)+g(x))-(L+K)) < epsilon/2+epsilon/2=epsilon. $
    This proves the sum law.
  ])[Prove $lim_(x -> a)(f(x)+g(x))=L+K$.]

  We do not have to split the error equally. Tolerances of $epsilon/3$ and $2epsilon/3$ work too. Giving each term the full tolerance would only guarantee a total error below $2epsilon$ for that choice of radii.

  #h3[Multiplication by a constant]

  Let $c != 0$. For a given $epsilon>0$, use the limit of $f$ with tolerance $epsilon/abs(c)$ to choose a radius. Throughout the corresponding punctured neighbourhood,
  $ abs(c f(x)-c L)=abs(c)abs(f(x)-L)<abs(c) epsilon/abs(c)=epsilon. $
  If $c=0$, the product is the constant zero. This proves the constant multiple law for all real $c$.

  #activity([5.9])[Use these two laws to prove the difference law. Then give separate tolerances for $f$ and $g$ that guarantee an error below $epsilon$ for $3f(x)-2g(x)$ relative to $3L-2K$.]

  #pagebreak(weak:true)
  #h3[The Squeeze Theorem revisited]

  In Section 3 we argued that a trapped function must approach the common limit of its bounds. We can now identify the exact input restriction that makes the argument work.

  Suppose $l(x)<=f(x)<=u(x)$ whenever $0<abs(x-a)<r$, where $r>0$. Assume the three functions are defined on this punctured neighbourhood and that $l(x)$ and $u(x)$ both approach $L$.

  *Proof.* Let $epsilon>0$. Choose $delta_1>0$ from the definition for $l$ and $delta_2>0$ from the definition for $u$, each with tolerance $epsilon$. Put
  $ delta=min(r,delta_1,delta_2). $
  If $0<abs(x-a)<delta$, the lower estimate gives $l(x)>L-epsilon$, the upper estimate gives $u(x)<L+epsilon$, and the original ordering applies. Combining them,
  $ L-epsilon < l(x) <= f(x) <= u(x) < L+epsilon. $
  Thus $abs(f(x)-L)<epsilon$, proving $lim_(x -> a) f(x)=L$.

  #example("5.10",title:"Three reasons to restrict the input",solution:[
    The lower error is $2abs(x)$, so $delta_1=epsilon/2$ works. The upper error is $x^2$, so $delta_2=sqrt(epsilon)$ works. The bounds are known only within radius $1/4$. Use
    $ delta=min(1/4,epsilon/2,sqrt(epsilon)). $
    For every $0<abs(x)<delta$, we obtain $3-epsilon<F(x)<3+epsilon$. The limit is 3.
  ])[Suppose $3-2abs(x)<=F(x)<=3+x^2$ for $0<abs(x)<1/4$. Find a radius proving the limit at zero.]

  #activity([5.10])[For $0<abs(x-1)<0.1$, suppose $abs(H(x)-5)<=4(x-1)^2$. Find a radius proving the limit at 1. Why should the radius include 0.1?]

  #pagebreak(weak:true)
  #h2[Other formal limit definitions]

  A limit statement has an input condition and an output condition. Changing the direction of approach changes the first. Asking for unbounded growth changes the second. Keep the order of choices in view as you read each version.

  #h3[Approaching from one side]

  Assume the domain contains inputs arbitrarily close on the specified side. For every $epsilon>0$ we require a $delta>0$ such that all inputs in the domain obey the appropriate implication.
  $ x -> a^+ : quad 0<x-a<delta &==> abs(f(x)-L)<epsilon, \
    x -> a^- : quad 0<a-x<delta &==> abs(f(x)-L)<epsilon. $
  For the right side the input exceeds $a$. For the left side $a$ exceeds the input. The output may lie on either side of $L$ in both cases.

  #example("5.11",title:"An endpoint proof",solution:[
    Let $epsilon>0$ and choose $delta=epsilon^2$. If $0<x-3<delta$, taking square roots preserves the inequalities and gives
    $ abs(sqrt(x-3)-0)=sqrt(x-3)<sqrt(delta)=epsilon. $
    This proves the right-hand limit. The real domain starts at 3.
  ])[Prove $lim_(x -> 3^+) sqrt(x-3)=0$.]

  #activity([5.11])[Prove $lim_(x -> 5^-) sqrt(5-x)=0$. State the input condition explicitly. Why would the right-hand condition fail to describe an available approach?]

  #h3[Combining one-sided estimates]

  If both sides approach the same $L$, take the radii supplied on the two sides for the same $epsilon$. Their minimum is positive. Every input with $0<abs(x-a)$ smaller than this minimum lies on one of the two sides and satisfies that side's estimate. Conversely, a two-sided radius works unchanged on each side. This proves the criterion used in Section 2.

  #pagebreak(weak:true)
  #h3[Thresholds in place of distances]

  In Section 4 a workshop spread its setup charge over more and more items. The input had to be large enough. In the pump example the flow had to be close enough to zero for the waiting time to be large. Compare the quantifiers in these three statements.

  #definition("Limits involving positive infinity")[
    Let $D$ be the domain. Assume it contains inputs arbitrarily far in the indicated direction or arbitrarily close to the specified point on both sides.

    *Finite limit at positive infinity*
    $ forall epsilon>0 quad exists N>0 quad forall x in D quad
      (x>N ==> abs(f(x)-L)<epsilon). $

    *Positive infinite limit at a finite point*
    $ forall M>0 quad exists delta>0 quad forall x in D quad
      (0<abs(x-a)<delta ==> f(x)>M). $

    *Positive infinite limit at positive infinity*
    $ forall M>0 quad exists N>0 quad forall x in D quad (x>N ==> f(x)>M). $
  ]

  For an input approaching negative infinity replace $x>N$ by $x< -N$. For an output tending to negative infinity replace $f(x)>M$ by $f(x)< -M$. These choices are independent.

  #example("5.12",title:"The same function, two guarantees",solution:[
    For $x -> +infinity$, let $epsilon>0$ and choose $N=1/epsilon$. Then $x>N$ implies $abs(1/x-0)=1/x<epsilon$.

    For $x -> 0^+$, let $M>0$ and choose $delta=1/M$. Then $0<x<delta$ implies $1/x>M$. The two reciprocals in our choices answer different questions.
  ])[Prove $lim_(x -> +infinity)1/x=0$ and $lim_(x -> 0^+)1/x=+infinity$.]

  #activity([5.12])[Write proofs of $lim_(x -> -infinity)1/x=0$ and $lim_(x -> 0^-)1/x=-infinity$. In each proof identify who chooses the first positive number and what you must supply in response.]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 5]

  #panel([Checking a finite limit proof])[
    + Fix the proposed limit $L$ and let $epsilon>0$ be arbitrary.
    + Choose a positive $delta$ using only information available before $x$ is selected. A minimum enforces several restrictions at once.
    + Take an arbitrary allowed input with $0<abs(x-a)<delta$.
    + Show that $abs(f(x)-L)<epsilon$. Check strict inequalities and any cancellation or division.
  ]

  To discover a radius, work backwards from the desired error. To verify it, work forwards from the input condition. To refute a proposed limit, find one positive tolerance that fails for every radius.

  #h2(numbered:false)[Exercises for Section 5]

  #prompt([5.1])[Write $0<abs(x+4)<0.2$ as a union of two intervals. Which point is excluded from the middle, and why?]

  #prompt([5.2])[For $f(x)=6x-1$ at $a=1$, find the largest $delta$ for $epsilon=0.3$ and $L=5$. Prove that any larger choice fails.]

  #prompt([5.3])[A student chooses $delta=epsilon/abs(x+1)$ to prove $lim_(x -> 1)x^2=1$. Identify the logical error and give a valid replacement.]

  #prompt([5.4])[Use the definition to prove $lim_(x -> 4)7=7$ and $lim_(x -> -1)(3-5x)=8$.]

  #prompt([5.5])[Prove $lim_(x -> 3)(x^2-9)/(x-3)=6$. Explain exactly where the puncture is needed.]

  #prompt([5.6])[Prove $lim_(x -> a)x^2=a^2$ for arbitrary real $a$. First show $abs(x+a)<1+2abs(a)$ when $abs(x-a)<1$.]

  #prompt([5.7])[Prove $lim_(x -> 2)1/x=1/2$. First restrict the input to keep the denominator away from zero.]

  #prompt([5.8])[Use the negation of the definition to disprove $lim_(x -> 0)abs(x)/x=1$.]

  #pagebreak(weak:true)
  #h3(numbered:false)[Exercises for Section 5 continued]

  For the next four problems, write the order of the choices before doing the algebra. Keep the search for a bound separate from the final proof.

  #prompt([5.9])[Suppose $f(x) -> 2$ and $g(x) -> -1$ as $x -> a$. Prove directly from the definition that $4f(x)+g(x) -> 7$. Specify the tolerance used for each function.]

  #prompt([5.10])[For $0<abs(x)<2$, a function satisfies $1-3abs(x)<=q(x)<=1+2x^2$. Prove the limit at zero. Find a numerical radius for $epsilon=0.02$.]

  #prompt([5.11])[Prove $lim_(x -> 4^-) (2+sqrt(4-x))=2$ and $lim_(x -> 4^+)1/(x-4)=+infinity$. Compare the first quantity you are given in each proof.]

  #prompt([5.12])[Prove $lim_(x -> +infinity)(3x+1)/x=3$ and $lim_(x -> -infinity)(2x+1)=-infinity$. State the input threshold in each case.]

  #h3(numbered:false)[Checking a proof before moving on]

  Return to Exercise 5.6 and look at the first line of your proof. Can another student use it to calculate a radius for $a=-2$ and $epsilon=0.01$ without choosing a test input? If so, try the same rule for $epsilon=20$. The local restriction matters most when the requested accuracy is loose.

  Now compare Exercises 5.4 and 5.5. In both proofs the nearby outputs approach the proposed limit. In the first exercise each function also takes that value at the specified input. In the second the quotient is undefined there. What additional condition would ensure that a limiting prediction agrees with an actual reading? This is the question we take up in Section 6.
]
