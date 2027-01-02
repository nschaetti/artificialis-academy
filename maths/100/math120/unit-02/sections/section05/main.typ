#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let worked(n,title,question,answer) = block(breakable:false)[
  #example("5."+str(n),title:title,solution:answer)[#question]
]
#let task(n,body) = block(breakable:false)[#activity("5."+str(n))[#body]]
#let picture(file,caption) = block(breakable:false)[
  #align(center,image(file,width:86%))
  #align(center,text(size:9pt,caption))
]
#h1[Coordinates and change of basis]
A robot must travel five metres east and three metres north. One unit of its first motor moves it two metres east and one north. One unit of its second motor moves it one metre east and one north. What should the controller send?

#h2[Basis columns P]
Use the ordered directions $B=(b_1,b_2)$ with $b_1=(2,1)$ and $b_2=(1,1)$. Motor settings can be any real numbers. Negative settings reverse a motor. We model displacements from a common origin.
#picture("steps.svg",[The orange arrow is the same displacement in both panels. The blue and green steps describe two ways to reach its tip.])

#worked(1,"Reading the command",[
  Test the command $(2,1)$. What do its two entries count?
],[
  Use the first motor twice and the second once. Their contributions add to
  $ 2b_1+1b_2=2(2,1)+(1,1)=(5,3). $
  Write $[x]_B=vec(2,1)$ for the coordinate column of the displacement $x=vec(5,3)$ in basis $B$. Its first entry counts units of $b_1$.
])
#task(1)[Predict the displacement for the command $(3,-2)$. If the motor cables are exchanged but the command stays the same, what displacement results?]

#pagebreak()
An *ordered basis* gives each vector a unique coefficient list. Spanning gives existence. Independence gives uniqueness by subtracting two proposed lists.

In $RR^n$ assemble the standard descriptions of the basis vectors as columns in order.
$ P=mat(delim:"[",b_1,dots.c,b_n), quad c=[x]_B, quad x=P c. $
Read $P$ as a map *from basis coordinates to standard coordinates*. Column $j$ is the output of the command $e_j$. Since the columns form a basis, $P$ is invertible.

#worked(2,"An accidental symmetry",[
  Would writing the steps as rows work for $d_1=(2,1)$ and $d_2=(0,3)$?
],[
  For the first unit command we must get $d_1$. Compare the two arrays.
  $ mat(2,0;1,3)vec(1,0)=vec(2,1), quad mat(2,1;0,3)vec(1,0)=vec(2,0). $
  Only the first array works. The original motor matrix happened to be symmetric.
])
#task(2)[Use $D=(d_1,d_2)$ from Example 5.2. Compute the displacement for $[x]_D=(2,-1)$ and check it by adding scaled steps. What does the incorrect array predict?]

#worked(3,"A failed pair of motors",[
  Could the steps $(2,1)$ and $(4,2)$ replace the original pair?
],[
  The second is twice the first. Commands $(2,0)$ and $(0,1)$ now coincide in effect. Every displacement lies on the line $x_1=2x_2$, so even $(1,0)$ is unreachable.
])
#task(3)[For steps $(2,1)$ and $(4,k)$, find every value of $k$ for which each displacement has exactly one command.]

#pagebreak()
#h2[Coordinate recovery]
To find $[x]_B$, solve $P c=x$. The notation $c=P^(-1)x$ names the inverse operation. For a single right-hand side we can solve directly.

#worked(4,"Deriving a controller",[
  Find the command that produces an arbitrary displacement $(u,v)$ using the original motors. Test it on $(5,3)$ and $(0,1)$.
],[
  Write $2c_1+c_2=u$ and $c_1+c_2=v$. Subtraction gives $c_1=u-v$. Substitute back to obtain $c_2=2v-u$. Hence
  $ [x]_B=mat(1,-1;-1,2)vec(u,v). $
  At $(5,3)$ the formula gives $(2,1)$. At $(0,1)$ it gives $(-1,2)$. Running the first motor backwards cancels the eastward part of two second-motor steps.
])
#task(4)[Recover the command for $(-3,2)$. Check by multiplying by $P$. Then apply the recovery formula to $b_1$ and $b_2$. What must those two results be?]

*Why projections can mislead.* The second motor also moves the robot along the first motor’s direction. Can we still recover each coefficient by projecting onto its own line?

#worked(5,"Testing a proposed shortcut",[
  A colleague proposes $c_1=(x dot b_1)/(b_1 dot b_1)$. Test this on $x=b_2$.
],[
  The proposal gives $3/5$, yet $b_2=0b_1+1b_2$. The first coefficient is zero.
])
#task(5)[Insert $x=c_1 b_1+c_2 b_2$ into the proposed shortcut. Which term causes the error? When would the shortcut work for every input?]

#pagebreak()
*Coordinates beyond the plane.* Choose a reference basis. Each column of $P$ describes a new basis element in that reference basis.

#worked(6,"Recentering a quadratic",[
  In the space of polynomials of degree at most two, use the reference list $(1,t,t^2)$ and the new list $H=(1,t-1,(t-1)^2)$. Find the new coordinates of $p(t)=2+3t+t^2$.
],[
  The expansion $(t-1)^2=1-2t+t^2$ gives the third column.
  $ mat(1,-1,1;0,1,-2;0,0,1)vec(c_1,c_2,c_3)=vec(2,3,1). $
  The triangular matrix has three pivots, so $H$ is a basis. From the last row upwards we get $c_3=1$, $c_2=5$ and $c_1=6$. Thus
  $p(t)=6+5(t-1)+(t-1)^2$.
  Setting $t=1$ immediately checks the first coefficient.
])
#task(6)[Find $[q]_H$ for $q(t)=t^2-4t+1$. Verify by expansion. Why is the last coefficient unchanged by recentering?]

#worked(7,"Returning to the camera",[
  In Section 4 the basis was $K=(k,e_1,e_2)$ with $k=(1,-1,1)$. Find the coordinates of the pixel $(2,5,1)$ by solving with the basis matrix.
],[
  $ mat(1,1,0;-1,0,1;1,0,0)vec(c_1,c_2,c_3)=vec(2,5,1). $
  The last row gives $c_1=1$. The others give $c_2=1$ and $c_3=6$.
])
#task(7)[Replace the pixel by $(0,7,-1)$. Which coordinates change? Explain the result using the kernel.]

#pagebreak()
#h2[Two different frames]
A surveyor uses diagonal directions $C=(d_1,d_2)$ with $d_1=(1,1)$ and $d_2=(1,-1)$. Let $Q$ have these columns. To translate motor commands into survey coordinates, first recover the displacement, then express it in $C$.
#picture("convert.svg",[The arrows convert descriptions. The robot remains at the same location.])

#worked(8,"Translating a command",[
  The controller sends $(2,1)$ in $B$. Recover its coordinates in $C$. How can we check the answer?
],[
  Multiplication by $P$ gives $(5,3)$. Solve $a+b=5$ and $a-b=3$. Adding gives $2a=8$, then $b=1$. Thus
  $ [x]_C=vec(4,1), quad 4(1,1)+(1,-1)=(5,3). $
  Both descriptions reconstruct the same displacement.
])
#task(8)[Convert the motor command $(1,-1)$ into $C$ coordinates. Explain why fractional coordinates are natural even though every entry of the two basis matrices is an integer.]

*One matrix for the whole conversion.* The equality $P[x]_B=Q[x]_C$ gives
$ [x]_C=Q^(-1)P[x]_B, quad M_(C arrow.l B)=Q^(-1)P. $
The subscript reads from right to left. Start in $B$ and finish in $C$. The reverse conversion is $M_(B arrow.l C)=P^(-1)Q$. The round trip gives the identity since $P^(-1)Q Q^(-1)P=I$.

#task(9)[Starting with the survey coordinates $(2,-1)$, recover the standard displacement and the motor command. Verify by converting the command back to survey coordinates.]

#pagebreak()
*Build the conversion one column at a time.* The first $B$ coordinate vector $e_1$ describes $b_1$, so the first column of $M_(C arrow.l B)$ must be $[b_1]_C$. The same argument works for every column. We can solve $Q M=P$ with several right-hand sides.

#worked(9,"Checking the direction",[
  Compute the conversion matrix for the two frames by expressing each motor step in the survey basis.
],[
  Since $b_1=(2,1)=(3/2)d_1+(1/2)d_2$ and $b_2=d_1$, we get
  $ M_(C arrow.l B)=mat(3/2,1;1/2,0). $
  The second column gives a quick check. A command using only the second motor becomes a single step along the first survey direction. Also $M_(C arrow.l B)vec(2,1)=vec(4,1)$ as before.
])
#task(10)[Express $d_1,d_2$ in the motor basis. Assemble the reverse matrix and multiply it by the forward matrix. What does each column of the result tell you?]

*Changing a description or moving a vector?* The same numerical array can appear in either calculation. Keep track of what its input and output mean.

#worked(10,"Two meanings of a quarter turn",[
  Let $R=mat(0,-1;1,0)$. Compare rotating the vector $(3,1)$ anticlockwise by a quarter turn with expressing the fixed vector in axes rotated anticlockwise by a quarter turn.
],[
  Moving the vector gives $R vec(3,1)=vec(-1,3)$ in the original axes. For the new axes, the basis columns are $(0,1)$ and $(-1,0)$. Solve $R c=vec(3,1)$ to get $c=(1,-3)$. The check is $1(0,1)-3(-1,0)=(3,1)$.
])
#task(11)[Repeat both calculations for $(0,2)$. Which physical arrow changes? Explain why the two calculations use inverse matrices.]

#pagebreak()
#h2[Similarity]
We can now describe a whole transformation in a new basis. Let $T:RR^n arrow.r RR^n$ have standard matrix $A$. Suppose a controller stores both its input and its output in basis $B$, whose columns form $P$. What matrix should it apply directly to the stored column $c$?

Start with $x=P c$. After applying $T$, the standard output is $A P c$. If its stored coordinates are $d$, the same output equals $P d$. Therefore
$ P d=A P c quad arrow.r.double quad d=P^(-1)A P c. $
This holds for every input $c$, so the matrix of $T$ in basis $B$ is
$ [T]_B=P^(-1)A P. $
Two square matrices related by such a formula with an invertible $P$ are called *similar*. They describe the same linear operation in different bases.

#worked(11,"A reflection in diagonal coordinates",[
  Reflect in the line $y=x$. In standard coordinates the rule is $T(u,v)=(v,u)$. Find its matrix in the survey basis $C$.
],[
  The direction $d_1=(1,1)$ stays fixed. The direction $d_2=(1,-1)$ reverses. In survey coordinates their images are $(1,0)$ and $(0,-1)$. Thus
  $ [T]_C=mat(1,0;0,-1). $
  The reflection keeps the coefficient along the mirror and negates the other one.
])
#align(center,image("reflection.svg",width:65%))
#task(12)[Compute $Q^(-1)A Q$ for the reflection. Apply the result to $[x]_C=(4,1)$ and reconstruct the reflected displacement.]

#pagebreak()
*Checking a proposed matrix.* If $D=[T]_B$, multiply the similarity formula on the left by $P$ to obtain $P D=A P$. This tests two routes. We may transform the stored coordinates first and then reconstruct, or reconstruct first and transform in standard coordinates.

#worked(12,"The same reflection in motor coordinates",[
  For $P=mat(2,1;1,1)$ find $D$ for the reflection in Example 5.11. Check the command $(2,1)$ using both routes.
],[
  Reflection sends $b_1$ to $(1,2)$ and $b_2$ to $(1,1)$. Recover their motor coordinates.
  $ D=mat(1,-1;-1,2)mat(1,1;2,1)=mat(-1,0;3,1). $
  Follow the stored command through $D$ and then $P$.
  $ D vec(2,1)=vec(-2,7), quad P vec(-2,7)=vec(3,5). $
  The other route gives $P vec(2,1)=vec(5,3)$ followed by the swap to $(3,5)$. The command looks very different from the survey output $(4,-1)$, yet both describe the same reflected displacement.
])
#task(13)[Check $P D=A P$ on both columns. Square $D$ and interpret the result geometrically. Why would a test on $b_2$ alone be weak?]

*Repeated operations.* Applying a stored rule twice gives
$ D^2=(P^(-1)A P)(P^(-1)A P)=P^(-1)A^2 P. $
The middle conversions cancel. Repeating the argument gives $D^m=P^(-1)A^m P$ for any positive integer $m$. This is useful if a convenient basis turns a complicated step into independent updates.

#task(14)[A process doubles the first survey coordinate and halves the second at each step. Starting at $(5,3)$ in standard coordinates, predict the standard vector after three steps without forming a standard matrix power.]

#pagebreak()
*What if the input and output spaces differ?* For $A$ of size $m times n$, choose an input basis with matrix $P$ of size $n times n$ and an output basis with matrix $Q$ of size $m times m$. Exactly the same reasoning gives
$ [T(x)]_C=Q^(-1)A P[x]_B. $
Here $P$ and $Q$ can be chosen independently. Similarity is the special case of an operator on one space with the same basis on both sides.

#worked(13,"Making an invisible direction explicit",[
  For the camera rule $T(r,g,b)=(g+b,r-b)$ use the input basis $K=(k,e_1,e_2)$ of Example 5.7. Keep standard output coordinates. Find the new matrix.
],[
  The output conversion is the identity. The input matrix contains the invisible direction first.
  $ mat(0,1,1;1,0,-1)mat(1,1,0;-1,0,1;1,0,0)=mat(0,0,1;0,1,0). $
  The zero column makes the loss of one input direction visible. Coordinates $(1,1,6)$ give $(6,1)$ before the camera offset, as expected.
])
#task(15)[Keep the camera input basis but use the survey basis $C$ for the two outputs. Find the new two-by-three array. Check its action on $(1,1,6)$ by reconstructing the standard output.]

#worked(14,"Can a change of basis improve rank?",[
  Could a different choice of coordinates give the camera three independent output directions?
],[
  Changing the input basis still lets us visit every input. Changing the output basis carries independent output vectors to independent coordinate columns. The image dimension stays 2. The lost direction can move to another coordinate description but it cannot disappear.
])
#task(16)[Show directly that $Q^(-1)A P c=0$ exactly when $P c$ belongs to the kernel of $A$. Explain why this preserves nullity.]

#pagebreak()
#h2(numbered:false,outlined:false)[Summary]
- Put basis vectors in columns. With $P$ built from $B$, reconstruct using $x=P[x]_B$ and recover coordinates by solving $P c=x$.
- From $B$ to $C$ use $Q^(-1)P$. Column $j$ is the description of $b_j$ in $C$.
- Moving a vector changes the physical arrow. Changing the basis changes the numbers used to describe it.
- The matrix in new input and output bases is $Q^(-1)A P$. With one basis on both sides we obtain $D=P^(-1)A P$. Check by verifying $P D=A P$.

#h2(numbered:false)[Exercises]
#prompt("5.1")[Let $B=((1,2),(3,1))$. Reconstruct $x$ from $[x]_B=(2,-1)$. Reverse the basis order. Which new coordinates describe the same vector? Which vector would the unchanged numbers describe?]
#prompt("5.2")[For $B=((1,1),(2,-1))$ find the coordinates of $(7,1)$ and derive a recovery formula for arbitrary $(u,v)$. Test it on the two basis vectors.]
#prompt("5.3")[A robot uses steps $(1,1)$ and $(1,1+h)$. For which $h$ is this a basis? Find the command for $(0,1)$ when $h=1/10$ and $h=1/100$. Explain why nearly parallel motors may require large settings.]
#prompt("5.4")[Use $H=(1,t-2,(t-2)^2)$. Build the matrix taking $H$ coordinates to standard polynomial coefficients. Recover the coordinates of $3t^2-5t+4$. Check by evaluating at 2 and expanding.]
#prompt("5.5")[Use $B=((1,1),(0,1))$ and $C=((1,0),(1,1))$. Find both conversion matrices by describing the basis vectors of one list in the other. Check a round trip starting with $[x]_B=(3,-2)$.]

#pagebreak()
#prompt("5.6")[A physical displacement is $(4,-2)$. A new pair of axes has columns $(0,-1)$ and $(1,0)$. Compute the coordinates in those axes. Compare with physically rotating the displacement clockwise through a quarter turn.]
#prompt("5.7")[A map from the plane to the line is $T(x,y)=2x-y$. Express its output in units of 3 and its input in the basis $((1,1),(2,0))$. Give the matrix and check on the input coordinates $(3,-1)$.]
#prompt("5.8")[For $T(x,y)=(x+y,y)$ use the ordered basis $((1,0),(1,2))$. Find the matrix by following the two basis vectors. Verify $P D=A P$. What does $D^3$ do to $(0,1)$ in this basis?]
#prompt("5.9")[An operator has matrix $D=mat(3,0;0,1)$ in the basis $((1,1),(1,-1))$. Recover the standard matrix and compute the result of applying the operator twice to $(2,0)$ in standard coordinates.]
#prompt("5.10")[Suppose $D=P^(-1)A P$. Prove that $A^2=A$ implies $D^2=D$. Can a nonidentity matrix be similar to the identity? Justify.]
#prompt("5.11")[Let $N$ take $B$ coordinates to $C$ coordinates. Derive the formula for the matrix of an operator in $C$ given its matrix $D$ in $B$. Explain the position of the inverse by tracking one input. Check your formula for the reflection and the two robot frames.]
#prompt("5.12")[An instrument applies $A=mat(2,1;1,2)$ in standard coordinates. It stores inputs and outputs in the basis $B=((1,0),(1,1))$.
  + Starting with $x=P c$, derive the stored matrix without assuming the similarity formula.
  + Compute that matrix and verify both columns.
  + For the stored input $(2,-1)$, give the output in both frames. Verify by applying $A$ directly to the physical input.
  + A programmer uses $P A P^(-1)$ instead. Test this rule on the first stored unit vector.
]
#h2(numbered:false,outlined:false)[Looking ahead]
Each row of $P^(-1)$ extracts one coordinate from a vector. In Section 6 we will study these individual measuring rules as linear functionals.
