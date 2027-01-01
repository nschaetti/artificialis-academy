#let sp = math.op("span")
#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2
#h1(numbered:false)[Solutions to activities]
#h2(numbered:false,outlined:false)[Section 1]
#solution("1.1")[Let $a$ denote the opening fee in CHF and $r$ the rate in CHF per hour. Then $a+3r=17$. Taking $r=4$ gives $a=5$, while $r=5$ gives $a=2$. Both cost CHF 17 over three hours.]
#solution("1.2")[Expanding and collecting gives $3x-4y=2$, a linear equation. The square makes the second nonlinear. The third is a rational equation equivalent to $x-2y=0$ on $y != 0$. The linear equation alone admits the origin, where the fraction is undefined.]
#solution("1.3")[The extra 6 km cost CHF 12, so the rate is CHF 2 per km. The opening charge is $14-4(2)=6$ CHF. Check $6+8=14$ and $6+20=26$. Seven kilometres cost CHF 20.]
#solution("1.4")[The new equation is $y=17-14=3$. Then $2x=7-3=4$, so $x=2$. Add twice the first equation to $y=3$ to recover $4x+3y=17$.]
#solution("1.5")[The implied fees are $4.70-4=0.70$ and $11.70-12=-0.30$ CHF. The first gives a thirty-page price of CHF 12.70, one franc too high. The negative second fee lies outside the plotted region.]
#solution("1.6")[The second equation is three times the first. The pairs $(6-2t,t)$ satisfy both for every real $t$. The inequalities $6-2t >= 0$ and $t >= 0$ leave $0 <= t <= 3$.]
#solution("1.7")[CHF 20 agrees with the unique pair. CHF 21 eliminates that pair. Every solution of the enlarged system must already solve the first two equations, so no additional solution can appear.]
#solution("1.8")[Adding the original reports gives $x+2y+z=5+4=9$. Every schedule $(5-t,t,4-t)$ with $0 <= t <= 4$ remains. Replacing 9 by 10 requires $9=10$, leaving none.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 2]
#solution("2.1")[The move is $Q-P=(2-5,5-1)=(-3,4)$. The reverse is $(3,-4)$. Starting at $R$ gives $(4,0)+(-3,4)=(1,4)$.]
#solution("2.2")[Subtract $(2,1)$ from both positions. The new pairs are $(-1,1)$ and $(3,3)$, whose difference is $(4,2)$. The old midpoint is $((1+5)/2,(2+4)/2)=(3,3)$. In the new frame the average is $(1,2)$. Adding the new origin $(2,1)$ recovers $(3,3)$. Averaging subtracts the shift just once because the weights sum to one.]
#solution("2.3")[The up reading is zero, followed by east and north. The column is $vec(0,2,-1)$. The third entry is the north reading. Its negative sign means south.]
#solution("2.4")[The ratios are $2/4=0.5$ and $6/10=0.6$. Humidity changes by a larger fraction of its reference. Using 2 °C gives $2/2=1$, which exceeds 0.6. The readings have stayed fixed. The judgement about their relative size depends on the chosen scales.]
#solution("2.5")[The first two legs sum to $(-1,3)$. Adding the third gives $(0,0)$. If all legs pointed the same way and had positive lengths, their sum would have positive length. In fact the third move precisely reverses the combined first two.]
#solution("2.6")[We have $u+3v=(3-3,1+6)=(0,7)$. Double this to get $2u+6v=(0,14)$. Example 2.6 gives $2u-v=(7,0)$, so multiply by $-1/2$ to obtain $-u+1/2 v=(-3.5,0)$.]

#pagebreak()
#solution("2.7")[The equations are $3a-b=1$ and $a+2b=5$. Twice the first plus the second gives $7a=7$, so $a=1$ and $b=2$. These are whole numbers. Indeed, $(3,1)+2(-1,2)=(1,5)$.]
#solution("2.8")[The page charge is $12(0.20)+8(0.80)=2.40+6.40=8.80$ CHF. Adding setup gives CHF 10. Pair prices $(0.20,0.80,1.20)$ with counts $(12,8,1)$. The last entry counts one job.]
#solution("2.9")[The weighted average is $20+25+5=50$. The second score is $-80+20=-60$. This sign reveals a decrease. For zero contrast the end values must agree, while the middle one is free. For example $(20,90,20)$ works.]
#solution("2.10")[The change is $h=(4,0,-4)$. The average changes by $1+0-1=0$ and the contrast by $-4-4=-8$. The new triple $(24,50,76)$ gives $6+25+19=50$ and $76-24=52$, as predicted.]
#solution("2.11")[The middle entry changes by $-a$. Requiring it to stay fixed forces $a=0$, so this extra measurement is sufficient. The sum of the first two changes by $a-a=0$ for every choice of $a$. That sum cannot distinguish the two triples in the example.]
#solution("2.12")[The displacement is $(-4-2,9-1)=(-6,8)$ and its length is $sqrt(36+64)=10$. The unit direction is $(-3/5,4/5)$. Coincident endpoints give the zero vector. Division by its length is undefined and the endpoints select no direction.]
#solution("2.13")[One choice is $(2,5)$. Its dot product with $(5,-2)$ is $10-10=0$ and both squared lengths are 29. For the angle question the dot product is 1 and the lengths are 1 and 2. Thus $cos theta=1/2$ and $theta=60 degree$. Doubling the second arrow doubles both numerator and denominator, preserving the angle.]


#pagebreak()
#h2(numbered:false,outlined:false)[Section 3]
#solution("3.1")[Append the row $(1,16)$ because the order has a single setup and 16 pages. The enlarged matrix
$ mat(1,10;1,30;1,50;1,16) $
has size $4 times 2$. Entry $p_(4,2)$ records the 16 pages.]
#solution("3.2")[The first row $(2,1,3)$ lists square metres per kit for A, B and C. The last column $vec(3,2)$ gives 3 square metres and 2 minutes for kit C. The numbers measure different quantities. To combine them in a cost, first convert both to CHF using their respective rates.]
#solution("3.3")[Six channels give six columns. Four scores give four rows, hence a $4 times 6$ matrix. A vector of length six produces a vector of length four. Adding another score adds a row, giving size $5 times 6$.]
#solution("3.4")[In A, B, C order the input is $(2,4,0)$. The sheet area is $2(2)+1(4)+3(0)=8$ square metres. In B, C, A order use
$ mat(1,3,2;4,2,1) vec(4,0,2)=vec(8,18). $
The first row gives $1(4)+3(0)+2(2)=8$ again. The second gives 18 minutes.]
#solution("3.5")[The area is $2(2)+1(2)+3(2)=12$ square metres. Cutting takes $1(2)+4(2)+2(2)=14$ minutes. There is one spare square metre, but the cutting schedule is one minute short. Time limits production.]
#solution("3.6")[The average is unchanged because the outside weights agree. The contrast changes sign. Directly, $80/4+50/2+20/4=50$ and $-80+20=-60$. On a constant patch the first row gives $(1/4+1/2+1/4)q=q$ and the second gives $-q+q=0$.]

#pagebreak()
#solution("3.7")[Use the row $mat(0,1/2,0,0,1/2)$. Its dot product with the input is $8/2+12/2=10$. The three zero coefficients remove all unwanted entries.]
#solution("3.8")[Remove $c_1$ and add $c_3$. The net change is $(3,2)-(2,1)=(1,1)$, so the order now needs 12 square metres and 14 minutes. The revised counts are $(2,2,2)$. By rows, $4+2+6=12$ and $2+8+4=14$.]
#solution("3.9")[Take $e_2=(0,1,0)$. Then $F e_2=(1/2,0)$. Raising the centre brightness by 10 adds ten copies of this column, so the local average rises by 5 and the contrast stays fixed.]
#solution("3.10")[Put the three outputs into columns in the order tested. Multiplication by the all-ones vector adds them.
$ mat(1,2,-1;0,1,3) vec(1,1,1)=vec(1+2-1,0+1+3)=vec(2,4). $]
#solution("3.11")[Each original column becomes a row.
$ P^top=mat(1,1,1;10,30,50). $
It has two rows and three columns. The 30 moves from $(2,2)$ to $(2,2)$ because its indices agree. An input must have three entries, one per original order.]
#solution("3.12")[The rate increases by CHF 1 per minute, so the increases in CHF per kit equal the second row $(1,4,2)$. The prices become $(13,17,21)$. Pricing by kit gives $3(13)+2(17)+21=94$ CHF. Pricing the resources gives $11(5)+13(3)=94$ CHF. The rise of CHF 13 agrees with the 13 minutes required.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 4]
#solution("4.1")[Move $3z$ to the left in the second equation. In the order $x,y,z$ the two rows give
$ mat(0,-1,2,5;1,0,-3,1,augment:#3). $
This is a $2 times 4$ array. The second row says $x-3z=1$, equivalent to $x=3z+1$.]
#solution("4.2")[Six assemblies of one type would require $6(2)=12$, $6(3)=18$ or $6(1)=6$ clips. None equals 11. This excludes three candidates. It does not establish that any other candidate meets all three totals.]
#solution("4.3")[Swap the rows, divide the new first row by $-2$ and the new second row by 2. This gives $x-2y=-5$ and $y=3$. Hence $x=1$. In the original order, $2(3)=6$ and $-2(1)+4(3)=10$.]
#solution("4.4")[Use $R_2 arrow.l R_2-3R_1$. The second equation becomes $7y=7$. Undo the step by adding three copies of row 1 to row 2. The solution is $y=1$, $x=1+2=3$. Check $3-2=1$ and $9+1=10$.]
#solution("4.5")[The pair $(5,0)$ satisfies $2(5)+4(0)=10$ but gives $5+2(0)=5$, which is not 10. The correct row is $(1,2 ∣ 5)$ because the right-hand side must also be halved.]
#solution("4.6")[Add the unchanged row 1 to the new row 3. We get $(0,2,1 ∣ 7)+(1,1,1 ∣ 6)=(1,3,2 ∣ 13)$. The two forward replacements use the same unchanged source row and modify different target rows. Neither needs the other's result.]

#pagebreak()
#solution("4.7")[The third right-hand side after subtracting row 1 is $16-6=10$. Subtracting twice row 2 gives $10-2(-1)=12$. Hence $3z=12$, $z=4$, $y=z-1=3$ and $x=6-3-4=-1$. Check $-2+9+4=11$ clips and $-1+9+8=16$ bolts. The equations are consistent over the reals, but a negative assembly count is impossible.]
#solution("4.8")[The leading 2 in row 1 must become 1. The 4 above the second pivot must become zero. Halve row 1, obtaining $(1,2 ∣ 4)$, and subtract twice row 2. The result is
$ mat(1,0,-2;0,1,3,augment:#2). $
The first equation checks as $2(-2)+4(3)=8$.]
#solution("4.9")[The choices give $(3,0,2)$ and $(-1,2,2)$. For nonnegative entries we need $t >= 0$ and $3-2t >= 0$, so $0 <= t <= 3/2$. For integer entries $t$ is itself an integer since $y=t$. Only 0 and 1 remain, giving $(3,0,2)$ and $(1,1,2)$.]
#solution("4.10")[Let $y=s$ and $z=t$. Then $x=3-s/2+t/2$. Thus
$ vec(x,y,z)=vec(3,0,0)+s vec(-1/2,1,0)+t vec(1/2,0,1). $
The two homogeneous checks are $2(-1/2)+1-0=0$ and $2(1/2)+0-1=0$. The fixed vector gives $2(3)=6$.]
#solution("4.11")[Subtract twice row 1 from row 2. The new row states $0=k-8$. For $k=8$ the solutions are $(4-t,t)$ for every real $t$. Otherwise there is no solution. Neither case gives a unique pair.]

#pagebreak()
#solution("4.12")[At B and C the equations would be $x-z=30$ and $y+z=65$. Adding gives $x+y=95$, whereas A requires $x+y=90$. The district would be losing five vehicles per hour. A queue that is shrinking could explain the difference. In that case the no-accumulation assumption fails. One could also check that the detectors recorded the same time interval.]
#solution("4.13")[The first limit requires $30+t <= 70$, so $t <= 40$. The second gives $60-t <= 45$, so $t >= 15$. Intersect these bounds with $[0,60]$ to obtain $[15,40]$.
  - At $t=15$ the flows are $(45,45,15)$. The direct road from A to C is full.
  - At $t=40$ the flows are $(70,20,40)$. The road from A to B is full.

  A count on the road from B to C measures $z=t$ directly. For instance a reading of 25 fixes $x=55$ and $y=35$. A reading outside the interval would conflict with at least one assumption or capacity.
]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 5]
#solution("5.1")[First $B x=(2-1,4)=(1,4)$. Applying $A$ gives $(2+4,12)=(6,12)$. The combined matrix gives $(4(2)-2(1),6(2))=(6,12)$ as well. This checks one input. The general argument uses all the columns.]
#solution("5.2")[The new $B$ is $3 times 3$, so $A B$ is $2 times 3$. The new column is
$ mat(2,1,3;1,4,2) vec(1,0,3)=vec(2+9,1+6)=vec(11,7). $
  The reverse product would have inner dimensions 3 and 2. It is undefined even though the original $B A$ was defined.]
#solution("5.3")[Stretching first gives $(2,1)$, then $(-1,2)$. Rotating first gives $(-1,1)$, then $(-2,1)$. For agreement at $(x,y)$ we need $(-y,2x)=(-2y,x)$. The first coordinate forces $y=0$ and the second forces $x=0$. Only the origin works.]
#solution("5.4")[A clockwise quarter-turn sends $(x,y)$ to $(y,-x)$. Write $Q=mat(0,1;-1,0)$. The columns of $Q$ are sent by $R$ to $(1,0)$ and $(0,1)$ respectively. The same happens to the columns of $R$ under $Q$. Thus $R Q=Q R=I_2$. Three anticlockwise quarter-turns have the same effect as one clockwise quarter-turn.]
#solution("5.5")[The inverse operation first rotates clockwise, then halves the first coordinate.
$ S^(-1)R^(-1)=mat(1/2,0;0,1)mat(0,1;-1,0)=mat(0,1/2;-1,0). $
  Applied to $(5,-6)$ this gives $(-3,-5)$. Stretch to $(-6,-5)$ and rotate to $(5,-6)$.]

#pagebreak()
#solution("5.6")[The vectors $(0,0)$ and $(-2,1)$ both give zero. In general $H(x,y)$ has components $x+2y$ and $2(x+2y)$. The second is twice the first, so $(0,1)$ cannot occur.]
#solution("5.7")[Swap the rows to get $x+3y=7$ and $2x+y=4$. Subtracting twice the first from the second gives $-5y=4-14=-10$. Hence $y=2$ and $x=1$. The readings are $2+2=4$ and $1+6=7$. The coefficient entries and elimination multipliers stayed fixed. Only the right-hand sides changed.]
#solution("5.8")[For the original readings the inverse gives
$ 1/5 mat(3,-1;-1,2) vec(7,11)=1/5 vec(21-11,-7+22)=vec(2,3). $
  The desired change in the readings is $e_1$. Select column 1 of the inverse to obtain $(3/5,-1/5)$. The first reading rises by $6/5-1/5=1$ and the second changes by $3/5-3/5=0$.]
#solution("5.9")[The four images in order are $(0,0)$, $(2,1)$, $(1,3)$ and $(3,4)$. Swapping columns exchanges the second and third points. The final corner is the sum of the columns and stays put. The same four corners enclose the same parallelogram, traversed with opposite orientation when following the corresponding edges.]
#solution("5.10")[The signed factors are $det S=2$, $det R=0-(-1)(1)=1$ and $det J=-1$. The rotation and reflection preserve ordinary area. Only the reflection reverses orientation. The stretch doubles area.]
#solution("5.11")[The base area remains 6. The signed height is $-5$, giving determinant $-30$ and volume 30. With last coordinate zero all three columns lie in the horizontal coordinate plane. The image has zero volume even though none of its three edges is zero.]

#pagebreak()
#solution("5.12")[Column 3 contains $1,0,3$ with signs $+,-,+$. Deleting row 1 and column 3 leaves a determinant $1(0)-1(2)=-2$. Deleting row 3 and column 3 leaves $0(1)-2(1)=-2$. Thus
$ det K=1(-2)+3(-2)=-8. $
  The middle term is zero whatever its minor. Skipping that multiplication changes no other sign. Count signs using the original positions.]
#solution("5.13")[Write $d=det D$. The swap changes $d$ to $-d$. Dividing a single row by 3 gives $-d/3$. The remaining replacements preserve this number. The triangular determinant is $1(2)(5)=10$, so $-d/3=10$ and $d=-30$.]
#solution("5.14")[The identity has determinant 1. Thus $5 det(G^(-1))=1$. Using the actual entries,
$ det(G^(-1))=3/5 dot 2/5-(-1/5)(-1/5)=5/25=1/5. $
  Doubling a two-by-two matrix doubles its first row and then doubles its second row, giving a factor $2 times 2=4$.]
#solution("5.15")[The two equations in the first case are $x_1+2x_2=4$ and $3x_1+6x_2=12$. Subtracting three times row 1 leaves zero. All pairs $(4-2s,s)$ work. Replacing 12 by 11 gives the contradiction $0=-1$. Both systems have the same singular coefficient matrix. Consistency depends on the right-hand side as well.]
#solution("5.16")[With $m$ and $n$ pages the determinant is $n-m$. If $m != n$, the inverse gives
$ vec(f,p)=1/(n-m) mat(n,-m;-1,1) vec(u,v)
  =vec((n u-m v)/(n-m),(v-u)/(n-m)). $
  If the counts agree, unequal bills contradict the model and equal bills give one constraint on two real unknowns.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 6]
#solution("6.1")[The recorded signal is
$ u+2v=(1,2,-1,0)+(2,-2,2,-2)=(3,0,1,-2). $
The contributions at the second instant are 2 and $-2$. They cancel even though neither source is silent.]
#solution("6.2")[For every index $i$, the left side has entry $(a+b)v_i$. By distributivity in $RR$ this equals $a v_i+b v_i$, the corresponding entry of $a v+b v$. The additive inverse of $u$ is $(-1,-2,1,0)$. Their sum is zero at all four instants.]
#solution("6.3")[The coefficient triples are $(5,0,-3)$ and $(0,1,3)$. Their sum $(5,1,0)$ represents $5+t$. The two degree-two terms cancel. Polynomials of degree exactly two would therefore fail closure under addition. They would also exclude the zero polynomial.]
#solution("6.4")[Examples are $(1,2,3,1)$ and $(-2,0,1,-2)$. The zero signal qualifies. For arbitrary qualifying signals $u,v$ we know $u_1=u_4$ and $v_1=v_4$. Thus
$ (a u+b v)_1=a u_1+b v_1=a u_4+b v_4=(a u+b v)_4. $
The combined test proves that the set is a subspace.]
#solution("6.5")[
  + The pair $(1,0)$ qualifies, but its negative does not. Scaling fails.
  + Both $(1,1)$ and $(-1,1)$ lie on the parabola. Their sum $(0,2)$ fails because $2 != 0^2$.
  + Every pair has the form $(t,2t)$. Zero occurs at $t=0$. A combination of $(s,2s)$ and $(t,2t)$ has form $(r,2r)$ with $r=a s+b t$. This is a subspace.
]

#pagebreak()
#solution("6.6")[The zero polynomial takes value zero at 1, so the condition $p(1)=2$ excludes it. The equality $p(1)=p(-1)$ includes zero. For any two qualifying polynomials,
$ (a p+b q)(1)=a p(-1)+b q(-1)=(a p+b q)(-1). $
Thus the second condition defines a subspace. In $cal(P)_2$ it simply makes the coefficient of $t$ zero.]
#solution("6.7")[Use $3u+4v=(3,4,7)$. For $(0,0,1)$ the first two components would force both gains to vanish, giving last entry zero. Since $w=u+v$, any expression $a u+b v+c w$ equals $(a+c)u+(b+c)v$. The extra recording gives no new outputs.]
#solution("6.8")[Both $1+t$ and $t+t^2$ vanish at $-1$, so every combination does. Conversely, $r(-1)=c-d+e=0$ forces $d=c+e$. Substitution gives
$ r(t)=c+(c+e)t+e t^2=c(1+t)+e(t+t^2). $
This gives explicit coefficients for every polynomial satisfying the condition.]
#solution("6.9")[The new matrix is $B=mat(1,1,0;0,1,1)$. A zero output requires $x_1=-x_2$ and $x_3=-x_2$. Setting $x_2=-t$ gives $x=t(1,-1,1)$, exactly the null space of $F$. Yet on $(1,0,0)$ the new readings are $(1,0)$ whereas $F$ gives $(1/4,-1)$. The cameras miss the same changes but report different numbers.]
#solution("6.10")[At $t=-20$ we get $(0,70,60)$ and at $t=20$ we get $(40,30,100)$. The averages are $0+35+15=50$ and $10+15+25=50$. Both contrasts equal 60. The first endpoint has a zero entry. Since the first entry is $20+t$, integer brightness requires integer $t$, which also suffices. Counting both endpoints gives $20-(-20)+1=41$ patches.]

#pagebreak()
#solution("6.11")[The weighted recipe is
$ 1/3 (40,60)+2/3 (70,30)=(60,40). $
The two amounts sum to 100. For weights $a,b$ the new total is $100(a+b)$, so the exact requirement is $a+b=1$. For example, weights $-2$ and 3 give $(-80+210,-120+90)=(130,-30)$. The total is correct but the second amount is physically impossible.]
#solution("6.12")[The first coordinate must come from $U$ and the last from $W$. Choose any real $t$ for the second coordinate of the first contribution. Then
$ (2,5,3)=(2,t,0)+(0,5-t,3). $
The triple belongs to neither space since its first and last coordinates are both nonzero. The union permits a choice of one space or the other. The sum permits one contribution from each.]
#solution("6.13")[The mean is $(7+1+1)/3=3$, so
$ (7,1,1)=(3,3,3)+(4,-2,-2). $
After adding 4 to every component, the mean rises from 3 to 7 and the fluctuation remains $(4,-2,-2)$. In general adding 4 raises the sum by 12 and the mean by 4. Subtracting the new mean cancels the shift in every component.]
#solution("6.14")[Replacing $t$ by $-t$ gives $-3t^3-2t^2-5t-7$. The half-sum is $e(t)=-2t^2-7$ and the half-difference is $o(t)=3t^3+5t$. At both test points the even part equals $-15$. The odd part equals 34 at 2 and $-34$ at $-2$. Thus $q(2)=19$ and $q(-2)=-49$, as direct substitution confirms.

The even polynomials in $cal(P)_3$ have form $a+c t^2$, giving $sp(1,t^2)$. The odd ones have form $b t+d t^3$, giving $sp(t,t^3)$.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 7]
#solution("7.1")[Use $u+2v+2w$. The first two entries are $1+2=3$ and $2+2=4$, and the third is $1+2+4=7$. For a general real gain $t$ on $w$ the recipe is
$ (3-t)u+(4-t)v+t w. $
Replacing $w$ by $u+v$ leaves $3u+4v$ for every $t$. Conversely, fixing the third gain forces the first two gains by comparing entries 1 and 2.]
#solution("7.2")[If $a u+b w=0$, the second entry gives $b=0$. The first entry then forces $a=0$. The pair is independent. The full list still satisfies $u+v-w=0$. Independence of every pair does not rule out a relation among three vectors.]
#solution("7.3")[The sum of the first two polynomials is 2. Hence $(1+t)+(1-t)-2(1)=0$. Each coefficient in this relation is nonzero, so each of the three polynomials can individually be expressed in terms of the other two. For instance $1=((1+t)+(1-t))/2$. Removing any one keeps the span.]
#solution("7.4")[The first two operations now yield rows $(1,2,0)$, $(0,1,1)$ and $(0,1,2)$. Subtracting row 2 from row 3 gives $(0,0,1)$. All columns have pivots. The old coefficient vector $(2,-1,1)$ produces $(0,0,1)$ instead of zero. No nontrivial relation remains.]
#solution("7.5")[Since $a u+b w=(a+b,b,a+2b)$, take $b=y$ and $a=x-y$. The last component becomes $x-y+2y=x+y$. This proves spanning. Independence was proved in Activity 7.2, so the pair is a basis of $W$.]

#pagebreak()
#solution("7.6")[Keep $1,1+t,t^2$. Every polynomial of degree at most two satisfies
$ a+b t+c t^2=(a-b)(1)+b(1+t)+c t^2. $
The coefficients on the right are forced. In a zero combination, first the quadratic coefficient vanishes, then the linear one, and finally the constant one. Thus the list spans and is independent.]
#solution("7.7")[The vector $e_1=(1,0,0)$ fails $z=x+y$. Appending it preserves independence. In
$ a u+b v+c e_1=(a+c,b,a+b), $
choose $b=y$, $a=z-y$ and $c=x-z+y$. These values give any requested triple, proving spanning.]
#solution("7.8")[Solve $c_1-c_2=4$ and $c_1+c_2=2$ to get $c_1=3$, $c_2=-1$. The negative coefficient means one step opposite to $b_2$, namely $(1,-1)$. Check $3(1,1)+(1,-1)=(4,2)$. Reversing the basis order gives the coordinate pair $(-1,3)$.]
#solution("7.9")[Use Activity 7.5 with $x=5$ and $y=-2$. The coefficients become $5-(-2)=7$ and $-2$. The result is
$ 7(1,0,1)-2(1,1,2)=(5,-2,3). $
The same signal had coordinates $(5,-2)$ relative to $(u,v)$. The numerical pair alone is ambiguous without a basis.]
#solution("7.10")[Put $s=t-1$. Then $t^2-1=(s+1)^2-1=2s+s^2$, giving $(0,2,1)$. In general, evaluating $a+b(t-1)+c(t-1)^2$ at 1 removes the last two terms. The remaining value is exactly $a$.]

#pagebreak()
#solution("7.11")[Each of the four polynomials contributes a column of three coefficients. The matrix has size $3 times 4$. At most three columns can contain pivots, so at least one coefficient is free. A nonzero homogeneous solution therefore exists even if every polynomial looks different.]
#solution("7.12")[A general two-by-three matrix has six freely chosen entries. Use six matrices, each with a single 1 in a different position and zeros elsewhere. Each entry fixes its own coefficient, proving both existence and uniqueness.

With equal rows only the first three entries can be chosen independently. A basis consists of
$ mat(1,0,0;1,0,0), quad mat(0,1,0;0,1,0), quad mat(0,0,1;0,0,1). $
The dimensions are 6 and 3 respectively.]
#solution("7.13")[Yes. The old relations give $c_1=c_2/2$ and $c_3=c_4-c_2/2$. The pair $c_2,c_4$ thus spans the original column space. It is independent because the second entry of $a c_2+b c_4=0$ gives $b=0$ and then the first forces $a=0$. Channels 1 and 2 alone are insufficient since they are multiples.]
#solution("7.14")[The reduced pivot columns are $(1,0,0)$ and $(0,1,0)$, so their plane is $z=0$. In the original plane we also require $z=x+y$. Together these conditions give $y=-x$. For example $(1,-1,0)$ belongs to both spaces. It is the difference between columns 1 and 3 in either matrix.]
#solution("7.15")[At the new time $2=2(1)$ still holds but $3 != 1+1$. Subtract the first two original rows from the new row.
$ (1,2,1,3)-(1,2,0,1)-(0,0,1,1)=(0,0,0,1). $
Column 4 now has a pivot. The rank rises to 3 and the null-space dimension falls to $4-3=1$. The relation between channels 1 and 2 remains.]
