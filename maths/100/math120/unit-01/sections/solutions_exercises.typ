#let sp = math.op("span")
#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2
#h1(numbered:false)[Solutions to exercises]
#h2(numbered:false,outlined:false)[Section 1]
#solution("1.1")[Three more parts cost $73-37=36$ CHF, so each costs CHF 12. The setup charge is $37-24=13$ CHF. Check $13+60=73$. Eight cost $13+96=109$ CHF. Doubling the job duplicates the variable cost only. Two separate orders incur an extra CHF 13.]
#solution("1.2")[Add twice the second equation to the first. This gives $5x=15$, hence $x=3$ and $y=7-3=4$. Check $9-8=1$ and $3+4=7$.]
#solution("1.3")[Plot $(0,4)$ and $(2,0)$ and join them. (a) Dividing by two reproduces the whole line. (b) The slope stays at $-2$ but the intercept rises by one. The lines never meet. (c) Equating the heights gives $4-2x=x+1$, so $3x=3$. The only intersection is $(1,2)$.]
#solution("1.4")[The slope is $(23-11)/(7-3)=3$ and $a=11-9=2$. The predicted reading is $2+3(5)=17$, one higher than recorded. Repeat the measurement at 5 under the original conditions. A repeated reading of 16 would justify investigating systematic departures from the line, although it could also reflect an instrument fault.]
#solution("1.5")[The identity leaves the other constraints intact. The second fixes $y=1$ and the first then fixes $x=3$. Only $(3,1)$ survives.]
#solution("1.6")[Set $y=t$. The triple is $(80-t,t,65-t)$ with $0 <= t <= 65$. The third reading requires $145-2t=75$, giving $t=35$. The flows are 45, 35 and 30 vehicles per hour. Their pairwise sums are 80, 65 and 75 in the stated order.]
#solution("1.7")[The rate is $(11-3)/(6-2)=2$ CHF per km and the fixed charge is $3-4=-1$ CHF. This gives $-1+12=11$ on the second trip. The equations have exactly one real solution. The nonnegative pricing model has none.]
#solution("1.8")[Subtract $f+m p=u$ from $f+n p=v$. If $n != m$, then $p=(v-u)/(n-m)$ and $f=u-m p$. If $n=m$, equal prices repeat the constraint while unequal ones contradict it. An identical order can test repeatability. A different count determines the slope. A fixed error in the second price affects the slope by less when the counts are farther apart.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 2]
#solution("2.1")[The legs are $B-A=(5,2)$ and $C-B=(-2,3)$. Their sum $(3,5)$ equals $C-A$. The travelled length is $sqrt(29)+sqrt(13) approx 8.99$ in map units. The direct length is $sqrt(34) approx 5.83$. The change of direction accounts for the extra distance.]
#solution("2.2")[The reordered triple is $(80,40,10)$. Its score is $40+16+1=57$. In the original order use $(0.1,0.5,0.4)$, giving $1+40+16=57$. Each weight travels with its channel.]
#solution("2.3")[The combination is $(2,-4,6)-(6,3,-3)=(-4,-7,9)$. The dot product is $2-2-3=-3$. The difference $(-1,-3,4)$ has length $sqrt(1+9+16)=sqrt(26)$. Only the combination is a vector among the three requested outputs.]
#solution("2.4")[The equations $2a+b=7$ and $a+2b=8$ give $3a=6$ after subtracting the second from twice the first. Thus $a=2$, $b=3$. Check $(4,2)+(3,6)=(7,8)$. With the alternative command, every combination has form $(2a+4b,a+2b)$. Its first entry is twice its second, which fails for $(7,8)$.]
#solution("2.5")[The scores are $3-14+11=0$ and $3-16+11=-2$. Generally $a-2(a+d)+(a+2d)=0$. The filter measures the second step minus the first. Equal steps cancel.]

#pagebreak()
#solution("2.6")[The raw totals in metres and seconds are 130 and 70. In kilometres and seconds they are 10.12 and 30.04. The ranking reverses. With distance in metres and time in seconds the agreed score in equivalent metres is $d+5t$. It gives $120+50=170$ and $40+150=190$. With kilometres use $1000d+5t$, giving the same two scores. The second route change now wins under either convention.]
#solution("2.7")[The norm is $sqrt(4+1+4)=3$. The unit vector $(-2/3,1/3,2/3)$ has squared length $4/9+1/9+4/9=1$. A perpendicular vector $(a,b,0)$ must satisfy $-2a+b=0$. Take $(1,2,0)$ and check $-2+2+0=0$.]
#solution("2.8")[The dot products are $2-2=0$, $-1-4=-5$, $2+0=2$ and 0. The first is a right angle. The second arrow is exactly $-u$, giving $180 degree$. The third makes an acute angle. In the fourth case the denominator of the cosine formula vanishes. The zero vector is orthogonal to $u$, with no defined angle.]
#solution("2.9")[The original score is $2-2+3=3$. A change $(1,b,0)$ produces $2-b$, so choose $b=2$. The new input $(2,4,1)$ still gives 3. Another change is $(0,3,1)$, whose score is $0-3+3=0$. Adding it to the original input gives $(1,5,2)$ and $2-5+6=3$.]
#solution("2.10")[Use $(1,10)$ and $(1,30)$, where the first entry counts setups. Write the tariff change as $(a,b)$. The requirements are $a+10b=0$ and $a+30b=1$. Subtract to get $20b=1$, so $b=0.05$ and $a=-0.50$. The new tariff is $(0.70,0.40)$. The bills are $0.70+4=4.70$ CHF and $0.70+12=12.70$ CHF. Only the second has risen.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 3]
#solution("3.1")[The size is $2 times 3$. We have $b_(2,1)=2$, first row $(3,-1,0)$ and second column $vec(-1,4)$. Entry $b_(1,3)=0$. Entry $b_(3,1)$ does not exist because there is no third row.]
#solution("3.2")[The matrix $B$ accepts three entries and produces two. The transpose accepts two and produces three. Thus only the first and third products are defined.
$ B vec(2,1,-1)=vec(6-1,4+4-5)=vec(5,3), quad
  B^top vec(2,1)=vec(6+2,-2+4,0+5)=vec(8,2,5). $
The two invalid products respectively supply too few and too many entries.]
#solution("3.3")[For the initial prices we obtain
$ mat(1,8;1,20;1,40) vec(1.20,0.35)=vec(4.00,8.20,15.20). $
For the change, multiply the same matrix by $(-0.20,0.01)$. The changes are $-0.20+0.08=-0.12$, $-0.20+0.20=0$ and $-0.20+0.40=0.20$ CHF. The new bills are CHF 3.88, 8.20 and 15.40. At 20 pages the changes exactly offset one another.]
#solution("3.4")[The average weights red and green equally. The difference subtracts green from blue. Hence
$ mat(1/2,1/2,0;0,-1,1) vec(40,60,90)=vec(50,30). $
For blue, green, red order reverse the first and last columns. The new rows are $(0,1/2,1/2)$ and $(1,-1,0)$. Applying them to $(90,60,40)$ still gives $(50,30)$.]
#solution("3.5")[The rows give $(2-2-3,-3+12,4+1+3)=(-3,9,8)$. The columns give
$ 2 vec(1,0,2)-vec(2,3,-1)+3 vec(-1,4,1)=vec(-3,9,8). $
Twice the second column adds $(4,6,-2)$, giving $(1,15,6)$.]

#pagebreak()
#solution("3.6")[Place the measured columns side by side to get $M=mat(2,0,4;1,-1,3)$. The input $(0,0,1)$ selects the third column. Twice column 1 minus column 2 also gives $(4,2)-(0,-1)=(4,3)$. Hence $(2,-1,0)$ is another input. Their difference $(2,-1,-1)$ gives zero.]
#solution("3.7")[Each row of the transpose contains the two station values at one time. Weight both by one half.
$ T^top w=mat(11,12;14,13;9,8) vec(1/2,1/2)=vec(11.5,13.5,8.5). $
The three outputs correspond to times, as required.]
#solution("3.8")[The first row gives $1/4-1/2+1/4=0$ and the second gives $-1+1=0$. The second patch equals the first plus $10(1,-1,1)$, so the output change is zero. Directly, the two averages are $5+25+20=50$ and $7.5+20+22.5=50$. The differences are $80-20=60$ and $90-30=60$.]
#solution("3.9")[Here $D^top=D$. The first application sends $(3,4)$ to $(6,4)$ and the second gives $(12,4)$. This counterexample disproves the universal claim. The input $(0,1)$ stays fixed because only the first coordinate is scaled. Success for one input cannot prove a statement about every input.]
#solution("3.10")[
  + The columns are stools, benches and shelves. The rows record metres of timber and numbers of screws. Use $R=mat(2,5,3;6,12,4)$.
  + By rows the totals are $8+10+9=27$ metres and $24+24+12=60$ screws. By columns, $4(2,6)+2(5,12)+3(3,4)=(27,60)$.
  + The prices are $R^top vec(4,0.25)=vec(9.50,23,13)$ CHF per item. Pricing the order gives $4(9.50)+2(23)+3(13)=123$ CHF. Pricing resources gives $27(4)+60(0.25)=123$ CHF.
  + The change is $2(2,6)-(5,12)=(-1,0)$. The revised order uses 26 metres and 60 screws. It costs CHF 4 less, hence CHF 119.
]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 4]
#solution("4.1")[Use $-x+2y=-1$ for the middle equation. The array is
$ mat(1,0,3,7;-1,2,0,-1;0,1,-1,0,augment:#3). $
Add row 1 to row 2 to obtain $2y+3z=6$. Since $y=z$, we get $5z=6$. Hence $y=z=6/5$ and $x=7-18/5=17/5$. Check $18/5+17/5=7$, $12/5=17/5-1$ and $y-z=0$.]
#solution("4.2")[Multiply row 2 by 3, then subtract twice row 1. To undo, add twice row 1 to the new row 2, then divide row 2 by 3. With a zero multiplier, the new row is just $-2R_1$. No trace of the old row 2 remains, so the operation cannot generally be undone.]
#solution("4.3")[In the original order use $R_2 arrow.l R_2-2R_1$, giving $(0,-1 ∣ -2)$. Negate row 2 and subtract twice the resulting row from row 1.

  After a swap, the top row is $(2,3 ∣ 8)$. Subtract half of it from the lower row to get $(0,1/2 ∣ 1)$. Double the lower row, subtract three times it from the upper row, then halve the upper row. Both routes give
  $ mat(1,0,1;0,1,2,augment:#2). $
  Thus $x=1$, $y=2$. The intermediate rows differ while the final array agrees.]
#solution("4.4")[The first and fourth arrays are reduced. In the first, the 2 lies in a nonpivot column, where it is allowed. In the second array the leading entry of row 2 lies to the left of the one in row 1, violating echelon form. The third is in echelon form, but the first pivot is 2 and there is a nonzero entry above the second pivot.]

#pagebreak()
#solution("4.5")[Subtract twice row 1 from row 2 and add row 1 to row 3. Then subtract row 2 from row 3.
$ mat(1,2,-1,3;0,1,3,6;0,1,2,5,augment:#3)
  quad arrow.r quad mat(1,2,-1,3;0,1,3,6;0,0,-1,-1,augment:#3). $
  Thus $z=1$, $y=6-3=3$ and $x=3-6+1=-2$. Substitution gives $-2+6-1=3$, $-4+15+1=12$ and $2-3+3=2$.]
#solution("4.6")[The second row vanishes after subtracting twice row 1. Set $y=s$ and $z=t$, obtaining $x=4-2s+t$. The family is
$ vec(x,y,z)=vec(4,0,0)+s vec(-2,1,0)+t vec(1,0,1). $
  Setting $y=1$ fixes $s$ alone, so infinitely many solutions $(2+t,1,t)$ remain.]
#solution("4.7")[The sum of the first two left-hand sides is $x+z$, so we need $k=2+5=7$. Equivalently row 3 minus rows 1 and 2 gives $0=k-7$. When $k=7$, choose $y=t$, giving $(2+t,t,5-t)$. The first difference is 2, the second sum is 5 and the last sum is 7 for every real $t$.]
#solution("4.8")[Subtract twice row 1 and then row 2 from row 3. It becomes zero. The pivots are in columns 1 and 3. Let $x_2=s$, $x_4=t$. Then $x_1=-2s-t$ and $x_3=2t$, giving
$ x=s vec(-2,1,0,0)+t vec(-1,0,2,1). $
  In the original third row we get $2(-2s-t)+4s+2t=0$.]

#pagebreak()
#solution("4.9")[Many examples work. Here are three.
  - For a unique solution take $x=1$, $y=2$, $x+y=3$. Subtract the first two rows from the last. The last row vanishes and both variables have pivots.
  - For infinitely many solutions take $x+y=3$, $2x+2y=6$, $3x+3y=9$. Subtract two and three times row 1 from rows 2 and 3 respectively. Both vanish, leaving the family $(3-t,t)$.
  - For no solution take $x=1$, $y=2$, $x+y=4$. Subtracting the first two rows from the third gives $0=1$.

  The first two examples have the same final zero row. The other pivots distinguish them.]
#solution("4.10")[Move $x+4y+2z=13$ to the top. Subtract twice this row from the other to obtain $-7y-z=-15$. Thus $7y+z=15$. Taking $z=t$ gives
$ y=(15-t)/7, quad x=13-4y-2t=(31-10t)/7. $
  This describes a real solution for every real $t$. Nonnegativity restricts $t$ to $0 <= t <= 31/10$. For integer orders, test $t=0,1,2,3$. Only $t=1$ makes $15-t$ divisible by 7. It gives $(3,2,1)$, which uses $6+2+3=11$ square metres and $3+8+2=13$ minutes. The equations alone leave a line of solutions. The physical restrictions select one point.]
#solution("4.11")[Since $x=30+t=52$, we get $t=22$. Hence $y=60-22=38$ and $z=22$. A simultaneous reading of 40 would make $x+y=92$ at A, contradicting the stated inflow of 90. The two readings cannot both hold under the steady-flow model.]

#pagebreak()
#solution("4.12")[
  + At A the balance is $x+y=120$. At B, the extra input joins the flow from A, so $x+20=z$, or $x-z=-20$. At C we have $y+z=140$. Subtract row 1 from row 2. The new row 2 is the negative of row 3.
    $ mat(1,1,0,120;1,0,-1,-20;0,1,1,140,augment:#3)
      quad arrow.r quad mat(1,1,0,120;0,-1,-1,-140;0,1,1,140,augment:#3). $
    Add row 2 to row 3, negate row 2 and subtract it from row 1.
    $ mat(1,0,-1,-20;0,1,1,140;0,0,0,0,augment:#3). $
  + The reduced array gives $x=z-20$. We may use $x$ as the parameter because each $x$ determines exactly one $z=x+20$. The remaining flow is $y=120-x$. The family is
    $ (x,120-x,x+20). $
    Check the balances. At A, $x+(120-x)=120$. At B, the outgoing rate $x+20$ is exactly the sum of the two inflows. At C, $(120-x)+(x+20)=140$.
  + The first road requires $0 <= x <= 80$. The second gives $0 <= 120-x <= 75$, or $45 <= x <= 120$. The third gives $0 <= x+20 <= 90$, or $-20 <= x <= 70$. All three conditions hold precisely for
    $ 45 <= x <= 70. $
    Taking $x=60$ gives $(60,60,80)$ vehicles per hour. At the lower endpoint the direct road to C is full. At the upper endpoint the road from B to C is full.
]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 5]
#solution("5.1")[The products have sizes $2 times 2$ and $3 times 3$ respectively. For $A B$, take each column of $B$ in turn.
$ A vec(2,1,0)=vec(4,3), quad A vec(1,0,-1)=vec(2,-1). $
  Thus $A B=mat(4,2;3,-1)$. Column 2 of $B A$ is $B vec(2,3)=vec(7,2,-3)$. The remaining columns are unnecessary.]
#solution("5.2")[Two quarter-turns give $R^2=mat(-1,0;0,-1)$, and four give $R^4=I_2$. Track $(x,y)$ under the remaining product. First $R$ gives $(-y,x)$, then $S$ gives $(-2y,x)$, then the clockwise turn gives $(x,2y)$. Thus $R^(-1)S R=mat(1,0;0,2)$. The horizontal axis is fixed point by point and vertical lengths are doubled.]
#solution("5.3")[The action is $(x,y) arrow.r (x+2y,y)$. To undo it, subtract twice the second coordinate from the first. Hence $T^(-1)=mat(1,-2;0,1)$. Both products have diagonal entries 1 and lower left entry 0. Their upper right entries are $-2+2=0$ and $2-2=0$ respectively.]
#solution("5.4")[Put $x+2y=6$ first. Subtract three copies of that equation from $3x+y=8$ to obtain $-5y=-10$. Thus $y=2$ and $x=2$. The determinant in the original order is $3(2)-1=5$. The inverse check gives
$ 1/5 mat(2,-1;-1,3)vec(8,6)=1/5 vec(16-6,-8+18)=vec(2,2). $]

#pagebreak()
#solution("5.5")[Subtract twice row 1 from row 2, then twice the new row 2 from row 1.
$ mat(1,2,1,0;2,5,0,1,augment:#2)
  quad arrow.r quad mat(1,2,1,0;0,1,-2,1,augment:#2)
  quad arrow.r quad mat(1,0,5,-2;0,1,-2,1,augment:#2). $
  The right block is the inverse. Indeed
$ mat(1,2;2,5)mat(5,-2;-2,1)=mat(5-4,-2+2;10-10,-4+5)=I_2. $
  With 4 in place of 5, the left side of the second row becomes zero after the first move. There is no second pivot, so the matrix is singular.]
#solution("5.6")[Use the two given edges as columns. The determinant is $3(2)-(-1)(1)=7$. A diagonal splits the parallelogram into two triangles of equal area, so the requested area is $7/2$. Exchanging the edges gives determinant $-7$ and leaves both ordinary areas unchanged.]
#solution("5.7")[The matrix is triangular, giving $2(-3)(5)=-30$. The volume is 30. A row interchange gives determinant 30. Multiplying one row of that new matrix by $-2$ yields $-60$, hence volume 60.]
#solution("5.8")[The first-row expansion gives
$ 1(6-3)-1(4-1)+1(6-3)=3-3+3=3. $
  In particular, deleting the first row and third column leaves $mat(2,3;1,3)$, with determinant $2(3)-3(1)=3$.

  For elimination subtract twice row 1 from row 2 and once from row 3. The lower rows become $(0,1,-1)$ and $(0,2,1)$. Subtract twice the new row 2 from row 3 to get $(0,0,3)$. All moves preserve the determinant, so it is $1(1)(3)=3$. Every right-hand side has exactly one real solution. Physical restrictions still need checking.]

#pagebreak()
#solution("5.9")[The two product determinants are $(-2)(5)=-10$ and $5(-2)=-10$. Scaling all three rows gives $det(2A)=2^3(-2)=-16$. Finally $det(A^(-1)B)=5/(-2)=-5/2$. Equality of signed scale factors does not imply equality of matrices. The two products in Example 5.3 both have determinant 2 but act differently. To obtain a three-dimensional example, let each transformation also leave a third coordinate fixed.]
#solution("5.10")[Expand down column 1. The determinant is $2t-4$, so only $t=2$ is exceptional. The equations for a zero output become $x+2y=0$, $2y+z=0$ and $4y+2z=0$. Taking $y=1$ gives the nonzero input $(-2,1,-2)$. Direct substitution gives zero in all three rows.]
#solution("5.11")[Two pivots occupy both rows, so there is no row available for a contradiction in an augmented system. Every two-component output is attainable. Only two of the three coefficient columns have pivots, leaving one free variable. Every attainable output therefore has infinitely many real inputs. The matrix is rectangular, so its determinant and a two-sided inverse are unavailable.]
#solution("5.12")[
  *(a)* Example 5.12 gave $det K=-8$, so one swap should give a positive determinant. Swap the first two rows, subtract twice the new first row from the third and then add the second row to the third.
  $ mat(1,1,0,3;0,2,1,7;2,0,3,11,augment:#3)
    quad arrow.r quad mat(1,1,0,3;0,2,1,7;0,0,4,12,augment:#3). $
    The swapped coefficient matrix has determinant $1(2)(4)=8$.
 
  *(b)* The last equation gives $z=3$. Then $2y+3=7$ gives $y=2$, and $x+y=3$ gives $x=1$. The original readings are $2(2)+3=7$, $1+2=3$ and $2(1)+3(3)=11$.
 
  *(c)* Replace column 3 in the original order. The new determinant is
    $ det mat(0,2,7;1,1,3;2,0,11)=-2(11-6)+7(0-2)=-24. $
    Divide by the original determinant to obtain $z=(-24)/(-8)=3$.
]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 6]
#solution("6.1")[The coefficient operation is
$ (2,-1,3)-2(1,2,-1)=(0,-5,5). $
Thus $(p-2q)(t)=-5t+5t^2$. At $-1$ this gives 10. Directly, $p(-1)=6$ and $q(-1)=-2$, giving $6-2(-2)=10$. The zero vector is the polynomial with every coefficient zero. The additive inverse of $p$ is $-2+t-3t^2$.]
#solution("6.2")[Since $0_V+0_V=0_V$, distributivity gives
$ a 0_V=a(0_V+0_V)=a 0_V+a 0_V. $
Adding the additive inverse of $a 0_V$ on both sides yields $0_V=a 0_V$. Also
$ v+(-1)v=1v+(-1)v=(1+(-1))v=0v=0_V. $
This is exactly the condition that $(-1)v$ is the additive inverse.]
#solution("6.3")[
  + The solutions are $t(1,-3)$ for all real $t$. This is a span and therefore a subspace.
  + The two axis vectors $(1,0)$ and $(0,1)$ satisfy the condition. Their sum has product 1, so closure under addition fails.
  + Scaling $(1,0)$ by $1/2$ produces a noninteger entry. The field of scalars matters here.
  + The set contains zero and every combination of zero with itself equals zero. This is the zero subspace.
]
#solution("6.4")[A two-by-two matrix is symmetric precisely when its two off-diagonal entries agree. The zero matrix qualifies. A combination of symmetric matrices retains that equality because the same weights act on both entries. Every symmetric matrix has the form
$ mat(a,b;b,c)=a mat(1,0;0,0)+b mat(0,1;1,0)+c mat(0,0;0,1). $
The three fixed matrices are symmetric, so their span contains exactly the required matrices.]

#pagebreak()
#solution("6.5")[The general combination is $a u+b v=(a,a+b,b)$. Thus $y=x+z$ is necessary. Conversely, for every triple satisfying that equation choose $a=x$, $b=z$. The first target qualifies because $3-2=1$ and equals $3u-2v$. The second fails because $2+1 != 4$.

Any combination $a u+b v+c(u-v)$ equals $(a+c)u+(b-c)v$. This proves inclusion in the original span. Taking $c=0$ gives the opposite inclusion.]
#solution("6.6")[The second equation is twice the first for a zero right-hand side. Write $x_2=s$ and $x_3=t$. Then $x_1=-2s-t$, so
$ op("Null")(A)=sp((-2,1,0),(-1,0,1)). $
All columns are multiples of $(1,2)$, which itself appears as column 1. The column space is $sp((1,2))$. The vector $(3,6)$ is attained by $(3,0,0)$. Every compatible input has form
$ (3,0,0)+s(-2,1,0)+t(-1,0,1). $
The second output must be twice the first. The target $(3,5)$ is therefore impossible.]
#solution("6.7")[A change must satisfy $h_1+h_2=0$ and $h_3+h_4=0$. Thus it is $(s,-s,t,-t)$, generated by $(1,-1,0,0)$ and $(0,0,1,-1)$. A particular sample is $(5,0,7,0)$. Adding all invisible changes yields $(5+s,-s,7+t,-t)$. The two pairwise sums remain 5 and 7 for every $s,t$. Conversely, choosing $s=-b$ and $t=-d$ recovers every sample satisfying the readings.]
#solution("6.8")[Every allowed change has component sum zero. Write it as
$ (s,t,-s-t)=s(1,0,-1)+t(0,1,-1). $
The new recipe is $(10+s,20+t,30-s-t)$. Feasibility requires $s >= -10$, $t >= -20$ and $s+t <= 30$. Taking $s=-10$, $t=0$ transfers 10 g to the third ingredient, giving $(0,20,40)$.]

#pagebreak()
#solution("6.9")[If the translate is a subspace, it contains zero. Hence $x_0+w=0$ for some $w in W$, and $x_0=-w in W$. Conversely, if $x_0 in W$, every sum $x_0+w$ belongs to $W$. Every $v in W$ can also be written $x_0+(v-x_0)$, so the translate equals $W$.

The two translates agree precisely when $x_0-y_0 in W$. Necessity follows by placing $x_0$ in the second translate. For sufficiency write $x_0+w=y_0+((x_0-y_0)+w)$. This proves one inclusion. Negating the difference gives the other.]
#solution("6.10")[For arbitrary $(x,y)$ seek $(x,y)=a(1,1)+b(1,-1)$. Adding and subtracting the equations $a+b=x$, $a-b=y$ gives
$ a=(x+y)/2, quad b=(x-y)/2. $
These formulas give exactly one pair for every input, proving existence and uniqueness. Equivalently, a point common to both lines satisfies $y=x$ and $y=-x$, forcing zero. For $(7,1)$ we obtain $(4,4)+(3,-3)=(7,1)$.]
#solution("6.11")[The two axes intersect only at zero. Their sum consists of $(a,b,0)$, so it misses $(0,0,1)$. Take $Z=sp((0,0,1))$. Every triple decomposes as $(x,0,0)+(0,y,0)+(0,0,z)$. Each coordinate fixes exactly one contribution, proving uniqueness.]
#solution("6.12")[The even part is $2t^4+3t^2-5$ and the odd part is $-t^3+4t$. The two spaces are
$ E=sp(1,t^2,t^4), quad O=sp(t,t^3). $
For every polynomial in $cal(P)_4$, grouping its even and odd powers gives a sum in $E+O$. If $r$ lies in both spaces, $r(t)=r(-t)=-r(t)$, so $r=0$. The intersection test gives $cal(P)_4=E ⊕ O$. In particular no nonzero polynomial can be transferred between the two parts without violating one of the parity conditions.]

#pagebreak()
#h2(numbered:false,outlined:false)[Section 7]
#solution("7.1")[Twice $a$ plus $b$ is $(2+3,4-1)=(5,3)$. Thus $2a+b-c=0$. The matrix with columns $a,b$ has determinant $1(-1)-3(2)=-7$. It is invertible, so each target in the plane has a unique representation using these columns.]
#solution("7.2")[Place the vectors in columns and subtract the first two rows from the third.
$ mat(1,0,1;0,1,2;1,1,k) quad arrow.r quad mat(1,0,1;0,1,2;0,0,k-3). $
There are three pivots precisely when $k != 3$. For $k=3$, the third vector equals the first plus twice the second, giving the relation with coefficients $(1,2,-1)$.]
#solution("7.3")[The third polynomial is the first minus the second. Keep $1+t,t+t^2,1$. The constant 1 is present. Subtracting it from the first gives $t$, and subtracting $t$ from the second gives $t^2$. The three therefore span $cal(P)_2$. In a zero combination $a(1+t)+b(t+t^2)+c=0$, the quadratic coefficient forces $b=0$, the linear coefficient then gives $a=0$, and the constant gives $c=0$.]
#solution("7.4")[The general combination is $(a,-a+b,-b)$. The entries sum to zero. Conversely, a triple in the specified plane satisfies $y=-x-z$. Choose $a=x$, $b=-z$. These choices give the required middle component and are forced by the outside components. Thus the list is a basis. The coordinates are $(2,5)$, and $2(1,-1,0)+5(0,1,-1)=(2,3,-5)$.]
#solution("7.5")[Set $s=t-1$. Expanding $2(s+1)^2-3(s+1)+4$ gives $3+s+2s^2$. Check $3+(t-1)+2(t-1)^2=2t^2-3t+4$. The coordinates are $(3,1,2)$ and become $(2,1,3)$ after the exchange.]

#pagebreak()
#solution("7.6")[
  + True. A four-element basis spans $V$. By the comparison principle, an independent list has at most four members.
  + False. For any basis $b_1,b_2,b_3,b_4$, the list $b_1,2b_1,b_2,b_3$ contains four nonzero vectors but the first two are dependent.
  + True. If a spanning list of four were dependent, one member could be deleted while retaining the span. A spanning list of three cannot support an independent list of four.
]
#solution("7.7")[Write $p(t)=a+b t+c t^2+d t^3$. The condition is $a+b+c+d=0$. Hence
$ p(t)=b(t-1)+c(t^2-1)+d(t^3-1). $
The three displayed polynomials span the space. In a zero combination, the coefficients of $t,t^2,t^3$ force all three multipliers to vanish. They form a basis, giving dimension 3.]
#solution("7.8")[Use $1,t^2,t^4$ for $U$ and $t,t^3$ for $W$. The combined list spans because every polynomial splits into even and odd parts. If a combination is zero, its even contribution equals the negative of its odd contribution. Both belong to the intersection, which contains only zero. Independence of each list now forces every coefficient to vanish. The trivial intersection is what rules out cancellation between the lists.]
#solution("7.9")[Subtract twice the first row from row 2 and three times the first from row 3. Both lower rows become $(0,0,-2,-2)$. Subtract row 2 from row 3. Divide row 2 by $-2$ and clear above its pivot.
$ mat(1,2,1,3;0,0,-2,-2;0,0,0,0)
  quad arrow.r quad mat(1,2,0,2;0,0,1,1;0,0,0,0). $
Use $(1,2,0,2)$ and $(0,0,1,1)$ as a row-space basis. Columns 1 and 3 of the original matrix give $(1,2,3)$ and $(1,0,1)$ as a column-space basis. The other columns satisfy $c_2=2c_1$ and $c_4=2c_1+c_3$.]

#pagebreak()
#solution("7.10")[The reduced equations are $x_1+2x_2+2x_4=0$ and $x_3+x_4=0$. The free variables are $x_2=s$ and $x_4=t$. Thus a basis of the null space is
$ h_1=(-2,1,0,0), quad h_2=(-2,0,-1,1). $
The second and fourth entries prove independence. The target $(4,6,10)$ equals $3c_1+c_3$, giving the particular input $(3,0,1,0)$. All solutions are
$ x=(3,0,1,0)+s h_1+t h_2, quad s,t in RR. $
Both changes produce zero, by the column relations in Exercise 7.9. The two free parameters remain because the right-hand side is attainable.]
#solution("7.11")[The row space has dimension 4 inside $RR^8$. The column space has dimension 4 inside $RR^5$, so it misses some targets. The null space has dimension $8-4=4$. Adding any nonzero null vector to a particular solution gives a second input. Thus no attainable output has a unique input.]
#solution("7.12")[The first sampling matrix and the modified matrix are
$ M=mat(1,-1,1;1,0,0;1,1,1), quad N=mat(1,-1,1;1,0,0;1,0,0). $
Expansion along row 2 gives $det M=2$, so the original sampled columns are independent. The last two rows of $N$ agree. In fact the last two columns of $N$ sum to zero because $t+t^2$ vanishes at both $-1$ and 0. The sampled columns are dependent.

The polynomial $t+t^2$ is not identically zero, as its value at 1 is 2. Removing the observation at 1 hides that difference. The formal polynomials $1,t,t^2$ remain independent because a polynomial that vanishes identically has all coefficients zero.]

#pagebreak()
#h2(numbered:false)[Unit 1 exit task — Solution]
*What the three receipts establish*

Use $f$ in centimes per job and $p$ in centimes per page. The unknown price column has two entries. Three receipts give a $3 times 2$ matrix $A$, a $3 times 1$ bill column $b$ and a $3 times 3$ augmented array. Rows are in $RR^2$, columns in $RR^3$. The rank is at most 2.

#align(center,block(inset:8pt,fill:rgb("#EEF5FB"),width:100%)[
  $ mat(1,10,470;1,30,1170;1,10,470,augment:#2)
    quad arrow.r quad mat(1,10,470;0,20,700;0,0,0,augment:#2)
    quad arrow.r quad mat(1,0,120;0,1,35;0,0,0,augment:#2). $
])
Subtract the first row from each of the other two. Divide row 2 by 20 and subtract ten times the result from row 1. The fixed fee is CHF 1.20 and each page costs CHF 0.35. The predicted bills in centimes are $120+350=470$, $120+1050=1170$ and $120+350=470$. Fifty pages would cost $120+1750=1870$ centimes, or CHF 18.70.

*How much information do we have?*

- Both columns contain pivots. A row-space basis is $(1,0),(0,1)$, giving dimension 2.
- The original columns $(1,1,1)$ and $(10,30,10)$ form a column-space basis, also of size 2. All predicted bills satisfy $b_1=b_3$. Conversely any triple $(r,s,r)$ works over the reals by taking $p=(s-r)/20$ and $f=r-10p$. These prices need not be nonnegative for arbitrary $r,s$.
- The null space is $\{0\}$, with dimension zero and empty basis. No nonzero change to both prices can preserve the observations.

*Removing a receipt*

Removing C leaves the two pivots and the same unique tariff. Removing B leaves two copies of $f+10p=470$. Rank falls to 1. All real tariffs in centimes have form $(470-10t,t)$ for real $t$. If both charges must be nonnegative, restrict $t$ to $[0,47]$.

#pagebreak()
*What if the third bill contradicts the first?*

Changing C to CHF 4.80 leaves the counts unchanged. Hence the coefficient matrix still has rank 2. Subtracting row 1 from both later rows now gives
$ mat(1,10,470;0,20,700;0,0,10,augment:#2). $
The last row requires $0=10$. The augmented matrix has rank 3, so no common tariff fits the three bills exactly. The discrepancy is 10 centimes on two orders with the same recorded page count. The arithmetic cannot identify which entry, if any, was recorded incorrectly.

*Recommendation to the shop*

Order 50 pages under the same conditions and record the bill before comparing it with CHF 18.70. A repeat at 10 pages checks repeatability. A new count tests whether the rate inferred between 10 and 30 pages still predicts prices outside that range. Once the two price parameters are determined, another row cannot raise the coefficient rank above 2. It can still reveal a failure of the model.

For example, a 50-page bill of CHF 19 would exceed the prediction by 30 centimes. Check for a surcharge, a change of tariff or a recording error. Agreement on the tested counts would support the model without proving that the same rule applies at every order size.

#h2(numbered:false,outlined:false)[Checking your report]
Before leaving Unit 1, make sure your report answers these questions in your own words.

- Why do three receipts give only two independent constraints on the prices?
- Why do we take the column-space basis from the original matrix?
- How can a new observation test a model without increasing its rank?
- Why does the contradictory bill change the augmented rank while leaving the coefficient rank unchanged?

In Unit 4 the 50-page observation will return. We will ask how to fit prices when no tariff passes every check exactly.
