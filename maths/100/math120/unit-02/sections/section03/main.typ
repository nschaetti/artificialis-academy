#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let worked(n,title,question,answer) = block(breakable:false)[
  #example("3."+str(n),title:title,solution:answer)[#question]
]
#let task(n,body) = block(breakable:false)[#activity("3."+str(n))[#body]]
#let picture(file,caption) = block(breakable:false)[
  #align(center,image(file,width:if file=="order.svg" {76%} else {85%}))
  #align(center,text(size:9pt,caption))
]
#h1[Composition and order]
A camera records three numbers at each pixel. An editor mixes the colour channels, then keeps two of them. To save memory, an engineer suggests discarding one channel at the start. Would the saved image be the same?

#h2[Compatible maps]
Write a pixel as $(r,g,b)$ in red, green, blue order. We use real numbers and ignore clipping and rounding. The mixer adds green to red and blue. The selector keeps the first and last entries.
$ M(r,g,b)=(r+g,g,b+g), quad P(u,v,w)=(u,w). $
#picture("colour.svg",[Follow one pixel from left to right. The middle reading disappears only after mixing.])

#worked(1,"Following the green channel",[
  Compare the pixels $(4,2,1)$ and $(4,0,1)$. Could a program that sees only red and blue recover both intended results?
],[
  The first pixel gives $(6,3)$. The second gives $(4,0,1)$ after mixing and $(4,1)$ after selection. Discard green first and both inputs look like $(4,1)$. A function of that pair alone cannot return two different answers.
])
#task(1)[Increase green by 3 in the first pixel, holding red and blue fixed. Predict the change in both final readings. Check by evaluating both stages.]

The *composition* $P compose M$ means the map $x mapsto P(M(x))$. Start with the operation closest to $x$. Here $M$ produces the three entries expected by $P$. The expression $M(P(x))$ fails because the mixer receives only two entries.

#pagebreak()
For maps $F:U arrow.r V$ and $G:V arrow.r W$, the composite $G compose F$ sends $U$ to $W$. Check meaning too. Two temperatures have the same shape as a point on a map.

#worked(2,"Two orders with different purposes",[
  A recorder sums a stereo pair using $D(l,r)=l+r$. A player splits a single reading using $E(t)=(t/2,t/2)$. What does each order do?
],[
  Starting with one reading gives $D(E(t))=t$. Starting with two gives
  $ E(D(l,r))=((l+r)/2,(l+r)/2). $
  Both orders work. The second replaces the stereo pair by two copies of its mean. For example $(6,2)$ returns as $(4,4)$.
])
#task(2)[Which stereo pairs return unchanged? What happens to $(3,-3)$? Explain why recovering every single reading does not imply recovery of every pair.]

*Why linear stages can be combined.* Suppose $F$ and $G$ are linear. For arbitrary scalars $a,b$ and vectors $u,v$ in the first domain,
$ G(F(a u+b v)) &= G(a F(u)+b F(v)) \
                 &= a G(F(u))+b G(F(v)). $
Each equality uses one linearity law. Basis images now determine the composite.

#worked(3,"A check on the claim",[
  Set $F(t)=(t,2t)$ and $G(u,v)=u-v$. Find the composite from the image of 1.
],[
  Since $1 mapsto (1,2) mapsto -1$, linearity gives $t mapsto -t$.
])
#task(3)[Replace $G$ by $H(u,v)=u v$. Predict the output for 2 from the image of 1 as if the map were linear. Compare with direct evaluation.]

#pagebreak()
#h2[Ordered products]
Use column vectors. Suppose $F(x)=A x$ and $G(y)=B y$. If $A$ has shape $m times n$ and $B$ has shape $p times m$, then
$ RR^n arrow.r^A RR^m arrow.r^B RR^p. $
Write $a_j=A e_j$. Column $j$ of the composite must be $B a_j$, since this is what happens to $e_j$. Putting the columns together gives
$ B A=mat(delim:"[",B a_1,B a_2,dots.c,B a_n), quad (B A)x=B(A x). $
The inner sizes count the same intermediate entries. The outer sizes give $p$ outputs and $n$ inputs. In coordinates, entry $(i,j)$ is $sum_(k=1)^m b_(i k) a_(k j)$. Each summand follows one route from input $j$ through intermediate entry $k$ to output $i$.

#worked(4,"Replacing two passes by one",[
  Write the camera operation as one matrix. Verify the green contribution.
],[
  Use the map names for their matrices in standard coordinates.
  $ P M=mat(1,0,0;0,0,1) mat(1,1,0;0,1,0;0,1,1)
  =mat(1,1,0;0,1,1). $
  Left multiplication by $P$ selects rows one and three. The middle column is $(1,1)$, so each unit of green reaches both outputs. The product sends $(4,2,1)$ to $(6,3)$.
])
#task(4)[Replace $P$ by $Q(u,v,w)=(u-v,w-v)$. Compute $Q M$ and explain why this time the original green reading can be discarded early if the program is redesigned.]

*Three stages.* For compatible matrices $A,B,C$, both $C(B A)$ and $(C B)A$ send $x$ to $C(B(A x))$. They agree on every standard input, so they are equal. This is *associativity*. The parentheses can move while the order stays fixed.

#pagebreak()
#worked(5,"Choosing which pair to multiply",[
  Suppose $A,B,C$ have sizes $100 times 2$, $2 times 100$ and $100 times 2$. Which grouping builds the smaller intermediate matrix?
],[
  $B A$ has four entries. $C B$ has ten thousand entries. To build the final $100 times 2$ array with little temporary storage, form $B A$ first and multiply by $C$ on the left.
])
#task(5)[Now use sizes $2 times 50$, $50 times 3$ and $3 times 50$ in the same order. Compare intermediate sizes and give the final shape.]

*When both orders fit.* Let $S(x,y)=(x+y,y)$ be a horizontal shear and $R(x,y)=(-y,x)$ a quarter turn anticlockwise.
#align(center,image("order.svg",width:72%))
#worked(6,"Which operation came first?",[
  A point $(1,1)$ ended at $(-1,2)$. Determine the order and check the matrices.
],[
  Shearing first gives $(2,1)$ and rotating then gives $(-1,2)$. We obtain $R S=mat(0,-1;1,1)$ and $S R=mat(1,-1;1,0)$.
  The second product gives $(0,1)$. One disagreement proves $R S != S R$.
])
#task(6)[Find all points on which the two products agree. Then replace $S$ by uniform doubling. Does order still matter? Justify for every point.]

#pagebreak()
#h2[Affine offsets]
Suppose the first stage changes the origin. The second stage receives that change along with the signal. For $F(x)=A x+a$ and $G(y)=B y+b$, substitution gives
$ G(F(x))=B(A x+a)+b=(B A)x+(B a+b). $
The matrix $B$ carries the first offset into the output space. Check the result at zero.

#align(center,image("offset.svg",width:85%))
#worked(7,"Moving a drawing",[
  Use $F(x)=x+(2,1)$ and $G(y)=R y+(0,3)$ with the rotation above. Find the combined rule and check it on $(1,0)$.
],[
  The first shift rotates to $(-1,2)$, so $G(F(x))=R x+(-1,5)$.
  Both routes give $(-1,6)$, via $(3,1)$ or directly as $(0,1)+(-1,5)$.
])
#task(7)[Reverse the two stages. Compare the images of zero and of $(1,0)$. Which part of the combined rule stays the same?]

#worked(8,"When can offsets be added directly?",[
  Suppose both spaces are the plane. When does $B a+b=a+b$ hold for the shear $S$?
],[
  We need $S a=a$. For $a=(h,k)$ this says $(h+k,k)=(h,k)$, so any horizontal offset works and no other offset does.
])
#task(8)[For the quarter turn $R$, solve $R a=a$. What does your answer imply about adding the two offsets directly?]

#pagebreak()
*Two affine layers.* A layer of a simple prediction model computes weighted sums and adds a fixed bias to each sum. Can we replace two successive layers by one? Trace the constant terms separately from the input terms.

#worked(9,"Combining two scores",[
  A device computes $h=(2u+v+1,u-v-2)$, then reports $s=3h_1-h_2+4$. Find a single score and check its constant term.
],[
  The score row and bias are
  $ mat(3,-1) mat(2,1;1,-1)=mat(5,4), quad
    mat(3,-1) vec(1,-2)+4=9. $
  Hence $s=5u+4v+9$. At zero the device gives $h=(1,-2)$ and reports $3+2+4=9$. An offset with two entries has become a single contribution of 5 before the last bias is added.
])
#task(9)[Keep the first layer. Change the score to $h_1+2h_2-1$. Which weights and bias replace the two layers? Check on $(2,-1)$.]

The derivation depends on what happens between the two layers. A threshold can change the rule on one side of a boundary.

#worked(10,"A threshold between layers",[
  Let $h=2t-2$ and $s=3 max(0,h)+1$. Can a single affine rule give the same output for every $t$?
],[
  The inputs $0,1,2$ give $1,1,7$. For an affine rule $s=m t+c$, each unit step changes the score by $m$. The changes here are 0 and 6, so one rule cannot work. On $t>=1$ alone the score is $6t-5$.
])
#task(10)[Write the rule on $t<=1$. Test the midpoint identity using the endpoints 0 and 2. Why would tests confined to $[2,4]$ miss the problem?]

#pagebreak()
#h2[Blocks and batches]
A sensor records two position coordinates and a temperature. We can group the columns of its matrix by source. Let $u$ contain the position, $v$ the remaining features, and write
$ A=mat(delim:"[",A_1,A_2), quad x=vec(u,v), quad A x=A_1 u+A_2 v. $
Each block has the same number of rows. Partition the input at exactly the same point as the columns. Both blocks contribute to the same output, so we add their contributions.

#worked(11,"Separating two sensor contributions",[
  A calibrated instrument has
  $ A=mat(1,2,3;-1,1,2), quad x=vec(4,1,-2). $
  Compute the response in blocks. How much does the last entry contribute?
],[
  $ mat(1,2;-1,1) vec(4,1)+vec(3,2)(-2)
    =vec(6,-3)+vec(-6,-4)=vec(0,-7). $
  The last reading cancels the first output from position and reduces the second by 4. A zero reading need not mean the corresponding sensors were inactive.
])
#task(11)[Change only the last entry from $-2$ to 1. Predict the output change without recomputing the position term. Verify the new output.]

*Splitting outputs.* A horizontal cut between rows groups the outputs instead. For a vertical stack of row blocks $C$ and $D$, the output is the vertical stack of $C x$ and $D x$. For instance, the first row above returns $4+2-6=0$ and the second returns $-4+1-4=-7$.

#task(12)[Add a third output equal to the last feature minus the first. Write the new row, then stack it under $A$ and evaluate all three readings on the original input.]

#pagebreak()
*Several inputs at once.* Arrange $q$ observations side by side as $X=mat(delim:"[",x_1,dots.c,x_q)$. For an $m times n$ matrix $A$ and an $m$-entry bias $a$, the output is
$ Y=A X+a bold(1)_q^T, quad bold(1)_q^T=mat(delim:"[",1,dots.c,1). $
The last product has $q$ identical columns. Each column of $Y$ is $A x_j+a$. A block of features contributes to one observation. A batch keeps separate observations in separate columns.

#worked(12,"Processing three pixels",[
  Apply the camera matrix $P M$ to three pixels and add $(1,-2)$ to each result. Use the columns of
  $ X=mat(4,0,1;2,1,0;1,3,2). $
],[
  Add rows one and two of $X$, then rows two and three. Finally repeat the bias.
  $ Y=mat(6,1,1;3,4,2)+mat(1,1,1;-2,-2,-2)
     =mat(7,2,2;1,2,0). $
  The last pixel $(1,0,2)$ alone gives $(1,2)+(1,-2)=(2,0)$, the last column.
])
#task(13)[Append a black pixel $(0,0,0)$ to the batch. Give the new shapes of $X$ and $Y$ and the last output. Why is this a useful test?]

*Checking a batch.* If the same bias is used throughout, subtracting any two output columns cancels it. In the example the first output minus the second is $(5,-1)$. The corresponding input difference is $(4,1,-2)$, which the linear part sends to $(5,-1)$.

#task(14)[Compare columns two and three in the same way. Could this difference check detect a mistake that adds the same extra amount to every output column? Explain.]

#pagebreak()
#h2(numbered:false,outlined:false)[Summary]
- To compute $G compose F$, apply $F$ first. Check that $G$ can accept every output.
- With column vectors, the matrix is $B A$ when $A$ acts first. Parentheses can move in a compatible product. Exchanging factors can change the answer or make the product undefined.
- An affine pair has offset $B a+b$. Check this by sending zero through both stages.
- Split features into blocks and add their contributions. For a batch, keep the outputs in separate columns and add the bias once per column.

#h2(numbered:false)[Exercises]
#prompt("3.1")[Let $F(u,v)=(u+v,v,u-v)$ and $G(r,s,t)=r-2s+t$. Describe the domain and codomain of $G compose F$, find its matrix and explain whether $F compose G$ exists.]
#prompt("3.2")[A device duplicates a reading using $D(t)=(t,t)$ and averages a pair using $L(u,v)=(u+v)/2$. Compute both matrix products. Which is an identity? Find two different pairs with the same output under $D compose L$.]
#prompt("3.3")[A map $A$ sends $e_1$ to $(1,2,0)$ and $e_2$ to $(-1,1,3)$. A second map $B$ sends $(r,s,t)$ to $(r+t,2s-t)$. Both are linear. Build $B A$ by following the two columns. Check on $(2,-1)$.]
#prompt("3.4")[Reflect across the horizontal axis and shear horizontally by factor 2. Write both products, use $(0,1)$ to distinguish them and find every input on which the orders agree.]
#prompt("3.5")[Let $A,B,C$ have sizes $4 times 80$, $3 times 4$ and $2 times 3$. Count scalar multiplications for each grouping of $C B A$ using ordinary row-by-column multiplication. Explain why the faster grouping gives the same entries.]

#pagebreak()
#prompt("3.6")[A robot first applies $F(x,y)=(2x+1,y-3)$ and then $G(u,v)=(-v+2,u+4)$. Compute both composite rules and check them at the origin.]
#prompt("3.7")[A translation by $a$ and a linear map $B$ act on the same plane. Prove that they commute exactly when $B a=a$. Find every such $a$ for reflection across the line $y=x$.]
#prompt("3.8")[The first layer gives $h=(u+2v-1,3u-v+2)$. The output is $2h_1+h_2-3$. Collapse the layers. Then insert $max(0,h_1)$ in place of $h_1$ in the output. Find three equally spaced inputs that disprove affinity.]
#prompt("3.9")[An instrument uses $A=mat(1,0,2,-1;2,1,0,3)$ on $(2,-1,3,1)$. Split the features into two pairs. Compute both contributions. Predict the change when the second pair is replaced by zeros.]
#prompt("3.10")[Apply $T(x,y)=(x+2y+1,x-y-2)$ to a batch containing $(1,0),(0,1),(1,1)$ in that order. Write the input, repeated bias and output arrays. Check the difference between the last two columns.]
#prompt("3.11")[A programmer stores $q$ samples as rows in a $q times n$ array $Z$. For a standard matrix $A$ of size $m times n$, derive the row-based batch rule including a bias $a$. Explain why square arrays can hide an orientation error.]
#prompt("3.12")[A colour mixer produces $(r+g+2,g+b-1,r-b+3)$. A second stage keeps the second and third channels in that order and adds $(4,-2)$.
  + Write the two matrices and offsets. Find the combined matrix and offset.
  + Test the result on $(2,5,1)$ by both routes.
  + Can the same two stages run in reverse? Could a redesigned mixer recover the intended output if red were discarded before mixing? Justify each answer.
]

#h2(numbered:false,outlined:false)[Looking ahead]
Which changes of colour leave the two readings in Exercise 3.12 unchanged? In Section 4 we will describe all invisible changes using the kernel of a linear map.
