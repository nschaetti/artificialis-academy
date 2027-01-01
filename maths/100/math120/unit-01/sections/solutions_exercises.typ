#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2
#h1(numbered:false)[Solutions to exercises]
#h2(numbered:false)[Section 1]
#solution("1.1")[Three more parts cost $73-37=36$ CHF, so each costs CHF 12. The setup charge is $37-24=13$ CHF. Check $13+60=73$. Eight cost $13+96=109$ CHF. Doubling the job duplicates the variable cost only. Two separate orders incur an extra CHF 13.]
#solution("1.2")[Add twice the second equation to the first. This gives $5x=15$, hence $x=3$ and $y=7-3=4$. Check $9-8=1$ and $3+4=7$.]
#solution("1.3")[Plot $(0,4)$ and $(2,0)$ and join them. (a) Dividing by two reproduces the whole line. (b) The slope stays at $-2$ but the intercept rises by one. The lines never meet. (c) Equating the heights gives $4-2x=x+1$, so $3x=3$. The only intersection is $(1,2)$.]
#solution("1.4")[The slope is $(23-11)/(7-3)=3$ and $a=11-9=2$. The predicted reading is $2+3(5)=17$, one higher than recorded. Repeat the measurement at 5 under the original conditions. A repeated reading of 16 would justify investigating systematic departures from the line, although it could also reflect an instrument fault.]
#solution("1.5")[The identity leaves the other constraints intact. The second fixes $y=1$ and the first then fixes $x=3$. Only $(3,1)$ survives.]
#solution("1.6")[Set $y=t$. The triple is $(80-t,t,65-t)$ with $0 <= t <= 65$. The third reading requires $145-2t=75$, giving $t=35$. The flows are 45, 35 and 30 vehicles per hour. Their pairwise sums are 80, 65 and 75 in the stated order.]
#solution("1.7")[The rate is $(11-3)/(6-2)=2$ CHF per km and the fixed charge is $3-4=-1$ CHF. This gives $-1+12=11$ on the second trip. The equations have exactly one real solution. The nonnegative pricing model has none.]
#solution("1.8")[Subtract $f+m p=u$ from $f+n p=v$. If $n != m$, then $p=(v-u)/(n-m)$ and $f=u-m p$. If $n=m$, equal prices repeat the constraint while unequal ones contradict it. An identical order can test repeatability. A different count determines the slope. A fixed error in the second price affects the slope by less when the counts are farther apart.]

#pagebreak()
#h2(numbered:false)[Section 2]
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
