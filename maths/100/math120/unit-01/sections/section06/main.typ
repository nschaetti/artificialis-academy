#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let worked(n,title,question,answer) = block(breakable:false)[
  #example("6."+str(n),title:title,solution:answer)[#question]
]
#let task(n,body) = block(breakable:false)[#activity("6."+str(n))[#body]]
#let picture(file,caption) = block(breakable:false)[
  #align(center,image(file,width:98%))
  #align(center,text(size:9pt,caption))
]
#let sp = math.op("span")
#h1[Vector spaces, subspaces and span]
Two image patches, $(20,50,80)$ and $(30,40,90)$, give the same average and contrast in Section 3. How many other patches could have produced those readings? What do all the changes that escape detection have in common?

By the end of this section we will describe the whole collection in one line. Along the way we will see why a polynomial, a signal and a matrix can each be treated as a vector.

#h2[Vector space axioms]
A sensor records four deviations from a baseline, at four fixed times. A reading below the baseline is negative. Two sources contribute signals $u=(1,2,-1,0)$ and $v=(1,-1,1,-1)$. Assume the contributions add at each instant.

#picture("signals.svg",[At each time, double the height in the first panel and subtract the height in the second.])

#worked(1,"Combining sampled signals",[
  The gain on the first source is 2. The second source is subtracted. Compute the recorded signal and interpret its third sample.
],[
  $ 2u-v=(2,4,-2,0)-(1,-1,1,-1)=(1,5,-3,1). $
  At the third instant the doubled first signal contributes $-2$. Subtracting a positive 1 moves the result one unit further below the baseline. The output is again a list of four real samples.
])
#task(1)[Use the same sources with gains 1 and 2, this time adding the contributions. Compute all four samples. Which sample vanishes and why?]

#pagebreak()
The calculation used only addition and multiplication by real numbers. To discover how much of our earlier work survives for other objects, we need to state the rules governing these two operations.

A *real vector space* consists of a set $V$ together with addition and multiplication by real scalars. For $u,v in V$ and $a in RR$, both $u+v$ and $a v$ must be defined and belong to $V$. This requirement is called *closure*. The following laws must also hold for all $u,v,w in V$ and $a,b in RR$.

#align(center,table(columns:(56mm,74mm),inset:5pt,stroke:0.5pt+white,
 fill:(x,y)=>if y==0 {rgb("#225B94")} else if calc.odd(y) {rgb("#EAF2FA")} else {rgb("#F5F8FC")},
 text(fill:white,weight:"bold")[Law],text(fill:white,weight:"bold")[What it says],
 [Addition commutes],[$u+v=v+u$],
 [Addition associates],[$(u+v)+w=u+(v+w)$],
 [Zero vector],[There is a $0_V$ with $v+0_V=v$.],
 [Additive inverse],[Each $v$ has a $-v$ with $v+(-v)=0_V$.],
 [Scaling a sum of vectors],[$a(u+v)=a u+a v$],
 [Adding scalar factors],[$(a+b)v=a v+b v$],
 [Successive scalings],[$a(b v)=(a b)v$],
 [Unit scalar],[$1v=v$],
))

The scalar zero is a real number. The zero vector depends on the space. In the signal example it is $(0,0,0,0)$. We often write 0 for both when the context makes the meaning clear.

#worked(2,"Checking a law for every signal",[
  How do we know $a(u+v)=a u+a v$ for every pair of four-sample signals?
],[
  At any sample $i$, the left side gives $a(u_i+v_i)$. Ordinary real arithmetic gives $a u_i+a v_i$, the entry of the right side at the same position. This works at every position, so the signals agree. The remaining arithmetic laws can be checked in the same way.
])
#task(2)[Prove $(a+b)v=a v+b v$ by comparing the entries of both sides. Give the additive inverse of the signal $u$ in Example 6.1.]

#pagebreak()
*What does a polynomial have in common with a signal?*

Write $cal(P)_2$ for all real polynomials of degree at most two, including the zero polynomial. Each member has a unique expression $a+b t+c t^2$. A missing term has coefficient zero. We add polynomials and multiply by scalars using the usual rules.

#worked(3,"Changing the objects and keeping the arithmetic",[
  Let $p(t)=1+2t-t^2$ and $q(t)=-2+t^2$. Compute $2p+q$ and explain why $cal(P)_2$ is a vector space.
],[
  $ 2p(t)+q(t)=2+4t-2t^2-2+t^2=4t-t^2. $
  The coefficient lists give exactly the same calculation.
  $ 2(1,2,-1)+(-2,0,1)=(0,4,-1). $
  In general the sum and scalar multiple of coefficient triples are again triples. Hence both operations stay inside $cal(P)_2$. The eight laws follow coefficient by coefficient from the real number laws. The zero is the polynomial that is zero at every $t$. Negating every coefficient gives the additive inverse.
])
#task(3)[Write $r(t)=5-3t^2$ and $s(t)=t+3t^2$ as coefficient triples in ascending powers. Compute $r+s$. Why must the phrase “at most” appear in the definition of $cal(P)_2$?]

Another example is $RR^(2 times 3)$, the space of real two-by-three matrices. Add matching entries and multiply every entry by a scalar. The zero matrix has six zero entries. Each vector space law holds at every position. We do not need to multiply two such matrices together. In fact their shapes prevent that product.

*One consequence of the laws.* For any vector $v$, use the rule for adding scalar factors.
$ 0v=(0+0)v=0v+0v. $
Add the additive inverse of $0v$ to both sides. The left becomes $0_V$ and the right becomes $0v$. We have proved $0v=0_V$ without specifying what a vector looks like.

#pagebreak()
#h2[Closure and zero]
We often start from a space whose laws we already know and impose a new condition. Which conditions leave a vector space?

A *subspace* of $V$ is a subset $W$ that is itself a vector space under the operations of $V$. To test a proposed subspace, check three things.

+ The zero vector of $V$ belongs to $W$.
+ Whenever $u,v in W$, their sum belongs to $W$.
+ Whenever $u in W$ and $a in RR$, the vector $a u$ belongs to $W$.

Why are these checks enough? The addition and scaling laws already hold in $V$, so they continue to hold on the subset. Multiplication by $-1$ supplies the additive inverse. The zero check also rules out the empty set.

#worked(4,"Signals with no average offset",[
  Let $W$ contain all triples $(x,y,z)$ whose entries sum to zero. Is $W$ a subspace of $RR^3$?
],[
  The zero triple qualifies. Take any $u,v in W$. Their sums of entries are both zero. Therefore
  $ (u_1+v_1)+(u_2+v_2)+(u_3+v_3)
    = (u_1+u_2+u_3)+(v_1+v_2+v_3)=0. $
  For any real $a$, the sum of the entries of $a u$ is $a(u_1+u_2+u_3)=0$. Both operations preserve the defining condition. The triples therefore form a subspace.
])
#task(4)[Test the collection of four-sample signals with equal first and last entries. Give two examples first. Then give a proof for arbitrary signals and arbitrary real scalars.]

A shorter version of the test combines the last two steps. Once $0_V in W$, prove that $a u+b v in W$ for arbitrary $u,v in W$ and $a,b in RR$. Taking $a=b=1$ gives addition and setting $b=0$ gives scaling. Conversely, the two separate closure rules permit every such combination.

#pagebreak()
*When a single counterexample settles the question*

Testing a handful of vectors can uncover a failure. A successful test of a handful cannot establish a universal statement. Here are three sets in the plane. In each panel the axes have the same scale.

#picture("closure.svg",[Left, a complete line through zero. Centre, a ray. Right, the union of two axes.])

#worked(5,"Three sets containing zero",[
  Decide which of the pictured sets are subspaces of $RR^2$.
],[
  The first set consists of $(t,t)$ for every real $t$. A combination of $(s,s)$ and $(t,t)$ is $(a s+b t,a s+b t)$, still on the line.

  In the second set $t >= 0$. It contains $(1,1)$ but multiplication by $-1$ gives $(-1,-1)$ outside the ray.

  The third set contains $(1,0)$ and $(0,1)$. Their sum is $(1,1)$, on neither axis. Only the first set passes all three tests.
])
#task(5)[For each set below, give a proof or a counterexample.
  + All pairs with both entries nonnegative.
  + All pairs satisfying $y=x^2$.
  + All pairs satisfying $2x-y=0$.
]

#pagebreak()
*Reading the condition before starting the proof*

A requirement can mention one input value without specifying the whole polynomial. For instance, $p(1)=0$ means that the graph passes through $(1,0)$. It leaves room for many different shapes. The question is whether a combination of two such graphs still passes through that point.

#worked(6,"A condition on a whole polynomial",[
  Does $p(1)=0$ select a subspace of $cal(P)_2$?
],[
  The zero polynomial vanishes at 1. If $p(1)=q(1)=0$, then $(a p+b q)(1)=a p(1)+b q(1)=0$. The combined test proves the claim. For example $t-1$ and $t^2-1$ both qualify.
])
#task(6)[Replace the condition by $p(1)=2$. Which check fails immediately? Now test $p(1)=p(-1)$.]

*Checking the same condition with coefficients*

Write $p(t)=a+b t+c t^2$. Substituting 1 gives $a+b+c=0$. This is precisely the zero-sum condition from Example 6.4, now applied to coefficients instead of three consecutive samples.

There is an important distinction between a list of coefficients and a list of values. For $p(t)=t^2-1$ the coefficients are $(-1,0,1)$. Its values at $-1,0,1$ are $(0,-1,0)$. Both lists describe the same polynomial when their conventions are known. Add the three coefficients to obtain $p(1)$. In the list of sample values, read the final entry directly.

To recover the coefficients from values at these three points, write
$ p(-1)=a-b+c, quad p(0)=a, quad p(1)=a+b+c. $
The middle observation gives $a$. Subtracting the first from the last gives $2b$. Adding them gives $2a+2c$. For the readings $(0,-1,0)$ these steps yield $a=-1$, $b=0$ and $c=1$, as expected.

#pagebreak()
#h2[Span and homogeneous systems]
A sound designer has two stored three-sample signals
$ u=(1,0,1), quad v=(0,1,1). $
The controls allow arbitrary real gains, including negative values. Which signals can the designer create by mixing the recordings?

The *span* of vectors $v_1,dots.c,v_k$ is the set of all their linear combinations,
$ sp(v_1,dots.c,v_k)=
  {a_1 v_1+dots.c+a_k v_k ∣ a_1,dots.c,a_k in RR}. $
The vertical bar here means “where”. Keep the vectors fixed and allow the coefficients to vary. A single choice of coefficients produces a single vector. The span collects all possible outputs.

#worked(7,"Can the mixer reproduce a target?",[
  Decide whether $(2,-1,1)$ and $(2,-1,4)$ belong to $sp(u,v)$.
],[
  A general mixture is
  $ a u+b v=(a,b,a+b). $
  The first two entries force $a=2$ and $b=-1$ for either target. The last entry must be $2-1=1$. The first target is $2u-v$. No choice of gains gives the second target.

  More generally, the span consists precisely of all triples with $z=x+y$. Every mixture satisfies that equation. Conversely, any triple satisfying it equals $x u+y v$.
])
#task(7)[Find gains for $(3,4,7)$. Can you make $(0,0,1)$? Explain whether adding a third recording $w=(1,1,2)$ would make that target reachable.]

For many recordings it is convenient to put the signals in the columns of a matrix $A$. Then a target $b$ lies in their span exactly when $A x=b$ has a solution. Section 4 gives a practical test even when it is difficult to see the pattern by eye.

#pagebreak()
*Why a span is a subspace*

The zero vector belongs to every span by choosing all coefficients zero. Suppose $p$ and $q$ are mixtures of the same $k$ vectors, with coefficients $s_i$ and $t_i$. For real $a,b$,
$ a p+b q
  =a sum_(i=1)^k s_i v_i+b sum_(i=1)^k t_i v_i
  =sum_(i=1)^k (a s_i+b t_i)v_i. $
The last expression is another mixture of the same vectors. This proves closure.

The span is also the *smallest subspace* containing the given vectors. It contains each $v_i$ by setting its coefficient to 1 and the others to zero. Any subspace containing them must contain every mixture by repeated addition and scaling. Thus every such subspace contains their span.

#worked(8,"Generating a collection of polynomials",[
  Which members of $cal(P)_2$ can we produce from $p(t)=1+t$ and $q(t)=t+t^2$? Test $2+5t+3t^2$ and $1+t^2$.
],[
  Collect the coefficients of a general combination.
  $ a(1+t)+b(t+t^2)=a+(a+b)t+b t^2. $
  The middle coefficient must be the sum of the other two. For the first target, take $a=2$, $b=3$. For the second, $a=b=1$ would force a middle coefficient of 2 instead of 0. Thus only the first target belongs.
])
#task(8)[Show that every polynomial in this span vanishes at $t=-1$. Prove the converse by starting with $r(t)=c+d t+e t^2$ and using $r(-1)=0$.]

This example describes the same collection in two ways. Generators tell us how to build its members. An equation tells us how to recognise them. In a homogeneous linear system, elimination converts equations into generators.

#pagebreak()
*Changes that the camera cannot see*

Recall the filter matrix $F$ from Section 3. Its outputs are a weighted average and a contrast. A change $h$ leaves the scores of $x$ unchanged precisely when $F(x+h)=F x$, or equivalently $F h=0$.

The set of inputs sent to zero by a matrix $A$ is called its *null space*, written $op("Null")(A)$. It is a subspace of the input space. Indeed $A 0=0$ and, whenever $A u=A v=0$,
$ A(a u+b v)=a A u+b A v=0. $

#worked(9,"Finding generators by elimination",[
  Describe every change invisible to
  $ F=mat(1/4,1/2,1/4;-1,0,1). $
],[
  Multiply the first equation by 4. For $h=(r,s,t)$ the equations become
  $ r+2s+t=0, quad -r+t=0. $
  The second forces $r=t$. Substitution into the first gives $2t+2s=0$, hence $s=-t$. Consequently
  $ h=t(1,-1,1), quad op("Null")(F)=sp((1,-1,1)). $
  We have found every possible invisible change. Direct multiplication gives $1/4-1/2+1/4=0$ and $-1+1=0$ for the generator itself.
])
#task(9)[A different camera reports $x_1+x_2$ and $x_2+x_3$. Write its matrix, solve the homogeneous system and compare its null space with that of $F$. Do the cameras have to give the same readings?]

A second space associated with a matrix is its *column space*. It is the span of the columns, hence the set of achievable outputs. The null space of the two-by-three matrix $F$ lives in $RR^3$. Its column space lives in $RR^2$. Keeping these two spaces separate prevents a common error when a matrix is rectangular.

#pagebreak()
#h2[Translated sets]
Now suppose we know the scores, rather than just the changes we cannot detect. The camera reports $(50,60)$. One compatible patch is $x_0=(20,50,80)$. If we add any invisible change, the scores remain fixed. Conversely, subtracting $x_0$ from any compatible patch gives an invisible change.

#worked(10,"Every patch with the same readings",[
  List all real patches with these readings. Then restrict each brightness to the interval $[0,100]$.
],[
  The full set is
  $ x=x_0+t(1,-1,1)=(20+t,50-t,80+t). $
  This is a straight line through $x_0$. It misses the origin because the zero patch gives scores $(0,0)$. Each brightness restriction gives bounds on $t$.
  $ 0 <= 20+t <= 100 &quad arrow.r.double quad -20 <= t <= 80, \
    0 <= 50-t <= 100 &quad arrow.r.double quad -50 <= t <= 50, \
    0 <= 80+t <= 100 &quad arrow.r.double quad -80 <= t <= 20. $
  Intersecting the intervals gives $-20 <= t <= 20$. The physical range cuts the line down to a segment.
])
#picture("patches.svg",[All three patches give the same two readings. The numbers under the pixels show their brightnesses.])
#task(10)[Find both endpoint patches and verify their scores. Which endpoint has a zero entry? If the camera stores integer brightnesses only, how many compatible patches remain?]

For a subspace $W$ and a fixed vector $x_0$, the set
$ x_0+W={x_0+w ∣ w in W} $
is a *translate* of $W$, also called an *affine subspace*. Every consistent system $A x=b$ has solution set $x_0+op("Null")(A)$. The choice of $x_0$ can change the starting point of the description without changing the set. If $b != 0$, the origin fails the equation and this solution set cannot be a vector subspace.

#pagebreak()
*What a fixed mass changes*

A mixture consists of $x$ grams of one powder and $y$ grams of another. Every batch must weigh 100 g. Compare the equation $x+y=100$ with the condition on changes, $h_1+h_2=0$.

#picture("mixture.svg",[The blue line shows allowable changes. The parallel orange line shows a fixed total. Its thick segment gives nonnegative recipes.])

#worked(11,"Recipes and changes of recipe",[
  Starting from $(40,60)$, describe the whole fixed-total line and the feasible recipes. Can two recipes be added without changing the total?
],[
  Increasing the first amount by $t$ requires decreasing the other by $t$. Thus
  $ (x,y)=(40,60)+t(1,-1). $
  Nonnegative amounts require $-40 <= t <= 60$. Adding two recipes gives a total of 200 g, outside the original set. Adding two changes still gives a change of total zero.
])
#task(11)[Combine $(40,60)$ and $(70,30)$ with weights $1/3$ and $2/3$. Check the total. Which condition on two real weights keeps the total at 100? Give an example where that condition holds but one amount is negative.]

An *affine combination* has weights summing to one. If those weights are also nonnegative, we call it a *convex combination*. A convex combination of feasible recipes remains feasible because no component can become negative. An arbitrary linear combination gives no such guarantee.

#pagebreak()
#h2[Sums and direct sums]
Suppose two devices can generate signals in subspaces $U$ and $W$ of the same vector space $V$. If their outputs are added, the range of possible results is the *sum*
$ U+W={u+w ∣ u in U, w in W}. $
The *intersection* $U ∩ W$ consists of vectors belonging to both spaces. Both the sum and intersection are subspaces. To see this for the sum, note $0=0+0$ and group the contributions by device.
$ a(u_1+w_1)+b(u_2+w_2)
    =(a u_1+b u_2)+(a w_1+b w_2). $
The first parenthesis belongs to $U$ and the second to $W$. For the intersection, combinations stay in both spaces because each one is closed.

#worked(12,"When two sources share a direction",[
  In $RR^3$ take $U={(a,b,0) ∣ a,b in RR}$ and $W={(0,c,d) ∣ c,d in RR}$. Find their sum and intersection. Can we recover the two contributions to $(2,5,3)$?
],[
  Every triple $(x,y,z)$ is $(x,y,0)+(0,0,z)$, so $U+W=RR^3$. To belong to both spaces the first and third coordinates must be zero. Hence $U ∩ W=sp((0,1,0))$.

  The second component can come from either source. For example,
  $ (2,5,3)&=(2,5,0)+(0,0,3) \
            &=(2,1,0)+(0,4,3). $
  The sum determines the total signal but cannot identify the individual contributions.
])
#task(12)[Give all decompositions of $(2,5,3)$ into one member of $U$ and one of $W$. Does $(2,5,3)$ itself belong to their union? Explain the difference between the union and the sum.]

#pagebreak()
We write $U ⊕ W$ for a *direct sum* when every vector of $U+W$ has exactly one decomposition into a member of each space. The decisive test is
$ U ∩ W={0}. $

*Proof.* Suppose $u_1+w_1=u_2+w_2$. Rearranging gives
$ u_1-u_2=w_2-w_1. $
The left side belongs to $U$ and the right side to $W$. If their only common vector is zero, then $u_1=u_2$ and $w_1=w_2$. Conversely, a nonzero shared vector $h$ gives the two different decompositions $0=0+0=h+(-h)$. This proves both directions.

#worked(13,"Separating a baseline from a fluctuation",[
  Let $U$ contain constant triples $(c,c,c)$ and let $W$ contain triples whose entries sum to zero. Show that $RR^3=U ⊕ W$. Split the reading $(3,8,4)$.
],[
  For any triple $x$, take $c=(x_1+x_2+x_3)/3$. The entries of $x-(c,c,c)$ sum to zero. This constructs a decomposition for every triple. A constant triple with zero sum has $3c=0$, so the intersection is just zero. The decomposition is therefore unique.
  $ (3,8,4)=(5,5,5)+(-2,3,-1). $
])
#picture("baseline.svg",[A constant signal and a zero-sum fluctuation reconstruct the observed samples.])
#task(13)[Split $(7,1,1)$ into its constant and zero-sum parts. If every reading increases by 4, which part changes? Give a reason that works for any triple.]

#pagebreak()
*Even and odd parts of a polynomial*

A polynomial $e$ is *even* if $e(-t)=e(t)$ for every real $t$. A polynomial $o$ is *odd* if $o(-t)=-o(t)$. For instance, constants and $t^2$ are even, while $t$ and $t^3$ are odd. We now use $cal(P)_3$, allowing terms up to degree three.

#worked(14,"Splitting a polynomial without guessing",[
  Separate $p(t)=2-3t+4t^2+t^3$ into even and odd parts. Why is this split unique?
],[
  Replacing $t$ by $-t$ gives $p(-t)=2+3t+4t^2-t^3$. Adding cancels odd powers, while subtracting cancels even powers. Divide by 2 in each case.
  $ e(t)&=(p(t)+p(-t))/2=2+4t^2, \
    o(t)&=(p(t)-p(-t))/2=-3t+t^3. $
  Adding these two parts returns $p$. The formulas work for every real polynomial. Substitution of $-t$ keeps $e$ unchanged and reverses the sign of $o$.

  Each collection is a subspace. For example, if $e_1,e_2$ are even, then $a e_1(-t)+b e_2(-t)=a e_1(t)+b e_2(t)$. The zero polynomial is even. The odd case follows by taking out the common minus sign.

  A polynomial belonging to both satisfies $p(t)=-p(t)$ for every $t$. Hence $2p(t)=0$ and $p$ is identically zero. The intersection test proves uniqueness.
])
#task(14)[Apply both formulas to $q(t)=3t^3-2t^2+5t-7$. Check at $t=2$ and $t=-2$. Then write the even and odd subspaces of $cal(P)_3$ as spans.]

We have used the same argument twice. For the signal, averaging isolates a constant baseline. For the polynomial, averaging opposite inputs isolates the even part. In both cases subtracting the result leaves the complementary part.

#pagebreak()
#h2(numbered:false,outlined:false)[Summary]
- A real vector space has addition and scalar multiplication satisfying the vector space laws. Its vectors can be signals, polynomials or matrices.
- A subset is a subspace if it contains zero and is closed under addition and real scaling.
- A span contains all linear combinations of its generators. To check membership, solve for the coefficients.
- The null space contains invisible changes. The column space contains attainable outputs.
- A consistent system has solution set $x_0+op("Null")(A)$. Physical bounds can restrict this set further.
- The sum of two subspaces is direct exactly when they share only the zero vector. To prove $V=U ⊕ W$, show both that every vector splits and that the split is unique.

#h2(numbered:false)[Exercises]
#prompt("6.1")[In $cal(P)_2$ let $p(t)=2-t+3t^2$ and $q(t)=1+2t-t^2$. Compute $p-2q$ using coefficients. Verify your answer at $t=-1$. Identify the zero vector and the additive inverse of $p$.]
#prompt("6.2")[Use only the vector space laws to prove $a 0_V=0_V$ for every real $a$. Then use $0v=0_V$ to prove that $(-1)v$ is the additive inverse of $v$.]
#prompt("6.3")[Decide whether each set is a real subspace of $RR^2$. Justify every decision.
  + All $(x,y)$ with $3x+y=0$.
  + All $(x,y)$ with $x y=0$.
  + All $(x,y)$ with both entries integers.
  + The single vector $(0,0)$, regarded as a one-element set.
]
#prompt("6.4")[Show that the symmetric real two-by-two matrices, those satisfying $A^top=A$, form a subspace. Write every member as a linear combination of three fixed matrices.]

#pagebreak()
#prompt("6.5")[For $u=(1,1,0)$ and $v=(0,1,1)$ find an equation characterising $sp(u,v)$. Test $(3,1,-2)$ and $(2,4,1)$. Prove that adding $u-v$ to the list of generators leaves the span unchanged.]
#prompt("6.6")[For $A=mat(1,2,1;2,4,2)$, describe the null space and the column space as spans. Determine whether $(3,6)$ and $(3,5)$ are attainable. For each attainable output, find every input.]
#prompt("6.7")[A sensor sample is $(a,b,c,d)$. Its two readings are $a+b$ and $c+d$. Find generators for the invisible changes. Give a particular sample with readings $(5,7)$ and describe the full set of compatible samples.]
#prompt("6.8")[A 60 g mixture uses three ingredients. Starting at $(10,20,30)$, give all mass-preserving changes as a span. Write the inequalities making the resulting recipe feasible. Find a feasible change that removes all of the first ingredient.]
#prompt("6.9")[Let $W$ be a subspace of $V$. Prove that $x_0+W$ is a vector subspace if and only if $x_0 in W$. When does $x_0+W=y_0+W$?]
#prompt("6.10")[In $RR^2$ take $U=sp((1,1))$ and $W=sp((1,-1))$. Prove that their sum is all of $RR^2$ and that it is direct. Split $(7,1)$ and check your answer.]
#prompt("6.11")[In $RR^3$ take $U=sp((1,0,0))$ and $W=sp((0,1,0))$. Show that the sum is direct but does not fill $RR^3$. Give a subspace that can supply the missing component uniquely.]
#prompt("6.12")[In $cal(P)_4$ split $p(t)=2t^4-t^3+3t^2+4t-5$ into its even and odd parts. Give spanning sets for the two subspaces. Prove that every member of $cal(P)_4$ has exactly one such decomposition.]

#h2(numbered:false,outlined:false)[Looking ahead]
The signals $u,v$ in Example 6.7 already produce $u+v$. Listing that third recording gives another way to mix the same signals. Section 7 asks which generators we can remove without losing anything.
