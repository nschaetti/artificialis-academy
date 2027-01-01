#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let worked(n,title,question,answer) = block(breakable:false)[
  #example("1."+str(n),title:title,solution:answer)[#question]
]
#let task(n,body) = block(breakable:false)[#activity("1."+str(n))[#body]]
#let picture(file,caption) = block(breakable:false)[
  #align(center,image(file,width:98%))
  #align(center,text(size:9pt,caption))
]
#let sp = math.op("span")
#h1[Linear and affine maps]
A printer charges CHF 1.20 to start a job and CHF 0.35 per page. A ten-page job costs CHF 4.70. Two separate ten-page jobs cost CHF 9.40, yet a single twenty-page job costs only CHF 8.20. Why does doubling the page count fail to double the price when the price graph is a straight line?

#h2[Domains and codomains]
Before deciding whether a rule is linear, identify what goes in and what comes out. A *map* is a function. The notation
$ T: V arrow.r W, quad v arrow.r.bar T(v) $
says that each input $v$ in the *domain* $V$ is assigned exactly one output $T(v)$ in the *codomain* $W$. Read the second arrow as “is sent to”. A vector space can serve as either the domain or the codomain.

#worked(1,"The same shop, two different questions",[
  Describe the inputs and outputs when we vary the page count. Then keep the two orders fixed and vary the tariff.
],[
  For a single job of $n$ pages the price in CHF is $C(n)=1.20+0.35n$. The input is a page count and the output is one price.

  For orders of 10 and 30 pages, a proposed setup fee $f$ and page rate $p$ produce two prices.
  $ P:RR^2 arrow.r RR^2, quad P(f,p)=(f+10p,f+30p). $
  Thus $P(1.20,0.35)=(4.70,11.70)$. Here the input has two components and the page counts are fixed coefficients.
])
#task(1)[Add a third fixed order of 50 pages. Write the new tariff-to-bills map, including its domain and codomain. Which quantities are now allowed to vary?]

Actual page counts are nonnegative integers. They do not form a real vector space. For our algebraic tests we extend $C$ to every real input, and we allow real tariff coordinates in $P$. The shop will use only the physically meaningful values.

#pagebreak()
The *image* of a map is the set of outputs that it actually attains,
$ op("im")(T)={T(v) ∣ v in V}. $
The codomain specifies where outputs are allowed to lie. Some of its elements may never occur.

#picture("image.svg",[A single input $s$ produces the pair $(s,2s)$. The plane is the codomain. The blue line is the image.])

#worked(2,"Two displays driven by one sensor",[
  A sensor drives two displays according to $D:RR arrow.r RR^2$, $D(s)=(s,2s)$. Could the displays show $(3,6)$? Could they show $(3,5)$?
],[
  Taking $s=3$ gives $(3,6)$. To obtain $(3,5)$ the first entry forces $s=3$, but then the second must be 6. In fact every output satisfies $y=2x$. Conversely, every point on this line is reached by choosing $s=x$. This proves the image is the whole line.
])
#task(2)[For $E:RR^2 arrow.r RR^3$ given by $E(x,y)=(x,y,x+y)$, describe the image by an equation. Test $(2,-1,1)$ and $(2,-1,2)$.]

The input does not have to be a coordinate pair. For example, $L:cal(P)_2 arrow.r RR$ defined by $L(p)=p(2)$ takes a polynomial of degree at most two and returns a number. For $p(t)=3-t+t^2$ the result is $3-2+4=5$.

#task(3)[Find two different polynomials in $cal(P)_2$ with output 5 under $L$. Can every real number occur as an output? Explain.]

#pagebreak()
#h2[Two linearity tests]
Let $V$ and $W$ be real vector spaces. A map $T:V arrow.r W$ is *linear* when both of the following hold for every $u,v in V$ and every real scalar $a$.

#align(center,table(columns:(39mm,83mm),inset:7pt,stroke:0.5pt+white,
 fill:(x,y)=>if x==0 {rgb("#225B94")} else {rgb("#EAF2FA")},
 text(fill:white,weight:"bold")[Additivity],[$T(u+v)=T(u)+T(v)$],
 text(fill:white,weight:"bold")[Homogeneity],[$T(a u)=a T(u)$],
))

Additivity lets us combine inputs before or after the map. Homogeneity lets us move a gain from the input to the output. This includes negative gains, zero and fractions. The additions on the two sides of the first identity can occur in different spaces.

#worked(3,"Following a reflection",[
  A mirror in the horizontal axis acts by $R(x,y)=(x,-y)$. Test both identities using $u=(2,1)$, $v=(-1,2)$ and $a=-2$.
],[
  Reflect the sum to get $R(1,3)=(1,-3)$. Reflect the inputs separately and add to get $(2,-1)+(-1,-2)=(1,-3)$. For the second test,
  $ R(-2u)=R(-4,-2)=(-4,2)=-2(2,-1)=-2R(u). $
  Both checks succeed for these particular inputs. A proof still has to cover every input.
])
#picture("reflection.svg",[The upper path adds $u$ and $v$. Its reflection below the axis adds the two reflected steps.])
#task(4)[Repeat the checks for $u=(1,-2)$, $v=(3,1)$ and $a=1/2$. Which coordinate changes sign each time the mirror is applied?]

#pagebreak()
*From numerical checks to a proof*

Write $u=(u_1,u_2)$ and $v=(v_1,v_2)$ without making any assumptions about the entries. This is the step that changes a numerical check into a general argument.

#worked(4,"Proving the reflection is linear",[
  Prove the two identities for arbitrary real inputs and any real $a$.
],[
  Expand the definition of the reflection on a sum.
  $ R(u+v)&=(u_1+v_1,-(u_2+v_2)) \
          &=(u_1,-u_2)+(v_1,-v_2)=R(u)+R(v). $
  Next apply it to a scaled input.
  $ R(a u)=(a u_1,-a u_2)=a(u_1,-u_2)=a R(u). $
  We used only ordinary arithmetic. Both identities hold for every choice of entries, so the reflection is linear.
])
#task(5)[Prove that the anticlockwise quarter-turn $Q(x,y)=(-y,x)$ is linear. Write both checks in coordinates, including the minus sign.]

We can combine the two tests into a single statement. For all real $a,b$ and all $u,v in V$,
$ T(a u+b v)=a T(u)+b T(v). $
To derive it, first apply additivity to the vectors $a u$ and $b v$, then apply homogeneity to each term. Conversely, take $a=b=1$ to recover additivity. Set $b=0$ to recover homogeneity, since the zero multiple of any vector is zero.

#worked(5,"Evaluation is linear",[
  Use the combined test for $L(p)=p(2)$ on $cal(P)_2$.
],[
  For arbitrary polynomials $p,q$ and scalars $a,b$, evaluating the combination at 2 gives
  $ L(a p+b q)=(a p+b q)(2)=a p(2)+b q(2)=a L(p)+b L(q). $
  Even a quadratic input is allowed. The operation being tested is evaluation as a function of the entire polynomial.
])
#task(6)[Is $M(p)=p(1)-p(-1)$ linear on $cal(P)_2$? Prove your answer, then compute $M(2+3t+t^2)$.]

*Which quantity is the input?*

The symbol $p(2)$ can hide a distinction. In Example 1.5 we chose the evaluation point once and varied the polynomial. Another experiment would keep the polynomial fixed and move the evaluation point. The two experiments lead to different maps.

Take $p(t)=t^2$. If the input is the whole polynomial, doubling that input gives $2p$. At the fixed point 2 the output doubles from $p(2)=4$ to $(2p)(2)=8$. If the input is the evaluation point, doubling it from 2 to 4 changes the output from $p(2)=4$ to $p(4)=16$. The second experiment fails homogeneity.

We can also see the first experiment in coordinates. In the basis $(1,t,t^2)$, write $p(t)=c_0+c_1 t+c_2 t^2$. Then
$ L(p)=p(2)=c_0+2c_1+4c_2=mat(1,2,4) vec(c_0,c_1,c_2). $
The row stays fixed while the three coefficients vary. For $3-t+t^2$ the coordinate column is $(3,-1,1)$, giving $3-2+4=5$, the answer we found on the first reading.

This is also the distinction behind the printing example. The bill for one job depends on several quantities. To decide whether the rule is linear, specify which of them the input contains.

#pagebreak()
*Why every matrix gives a linear map*

Take any real $m times n$ matrix $A$ and define $T(x)=A x$. The map takes $n$ entries to $m$ entries. In row $i$, distribute over the input combination.
$ (A(a u+b v))_i
  &= sum_(j=1)^n A_(i,j)(a u_j+b v_j) \
  &= a sum_(j=1)^n A_(i,j)u_j+b sum_(j=1)^n A_(i,j)v_j \
  &= (a A u+b A v)_i. $
Since the entries agree in every row, $T$ passes the combined test. This works for rectangular, square and singular matrices alike.

#worked(6,"An image filter with fewer outputs than inputs",[
  The filter in Unit 1 takes a local average and a contrast.
  $ F(x_1,x_2,x_3)=((x_1+2x_2+x_3)/4,x_3-x_1). $
  Give its matrix. If $F(u)=(50,60)$ and $F(v)=(20,-10)$, find $F(2u-v)$ without reconstructing the patches.
],[
  Place the weights for each output in a row.
  $ A=mat(1/4,1/2,1/4;-1,0,1). $
  The product $A x$ gives exactly $F(x)$, so the matrix argument proves linearity. Hence
  $ F(2u-v)=2(50,60)-(20,-10)=(80,130). $
  A signed contrast of 130 is valid for this algebraic calculation on real triples. A device with a restricted brightness range may need a further operation.
])
#task(7)[Let $h=(1,-1,1)$. Calculate $F(h)$, then determine $F(x+7h)$ for an arbitrary patch $x$. Does losing the ability to distinguish these inputs prevent the map from being linear?]

The matrix can lose information and still preserve every linear combination. We will study that loss systematically in Section 4. In Section 2 we will prove the converse construction for maps between real coordinate spaces.

#pagebreak()
#h2[Zero and counterexamples]
A fast way to rule out linearity is to look at the origin. If $T$ is linear, choose any input $u$ and use homogeneity with scalar zero.
$ T(0_V)=T(0u)=0T(u)=0_W. $
Notice that $0_V$ and $0_W$ can be different objects. For evaluation on polynomials, the first is the zero polynomial and the second is the real number zero.

#worked(7,"Rejecting the fixed charge",[
  Test $C:RR arrow.r RR$, $C(n)=1.20+0.35n$, first at zero and then by additivity.
],[
  We have $C(0)=1.20$, which already disproves linearity. For the second check,
  $ C(10+10)=8.20, quad C(10)+C(10)=9.40. $
  One calculation pays the setup fee once and the other pays it twice. Their difference equals the fixed charge.
])
#task(8)[Test the tariff-to-bills map $P$ of Example 1.1 at zero. Prove that $P$ is linear using its matrix. Why does this agree with the failure of linearity for $C$?]

#picture("graphs.svg",[Three graphs on the same scale. Look first at the value at zero, then at the effect of doubling an input.])

The zero test gives a necessary condition. Is it sufficient? The third graph goes through the origin. Consider what happens when the input moves from 1 to 2.

#pagebreak()
#worked(8,"Passing the zero test and failing linearity",[
  A student claims that $S(t)=t^2$ is linear because $S(0)=0$. Give a counterexample for each of the two identities.
],[
  For additivity take $u=v=1$. Then $S(1+1)=4$, whereas $S(1)+S(1)=2$. For homogeneity take $u=1$ and $a=3$. We obtain $S(3)=9$ but $3S(1)=3$. Either failure alone settles the question.
])
#task(9)[The map $N(t)=abs(t)$ sends zero to zero and satisfies $N(2t)=2N(t)$. Use a negative scalar to disprove homogeneity. Then give a pair of inputs that disproves additivity.]

*Why checking a few directions is risky*

Suppose a device accepts two inputs. On either coordinate axis, its output agrees perfectly with the linear rule $L(x,y)=x+y$. Could the behaviour away from those axes be different?

#worked(9,"A hidden interaction",[
  Compare $H(x,y)=x+y+x y$ with $L$. Find a failure of additivity using the two standard basis vectors.
],[
  On the first axis $H(x,0)=x$ and on the second $H(0,y)=y$. In particular $H(e_1)=H(e_2)=1$. But the interaction term becomes visible when both inputs are present.
  $ H(e_1+e_2)=H(1,1)=3 != 2=H(e_1)+H(e_2). $
  The two rules agree at the origin and along both complete axes. They still disagree at $(1,1)$.
])
#task(10)[Find a map on $RR^2$ that is zero on both axes but equals 6 at $(2,3)$. Use that fact to show that your map is nonlinear.]

One failed identity proves that a rule is nonlinear. If you believe a rule is linear, prove the identities for arbitrary inputs or show that a fixed matrix implements it. We will need this distinction when we recover a transformation from its values on a basis.

#pagebreak()
#h2[Translations and bias]
A camera program records image points relative to an origin in the image plane. First it rotates the coordinates through a quarter-turn about the origin. Then it moves the result two units right and one unit up. We work with real coordinates before any rounding or cropping.

#picture("camera.svg",[The orange point tracks the original origin. The blue triangle turns first and then moves as a whole.])

A *translation* adds a fixed vector $b$. An *affine map* has the form
$ T(x)=L(x)+b, $
where $L:V arrow.r W$ is linear and $b in W$. The vector $b$ is the offset. For a matrix map we write $T(x)=A x+b$. Every linear map is affine with zero offset.

#worked(10,"Locating the displaced origin",[
  Write the camera rule as an affine map. Track $(3,1)$ and the origin. Is the map linear?
],[
  The rotation gives $Q(x,y)=(-y,x)$, so
  $ T(x,y)=(-y+2,x+1)=mat(0,-1;1,0)vec(x,y)+vec(2,1). $
  We obtain $T(3,1)=(1,4)$ and $T(0,0)=(2,1)$. The nonzero image of the origin rules out linearity.
])
#task(11)[A second program moves every point by $(-3,2)$ without rotating it. Identify the linear part and the offset. Test additivity using $u=(1,0)$ and $v=(0,1)$.]

The offset of an affine map is uniquely determined. Since $L(0)=0$, we have $T(0)=b$. Subtracting this value recovers the only possible linear part, $L(x)=T(x)-T(0)$. This gives a test for an unfamiliar rule. Subtract its value at zero and test the remaining map for linearity.

#pagebreak()
*Tracking changes instead of positions*

Let $x$ be a point and $h$ a displacement. For an affine map the change in output is
$ T(x+h)-T(x)&=L(x+h)+b-L(x)-b \
             &=L(x)+L(h)-L(x)=L(h). $
Both the offset and the starting point disappear. This is an exact identity for every displacement.

#worked(11,"Following a camera error",[
  The measured point $(3,1)$ should have been $(4,-1)$. Find the correction to the output of the camera rule in Example 1.10. Verify it directly.
],[
  The change in the input is $h=(1,-2)$. The rotation sends it to $Q(h)=(2,1)$. The old output was $(1,4)$, so the corrected one should be $(3,5)$. Indeed, $T(4,-1)=(1+2,4+1)=(3,5)$.

  Applying the full rule to the displacement would give $T(h)=(4,2)$. This would count the translation again.
])
#task(12)[Use the same correction $h=(1,-2)$ at the point $(-2,3)$. Compute the old and new outputs directly. Repeat after replacing the translation by $(20,-8)$. What stays fixed?]

#worked(12,"The gain and the bias of a neuron",[
  Before applying an activation function, a neuron produces a score $z(x)=2x_1-x_2+3x_3+5$. Find the score at $x=(1,4,2)$ and the change caused by $h=(2,1,-1)$.
],[
  The score is $2-4+6+5=9$. The weights give the linear part, and the *bias* is the fixed scalar 5. The change is $2(2)-1+3(-1)=0$. Indeed $x+h=(3,5,1)$ gives $6-5+3+5=9$.
])
#task(13)[Choose a change involving only the first two inputs that raises the score by 4. Would the same change work if the bias were $-7$? Verify both scores.]

#pagebreak()
*Which combinations survive a translation?*

Unit 1 introduced mixtures with weights that add to one. For real $a$ and $b$ with $a+b=1$ and an affine map $T(x)=L(x)+c$,
$ a T(u)+b T(v)&=a L(u)+b L(v)+(a+b)c \
              &=L(a u+b v)+c=T(a u+b v). $
The total weight makes the offset appear exactly once. Setting both weights to $1/2$ shows that affine maps carry midpoints to midpoints.

#worked(13,"A midpoint and an ordinary sum",[
  Let $T(x,y)=(-y+2,x+1)$ as before. Compare the images of the midpoint and the sum of $u=(0,0)$ and $v=(4,2)$.
],[
  The endpoints become $(2,1)$ and $(0,5)$. Their midpoint is $(1,3)$. The original midpoint $(2,1)$ maps to $(1,3)$, as predicted.

  The sum of the transformed endpoints is $(2,6)$. The original sum $(4,2)$ maps to $(0,5)$. The difference is exactly the offset $(2,1)$ because the two weights for addition sum to 2.
])
#task(14)[For the same two points, take weights $-1$ and 2. Compute $T(-u+2v)$ and $-T(u)+2T(v)$. Does the identity require both weights to be positive?]

The change formula can also disprove affinity. For squaring, a step of 1 produces $(x+1)^2-x^2=2x+1$. At $x=0$ this change is 1, while at $x=2$ it is 5. No fixed linear part can account for both. Thus squaring is neither linear nor affine.

#task(15)[A device clips negative values to zero using $g(t)=max(0,t)$. Compare a step of 1 starting at $-2$ with a step of 1 starting at 2. Decide whether the clipped output is affine.]

#pagebreak()
#h2(numbered:false,outlined:false)[Summary]
- State the domain, the codomain and the rule. The image consists of all outputs reached by the rule.
- A linear map preserves addition and real scalar multiplication. Equivalently, it preserves every linear combination.
- Every linear map sends zero to zero. Squaring shows why this check alone cannot prove linearity.
- An affine map has a linear part and an offset. Compute the offset as $T(0)$ and test the remaining rule $T(x)-T(0)$.
- For $T(x)=A x+b$, points follow the full rule, while displacements follow $h arrow.r.bar A h$. Affine combinations retain the offset once.

#h2(numbered:false)[Exercises]
#prompt("1.1")[A station takes three real readings and reports the first minus the second, followed by the mean of all three. Write the map with its domain and codomain. Find its matrix and the output for $(5,2,8)$. Can any pair of real numbers occur?]
#prompt("1.2")[A map $T:RR^2 arrow.r RR^2$ is known to be linear. You know $T(u)=(3,-1)$ and $T(v)=(2,4)$. Compute $T(2u-3v)$ and $T((u+v)/2)$. Which answer would still follow if all you knew was that $T$ was affine?]
#prompt("1.3")[Prove that $T(x,y,z)=(2x-y,y+3z)$ is linear by checking both identities directly. Give its matrix as an independent check.]
#prompt("1.4")[Classify each map of the real plane as linear, affine with a nonzero offset, or neither. Prove each positive claim. For every failure of linearity, give an explicit failed identity.
  + $R(x,y)=(y,x)$.
  + $S(x,y)=(x+1,y-2)$.
  + $Q(x,y)=(x^2,y)$.
]
#prompt("1.5")[On $cal(P)_2$, consider $E(p)=(p(0),p(1))$ and $F(p)=p(0)p(1)$. State suitable codomains. Which maps are linear? Use the constant polynomial 1 to test the second rule.]

#pagebreak()
#prompt("1.6")[A student checks $T(0)=0$, $T(1)=3$ and $T(2)=6$ and concludes that $T:RR arrow.r RR$ is linear. Give a linear rule consistent with the observations. Construct a different polynomial rule matching all three values but failing linearity at 3.]
#prompt("1.7")[Let $A=mat(1,2,-1;0,3,1)$, $b=(4,-2)$ and $T(x)=A x+b$. Compute $T(1,0,2)$ and $T(2,-1,3)$. Predict their difference before subtracting. Explain why the same $b$ cannot be added to the input.]
#prompt("1.8")[An image point is rotated anticlockwise by $90 degree$ about the point $c=(2,1)$. Subtract $c$, apply the quarter-turn about zero, then add $c$ back. Derive a formula, classify the map, and check that the centre stays fixed.]
#prompt("1.9")[Find the unique candidate for the linear part of $T(x,y)=(2x-y+4,x y-3)$ by subtracting the offset. Show by a counterexample that the candidate is not linear. What does this establish about $T$?]
#prompt("1.10")[For all real $s$ set $m=(1-s)u+s v$. Prove that every affine map satisfies $T(m)=(1-s)T(u)+s T(v)$. Where is $m$ relative to the segment from $u$ to $v$ when $s=3/2$ and $u != v$?]
#prompt("1.11")[A neuron computes $z(x)=2x_1-x_2+1$ and then $a(x)=max(0,z(x))$. At $x=(0,0)$ and $y=(0,4)$ compare the effects of the same change $h=(1,0)$ on both $z$ and $a$. Explain why the activation changes the classification.]
#prompt("1.12")[Suppose $T:V arrow.r W$ and a known linear map $L:V arrow.r W$ satisfy $T(x+h)-T(x)=L(h)$ for every $x,h in V$. Show that $T$ is affine. Is the condition $T(0)=0$ then enough to conclude that $T$ is linear? Explain why this does not contradict Example 1.8.]

#h2(numbered:false,outlined:false)[Looking ahead]
For a linear map, knowing the images of just a few carefully chosen vectors can determine every output. In Section 2 we will find out how to choose those vectors and build the matrix one column at a time.
