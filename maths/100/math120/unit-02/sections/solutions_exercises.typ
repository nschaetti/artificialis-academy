#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2
#h1(numbered:false)[Solutions to exercises]
#h2(numbered:false,outlined:false)[Section 1]
#solution("1.1")[The station implements $T:RR^3 arrow.r RR^2$ with
$ T(x,y,z)=(x-y,(x+y+z)/3), quad A=mat(1,-1,0;1/3,1/3,1/3). $
The given input gives $(3,5)$. For a target $(r,s)$ choose $y=0$, $x=r$ and $z=3s-r$. The difference is $r$ and the average is $s$. This construction reaches every pair in the codomain.]
#solution("1.2")[Linearity gives
$ T(2u-3v)&=2(3,-1)-3(2,4)=(0,-14), \
 T((u+v)/2)&=((3,-1)+(2,4))/2=(5/2,3/2). $
The midpoint result still holds for an affine map since the weights sum to 1. In the first expression the weights sum to $-1$. With offset $b$, the true value would be $2T(u)-3T(v)+2b$. Without the offset the two outputs alone do not generally determine it.]
#solution("1.3")[For $u=(x,y,z)$ and $v=(r,s,t)$,
$ T(u+v)&=(2x+2r-y-s,y+s+3z+3t) \
 &=(2x-y,y+3z)+(2r-s,s+3t). $
This is $T(u)+T(v)$. For scaling,
$ T(a u)=(2a x-a y,a y+3a z)=a T(u). $
The rows of $mat(2,-1,0;0,1,3)$ reproduce the two components, independently confirming linearity.]
#solution("1.4")[
  + Swapping coordinates is multiplication by $mat(0,1;1,0)$, a linear map.
  + The identity plus $(1,-2)$ is affine. It fails $S(0)=0$ since $S(0,0)=(1,-2)$.
  + $Q(2,0)=(4,0)$ differs from $2Q(1,0)=(2,0)$. Homogeneity fails. Since $Q(0)=0$, any affine representation would have zero offset and be linear. This contradiction rules out affinity too.
]

#pagebreak()
#solution("1.5")[The two codomains can be $RR^2$ for $E$ and $RR$ for $F$. For arbitrary $p,q$,
$ E(a p+b q)&=(a p(0)+b q(0),a p(1)+b q(1)) \
 &=a E(p)+b E(q). $
For $p(t)=1$ we get $F(p)=1$, but $F(2p)=2(2)=4$ differs from $2F(p)=2$. Multiplying two readings introduces a nonlinear interaction.]
#solution("1.6")[One rule is $L(t)=3t$. To keep the three checked values, add a term that vanishes at each checked input. For instance,
$ T(t)=3t+t(t-1)(t-2). $
At 0, 1 and 2 one factor in the extra term vanishes. At 3 the result is $9+6=15$, whereas $3T(1)=9$. The checks are insufficient to establish linearity.]
#solution("1.7")[The input displacement is $h=(1,-1,1)$. Its predicted effect is $A h=(1-2-1,-3+1)=(-2,-2)$. The two direct outputs are
$ T(1,0,2)&=(-1,2)+(4,-2)=(3,0), \
 T(2,-1,3)&=(-3,0)+(4,-2)=(1,-2). $
The second minus the first agrees with the prediction. The offset has two entries. It can be added to the output, while the input has three entries.]
#solution("1.8")[Subtracting the centre gives $(x-2,y-1)$. Rotating gives $(1-y,x-2)$. Adding the centre gives
$ T(x,y)=(3-y,x-1)=(-y,x)+(3,-1). $
This is affine with nonzero offset. The centre maps to $(3-1,2-1)=(2,1)$ as required. A rotation about this centre fixes the centre but moves the origin.]

#pagebreak()
#solution("1.9")[The offset would have to be $T(0,0)=(4,-3)$. The only possible linear part is $L(x,y)=(2x-y,x y)$. Compute
$ L(1,0)+L(0,1)=(2,0)+(-1,0)=(1,0), $
whereas $L(1,1)=(1,1)$. The candidate fails additivity. Subtracting any other offset would already fail the zero test, so $T$ is not affine.]
#solution("1.10")[Write $T(x)=L(x)+c$. By linearity of $L$,
$ T((1-s)u+s v)&=(1-s)L(u)+s L(v)+c \
 &=(1-s)(L(u)+c)+s(L(v)+c) \
 &=(1-s)T(u)+s T(v). $
The second equality uses $(1-s)+s=1$. At $s=3/2$ the point is $v+(v-u)/2$. It lies beyond $v$, a further half-segment in the direction from $u$ to $v$.]
#solution("1.11")[At $x$, the score rises from 1 to 3. Both scores are positive, so the activated output rises by 2 as well. At $y$, the score rises from $-3$ to $-1$. Both are negative, so the activated output stays at zero.
#align(center,table(columns:4,inset:5pt,stroke:.5pt+white,
 fill:(i,j)=>if j==0 {rgb("#C9E1F5")} else {rgb("#EDF5FA")},
 [Start],[Score before and after],[Score change],[Output change],
 [$x$],[$1 arrow.r 3$],[$2$],[$2$],
 [$y$],[$-3 arrow.r -1$],[$2$],[$0$]))
The same displacement always raises the affine score by 2. Its effect after clipping depends on the starting point, so the activated map is not affine on the entire plane.]
#solution("1.12")[Set $x=0_V$. The hypothesis gives $T(h)-T(0_V)=L(h)$ for every $h$. Rearranging,
$ T(h)=L(h)+T(0_V). $
This is affine with the specified linear part. If $T(0_V)=0_W$, it reduces to $T=L$ and is linear. The earlier counterexample assumed only preservation of zero. Squaring fails the additional displacement hypothesis since a step of one produces a change of $2x+1$.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 2]
#solution("2.1")[Place the three pairs in order as columns to obtain $A=mat(1,3,-1;-2,0,4)$. The column calculation is
$ 2(1,-2)-(3,0)+3(-1,4)=(-4,8). $
The first row gives $2-3-3=-4$ and the second gives $-4+0+12=8$. Both methods give the same output.]
#solution("2.2")[The standard images are $(1,2,0)$ and $(-1,1,3)$. The product
$ mat(1,-1;2,1;0,3) vec(-1,4)=vec(-5,2,12) $
agrees with direct evaluation of $(-1-4,2(-1)+4,3(4))$.]
#solution("2.3")[Since $(0,1)=(1,1)-(1,0)$, its image is $(5,3)-(2,-1)=(3,4)$. Hence
$ A=mat(2,3;-1,4), quad A vec(-2,3)=vec(5,14). $
Alternatively $(-2,3)=-5(1,0)+3(1,1)$, giving $-5(2,-1)+3(5,3)=(5,14)$.]
#solution("2.4")[The images of $1,t,t^2$ are $(1,1)$, $(0,2)$ and $(0,4)$. The matrix is
$ mat(1,0,0;1,2,4). $
The polynomial $t^2-2t$ vanishes at both inputs. Its coordinate vector $(0,-2,1)$ therefore maps to zero. Several polynomials may have the same readings, but each basis polynomial has one specified output. These outputs uniquely fix the matrix.]
#solution("2.5")[The shift of 6 at height 4 gives $k=3/2$. The corners $(0,0),(1,0),(1,1),(0,1)$ become $(0,0),(1,0),(5/2,1),(3/2,1)$. The matrix $mat(1,3/2;0,1)$ has determinant 1, so the image area is one square unit.]

#pagebreak()
#solution("2.6")[The unit inputs become $(1,k)$ and $(0,1)$. The matrix is $mat(1,0;k,1)$. For $k=-2$, the point $(3,5)$ becomes $(3,5-6)=(3,-1)$. To reverse the operation, add twice the horizontal coordinate to the vertical one. This gives $(3,-1+6)=(3,5)$.]
#solution("2.7")[A horizontal shear with $k=1$ has determinant 1, yet it sends the vertical unit step to $(1,1)$ of length $sqrt(2)$. A reflection in the horizontal axis has matrix $mat(1,0;0,-1)$ and determinant $-1$. Its absolute determinant is 1, so it preserves area while reversing orientation.]
#solution("2.8")[The offset is $b=(-1,3)$. The image differences are $(1,4)-b=(2,1)$ and $(-2,5)-b=(-1,2)$. Thus
$ G(x,y)=mat(2,-1;1,2) vec(x,y)+vec(-1,3). $
The predicted image of $(2,-1)$ is $(5,0)+(-1,3)=(4,3)$. The later measurement differs by $(0,1)$. No single affine map can fit all four observations exactly.]
#solution("2.9")[The second reading is twice the first and adds no new constraint. Choose column 2 freely as $w=(a,b)$. Column 1 must then be $(3,1)-2w$. All compatible matrices are
$ mat(3-2a,a;1-2b,b), quad a,b in RR. $
Measuring $(0,1)$ fixes $w$ directly. Measuring any direction outside the line through $(1,2)$ would also complete a basis.]
#solution("2.10")[Construct the matrix with columns $w_1,dots.c,w_n$. Multiplication by this matrix is linear and selecting column $j$ gives the required $w_j$, proving existence. Any other linear map with these images agrees on every combination of the standard inputs, hence everywhere. If all columns vanish, the result is the unique zero map. Uniqueness of the rule does not require independence of the outputs.]

#pagebreak()
#solution("2.11")[Take $L(x,y)=(x,y)$ and $H(x,y)=(x,y+x y)$. The first is the identity. The product $x y$ vanishes at the origin and both standard unit points. Thus the two maps agree on the specified tests. At $(1,1)$ their outputs are $(1,1)$ and $(1,2)$. The failed identity is
$ H(e_1+e_2)=(1,2) != (1,1)=H(e_1)+H(e_2). $]
#solution("2.12")[
  *(a) Check the directions.* The two input columns give determinant $2(1)-1(1)=1$. They form a basis of the plane. Every input is a unique combination of these directions. Applying the same coefficients to the measured outputs defines a linear candidate and forces its value everywhere.

  *(b) Recover the standard images.* Subtract the second input from the first to obtain $e_1$. Subtract this vector from the second input to obtain $e_2$.
  $ T(e_1)&=(5,1)-(3,2)=(2,-1), \
    T(e_2)&=(3,2)-(2,-1)=(1,3). $
  The standard matrix is $A=mat(2,1;-1,3)$. Check the calibration by computing $2(2,-1)+(1,3)=(5,1)$ and $(2,-1)+(1,3)=(3,2)$.

  *(c) Test a new input.* The prediction is
  $ T(3,-1)=3(2,-1)-(1,3)=(5,-6). $
  This agrees with the reading. All three observations are consistent with the candidate. They do not prove that the device behaves linearly for every possible input.

  *(d) Compare a repeated direction.* A test at $(4,2)$ would have to give $(10,2)$ by homogeneity. If it did, the second observation would only repeat the first constraint. To see the freedom explicitly, choose the first column $w$ arbitrarily and set the second column to $(5,1)-2w$. Every such matrix fits both collinear tests.
]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 3]
#solution("3.1")[The intermediate triple gives one real number. From $RR^2$ to $RR$ we obtain $(u+v)-2v+(u-v)=2u-2v$, represented by $mat(2,-2)$. The reverse would supply a single number to a two-input rule.]
#solution("3.2")[For the single reading, $L D=mat(1/2,1/2)vec(1,1)=1$. For a pair,
$ D L=vec(1,1)mat(1/2,1/2)=mat(1/2,1/2;1/2,1/2). $
Only the first is an identity. The pairs $(2,0)$ and $(0,2)$ both give $(1,1)$ under the second product.]
#solution("3.3")[Applying $B$ to the columns gives $(1,4)$ and $(2,-1)$. Hence
$ B A=mat(1,2;4,-1), quad (B A)vec(2,-1)=vec(0,9). $
As a check, $A(2,-1)=2(1,2,0)-(-1,1,3)=(3,3,-3)$. Applying $B$ gives $(3-3,6+3)=(0,9)$.]
#solution("3.4")[Write $J(x,y)=(x,-y)$ and $S(x,y)=(x+2y,y)$. Reflection first gives $S J=mat(1,-2;0,-1)$. Shearing first gives $J S=mat(1,2;0,-1)$. The unit vertical vector goes to $(-2,-1)$ and $(2,-1)$ respectively. The horizontal components agree exactly when $4y=0$, giving the entire horizontal axis.]
#solution("3.5")[Each entry costs as many multiplications as the shared dimension. Forming $B A$ costs $3 dot 80 dot 4=960$ and multiplying by $C$ costs $2 dot 80 dot 3=480$, for 1440. Forming $C B$ costs $2 dot 4 dot 3=24$, followed by $2 dot 80 dot 4=640$, for 664. Associativity guarantees the same result in exact arithmetic because both groupings have the same action on every basis vector.]

#pagebreak()
#solution("3.6")[Substitute the first output pair into the second rule in each order.
$ G(F(x,y)) &= (-(y-3)+2,2x+1+4)=(5-y,2x+5), \
  F(G(x,y)) &= (2(-y+2)+1,x+4-3)=(5-2y,x+1). $
Zero travels via $(1,-3)$ to $(5,5)$ in the first order and via $(2,4)$ to $(5,1)$ in the second.]
#solution("3.7")[Translation first gives $B(x+a)=B x+B a$. Translation last gives $B x+a$. Equality for all $x$ implies $B a=a$ by setting $x=0$. Conversely, substitution of this condition proves equality everywhere. Reflection swaps the coordinates, so the fixed shifts are $(t,t)$ for any real $t$.]
#solution("3.8")[Expand to get $2(u+2v-1)+3u-v+2-3=5u+3v-3$. With the threshold, take $(0,0),(1,0),(2,0)$. The first hidden coordinate before thresholding is $-1,0,1$ respectively. The scores become $-1,2,7$. The increments 3 and 5 differ even though the input steps are identical.]
#solution("3.9")[The two contributions are
$ mat(1,0;2,1)vec(2,-1)=vec(2,3), quad mat(2,-1;0,3)vec(3,1)=vec(5,3). $
Their sum is $(7,6)$. Removing the second contribution changes the result by $(-5,-3)$, leaving $(2,3)$.]
#solution("3.10")[Use a column for each pair. Then
$ mat(1,2;1,-1)mat(1,0,1;0,1,1)+mat(1,1,1;-2,-2,-2)=mat(2,3,4;-1,-3,-2). $
Subtract column two from column three to get $(1,1)$. The input difference is $(1,0)$, so this agrees with the first matrix column.]

#pagebreak()
#solution("3.11")[Row $j$ of $Z$ is $x_j^T$. Each output entry $i$ is the sum of the products of that row with the entries of row $i$ of $A$, plus $a_i$. To use ordinary matrix multiplication, make row $i$ of $A$ into column $i$ of $A^T$. Thus
$ Y=Z A^T+bold(1)_q a^T. $
Both terms have shape $q times m$. The second repeats one row of biases. If $m=n$, then $Z A$ also fits. For example, take $A=mat(1,2;0,1)$ and a row $(1,0)$ with zero bias. The correct result is $(1,0)$ from the first column of $A$. Multiplication by $A$ on the right would return $(1,2)$.]
#solution("3.12")[Read the coefficients in red, green, blue order. The first stage has
$ A=mat(1,1,0;0,1,1;1,0,-1), quad a=vec(2,-1,3). $
The selector and its offset are
$ B=mat(0,1,0;0,0,1), quad b=vec(4,-2). $
Left multiplication selects the last two rows. It also selects the last two entries of the first bias, so
$ B A=mat(0,1,1;1,0,-1), quad B a+b=vec(-1,3)+vec(4,-2)=vec(3,1). $
The single rule is $(g+b_"blue"+3,r-b_"blue"+1)$, where $b_"blue"$ denotes the input blue channel. At $(2,5,1)$ it gives $(9,2)$. The first stage alone gives $(9,5,4)$. Keeping $(5,4)$ and adding $(4,-2)$ confirms $(9,2)$.

Reversing the same stages would feed two channels to a three-channel mixer. Even redesigning the mixer cannot compensate for discarding red first. For example, $(2,5,1)$ and $(3,5,1)$ have identical green and blue readings but different required outputs $(9,2)$ and $(9,3)$.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 4]
#solution("4.1")[Set $y=t$. Zero output requires $x=-2t$ and $z=t$, giving the kernel basis $(-2,1,1)$. The first and third standard inputs give $(1,0)$ and $(0,-1)$. These form an image basis, so $1+2=3$. For $(4,1)$ we need $(4-2t,t,t-1)$. Taking $t=0,1$ gives $(4,0,-1)$ and $(2,1,0)$.]
#solution("4.2")[Write the output as $(u,v,w)$. It must satisfy $v=2u$ and $w=-u$. Conversely, $(u,0)$ produces every such triple. For $(2,4,-2)$ solve $x-y=2$ to get the line $(2,0)+t(1,1)$. The second target violates $w=-u$, so its fibre is empty.]
#solution("4.3")[Subtract twice row one from row two and three times row one from row three. The last two rows both become $(0,0,1,1)$. Subtract one from the other and clear the third entry of row one.
$ mat(1,2,0,2;0,0,1,1;0,0,0). $
With $x_2=s$ and $x_4=t$ the solutions are
$ x=s(-2,1,0,0)+t(-2,0,-1,1). $
The two free entries show that these vectors are independent. Original columns 1 and 3 give $(1,2,3)$ and $(1,3,4)$ as an image basis. The original third row is the sum of the first two, so every output satisfies $w=u+v$. The reduced pivot columns $(1,0,0)$ and $(0,1,0)$ both violate this relation.]
#solution("4.4")[Write $p(t)=a+b t+c t^2$. Vanishing at 0 and 1 gives $a=0$ and $b=-c$. The kernel consists of all multiples of $t^2-t$. For any pair $(u,v)$ take $p(t)=u+(v-u)t$. This already belongs to $cal(P)_1$, where the kernel contains only zero. The restricted map is therefore bijective.]

#pagebreak()
#solution("4.5")[Zero output forces $x=y=-z$. Take $k=(-1,-1,1)$ and append $e_1,e_2$. The third coordinate of a combination fixes the coefficient of $k$, and the first two then determine the remaining coefficients uniquely. In particular
$ (2,-1,4)=4k+6e_1+3e_2. $
Since $T(k)=0$, the output is $6(1,0)+3(0,1)=(6,3)$. Direct substitution gives $(2+4,-1+4)$ as expected.]
#solution("4.6")[With nullity 3 the rank is $7-3=4$, the full target dimension. Every output occurs and each fibre has three parameters. With nullity 4 the rank is 3, so some outputs have empty fibres. Each attainable output has a four-parameter fibre.]
#solution("4.7")[Suppose $F(u)=F(v)$. Applying $G$ gives equal composite outputs. Injectivity of the composite yields $u=v$. For the second assertion, choose any target $w$. Surjectivity of the composite gives some $u$ with $G(F(u))=w$. Thus $F(u)$ is a preimage under $G$.

Take $F(t)=(t,0)$ from the line to the plane and $G(x,y)=x$ back to the line. The composite is the identity. Yet $G$ identifies $(0,0)$ and $(0,1)$, and $F$ misses $(0,1)$.]
#solution("4.8")[Subtract twice the first reading from the second to obtain $a z$. When $a != 0$ the two rows are independent, so rank is 2 and nullity 1. The target requires $x+y=1$ and $a z=3-2=1$. All solutions are $(1-t,t,1/a)$.

When $a=0$ the second reading is twice the first. Rank is 1 and nullity 2. The requested pair violates this constraint and has no preimage.]
#solution("4.9")[The change $(u,v)$ produces $(u-2v,2u-4v)$. The invisible changes are $t(2,1)$. For $(5,3)$ both equations reduce to $x-2y=2$, so the fibre is $(2,0)+t(2,1)$. For zero they would require both $x-2y=-3$ and $x-2y=1/2$. The zero output is impossible.]

#pagebreak()
#solution("4.10")[Two pairs have the same class precisely when their coordinate differences agree. The first two give 1 and the third gives $-1$. Calculating with representatives gives
$ 2[(2,1)]-[(1,2)]=[(4,2)-(1,2)]=[(3,0)]. $
This is the line $x-y=3$. Its label also follows from $2 dot 1-(-1)=3$.]
#solution("4.11")[If $F(u)=0$ then $G(F(u))=G(0)=0$. This proves kernel inclusion. Every composite output is $G(v)$ for $v=F(u)$, proving image inclusion. Thus the composite rank is at most the rank of $G$. Using rank–nullity on the common domain $U$,
$ dim U-dim(ker(G compose F)) <= dim U-dim(ker F). $
This bounds the composite rank by the rank of $F$ as well.

On the plane take $F(x,y)=(x,0)$ and $G(x,y)=(0,y)$. Each has rank 1. The first image lies entirely in the second kernel, so the composite has rank 0.]
#solution("4.12")[Set $c=u,d=v$. To reach $(s,t)$ solve $a=s-u$ and $b=t-u-v$. Hence all inputs have the form
$ (s,t,0,0)+u(-1,-1,1,0)+v(0,-1,0,1). $
The final two coordinates show independence of the two directions. Taking $s=t=0$ shows that they span the kernel $K$. Taking $u=v=0$ shows that every pair is reached.

For $(5,2)$ one representative is $(5,2,0,0)$. Taking $u=v=1$ gives $(4,0,1,1)$ and indeed $(4+1,0+1+1)=(5,2)$.

The inverse of the induced map sends $(s,t)$ to $[(s,t,0,0)]$. Applying the induced map returns $(s,t)$. In the other order we start with $[x]$ and get $[(a+c,b+c+d,0,0)]$. The original representative minus this one is $(-c,-c-d,c,d)$, a member of $K$. We have recovered $[x]$.

With three readings the rank is at most 3. Four input coordinates therefore leave nullity at least 1. One extra linear reading cannot suffice.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 5]
#solution("5.1")[The vector is $2(1,2)-(3,1)=(-1,3)$. When the directions exchange places the coefficients must move with them, giving $(-1,2)$. Keeping the numbers unchanged instead gives $2(3,1)-(1,2)=(5,0)$.]
#solution("5.2")[Solve $a+2b=u$ and $a-b=v$. Subtracting gives $3b=u-v$, then $a=v+b$. Thus
$ [x]_B=1/3 vec(u+2v,u-v). $
At $(7,1)$ we get $(3,2)$. Indeed $3(1,1)+2(2,-1)=(7,1)$. Substituting $(1,1)$ and $(2,-1)$ gives $(1,0)$ and $(0,1)$ respectively.]
#solution("5.3")[The determinant is $h$, so the two columns form a basis exactly when $h != 0$. The first coordinate gives $a+b=0$ and the second then gives $h b=1$. The command is $(-1/h,1/h)$. For the two specified values this gives $(-10,10)$ and $(-100,100)$. A unit of the second motor paired with a reversed unit of the first produces only $(0,h)$. Small $h$ demands many such pairs.]
#solution("5.4")[Expand $t-2$ and $(t-2)^2$ to build the matrix. Solve from the bottom upwards.
$ mat(1,-2,4;0,1,-4;0,0,1)vec(a,b,c)=vec(4,-5,3). $
We get $c=3$, $b=-5+12=7$ and $a=4+14-12=6$. At 2 the original polynomial gives $12-10+4=6$. Expanding $6+7(t-2)+3(t-2)^2$ gives $3t^2-5t+4$.]
#solution("5.5")[Here $b_1=d_2$ and $b_2=d_2-d_1$, where $d_1,d_2$ denote the two directions of $C$. Conversely $d_1=b_1-b_2$ and $d_2=b_1$. Thus
$ M_(C arrow.l B)=mat(0,-1;1,1), quad M_(B arrow.l C)=mat(1,1;-1,0). $
The first takes $(3,-2)$ to $(2,1)$. The second returns $(3,-2)$. Both descriptions reconstruct $(3,1)$.]

#pagebreak()
#solution("5.6")[Solve $a(0,-1)+b(1,0)=(4,-2)$ to get $(a,b)=(2,4)$. A physical clockwise turn instead gives $4(0,-1)-2(1,0)=(-2,-4)$ in the original axes. The first pair describes the unchanged displacement, while the second describes a new displacement.]
#solution("5.7")[The basis images are $2-1=1$ and $4-0=4$. In units of 3 the matrix is $mat(1/3,4/3)$. It sends $(3,-1)$ to $-1/3$, representing a physical output of $-1$. The input itself is $3(1,1)-(2,0)=(1,3)$ and $2-3=-1$.]
#solution("5.8")[The first basis vector is fixed. The second maps to $(3,2)=2(1,0)+(1,2)$. Hence
$ D=mat(1,2;0,1), quad P D=mat(1,3;0,2)=A P. $
Each step adds twice the second coordinate to the first. In three steps $(0,1)$ becomes $(6,1)$ in this basis, representing $(7,2)$ in standard coordinates.]
#solution("5.9")[From $D=P^(-1)A P$ we obtain
$ A=P D P^(-1)=1/2 mat(1,1;1,-1)mat(3,0;0,1)mat(1,1;1,-1)=mat(2,1;1,2). $
The standard input $(2,0)$ has basis coordinates $(1,1)$. Two steps give $(9,1)$ in that basis, hence $(10,8)$ in standard coordinates. Direct multiplication goes via $(4,2)$ to the same result.]
#solution("5.10")[Cancel the middle factors to obtain
$ D^2=P^(-1)A P P^(-1)A P=P^(-1)A^2 P=P^(-1)A P=D. $
If $P^(-1)A P=I$, multiply by $P$ on the left and $P^(-1)$ on the right. Then $A=P I P^(-1)=I$. Only the identity is similar to the identity.]

#pagebreak()
#solution("5.11")[Start with $C$ coordinates $z$. The arrow $N$ goes from $B$ to $C$, so first apply $N^(-1)$ to obtain the input for $D$. The result $D N^(-1)z$ is still in $B$. Converting it back gives $N D N^(-1)z$. Thus the operator matrix in $C$ is $N D N^(-1)$.

For the motor and survey frames we obtain
$ mat(3/2,1;1/2,0)mat(-1,0;3,1)mat(0,2;1,-3)=mat(1,0;0,-1). $
The result keeps the coordinate along the mirror and reverses the other, agreeing with the geometric calculation.]
#solution("5.12")[Write $d$ for the stored output. Its physical displacement is $P d$. Applying the instrument directly to the physical input gives $A x=A P c$. Equating the two descriptions yields
$ P d=A P c, quad d=P^(-1)A P c. $
Therefore the stored matrix is
$ D=mat(1,-1;0,1)mat(2,1;1,2)mat(1,1;0,1)=mat(1,0;1,3). $
For the first column, $A(1,0)=(2,1)$ is the sum of the two basis vectors. For the second, $A(1,1)=(3,3)$ is three times the second basis vector. These give $(1,1)$ and $(0,3)$ as stored columns.

With the supplied coordinates the stored result is $D vec(2,-1)=vec(2,-1)$. Reconstructing gives $(1,-1)$. The physical input was also $(1,-1)$, and applying $A$ yields $(2-1,1-2)=(1,-1)$. This test vector happens to be fixed.

For the programmer's rule the first unit vector is unchanged by $P^(-1)$, then becomes $(2,1)$ under $A$ and $(3,1)$ under $P$. The correct stored output was $(1,1)$. The failed unit test identifies the reversed conversions.]
