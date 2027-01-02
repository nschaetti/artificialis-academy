#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#h1[Sensitivity and error propagation]

Two plates have the same perimeter. One measures 6 cm by 4 cm and the other 5.1 cm by 4.9 cm. The same instrument measures both areas. Can the workshop quote both recovered widths to the same number of decimal places?

To answer this question we need two pieces of information. How does the calculation respond to a change in its inputs? What changes can the measuring instruments actually produce?

#h2[Absolute and relative changes]

Let $a$ be the nominal input, $h$ the actual input minus the nominal input, and $f$ a differentiable scalar function. The signed output change is
$ Delta f=f(a+h)-f(a)=nabla f(a)^T h+r(h). $
Its magnitude $abs(Delta f)$ is the absolute error relative to the nominal output. When $f(a)!=0$, the relative error is $abs(Delta f)/abs(f(a))$. A relative error of 0.01 means one per cent.

Suppose the input coordinates are also nonzero. Dividing the linear prediction by $f(a)$ gives a rule in terms of signed fractional changes:
$ (Delta f)/(f(a)) approx sum_j underbrace(a_j/(f(a)) (partial f)/(partial x_j)(a), "relative sensitivity") h_j/a_j. $
Each coefficient compares percentages. It is unchanged when a measurement is converted from metres to centimetres by multiplication by 100, provided the formula is converted too.

#block(breakable:false)[
#example("7.1",title:"A one per cent current error",solution:[
  The nominal energy is 60 J. The current sensitivity is $2I R t=60$ J/A, so an increase of 0.02 A predicts an extra 1.2 J. The relative sensitivity is $I(2I R t)/E=2$. A 1% increase in current therefore predicts a 2% increase in energy.

  The exact factor is $1.01^2=1.0201$. The actual increase is 1.206 J, just 0.006 J above the prediction.
])[Use the sensor $E=I^2 R t$ from Section 3 at $(2,3,5)$. Predict the absolute and relative effects of increasing the current by 1% alone. Check the result.]
]

#activity("7.1")[Increase the current by 1% and reduce the resistance by 2%, keeping time fixed. Find the predicted fractional change in energy. Calculate the exact factor and explain why the two answers differ.]

#pagebreak(weak:true)
#h2[Combining separate tolerances]

A specification such as $abs(h_j)<=b_j$ gives a limit for each coordinate. If these are the only restrictions, all combinations in the resulting box are allowed. We want the largest possible magnitude of the linear prediction.

Write $g=nabla f(a)$. The triangle inequality gives
$ abs(g^T h)<=sum_j abs(g_j) abs(h_j)<=sum_j abs(g_j)b_j. $
This bound is attainable. Choose $h_j=b_j$ for a positive coefficient and $h_j=-b_j$ for a negative one. Each contribution then adds to the total. Reversing every sign gives the opposite extreme. For vector outputs we can apply this rule to each row of the Jacobian separately.

#block(breakable:false)[
#example("7.2",title:"How much area could we miss?",solution:[
  Write $u,v$ for width and height errors. At $(6,4)$ the linear prediction is $4u+6v$. Its largest magnitude is
  $ 4(0.03)+6(0.02)=0.24 $
  square centimetres. Both positive limits attain the upper extreme. At the opposite corner, both negative limits give $-0.24$.

  Section 1 gives the exact change $4u+6v+u v$. Since $abs(u v)<=0.0006$, a guaranteed bound on the absolute error is 0.2406 square centimetres. The upper corner attains this value.
])[The width tolerance is 0.03 cm and the height tolerance is 0.02 cm. Find the worst first-order area error for a 6 cm by 4 cm plate. Can we turn this estimate into a guarantee?]
]

#diagram(image("../../figures/tolerance-box.svg",width:92%),[The four corner labels give predicted area changes in square centimetres. At two corners the effects cancel to first order.])

#activity("7.2")[At the corner $(0.03,-0.02)$ compute the exact area change and the perimeter change. Could a nonzero perimeter change escape a check based only on the linear area prediction?]

#pagebreak(weak:true)
#h2[A shared error budget]

Sometimes the two instruments share a budget. Put $s=u/0.03$ and $t=v/0.02$. These scaled errors have no units. Example 7.2 allowed the square $abs(s)<=1$, $abs(t)<=1$. Suppose instead that $s^2+t^2<=1$. Spending the entire budget on one instrument leaves none for the other.

#diagram(image("../../figures/error-budgets.svg",width:94%),[Both regions have the same horizontal and vertical limits. The arrows show where the prediction increases most under each constraint.])

#block(breakable:false)[
#example("7.3",title:"Finding the most damaging direction",solution:[
  Substitution gives $4u+6v=0.12s+0.12t$. By Cauchy–Schwarz,
  $ abs(0.12s+0.12t)<=norm((0.12,0.12)) norm((s,t))<=0.12sqrt(2). $
  Equality holds at $(s,t)=(1,1)/sqrt(2)$ and its negative. The largest predicted magnitude is about 0.170 square centimetres. The square allowed 0.24 because it included $(1,1)$, a point outside the disk.
])[Find the largest absolute first-order area change under the shared budget. Which scaled errors produce it?]
]

For several outputs let $J$ be the Jacobian in the chosen scales. The largest length of a predicted output step per unit input length is called the *operator norm*:
$ norm(J)_2=max_(norm(d)=1) norm(J d). $
With Euclidean lengths, this gives $norm(J h)<=norm(J)_2 norm(h)$ by writing a nonzero step as its length times a unit vector. For a single row the operator norm is the length of the row, as in Example 7.3.

#activity("7.3")[For scaled readings with $J=mat(3,0;0,1)$, write $norm(J d)^2$ for $d=(s,t)^T$ with $s^2+t^2=1$. Find the largest and smallest output lengths and the directions attaining them.]

#pagebreak(weak:true)
#h2[Why a nearly square plate is difficult to measure]

Return to the opening question. Treat the perimeter as exactly 20 cm and take the branch with $w>5$. Section 6 gave
$ w(A)=5+sqrt(25-A), quad w'(A)=-1/(2sqrt(25-A)). $
The magnitude $abs(w'(A))$ measures absolute sensitivity. The *relative condition number* for this single input is $kappa=abs(A w'(A)/w(A))$. For small errors the relative output error is approximately $kappa$ times the relative input error.

#diagram(image("../../figures/near-square.svg",width:96%),[The two panels use the same area increment. The steeper branch near the square produces a much larger width change.])

#block(breakable:false)[
#example("7.4",title:"One instrument, two very different errors",solution:[
  The first area is 24 and the second is 24.99. The two slopes are $-0.5$ and $-5$. An increase of 0.0036 square centimetres predicts width changes of $-0.0018$ cm and $-0.018$ cm. Direct substitution gives
  $ sqrt(0.9964)-1 approx -0.001802, quad sqrt(0.0064)-0.1=-0.02. $
  The second width error is over eleven times the first. The relative condition numbers are $24(0.5)/6=2$ and $24.99(5)/5.1=24.5$ respectively.
])[For each plate, let the reported area exceed the actual area by 0.0036 square centimetres. Compare the predicted and exact width changes. Find both relative condition numbers.]
]

#activity("7.4")[For the second plate let the area error range from $-0.0036$ to $+0.0036$. Find the exact interval of recovered widths. Does rounding to the nearest 0.01 cm always give 5.10 cm? What happens for a positive area error of 0.011?]

The inverse becomes increasingly sensitive as $A$ approaches 25 from below. More digits in the calculation cannot recover information lost through measurement error.

#pagebreak(weak:true)
#h2[When the errors vary from trial to trial]

Suppose the workshop repeats a measurement many times. It now reports a typical spread around the mean. A standard deviation does not specify a maximum possible error. We need a different calculation.

Let $U,V$ be random errors with mean zero and finite second moments. Write $upright(E)$ for the average under the probability model. The standard deviations are $sigma_U=sqrt(upright(E)[U^2])$ and $sigma_V=sqrt(upright(E)[V^2])$. The *covariance* $C=upright(E)[U V]$ measures whether the two errors tend to have matching or opposing signs, weighted by their sizes.

For a linear prediction $Z=a U+b V$, the mean is zero. Square the prediction before averaging:
$ sigma_Z^2=upright(E)[(a U+b V)^2]=a^2 sigma_U^2+2a b C+b^2 sigma_V^2. $
When $C=0$ the errors are uncorrelated. Independent errors with these assumptions are uncorrelated. A common source of drift can make the covariance important.

#block(breakable:false)[
#example("7.5",title:"Two instruments or one drifting scale?",solution:[
  With zero covariance the standard deviation of $4U+6V$ is
  $ sqrt(4^2 (0.03)^2+6^2 (0.02)^2)=0.12sqrt(2) approx 0.170. $
  With a shared drift $V=(2/3)U$ the prediction is $8U$, giving a standard deviation of $8(0.03)=0.24$ square centimetres. The individual spreads have stayed the same. The two errors now reinforce each other on every trial.
])[Suppose 0.03 cm and 0.02 cm are now standard deviations. Compare the spread of the predicted area change for uncorrelated errors and for a shared drift with $V=(2/3)U$.]
]

#activity("7.5")[Suppose $V=-(2/3)U$ instead. Find the spread of the linear area change. Using the exact area formula, find the mean of the actual change. Does a zero linear spread imply a perfect measurement?]

*Connection with matrices.* For a centred error column $h$, its covariance matrix $Sigma=upright(E)[h h^T]$ contains variances on the diagonal and covariances elsewhere. The linear output $J h$ has covariance $upright(E)[J h h^T J^T]=J Sigma J^T$. For a nonlinear output this propagates only the first-order part.

#pagebreak(weak:true)
#h2[Deciding whether a prediction is reliable]

The workshop asks for a guarantee. With perimeter fixed at 20 cm and a nominal width of 5.1 cm, how accurately must the area be known to keep the recovered width within 0.01 cm of its nominal value?

A derivative describes behaviour at one point. A guarantee for a finite interval needs information throughout that interval. One option is to bound the derivative there. For a scalar function on an interval, the mean value theorem gives
$ abs(f(a+h)-f(a))<=M abs(h) $
if the function is continuous on the segment and $abs(f')<=M$ in its interior. Another option is to use monotonicity to check the two endpoints directly.

#block(breakable:false)[
#example("7.6",title:"Writing an area specification",solution:[
  The nominal slope has magnitude 5. Dividing the permitted width error by 5 suggests an area tolerance of 0.002 square centimetres. At the high end this would give $5+sqrt(0.008) approx 5.08944$ cm, just outside the permitted range.

  On the selected branch the width decreases as the area increases. Convert the permitted width endpoints back into areas:
  $ A(5.09)=25-0.09^2=24.9919, $
  $ A(5.11)=25-0.11^2=24.9879. $
  The nominal area 24.99 can therefore rise by 0.0019 or fall by 0.0021. The largest symmetric tolerance is the smaller of the two, 0.0019 square centimetres. Every area in this interval gives an acceptable width.
])[Compare the tolerance suggested by the local derivative with the largest guaranteed symmetric tolerance. Assume the wider dimension is always labelled as the width.]
]

#activity("7.6")[Repeat the endpoint calculation for the 6 cm by 4 cm plate and the same permitted width error of 0.01 cm. Compare the guaranteed symmetric tolerance with the local prediction.]

*Reporting a result.* State which inputs were held fixed, what the error numbers mean and which branch was used. Label the outcome as a linear estimate, a standard deviation or a guaranteed bound. An area tolerance derived with exact perimeter needs revisiting if the perimeter instrument also has an error.

#pagebreak(weak:true)
#h2(numbered:false)[Summary]
- The Jacobian maps signed errors to first-order output changes. Scaling by nonzero input and output values gives relative sensitivities.
- Separate tolerances give a sum of absolute contributions. A Euclidean budget gives an operator norm. Random errors require variances and covariances.
- Local invertibility does not guarantee small error amplification. For a finite guarantee, control the remainder or check the full allowed range.

#h2(numbered:false)[Exercises]
#prompt("7.1")[For $f(x,y)=x/y$ at $(8,4)$ find the signed partial derivatives and the two relative sensitivities. If both inputs increase by 2%, compare the predicted and actual changes.]
#prompt("7.2")[A plate measures 8 cm by 3 cm. The width and height errors are bounded by 0.04 cm and 0.01 cm. Find the largest absolute linear area change and a sharp bound on the actual change.]
#prompt("7.3")[The scaled errors satisfy $s^2+t^2<=1$ and the predicted change is $3s-4t$. Find the largest magnitude and a direction attaining it. Repeat under separate limits $abs(s),abs(t)<=1$.]
#prompt("7.4")[For $J=mat(1,1;1,-1)$ compute $norm(J d)^2$ for $d=(s,t)^T$. Find the operator norm. Can the two output components both attain their individual positive maxima on the unit disk at the same step?]
#prompt("7.5")[For the plate near $(6,4)$ both readings may be wrong. Use Activity 6.2 to bound the predicted width error if $abs(Delta A)<=0.04$ and $abs(Delta P)<=0.02$. Which signs give the largest increase?]
#prompt("7.6")[Let $U,V$ be centred errors with standard deviations 0.02 and 0.03 and covariance 0.0003. Find the standard deviation of $2U-V$. Compare with the result for zero covariance and explain the direction of the difference.]
#prompt("7.7")[A program returns $f(x,y)=x-y$ at $(100,99.9)$. Each input has relative error at most 0.1%. Find the largest absolute and relative output errors. Can the sign change?]
#prompt("7.8")[For the 5.1 cm plate use the mean value theorem on the area interval $[24.989,24.991]$. Bound the width error from the nominal value. Compare with the exact maximum obtained from the endpoints.]

*End of Unit 2.* The local linear map introduced for two strips of metal now lets us follow errors through a calculation, differentiate a fitted model and assess whether an inverse measurement is useful.
