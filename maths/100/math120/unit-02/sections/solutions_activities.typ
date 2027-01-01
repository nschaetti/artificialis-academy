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
