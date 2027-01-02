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
