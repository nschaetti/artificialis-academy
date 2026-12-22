#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Orders of Magnitude and Asymptotic Notation]
  #h2[Understanding small quantities]

  The sensor in Section 1 has frequency factor $F(h)=1/(1-h)$. At $h=0.01$ the linear and quadratic estimates both look excellent. If we make the adjustment ten times smaller, will both errors fall by the same factor?

  Recall the signed errors $E_1=h^2/(1-h)$ and $E_2=h^3/(1-h)$. The table shows their magnitudes, rounded to three significant figures.
  #align(center,table(columns:4,align:center,stroke:none,inset:6pt,
    fill:(i,j)=>if j==0 {rgb("#E4EFF9")},
    [$h$],[$abs(E_1)$],[$abs(E_2)$],[$abs(E_2/E_1)$],
    [0.1],[$1.11 times 10^(-2)$],[$1.11 times 10^(-3)$],[0.1],
    [0.01],[$1.01 times 10^(-4)$],[$1.01 times 10^(-6)$],[0.01],
    [0.001],[$1.00 times 10^(-6)$],[$1.00 times 10^(-9)$],[0.001]))

  #example("5.1",title:"Two errors that both tend to zero",solution:[
    Dividing cancels the shared denominator. For $h != 0$ near zero,
    $ abs(E_2/E_1)=abs(h) -> 0. $
    The quadratic error becomes negligible relative to the linear error. Reducing the step by a factor of ten reduces their ratio by exactly ten. Individually the errors fall by factors approaching 100 and 1000 respectively as $h$ approaches zero.
  ])[Compare the two errors without rounding. Does the comparison still work for negative steps?]

  #activity([5.1])[Compare the magnitudes of $100h^3$ and $h^2$. Which is larger at $h=0.1$? Find the range of nonzero steps for which the cubic term is smaller. What happens to their ratio as $h -> 0$?]

  Throughout this section the limit is $h -> 0$ from both sides unless stated otherwise. To work near $a$, set $h=x-a$.

  #pagebreak(weak:true)
  #h2[Big-O notation]

  #h3[A bound that survives a change of scale]

  To describe the linear error we want a statement that works for every sufficiently small step, with one constant independent of the particular step.

  #definition("Big O near zero")[
    Write $r(h)=O(g(h))$ as $h -> 0$ if there are constants $C>0$ and $delta>0$ such that
    $ abs(r(h))<=C abs(g(h)) quad "whenever" quad 0<abs(h)<delta. $
    Where $g(h) != 0$, this bounds the magnitude of the ratio $r(h)/g(h)$ by $C$. The value at zero plays no role.
  ]

  #example("5.2",title:"Finding both constants",solution:[
    Restrict $abs(h)<1/2$. Then $1-h>1/2$, so
    $ abs(h^2/(1-h))<=2 abs(h)^2. $
    We can choose $C=2$ and $delta=1/2$. For the smaller neighbourhood $abs(h)<1/4$, the bound improves to $C=4/3$. Both pairs prove the same order statement.
  ])[Show that the linear sensor error is $O(h^2)$ and give two admissible pairs of constants.]

  #activity([5.2])[Show directly that $3h^2-5h^3=O(h^2)$. Give a value of $C$ for $delta=1$ and a smaller value for $delta=0.1$.]

  #panel([Reading the equality sign])[
    The notation $r(h)=O(h^2)$ says that $r$ belongs to a class of functions. In $f(h)=1+h+O(h^2)$ the final symbol stands for some remainder in that class. Two occurrences can stand for different functions.
  ]

  #pagebreak(weak:true)
  #h3[How informative is a bound?]

  For $0<abs(h)<1$ we have $abs(h)^3<=abs(h)^2$. Consequently every $O(h^3)$ error is also $O(h^2)$. The reverse implication can fail. An upper bound alone does not tell us which power first occurs with a nonzero coefficient.

  #example("5.3",title:"Testing a proposed order",solution:[
    The first claim holds because $abs(sin(1/h))<=1$. For the second claim the ratio of magnitudes is $abs(sin(1/h))/abs(h)$. Take
    $ h_k=1/(pi/2+2 pi k), quad k=1,2,3,dots $
    Then $h_k -> 0$ while $sin(1/h_k)=1$. The ratio is $1/h_k$, which grows without bound. No fixed $C$ can work for the cubic claim.
  ])[For $r(h)=h^2 sin(1/h)$, decide whether $r(h)=O(h^2)$ and whether $r(h)=O(h^3)$.]

  #activity([5.3])[Is $h^2+4h^4$ of order $O(h)$, $O(h^2)$ or $O(h^3)$? Test all three claims. Which valid bound is strongest?]

  #panel([Recovering the estimate from Taylor's theorem])[
    If $abs(f^((n+1))(t))<=M$ near $a$ under the hypotheses of Section 4, Taylor's inequality gives
    $ f(a+h)=T_(n,a)(a+h)+O(h^(n+1)). $
    The constant $M/(n+1)!$ is now hidden. For instance, $sin h=h-h^3/6+O(h^5)$ follows from the order-four model. To certify an engineering tolerance at a given step, recover the constant and the interval.
  ]

  #pagebreak(weak:true)
  #h2[Little-o notation]

  Big O asks whether a ratio stays bounded. Often we need to know whether the ratio actually tends to zero. That stronger property lets us discard a term after dividing by the comparison scale.

  #definition("Little o near zero")[
    Suppose $g(h) != 0$ for all sufficiently small nonzero $h$. Write
    $ r(h)=o(g(h)) quad "if" quad lim_(h->0) r(h)/g(h)=0. $
    Equivalently, for every $epsilon>0$ there is a $delta>0$ such that $abs(r(h))<=epsilon abs(g(h))$ whenever $0<abs(h)<delta$.
  ]

  Taking $epsilon=1$ shows that little o implies big O. For the converse consider $r(h)=7h^2$. Dividing by $h^2$ gives the constant 7. It is bounded but never approaches zero.

  #example("5.4",title:"Finding the leading coefficient",solution:[
    From Section 1, $F(h)-1-h=h^2/(1-h)$. Dividing by $h^2$ gives $1/(1-h) -> 1$. The error is $O(h^2)$ and fails the little-o test at that scale. Subtract its leading term $h^2$. The new ratio is
    $ (F(h)-1-h-h^2)/h^2=h/(1-h) -> 0. $
    Hence $F(h)=1+h+h^2+o(h^2)$.
  ])[Is the linear sensor error negligible compared with $h^2$? Find a correction that makes the remaining error negligible at this scale.]

  #activity([5.4])[Find the unique number $A$ for which $5h^2-2h^3=A h^2+o(h^2)$. Would $A$ still be unique if the remainder were only required to be $O(h^2)$?]

  More generally, for $g$ nonzero at small nonzero steps, $r/g -> L$ means precisely $r=L g+o(g)$. This translates a limit into a usable approximation.

  #pagebreak(weak:true)
  #h3[Differentiability in one line]

  A function is differentiable at $a$ with derivative $L$ exactly when
  $ f(a+h)=f(a)+L h+o(h). $
  Indeed, subtract $f(a)+L h$ and divide by $h$. The resulting expression is the difference quotient minus $L$. It tends to zero precisely when the difference quotient tends to $L$.

  #example("5.5",title:"How much accuracy does a tangent promise?",solution:[
    The difference quotient at zero is $abs(h)^(3/2)/h$. Its magnitude is $sqrt(abs(h))$, tending to zero. Thus $f'(0)=0$ and the tangent is zero. To test a quadratic bound, divide the error magnitude by $h^2$.
    $ abs(h)^(3/2)/h^2=1/sqrt(abs(h)) -> +infinity. $
    The error is $o(h)$ but cannot be bounded by a fixed multiple of $h^2$ near zero.
  ])[Find the tangent to $f(x)=abs(x)^(3/2)$ at zero. Does its error satisfy a quadratic bound?]

  #activity([5.5])[Assume $f(2+h)=7-3h+h^2 sin(1/h)$ for $h != 0$ and $f(2)=7$. Prove differentiability at 2 and find the derivative. Is the remainder $o(h^2)$?]

  #panel([A corner revisited])[
    At zero the function $abs(h)$ satisfies $abs(h)=O(h)$. But $abs(h)/h$ has one-sided limits of opposite signs. Subtracting a constant slope cannot make both zero. The little-o condition distinguishes a genuine tangent from a line with merely bounded relative discrepancy.
  ]

  #pagebreak(weak:true)
  #h2[Manipulating approximation expressions]

  #h3[Adding errors and tracking cancellation]

  Suppose $r=O(h^2)$ and $s=O(h^3)$. Choose a neighbourhood where both bounds hold and $abs(h)<1$. The triangle inequality gives
  $ abs(r+s)<=C_1 abs(h)^2+C_2 abs(h)^3 <= (C_1+C_2)abs(h)^2. $
  Thus the sum is $O(h^2)$. The same bound holds for the difference. For positive integers $p,q$ the smaller exponent gives a safe bound for a sum of errors of orders $p$ and $q$. Cancellation can improve it.

  #example("5.6",title:"What actually cancels?",solution:[
    The displayed constants and linear terms cancel. The information given only guarantees $A-B=O(h^2)$. For instance, if $A=1+h+2h^2$ and $B=1+h-h^2$, the difference is $3h^2$. If instead $B=1+h+2h^2+h^3$, the difference is $-h^3$. Both choices fit the data.
  ])[Suppose $A=1+h+O(h^2)$ and $B=1+h+O(h^2)$. Can we conclude that $A-B=O(h^3)$?]

  #activity([5.6])[Now suppose $A=1+h+2h^2+O(h^3)$ and $B=1+h+2h^2+o(h^2)$. What can you conclude about $(A-B)/h^2$? Must $A-B$ be $O(h^3)$? Try a remainder of $abs(h)^(5/2)$.]

  #panel([A useful conversion])[
    If $r=O(h^(p+1))$, then $abs(r/h^p)<=C abs(h)$ near zero. Hence $r=o(h^p)$. A whole extra power is sufficient for negligibility. A fractional extra power also works.
  ]

  #pagebreak(weak:true)
  #h3[Multiplication and consistent truncation]

  Multiplying the bounds $abs(r)<=C abs(h)^p$ and $abs(s)<=D abs(h)^q$ gives $abs(r s)<=C D abs(h)^(p+q)$. Thus the exponents add in a product of errors. When multiplying two approximations we must also account for each error times the other polynomial.

  #example("5.7",title:"Keeping the mixed terms",solution:[
    Use $e^h=1+h+h^2/2+O(h^3)$ and $cos h=1-h^2/2+O(h^4)$. Both displayed polynomials stay bounded near zero. Multiplying either by the other remainder therefore produces at most an $O(h^3)$ contribution. The product of the remainders is $O(h^7)$.

    In the polynomial product the quadratic coefficients sum to zero. All higher powers can be absorbed into the remainder, giving
    $ e^h cos h=1+h+O(h^3). $
    If we want the cubic coefficient as well, we must retain $h^3/6$ in the exponential. Together with $h(-h^2/2)$ it gives $-h^3/3$, as in Section 3.
  ])[Find the expansion of $e^h cos h$ through degree two, keeping track of the discarded terms.]

  #activity([5.7])[Given $A=2-h+3h^2+O(h^3)$ and $B=1+2h-h^2+O(h^3)$, find $A B$ through degree two. Explain why the unknown remainders cannot alter the quadratic coefficient.]

  #panel([When one factor vanishes])[
    Multiplication by $h$ shifts every order up by one. For example $h sin h=h^2-h^4/6+O(h^6)$. To obtain this accuracy we needed the sine only through order four.
  ]

  #pagebreak(weak:true)
  #h3[Division and small denominators]

  If $D(h) -> d != 0$, then $abs(D(h))>=abs(d)/2$ for sufficiently small steps. Dividing an error by $D$ changes its bound by at most a factor $2/abs(d)$. If the denominator tends to zero, first factor out its leading power.

  #example("5.8",title:"A quotient with two vanishing terms",solution:[
    For nonzero $h$, divide numerator and denominator by $h$ to get
    $ (1+h/2+O(h^2))/(1+O(h^2)). $
    To justify the next step, write the denominator as $1+r$ with $r=O(h^2)$. Since $r -> 0$ we can require $abs(1+r)>=1/2$. Then
    $ 1/(1+r)-1=(-r)/(1+r)=O(h^2). $
    Multiplying by this reciprocal gives $1+h/2+O(h^2)$. The denominator is nonzero throughout a sufficiently small punctured neighbourhood.
  ])[Expand $(e^h-1)/sin h$ through the linear term. Use $e^h-1=h+h^2/2+O(h^3)$ and $sin h=h+O(h^3)$.]

  #activity([5.8])[Find the linear term of $ln(1+h)/(e^h-1)$ and justify your division. Use $1/(1+u)=1-u+u^2/(1+u)$ with $u=h/2+O(h^2)$.]

  #panel([An upper bound gives no lower bound])[
    From $A=O(h^2)$ and $B=O(h^2)$ we cannot infer $A/B=O(1)$. Take $A=h^2$ and $B=h^4$. Their quotient $1/h^2$ is unbounded. The notation $O(1)$ means bounded near zero.
  ]

  #pagebreak(weak:true)
  #h2[Taylor expansions and limits]

  #h3[Finding the first surviving power]

  Suppose the denominator is $h^m$ and the numerator has an expansion $c h^m+o(h^m)$. Dividing gives $c+o(1)$, which tends to $c$. This is why we must expand far enough to see what survives subtraction.

  #example("5.9",title:"When the first two terms disappear",solution:[
    The estimate $sin h=h+O(h^3)$ tells us only that the quotient is bounded. Retain the next coefficient instead.
    $ h-sin h=h-(h-h^3/6+O(h^5))=h^3/6+O(h^5). $
    For $h != 0$ we obtain
    $ (h-sin h)/h^3=1/6+O(h^2) -> 1/6. $
    The remaining uncertainty shrinks at least quadratically.
  ])[Evaluate the limit of $(h-sin h)/h^3$ as $h -> 0$. Why is a linear approximation with a cubic error bound insufficient?]

  #activity([5.9])[Find the limit of $(cos h-1+h^2/2)/h^4$. Give a bound in big-O notation for the difference between the quotient and its limit.]

  #h3[Comparing with l'Hôpital's rule]

  For Example 5.9 the original quotient and the next two quotients have form $0/0$. The denominator derivatives are nonzero for small $h != 0$. Three applications of l'Hôpital's rule give the same limit via
  $ (1-cos h)/(3h^2), quad (sin h)/(6h), quad (cos h)/6. $
  The last quotient tends to $1/6$. The expansions also give an error order for the original quotient. The differentiated quotients generally have different values away from zero.

  #pagebreak(weak:true)
  #h3[Comparing two leading terms]

  When both functions vanish, first identify the leading term in each. If the numerator is $a h^p+o(h^p)$ and the denominator is $b h^q+o(h^q)$ with $a,b != 0$, their quotient for small nonzero $h$ is
  $ h^(p-q) (a+o(1))/(b+o(1)). $
  The fraction on the right tends to $a/b$. For integer exponents the result tends to zero if $p>q$ and to $a/b$ if $p=q$. If $p<q$, its magnitude grows without bound. Check both signs before reporting an infinite limit.

  #example("5.10",title:"Two cancellations at once",solution:[
    The numerator has expansion
    $ e^h-1-h=h^2/2+h^3/6+O(h^4). $
    The denominator satisfies $1-cos h=h^2/2+O(h^4)$. Dividing both by $h^2/2$ gives
    $ (1+h/3+O(h^2))/(1+O(h^2))=1+h/3+O(h^2). $
    The limit is 1. The leading correction has the sign of $h$, so the quotient approaches 1 from above for small positive steps and from below for small negative steps.
  ])[Find the limit of $(e^h-1-h)/(1-cos h)$ and determine on which side of the limit the quotient lies for small positive $h$.]

  #activity([5.10])[Verify the limit in Example 5.10 using l'Hôpital's rule. Then use the expansion to find the limit of the original quotient minus 1, divided by $h$.]

  #panel([Choosing a method])[
    A simple derivative ratio can settle a single limit quickly. If several leading terms cancel or the direction of approach matters, keeping an expansion often answers several questions at once.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 5]

  Big O controls the size of a ratio. Little o says it tends to zero. Keep explicit coefficients wherever cancellation matters. Before dividing, identify a nonzero leading coefficient in the denominator. Section 6 will examine what happens when a computer evaluates these expressions with finite precision.

  #h2(numbered:false)[Exercises for Section 5]

  In all questions take $h -> 0$.

  #prompt([5.1])[Give explicit constants $C$ and $delta$ proving that $h^3/(2-h)=O(h^3)$. Is it also $o(h^3)$?]

  #prompt([5.2])[For each of $h^4$, $3h^2$ and $abs(h)^(3/2)$ decide whether it is $O(h^2)$ and whether it is $o(h^2)$.]

  #prompt([5.3])[Give a function that is $o(h)$ but is not $O(h^2)$. Justify both claims with ratios.]

  #prompt([5.4])[A function satisfies $f(3+h)=2+5h+o(h)$ for nonzero $h$. Which value of $f(3)$ makes it differentiable? Find the derivative.]

  #prompt([5.5])[Suppose $A=1+2h-h^2+O(h^3)$ and $B=1-2h+4h^2+O(h^3)$. Expand $A+B$ and $A B$ through degree two.]

  #prompt([5.6])[Use a reciprocal expansion to write $(1+2h)/(1-h)$ through degree two. Check the remainder by multiplication.]

  #prompt([5.7])[Find the limit of $(ln(1+h)-h+h^2/2)/h^3$. Verify it with l'Hôpital's rule.]

  #prompt([5.8])[Find the limit of $(sin h-h cos h)/h^3$. Give the order of the remaining error after division.]

  #prompt([5.9])[Compare the leading powers in $(1-cos h)/(h-sin h)$. Determine the two one-sided limits.]

  #prompt([5.10])[Choose $a$ and $b$ so that $e^h-1-a h-b h^2=o(h^2)$. With these choices find the limit after dividing this expression by $h^3$.]
]
