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
