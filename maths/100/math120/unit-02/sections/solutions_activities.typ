#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2
#h1(numbered:false)[Solutions to activities]
#h2(numbered:false,outlined:false)[Section 1]
#solution("1.1")[Use $P_3:RR^2 arrow.r RR^3$ with
$ P_3(f,p)=(f+10p,f+30p,f+50p). $
The two prices $f,p$ vary. The three page counts stay fixed. Adding an order lengthens the output while the input still has two entries.]
#solution("1.2")[Write a possible output as $(a,b,c)$. It must satisfy $c=a+b$. Conversely, whenever this is true the input $(a,b)$ produces it. Thus the image is exactly the plane $c=a+b$. The first target lies in the plane since $2-1=1$. The second fails the same check.]
#solution("1.3")[For instance $p(t)=5$ and $q(t)=t+3$ both give 5 at 2. Every real number $r$ occurs since the constant polynomial $p(t)=r$ gives $L(p)=r$. An output can be attainable without identifying a unique input.]
#solution("1.4")[We have $u+v=(4,-1)$ so $R(u+v)=(4,1)$. Also $R(u)+R(v)=(1,2)+(3,-1)=(4,1)$. For the scaling check, $R(u/2)=R(1/2,-1)=(1/2,1)=R(u)/2$. The vertical coordinate changes sign and the horizontal one stays fixed.]
#solution("1.5")[For $u=(u_1,u_2)$ and $v=(v_1,v_2)$ the sum gives
$ Q(u+v)&=(-u_2-v_2,u_1+v_1) \
 &=(-u_2,u_1)+(-v_2,v_1)=Q(u)+Q(v). $
For a real scalar $a$, $Q(a u)=(-a u_2,a u_1)=a(-u_2,u_1)=a Q(u)$. Both identities hold for every input.]

#pagebreak()
#solution("1.6")[Evaluation distributes over polynomial combinations at both input values. Hence
$ M(a p+b q)&=a p(1)+b q(1)-a p(-1)-b q(-1) \
 &=a(p(1)-p(-1))+b(q(1)-q(-1)) \
 &=a M(p)+b M(q). $
The given polynomial takes values 6 at 1 and 0 at $-1$. The difference is 6. Only the odd term contributes to the difference.]
#solution("1.7")[The average change is $1/4-1/2+1/4=0$ and the contrast change is $-1+1=0$. Thus $F(h)=(0,0)$ and $F(x+7h)=F(x)+7F(h)=F(x)$. The filter is linear because it is a matrix map. It fails to distinguish the inputs because its null space contains a nonzero vector.]
#solution("1.8")[We obtain $P(0,0)=(0,0)$ and
$ P(f,p)=mat(1,10;1,30)vec(f,p). $
The matrix proves linearity. Here zero input removes both charges. In $C$ the input is the page count and the fixed setup fee remains even when that count is zero. The maps have different inputs.]
#solution("1.9")[Take $a=-1$ and $t=1$. Then $N(-1)=1$ whereas $-N(1)=-1$. For addition take 1 and $-1$. Their sum maps to 0, whereas the two absolute values add to 2. Testing only positive factors would have missed the first failure.]
#solution("1.10")[Choose $H(x,y)=x y$. It vanishes when either factor is zero. Yet $H(2,3)=6$. Additivity would give $H(2,0)+H(0,3)=0$ for that same point. The contradiction proves nonlinearity.]

#pagebreak()
#solution("1.11")[The rule is $T(x)=I_2 x+(-3,2)$, so the linear part is the identity and the offset is $(-3,2)$. Directly,
$ T(u+v)&=T(1,1)=(-2,3), \
 T(u)+T(v)&=(-2,2)+(-3,3)=(-5,5). $
The second expression includes an extra copy of the offset. The map is affine and fails additivity.]
#solution("1.12")[The corrected point is $(-1,1)$. The quarter-turn sends the old and new points to $(-3,-2)$ and $(-1,-1)$. With offset $(2,1)$ the outputs are $(-1,-1)$ and $(1,0)$. With offset $(20,-8)$ they are $(17,-10)$ and $(19,-9)$. Both differences are $(2,1)$. Each offset cancels within its own pair.]
#solution("1.13")[Choose $h=(2,0,0)$. Its weighted score is $2(2)=4$. With bias 5 the scores at $(1,4,2)$ and $(3,4,2)$ are 9 and 13. With bias $-7$ the scores are $2-4+6-7=-3$ and $6-4+6-7=1$. Both increases equal 4. Every $h=(r,2r-4,0)$ would work.]
#solution("1.14")[The input is $-u+2v=(8,4)$. Its image is $(-2,9)$. Combining the outputs gives $-(2,1)+2(0,5)=(-2,9)$ as well. Negative weights are allowed because the argument uses only the sum $-1+2=1$. The point lies beyond $v$ on the same line.]
#solution("1.15")[From $-2$ to $-1$ the output stays at zero, giving change 0. From 2 to 3 the output rises by 1. A fixed displacement has produced two different changes, which is impossible for an affine map. Each side of the threshold separately follows an affine rule.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 2]
#solution("2.1")[The first combination gives $-2(1,0)+3(1,1)=(1,3)$. The second gives $2(1,0)-(1,1)=(1,-1)$. A negative multiplier reverses the direction of the corresponding transformed step. For instance, subtracting the second image moves one unit left and one down.]
#solution("2.2")[Substituting $(1,0)$ and $(0,1)$ gives $(1,2,-1)$ and $(1,0,1)$. Each has three entries, one per output coordinate. The rule consists of weighted sums so it is linear. Three copies of the first image minus the second give $(2,6,-4)$.]
#solution("2.3")[Align the two responses as columns and multiply.
$ mat(1,1;2,0;-1,1) vec(3,-1)=vec(3-1,6,-3-1)=vec(2,6,-4). $
Writing the responses as rows gives a two-by-three array that would expect three input entries. This cannot represent the given map from the plane.]
#solution("2.4")[The change is twice column 1 minus column 2, giving $2(1,0,2)-(1,1,0)=(1,-1,4)$. The starting output is $(7,1,10)$. The new input $(6,2,2)$ gives $(8,0,14)$, whose difference from the original output agrees with the prediction.]
#solution("2.5")[Each standard input has exactly one entry equal to 1 and hence has mean $1/4$. Use the single row $mat(1/4,1/4,1/4,1/4)$. For instance $(1,-1,0,0)$ is nonzero and has mean zero.]
#solution("2.6")[The reversed basis gives coordinates $(4,-3,2)$. The first and last image columns are equal, so exchanging them leaves the array unchanged. In the order $(t,1,t^2)$ we instead obtain
$ mat(-1,1,1;1,1,1) vec(-3,2,4)=vec(9,3). $
The weights have moved with their corresponding columns. Only the order of the contributions has changed.]

#pagebreak()
#solution("2.7")[The horizontal shift is $8-2=6$. Since the height is $-3$, we need $-3k=6$ and hence $k=-2$. The matrix $mat(1,-2;0,1)$ sends $(1,2)$ to $(-3,2)$. Every point at height zero is fixed, so the proposed movement from $(5,0)$ to $(7,0)$ is impossible.]
#solution("2.8")[The determinant is $1(1)-0k=1$. The second column has length $sqrt(k^2+1)$. The columns have dot product $1(k)+0(1)=k$. Both are nonzero vectors, so their angle is a right angle exactly when $k=0$.]
#solution("2.9")[The height remains 4. The change in horizontal position was $(-1/2)(4)=-2$. Undoing this adds 2 to the observed horizontal coordinate. The original point was $(0,4)$. The forward map gives $(0-2,4)=(-2,4)$.]
#solution("2.10")[The incorrect product is $2(4,1)+3(5,2)=(23,8)$. Subtracting the correct $(11,4)$ leaves $(12,4)=4(3,1)$. Each raw tip already contains the offset. The coefficients add to 5, so the offset was counted five times instead of once.]
#solution("2.11")[Solve $a+b=3$ and $a-b=2$ to obtain $a=5/2$ and $b=1/2$. Thus
$ T(3,2)=5/2 (3,1)+1/2 (1,3)=(8,4). $
Using the measured images with standard coordinates $(3,2)$ would produce $3(3,1)+2(1,3)=(11,9)$. This is the image of $3u+2v=(5,1)$, a different input.]
#solution("2.12")[None. Homogeneity requires $T(2,0)=2T(1,0)=(4,2)$. The recorded $(4,3)$ violates that identity. Repeating a direction can disprove a model even when it cannot identify the whole map.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 3]
#solution("3.1")[Green enters each retained channel once. The predicted change is $(3,3)$. The new pixel $(4,5,1)$ becomes $(9,5,6)$, then $(9,6)$. Subtracting $(6,3)$ confirms the change.]
#solution("3.2")[Both outputs equal the mean, so an unchanged pair must have equal entries. Every $(t,t)$ indeed returns unchanged. The pair $(3,-3)$ has sum zero and returns as $(0,0)$. The sum does not record the difference between the channels.]
#solution("3.3")[The first test gives $H(1,2)=2$. Doubling would predict 4. In fact $F(2)=(2,4)$ gives $H(2,4)=8$. The composite is $2t^2$, so the second stage has invalidated the linearity argument.]
#solution("3.4")[Subtract the middle row of $M$ from its first and last rows.
$ Q M=mat(1,-1,0;0,-1,1)mat(1,1,0;0,1,0;0,1,1)=mat(1,0,0;0,0,1). $
The green contribution cancels. A redesigned program can return $(r,b)$ directly. Simply feeding two entries into the original mixer would still fail.]
#solution("3.5")[The product $B A$ is $50 times 50$ with 2500 entries. The product $C B$ is $3 times 3$ with nine entries. Use $(C B)A$ for the smaller intermediate. Either grouping produces $3 times 50$.]
#solution("3.6")[Equating $(-y,x+y)$ and $(x-y,x)$ gives $x=0$ from the first component and $y=0$ from the second. Only the origin works. For doubling, linearity gives $R(2x,2y)=2R(x,y)$ for every point, so the two operations commute.]

#pagebreak()
#solution("3.7")[The reversed composite is $F(G(x))=R x+(0,3)+(2,1)=R x+(2,4)$. Zero now goes to $(2,4)$ and $(1,0)$ to $(2,5)$, compared with $(-1,5)$ and $(-1,6)$. The linear part is still $R$ because the other linear part is the identity.]
#solution("3.8")[For $a=(h,k)$ we require $(-k,h)=(h,k)$. Thus $h=k$ and $h=-k$, forcing both to vanish. Only a zero first offset permits direct addition here.]
#solution("3.9")[Collect terms in $(2u+v+1)+2(u-v-2)-1=4u-v-4$. The weights are $(4,-1)$ and the bias is $-4$. At $(2,-1)$ the intermediate pair is $(4,1)$, giving $4+2-1=5$. The new rule gives $8+1-4=5$.]
#solution("3.10")[For $t<=1$ the threshold returns zero, so $s=1$. The average of the endpoint scores is $(1+7)/2=4$, different from the midpoint score 1. All tests within $[2,4]$ see only the affine branch $6t-5$.]
#solution("3.11")[The last coordinate increases by 3. Add three times the last column, or $(9,6)$, to $(0,-7)$ to get $(9,-1)$. Directly the two readings are $4+2+3=9$ and $-4+1+2=-1$.]
#solution("3.12")[The row is $mat(-1,0,1)$. Stacking gives
$ mat(1,2,3;-1,1,2;-1,0,1)vec(4,1,-2)=vec(0,-7,-6). $]
#solution("3.13")[The shapes become $3 times 4$ and $2 times 4$. The last output is $(1,-2)$ because the matrix sends zero to zero. This isolates a missing, repeated or misplaced bias.]
#solution("3.14")[The output difference is $(2,2)-(2,0)=(0,2)$. The input difference is $(-1,1,1)$ and the two sums give $(0,2)$. A common extra shift cancels under subtraction. Test a black pixel as well to detect it.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 4]
#solution("4.1")[Two steps give $(4,3,3)$ and the reading is $(3+3+3,4-3+1)=(9,2)$. Along the line the entries are $2+t,5-t,1+t$. Nonnegativity requires $t>=-2$, $t<=5$ and $t>=-1$. Together these give $-1<=t<=5$. The algebraic line is infinite, but only a segment is physically allowed under this constraint.]
#solution("4.2")[We need $x-y=-2$. Three choices are $(-2,0),(-1,1),(0,2)$. Subtracting the first gives $(1,1)$ and $(2,2)$. Both lie in the kernel because their two coordinates agree.]
#solution("4.3")[With blue zero, the pair is $(g,r)$. Choose $(r,g,b)=(t,s,0)$. This reaches any $(s,t)$, so the image is $RR^2$.]
#solution("4.4")[Row three of the original matrix is the sum of the first two rows. Thus $y_3=y_1+y_2$. The vector $(1,0,0)$ fails the test, while $(2,3,5)$ passes. Set $x_2=0$ and $x_1=2$. Then $4+x_3=3$ gives $x_3=-1$. Indeed $A(2,0,-1)$, using column notation, gives $(2,3,5)$.]
#solution("4.5")[The necessary condition is $c=a-b$. It suffices because $(a,b)$ then gives the requested triple. The first two readings still determine the input uniquely.]
#solution("4.6")[Every pair is reached by appending a zero. The projection is onto but cannot distinguish $(0,0,0)$ from $(0,0,1)$. We have $P(J(x,y))=(x,y)$ and $J(P(a,b,c))=(a,b,a+b)$. The first is the identity on the plane. The second fixes precisely the triples for which $c=a+b$.]

#pagebreak()
#solution("4.7")[Subtract twice the first equation from the second. This leaves $(c-4)y=0$. When $c=4$, choose $y=t$ freely and $x=3-2t$. When $c=5$, only $y=0$ and $x=3$ work. The target lies on the line of attainable readings at $c=4$ and remains attainable when the image becomes the whole plane.]
#solution("4.8")[The derivative of a quadratic has degree at most one, so $t^2$ is unreachable. The kernel still consists of constants. Changing the target did not change which inputs differentiate to zero.]
#solution("4.9")[The coefficients in the order $k,e_1,e_2$ are $(b,r-b,g+b)$. The first pixel has coordinates $(1,1,6)$ and the second $(2,1,6)$. Only the kernel coefficient changes. In each case the surviving terms give $1(0,1)+6(1,0)=(6,1)$. Adding $(3,1)$ gives $(9,2)$.]
#solution("4.10")[In $a k+b e_1+c e_3=0$, the green entry gives $-a=0$. The other two entries now give $b=c=0$. The surviving images are $(0,1)$ and $(1,-1)$. Their first entries force the second coefficient of a vanishing combination to be zero, then the first coefficient must also vanish.]
#solution("4.11")[The derivative kills 1 and sends $t,t^2$ to $1,2t$. Any $u+v t$ is $u(1)+(v/2)(2t)$. If this is the zero polynomial, both coefficients vanish. These two images are a basis.]
#solution("4.12")[The kernel dimension is $4-3=1$. There are three independent output directions and the image is short of the target dimension by $6-3=3$. A nonzero kernel rules out injectivity and rank below 6 rules out surjectivity.]

#pagebreak()
#solution("4.13")[Take $E(x,y,z,u,v)=(x,y,z)$ and $D(a,b,c)=(a,b,c,0,0)$. The composite $D compose E$ recovers each allowed input. In the full space $E$ still has the two-dimensional kernel consisting of $(0,0,0,u,v)$. In the allowed subspace only zero has this form. Rank plus nullity is $3+2=5$ on the full space and $3+0=3$ on the restriction.]
#solution("4.14")[Solve the constraint for the missing coordinate. The decoder sends $(r,g)$ to $(r,g,(r+2g)/3)$. For $(4,1)$ this gives $(4,1,2)$. The check is $4+2-6=0$, and projecting the recovered triple returns the supplied pair.]
#solution("4.15")[Two descriptions are $(-1,0)+t(1,-1)$ and $(0,-1)+s(1,-1)$ for real $s,t$. They agree when $s=t-1$. Neither contains the origin because the coordinate sum is always $-1$. Adding any vector with coordinate sum 1 gives sum zero, so the result belongs to the kernel.]
#solution("4.16")[The difference $(3,4,2)-(2,5,1)=(1,-1,1)$ is in the kernel, so the classes coincide. The doubled inputs are $(4,10,2)$ and $(6,8,4)$. Both give $(12,2)$ under the linear part. If the camera offset is restored once, both give $(15,3)$.]
#solution("4.17")[For the sensor $T(x,y)=(x-y,2x-2y)$ the inverse on its image sends $(s,2s)$ to $[(s,0)]$. Every representative $(s+t,t)$ gives the requested pair. Conversely, $(x,y)$ and $(x-y,0)$ differ by $(y,y)$ in the kernel, so the inverse recovers the original class. A target such as $(0,1)$ in the full plane has no associated class. The induced map would fail to be onto.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 5]
#solution("5.1")[The command gives $3(2,1)-2(1,1)=(4,1)$. With the cables exchanged it gives $3(1,1)-2(2,1)=(-1,1)$. The first coefficient always acts on the first listed direction, so the ordering matters.]
#solution("5.2")[The correct array gives
$ mat(2,0;1,3)vec(2,-1)=vec(4,-1). $
Indeed $2(2,1)-(0,3)=(4,-1)$. With the two steps as rows we obtain $(2 dot 2-1,3 dot (-1))=(3,-3)$.]
#solution("5.3")[The determinant is $2k-4$. The columns are independent and the command is unique for every displacement exactly when $k != 2$. At $k=2$ the second motor duplicates two steps of the first.]
#solution("5.4")[Substitution gives $(-3-2,2 dot 2-(-3))=(-5,7)$. Reconstructing gives $-5(2,1)+7(1,1)=(-3,2)$. The recovery rule applied to $(2,1)$ gives $(1,0)$ and applied to $(1,1)$ gives $(0,1)$. Each motor step is produced by its own unit command. This also checks both columns of $P^(-1)P$.]
#solution("5.5")[Expand the numerator by linearity to obtain
$ (x dot b_1)/(b_1 dot b_1)=c_1+c_2 (b_2 dot b_1)/(b_1 dot b_1). $
The extra term is $3c_2/5$ here. For the shortcut to work for all choices of $c_2$, the two basis vectors must have zero dot product. Conversely that condition eliminates the extra term.]
#solution("5.6")[The last equation gives $c_3=1$. The middle equation gives $c_2-2=-4$ and the first gives $c_1-c_2+1=1$. Hence $[q]_H=(-2,-2,1)$. Expanding $-2-2(t-1)+(t-1)^2$ gives $t^2-4t+1$. Only the last basis element contains a quadratic term, whose coefficient is 1.]

#pagebreak()
#solution("5.7")[The last row gives $c_1=-1$. From $-1+c_2=0$ and $1+c_3=7$ we get $(-1,1,6)$. Compared with $(1,1,6)$ only the first entry has changed. The pixel has moved by $-2k=(-2,2,-2)$, so the two linear readings remain $(6,1)$.]
#solution("5.8")[The displacement is $b_1-b_2=(1,0)$. Solve $a+b=1$, $a-b=0$ to obtain $(1/2,1/2)$. A half step along each diagonal cancels the northward components. The inverse of the integer matrix $Q$ contains halves because its determinant is $-2$.]
#solution("5.9")[The displacement is $2(1,1)-(1,-1)=(1,3)$. Its motor command is $(1-3,6-1)=(-2,5)$. Reconstructing gives $-2(2,1)+5(1,1)=(1,3)$. Taking half the sum and half the difference gives $(2,-1)$ again.]
#solution("5.10")[We have $d_1=b_2$ and $d_2=2b_1-3b_2$. The product in round-trip order is
$ mat(0,2;1,-3)mat(3/2,1;1/2,0)=mat(1,0;0,1). $
The first column says that a pure first-motor command returns unchanged. The second says the same for a pure second-motor command. By linearity this verifies every command.]
#solution("5.11")[Physically rotating $(0,2)$ gives $(-2,0)$. To keep the arrow fixed, solve $(-c_2,c_1)=(0,2)$ to get $(2,0)$. The new first direction points north, so two steps along it still point north. The active motion multiplies by $R$. To express the fixed arrow we undo the reconstruction matrix $R$ using $R^(-1)$.]

#pagebreak()
#solution("5.12")[The standard matrix swaps entries. Applying it to the two columns of $Q$ and converting back gives
$ Q^(-1)A Q=1/2 mat(1,1;1,-1)mat(1,-1;1,1)=mat(1,0;0,-1). $
The column $(4,1)$ becomes $(4,-1)$. Reconstructing gives $4(1,1)-(1,-1)=(3,5)$, as required.]
#solution("5.13")[For the first column of $P D$ take $-b_1+3b_2=(1,2)$. The second column is $b_2=(1,1)$. These are exactly the swapped columns of $P$ in the sense that each column has had its own entries exchanged. Thus $P D=A P$. Also
$ D^2=mat(-1,0;3,1)mat(-1,0;3,1)=mat(1,0;0,1). $
Reflecting twice restores every vector. The direction $b_2$ lies on the mirror, so even an incorrect identity rule passes a test using only that direction.]
#solution("5.14")[Start in survey coordinates $(4,1)$. After three steps we have $(2^3 dot 4,1/2^3)=(32,1/8)$. Reconstruct to get $(32+1/8,32-1/8)=(257/8,255/8)$. The two standard entries are close because the second diagonal contribution has shrunk.]
#solution("5.15")[Apply the inverse survey matrix to the output of Example 5.13.
$ 1/2 mat(1,1;1,-1)mat(0,0,1;0,1,0)=1/2 mat(0,1,1;0,-1,1). $
On $(1,1,6)$ this gives $(7/2,5/2)$. The sum and difference of those entries are 6 and 1, recovering the standard pair.]
#solution("5.16")[Multiplying $Q^(-1)A P c=0$ by $Q$ gives $A P c=0$. Conversely applying $Q^(-1)$ to zero gives zero. The map $c mapsto P c$ thus sends the new kernel bijectively onto the original kernel, with inverse $P^(-1)$. This linear bijection preserves dimension.]
