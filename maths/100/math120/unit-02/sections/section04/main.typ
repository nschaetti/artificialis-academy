#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let worked(n,title,question,answer) = block(breakable:false)[
  #example("4."+str(n),title:title,solution:answer)[#question]
]
#let task(n,body) = block(breakable:false)[#activity("4."+str(n))[#body]]
#let picture(file,caption) = block(breakable:false)[
  #align(center,image(file,width:86%))
  #align(center,text(size:9pt,caption))
]
#let Im = math.op("im")
#let rk = math.op("rank")
#let nul = math.op("nullity")
#h1[Kernel, image and rank]
In Exercise 3.12 the camera stored just two numbers for each pixel. Can we recover the three original channels if we know exactly how the camera works? Try to explain the three identical readings below before doing any algebra.

#h2[Kernel and image]
The rule was $F(r,g,b)=(g+b+3,r-b+1)$. Continue to allow real channel values without rounding or clipping.
#picture("pixels.svg",[Each step down the list adds the same change to the input.])

#worked(1,"Finding every invisible change",[
  Write a change as $h=(u,v,w)$. Which changes leave the recorded pair unchanged?
],[
  Subtract the original output from the new one. Both constants disappear.
  $ F(x+h)-F(x)=(v+w,u-w)=T(h). $
  We need $v=-w$ and $u=w$. Writing $w=t$ gives $h=t(1,-1,1)$ for any real $t$. The list uses steps of size $t=1$.
])
#task(1)[Start at $(2,5,1)$. Find the pixel two steps further along this direction. Check its reading. If only nonnegative channels are allowed, find the whole interval of permitted $t$.]

For a linear map $T:V arrow.r W$, its *kernel* is the set of inputs sent to zero,
$ ker T={h in V | T(h)=0}. $
Here we take the kernel of the linear part $T$. The affine camera itself sends zero to $(3,1)$. Solving $F(h)=0$ would answer a different question.

#pagebreak()
The *image* of $T$ consists of all outputs it can produce,
$ Im T={T(x) | x in V} subset.eq W. $
The codomain $W$ lists the allowed output types. A particular instrument may impose further constraints on its readings.

#worked(2,"Two readings from one difference",[
  A sensor reports $T(x,y)=(x-y,2x-2y)$. Find its kernel and image. Can it report $(3,5)$?
],[
  Zero requires $x=y$, so the kernel consists of all multiples of $(1,1)$. Write $s=x-y$. Every output is $s(1,2)$ and every such output occurs by taking $(x,y)=(s,0)$. The reading $(3,5)$ is impossible since $5 != 2 dot 3$.
])
#picture("spaces.svg",[The marked inputs all reach zero. The blue line on the right contains every possible output.])
#task(2)[Give three inputs producing $(-2,-4)$. Subtract the first input from each of the others. Where do the differences lie?]

Both sets are *subspaces*. Each contains zero. If $u,v$ belong to the kernel, then $T(a u+b v)=a T(u)+b T(v)=0$. For image vectors $T(u),T(v)$, their combination $a T(u)+b T(v)$ is itself the image of $a u+b v$. These arguments work for any real $a,b$.

#task(3)[For the camera's linear part $T(r,g,b)=(g+b,r-b)$, construct an input for any requested pair $(s,t)$ by setting blue to zero. Describe the image.]

#pagebreak()
*Computing the two spaces from a matrix.* For $T(x)=A x$, the kernel is the null space of $A$. The output $A x$ is a combination of columns, so the image is the column space. The same elimination supplies information about both spaces, with one important precaution.

#worked(3,"Reading a reduced matrix",[
  Find bases for both spaces for the measurement matrix
  $ A=mat(1,2,0;2,4,1;3,6,1). $
],[
  Subtract twice the first row from the second and three times the first from the third. The last two rows now agree. Subtract the second from the third.
  $ A arrow.r mat(1,2,0;0,0,1;0,0,0). $
  The homogeneous system gives $x_1=-2x_2$ and $x_3=0$. A kernel basis is the single vector $(-2,1,0)$.

  The pivots are in columns 1 and 3. Take those columns from the original matrix to obtain the image basis $(1,2,3),(0,1,1)$. Column 2 is twice column 1. The two selected columns are independent since only the first has a nonzero top entry and the other is nonzero.
])
#task(4)[Find a relation satisfied by the three output entries in Example 4.3. Use it to rule out $(1,0,0)$, the first pivot column of the reduced array. Find an input for $(2,3,5)$.]

Why use the original columns? Each row operation applies an invertible transformation $E$ to the output. Thus $E A x=0$ exactly when $A x=0$. All relations among columns survive. The columns themselves move, so their span can move as well.

*Quick check.* If the output has three entries and the input has five, a kernel vector must have five entries and an image vector three. The number of vectors in a basis is a separate question.

#pagebreak()
#h2[One-to-one and onto]
Can two different inputs give the same reading? A map is *one-to-one* or *injective* when equality of outputs forces equality of inputs. Linearity turns this into a test at zero.
$ T(u)=T(v) quad arrow.l.r.double quad T(u-v)=0 quad arrow.l.r.double quad u-v in ker T. $
If the kernel contains only zero, this forces $u=v$. Conversely, if $T$ is injective and $T(h)=0=T(0)$, then $h=0$. So injectivity is equivalent to $ker T={0}$.

#worked(4,"Adding a redundant reading",[
  A logger writes $J(x,y)=(x,y,x+y)$. Does the extra entry prevent unique recovery? Can the logger return every triple?
],[
  Read the first two entries to recover the input. Equivalently, $J(x,y)=0$ forces both entries to vanish. The third entry must equal the sum of the first two, so $(0,0,1)$ cannot occur.
])
#task(5)[Replace the third reading by $x-y$. Give a complete test for whether $(a,b,c)$ occurs. Does changing the third reading affect injectivity?]

A map is *onto* or *surjective* when its image equals the stated codomain. Changing the stated target can change this answer even if the formula stays the same.

#worked(5,"Specifying the target",[
  Give a target for which the original logger is both one-to-one and onto.
],[
  Take $W={(a,b,c) in RR^3 | c=a+b}$. Every point in $W$ is $J(a,b)$. The recovery rule still works, so $J:RR^2 arrow.r W$ is *bijective*. Its inverse on $W$ simply drops the last entry.
])
#task(6)[Consider $P:RR^3 arrow.r RR^2$ with $P(a,b,c)=(a,b)$. Check both properties. Compare $P compose J$ and $J compose P$ on their full domains.]

#pagebreak()
*The pivot tests.* For an $m times n$ matrix with target $RR^m$, a pivot in every column leaves no free variables in the homogeneous system. A missing column pivot gives a free variable which can be set to 1, producing a nonzero kernel vector.

A pivot in every row makes every right-hand side attainable. If a row reduces to zero, choose a transformed right-hand side with a 1 in that row. Undoing the row operations gives an original right-hand side for which the system is inconsistent.

#worked(6,"A test with a parameter",[
  For which $c$ is $T_c(x,y)=(x+2y,2x+c y)$ a bijection of the plane? What fails at the exceptional value?
],[
  Subtract twice the first row from the second.
  $ mat(1,2;2,c) arrow.r mat(1,2;0,c-4). $
  If $c != 4$, there are two pivots. Every target has a unique preimage. At $c=4$, the second reading is twice the first. The output $(0,1)$ is impossible and the nonzero input $(-2,1)$ gives zero. Both properties fail.
])
#task(7)[Solve $T_c(x,y)=(3,6)$ for $c=4$ and for $c=5$. How many solutions does each system have? Explain how the same target can be attainable in both cases.]

*Beyond arrays.* Consider differentiation $D:cal(P)_2 arrow.r cal(P)_1$ on real polynomials of degree at most two. The constant term vanishes and the other two coefficients are accessible.
$ D(a+b t+c t^2)=b+2c t. $
Thus every constant polynomial belongs to the kernel and these are all its elements. Every $u+v t$ is attained by $u t+(v/2)t^2$. This is an onto map with a whole line of inputs above each output.

#task(8)[Keep the differentiation formula and domain, but change the codomain to $cal(P)_2$. Give an unreachable polynomial and explain what happens to the kernel.]

#pagebreak()
#h2[Extending a kernel basis]
We want to count how many independent readings survive. Start by choosing a basis for the invisible changes. Complete that list to a basis of the whole input space. We will show why the added directions are exactly what we need to describe the image.

#worked(7,"Completing the camera basis",[
  For $T(r,g,b)=(g+b,r-b)$, the kernel has basis $k=(1,-1,1)$. Can we add $e_1$ and $e_2$ to complete a basis?
],[
  The blue coordinate of $k$ is 1, while those of $e_1,e_2$ are zero. In a vanishing combination the coefficient of $k$ must therefore be zero. The two remaining coefficients then vanish too.

  To see spanning, match blue first and correct the other entries.
  $ (r,g,b)=b k+(r-b)e_1+(g+b)e_2. $
  The images are $T(k)=0$, $T(e_1)=(0,1)$ and $T(e_2)=(1,0)$. The last two give a basis of the output plane.
])
#task(9)[Decompose $(2,5,1)$ and $(3,4,2)$ in this ordered basis. Which coefficient changes? Read the linear outputs from the coefficients and restore the camera offset.]

*How to choose the extra vectors.* Scan a known basis of the domain. Append a vector only if it is outside the span of the list so far. Each addition preserves independence. Every skipped vector is already in the span, so the final list spans the original basis and hence the whole space.

#worked(8,"Rejecting a dependent choice",[
  Starting with $k,e_1$, should we append $(2,-1,1)$?
],[
  This candidate equals $k+e_1$. Its image repeats $T(e_1)$. Choose $e_2$ instead, as in Example 4.7.
])
#task(10)[Try $k,e_1,e_3$ instead. Check independence and find the two nonzero images. Are they independent?]

#pagebreak()
*Why the added images form a basis.* Let $T:V arrow.r W$ be linear with $V$ finite-dimensional. Write $K=ker T$. Start with a basis $k_1,dots.c,k_d$ of $K$ and extend it to a basis
$ k_1,dots.c,k_d,u_1,dots.c,u_s $
of $V$. We claim that $T(u_1),dots.c,T(u_s)$ is a basis of $Im T$.

*Spanning.* Pick any output in the image, say $T(x)$. Expand the input in the extended basis and apply $T$.
$ x &= sum_(i=1)^d a_i k_i + sum_(j=1)^s b_j u_j, \
  T(x) &= sum_(j=1)^s b_j T(u_j). $
The first sum disappears because each $k_i$ lies in the kernel. This proves spanning but still allows the possibility of redundant images.

*Independence.* Suppose $sum_(j=1)^s c_j T(u_j)=0$. By linearity $z=sum_(j=1)^s c_j u_j$ belongs to $K$. Hence $z=sum_(i=1)^d f_i k_i$. Subtracting gives
$ sum_(j=1)^s c_j u_j - sum_(i=1)^d f_i k_i=0. $
The extended list is independent. Every coefficient is zero, including all the $c_j$. This proves the claim.

#worked(9,"Why start with the entire kernel?",[
  For $L(x,y,z)=x$, take only $e_2$ from the kernel and complete with $e_1,e_3$. What goes wrong?
],[
  The added images are 1 and 0, which are dependent. The vector $e_3$ lies in the kernel but cannot be expressed using $e_2$ alone. The independence argument needed that expansion. Start with $e_2,e_3$ and add just $e_1$.
])
#task(11)[Use the proof for $D:cal(P)_2 arrow.r cal(P)_1$. Start with 1 and append $t,t^2$. Explain why the two surviving images span and are independent.]

#pagebreak()
#h2[Rank–nullity]
The *rank* of a linear map is the dimension of its image. Its *nullity* is the dimension of its kernel. The proof just completed counts $d$ kernel vectors and $s$ added vectors in a domain basis. Their counts give the *rank–nullity theorem* for any finite-dimensional domain.
$ dim V = dim(ker T)+dim(Im T) = nul T+rk T. $
For a matrix, each pivot counts one independent output direction and each free variable contributes one kernel direction. Their sum is the number of columns.

#worked(10,"Counting before solving",[
  A system has eight unknowns, five equations and four pivots. How many free parameters are there? Can every right-hand side occur?
],[
  The rank is 4 and the nullity is $8-4=4$. A consistent system has four free parameters. The image has dimension 4 inside $RR^5$, so some targets give no solutions. The missing output dimension and the number of free parameters count different things.
])
#task(12)[A matrix has six rows, four columns and rank 3. Give the kernel dimension, the number of independent output directions and the number of missing dimensions in the target. Is the map injective or onto $RR^6$?]

*Consequences for design.* For an input dimension $n$ and output dimension $m$, the rank is at most both $n$ and $m$. If $n>m$, at least $n-m$ input directions are lost. If $n<m$, no linear map reaches the whole target. For $n=m$, having zero nullity is equivalent to having rank $m$. In that case injectivity and surjectivity are equivalent.

#pagebreak()
*Recovery after compression.* Suppose a measuring device stores fewer numbers than it receives. Rank–nullity puts a limit on what we can recover. To use this limit correctly we need to specify which inputs are allowed.

#worked(11,"Can a decoder undo compression?",[
  An encoder maps $RR^5$ linearly to $RR^3$. Could any decoder recover every input?
],[
  Nullity is at least 2. Pick a nonzero kernel vector $h$. Both 0 and $h$ have the same code, so even a nonlinear decoder cannot return the correct answer for both.
])
#task(13)[What if the allowed inputs are only $(x,y,z,0,0)$? Give an encoder and decoder that recover every allowed input. Explain why the theorem still holds.]

*Testing a restricted domain.* Let $E$ be a linear encoder and $U$ a subspace of allowed inputs. The kernel of the restriction to $U$ is $U inter ker E$. Recovery within $U$ is possible precisely when this intersection contains only zero. In that case any two allowed inputs with the same code differ by a vector in the intersection, so they coincide.

#worked(12,"Recovering a missing channel",[
  Store only the first two entries using $E(r,g,b)=(r,g)$. Suppose a calibration guarantees $b=r+g$. Can we recover the original triple? What if we know only $r=g$?
],[
  Under the first rule the decoder sends $(u,v)$ to $(u,v,u+v)$. The kernel of $E$ consists of $(0,0,t)$, and the calibration forces $t=0$ there.

  Under the second rule both $(1,1,0)$ and $(1,1,2)$ are allowed. They have identical codes. Both allowed planes have dimension 2, but the second contains the entire invisible direction.
])
#task(14)[With the same encoder, assume $r+2g-3b=0$. Construct a decoder on this plane. Which point does it recover from $(4,1)$?]

#pagebreak()
#h2[Fibres and quotients]
A *fibre* over $y$ is the set of all inputs producing $y$. Write it as $T^(-1)({y})$. This notation describes a set even when no inverse function exists. If $y$ lies outside the image, the fibre is empty.

Otherwise choose one input $x_0$ with $T(x_0)=y$. The equality $T(x)=y$ is equivalent to $T(x-x_0)=0$. Hence
$ T^(-1)({y})=x_0+K={x_0+k | k in K}, quad K=ker T. $
A translate $x_0+K$ is called a *coset* of $K$. All nonempty fibres are parallel translates of the same subspace. Only the fibre over zero contains zero.

#picture("fibres.svg",[For $L(x,y)=x+y$, each coloured line maps to a single point. The central line is the kernel.])

#worked(13,"Choosing a starting point",[
  Find the fibre of $L$ over 1. Does it matter whether we start at $(1,0)$ or $(0,1)$?
],[
  The kernel consists of multiples of $(1,-1)$. The fibre is $(1,0)+t(1,-1)$ for real $t$. The other starting point is obtained at $t=-1$. It describes the same line because the starting points differ by a kernel vector.
])
#task(15)[Write the fibre over $-1$ in two ways. Show directly that it is not a subspace. What is the sum of a vector on this line and a vector on the line over 1 guaranteed to satisfy?]

#pagebreak()
*Counting each fibre once.* Write $[x]=x+K$ for the class of inputs indistinguishable from $x$. Two classes agree exactly when $x-x' in K$. The *quotient space* $V slash K$ is the set of all these classes, with operations
$ [x]+[z]=[x+z], quad a[x]=[a x]. $
These rules are independent of the representatives. Replacing $x,z$ by $x+k,z+l$ changes their sum by $k+l$ and a scaled input by $a k$. Both changes belong to $K$. The vector space laws follow from those in $V$, with $[0]=K$ as the zero vector.

#worked(14,"Adding two whole classes",[
  For $L(x,y)=x+y$, compute $[(1,0)]+[(0,2)]$. Try different representatives.
],[
  The result is $[(1,2)]$, the line over 3. Using $(0,1)$ and $(2,0)$ gives $[(2,1)]$. The sums differ by $(1,-1)$ up to sign, so both represent that same line.
])
#task(16)[For the camera's linear part, compare $[(2,5,1)]$ and $[(3,4,2)]$. Double each representative and check that both new readings agree.]

*The induced map.* Define $tilde(T):V slash K arrow.r Im T$ by $tilde(T)([x])=T(x)$.

- *Well-defined.* Changing $x$ by a kernel vector leaves its output unchanged.
- *Linear.* Applying the rule to $[a x+b z]$ gives $a T(x)+b T(z)$.
- *One-to-one.* Equal readings imply $x-z in K$, so $[x]=[z]$.
- *Onto the image.* Every $y in Im T$ has the form $T(x)$ and is reached by $[x]$.

This linear bijection is an *isomorphism*. It pairs each class with exactly one attainable reading. Its inverse recovers the class, even when the original input cannot be recovered.

#task(17)[For Example 4.2, describe the inverse of the induced map at $(s,2s)$. Why would changing its target from the image to the whole plane spoil bijectivity?]

#pagebreak()
#h2(numbered:false,outlined:false)[Summary]
- The kernel contains invisible input changes. The image contains attainable outputs. Compute them by solving $A x=0$ and selecting original pivot columns.
- A trivial kernel means injectivity. Equality of image and codomain means surjectivity.
- Extending a kernel basis produces a basis of the image after applying the map to the added vectors. Rank plus nullity equals the dimension of the domain.
- Each attainable reading has a fibre $x_0+ker T$. The quotient treats each fibre as one element and is isomorphic to the image.

#h2(numbered:false)[Exercises]
#prompt("4.1")[Let $T(x,y,z)=(x+2y,y-z)$. Find bases for the kernel and image. Check the dimension count and give two different inputs producing $(4,1)$.]
#prompt("4.2")[A detector reports $(x-y,2x-2y,y-x)$. Give two constraints describing the image. Test $(2,4,-2)$ and $(1,2,1)$, and describe the full fibre for each.]
#prompt("4.3")[Reduce $A=mat(1,2,1,3;2,4,3,7;3,6,4,10)$. Find bases for the null space and column space. Explain why the pivot columns of the reduced array would give the wrong image.]
#prompt("4.4")[Evaluate $p in cal(P)_2$ at 0 and 1. Find the kernel and prove that the evaluation map is onto $RR^2$. Does restricting the domain to $cal(P)_1$ make the map bijective?]
#prompt("4.5")[For $T(x,y,z)=(x+z,y+z)$, start with a kernel basis and complete it using standard vectors. Express $(2,-1,4)$ in your basis. Recover its image from the added basis vectors alone.]

#pagebreak()
#prompt("4.6")[A linear map $RR^7 arrow.r RR^4$ has a kernel of dimension 3. Is it onto? How many parameters describe the inputs giving a fixed output? Repeat if the kernel has dimension 4.]
#prompt("4.7")[Prove that if $G compose F$ is injective then $F$ is injective. If the composite is onto the codomain of $G$, prove that $G$ is onto. Give one example showing that neither conclusion forces the other stage to have the same property.]
#prompt("4.8")[For $T_a(x,y,z)=(x+y,2x+2y+a z)$, determine rank and nullity for every real $a$. Describe all solutions for target $(1,3)$ in each case.]
#prompt("4.9")[An affine calibration is $F(x,y)=(x-2y+3,2x-4y-1)$. Find all invisible changes. Find the fibre over $(5,3)$ and determine whether zero is an attainable output.]
#prompt("4.10")[For $K$ spanned by $(1,1)$ in the plane, decide which of $(2,1),(4,3),(1,2)$ represent the same class. Compute $2[(2,1)]-[(1,2)]$. Identify the result by the difference of its coordinates.]
#prompt("4.11")[Let $F:U arrow.r V$ and $G:V arrow.r W$ be linear on finite-dimensional spaces. Prove $ker F subset.eq ker(G compose F)$ and $Im(G compose F) subset.eq Im G$. Deduce that the rank of the composite cannot exceed either rank. Give an example where both inequalities for ranks are strict.]
#prompt("4.12")[Two meters record $T(a,b,c,d)=(a+c,b+c+d)$.
  + Find a kernel basis. Show that every pair $(s,t)$ occurs.
  + Find every input producing $(5,2)$ and check two different representatives.
  + Describe the class corresponding to an arbitrary pair. Give the inverse of the induced map and check both compositions.
  + Could adding just one more linear reading identify every input? Explain.
]
#h2(numbered:false,outlined:false)[Looking ahead]
The extended camera basis made one invisible direction explicit. In Section 5 we will learn to convert coordinates between bases while keeping the underlying vector fixed.
