#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#h1[From two equations to a system]
You have to print 50 pages. A friend has paid CHF 4.70 for 10 pages and CHF 11.70 for 30. Would you budget five times CHF 4.70? That would charge you five times for anything the shop does once per job.

#h2[Unknowns and units]
Suppose the printer charges a fixed amount $f$ per job and the same amount $p$ per page. For a job of $n$ pages the bill is $f+n p$. Here $n$ is a known page count. We are trying to infer $f$ and $p$.

#block(breakable:false)[
#example("1.1", title:"Reading a receipt backwards",solution:[
  The fixed amount contributes once. Each of ten pages contributes $p$, so $f+10p=4.70$. If $p=0.30$, the pages cost CHF 3 and $f=1.70$. If $p=0.40$, they cost CHF 4 and $f=0.70$. Both pairs reproduce the receipt.
])[Can the first customer tell us the price per page? Find two plausible tariffs.]
]

#activity("1.1")[A bike rental costs CHF 17 for three hours. Write an equation for the opening fee and hourly rate. Find two different nonnegative tariffs.]

In a *linear equation* each unknown occurs only multiplied by a known coefficient, with the terms added together to give a known number. For two unknowns we write $a x+b y=c$. The coefficient of $f$ above is 1. The product $n p$ is allowed because $n$ is known. If both factors were unknown, the classification would change.

#block(breakable:false)[
#example("1.2", title:"Which quantities vary?",solution:[
  With $n=20$ the equation becomes $f+20p=8$, linear in $f,p$. With $f=2$ and both $n,p$ unknown, we have $n p=6$. Doubling one unknown requires halving the other. The equation is nonlinear in that pair.
])[Classify $f+n p=8$ first with $n$ fixed at 20 and then with only $f$ fixed at 2.]
]

#activity("1.2")[Classify $3(x-y)=2+y$, $x^2+y=5$ and $x/y=2$ for $y != 0$. What restriction must survive if you clear the denominator?]

#h2[Elimination and checking]
A *system* asks us to satisfy several equations simultaneously. Our two customers give
$ cases(f+10p=4.70, f+30p=11.70). $
The same letters in both equations express a substantive assumption. If the second customer received a discount, a common tariff may be inappropriate.

#block(breakable:false)[
#example("1.3",title:"Pricing the extra pages",solution:[
  Subtract the smaller bill from the larger one. On the left, the two fixed charges cancel.
  $ (f+30p)-(f+10p) &= 11.70-4.70 \
    20p &= 7.00 \
    p &= 0.35. $
  Substituting in the first equation gives $f=4.70-10(0.35)=1.20$. The ordered pair $(f,p)=(1.20,0.35)$ gives $1.20+30(0.35)=11.70$ on the other bill as well. Fifty pages cost $1.20+50(0.35)=18.70$ under this model.
])[Determine both charges, check the two bills and estimate your cost.]
]

#activity("1.3")[A taxi charges CHF 14 for 4 km and CHF 26 for 10 km. Assuming the same tariff, find the two charges. Check both journeys and predict the fare for 7 km.]

Why keep the first equation? The difference gives a rate but loses all information about the setup fee. We may *replace* the second equation by the difference while retaining the first. Every solution of the original system satisfies the new equations. Conversely, adding the retained first equation to the difference recovers the old second equation. This proves that the solution sets agree in both directions.

#block(breakable:false)[
#example("1.4",title:"A tempting shortcut",solution:[
  The difference gives $y=2$. The pair $(0,2)$ satisfies this, yet fails $x+y=5$. Retaining $x+y=5$ forces $x=3$. We recover the original second equation by adding $y=2$ to $x+y=5$.
])[What goes wrong if we replace both $x+y=5$ and $x+2y=7$ by their difference alone?]
]

#activity("1.4")[Keep $2x+y=7$ and replace $4x+3y=17$ by the second equation minus twice the first. Solve and describe how to undo the replacement.]

#h2[Lines in parameter space]
A point on our graph represents a possible *tariff*. Put $p$ on the horizontal axis and $f$ on the vertical axis. A graph point is therefore written $(p,f)$, reversing the order used in Example 1.3. The ten-page bill draws the line $f=4.70-10p$. Moving one cent to the right reduces the admissible fixed fee by ten cents.

#align(center,block(width:117mm,height:65mm,{
  let pos(p,f) = (10mm + p*180mm,53mm - f*4mm)
  for j in (0,3,6,9,12) {
    place(top+left,dy:pos(0,j).at(1)-2.2mm,box(width:8mm,align(right,text(size:9pt,str(j)))))
    place(top+left,line(start:pos(0,j),end:pos(0.5,j),stroke:0.4pt+rgb("#becddc")))
  }
  for i in range(6) {
    place(top+left,dx:pos(i/10,0).first()-4mm,dy:54mm,box(width:8mm,align(center,text(size:9pt,str(i/10)))))
  }
  place(top+left,line(start:pos(0,0),end:pos(0,12),stroke:0.7pt))
  place(top+left,line(start:pos(0,0),end:pos(.5,0),stroke:0.7pt))
  place(top+left,line(start:pos(0,4.7),end:pos(.47,0),stroke:1.3pt+rgb("#225b94")))
  place(top+left,line(start:pos(0,11.7),end:pos(.39,0),stroke:1.3pt+rgb("#ad4b24")))
  place(top+left,dx:72mm,dy:47.2mm,circle(radius:1mm,fill:black))
  place(top+left,dx:74mm,dy:42mm,text(size:9pt,[(0.35, 1.20)]))
  place(top+left,dx:36mm,dy:12mm,text(fill:rgb("#ad4b24"),[30 pages]))
  place(top+left,dx:16mm,dy:42mm,text(fill:rgb("#225b94"),[10 pages]))
  place(top+left,dx:10mm,dy:0mm,text(size:9pt,[Fixed fee (CHF)]))
  place(top+left,dx:56mm,dy:60mm,text(size:9pt,[Page rate (CHF per page)]))
}))
The plot shows only nonnegative charges. Each full mathematical line continues outside the frame. The steeper line belongs to the larger order because its price is more sensitive to the rate.

#block(breakable:false)[
#example("1.5",title:"Checking a point on the graph",solution:[
  At $p=0.20$ the first line gives $f=2.70$. The other gives $f=5.70$. The CHF 3 gap is the shortfall on the larger bill if we choose the first tariff. Only at the crossing do the two fees coincide.
])[Can a rate of CHF 0.20 fit both bills if we adjust the setup charge?]
]

#activity("1.5")[Try CHF 0.40 per page. Calculate both implied fees. Which bill would be overestimated if you used the fee from the smaller order? By how much?]

#h2[Repeated and conflicting observations]
Two distinct lines in the plane either cross once or run parallel. Two equations can also describe exactly the same line. A *consistent* system has at least one solution. An *inconsistent* system has none. We first count all real solutions and then apply any restrictions from the context.

#align(center,grid(columns:3,gutter:6mm,..("One solution","No solution","Infinitely many").enumerate().map(pair=>{
  let (i,caption)=pair
  stack(dir:ttb,spacing:2mm,
    block(width:36mm,height:23mm,{
      place(top+left,line(start:(0mm,22mm),end:(36mm,22mm),stroke:0.5pt))
      place(top+left,line(start:(0mm,22mm),end:(0mm,0mm),stroke:0.5pt))
      place(top+left,line(start:(2mm,7mm),end:(34mm,19mm),stroke:1.6pt+rgb("#225b94")))
      place(top+left,line(start:(2mm,(20,2,7).at(i)*1mm),end:(34mm,(2,14,19).at(i)*1mm),stroke:(paint:rgb("#be5228"),thickness:1pt,dash:"dashed")))
    }),box(width:36mm,align(center,text(size:9pt,caption))))
})))
The dashed line lies on top of the solid line in the last sketch. A second equation may look different on paper yet give exactly this picture.

#block(breakable:false)[
#example("1.6",title:"Counting information",solution:[
  Twice the first equation gives $2f+20p=9.40$. Subtracting it from the second gives $0=0$. This identity imposes no further restriction. For every real $t$ the choice $p=t$, $f=4.70-10t$ works. Requiring nonnegative charges leaves $0 <= t <= 0.47$, still infinitely many choices if rates are continuous.
])[A summary records two identical ten-page jobs for CHF 9.40. Does it identify a unique tariff when combined with the first receipt?]
]

#activity("1.6")[For $x+2y=6$ and $3x+6y=18$, describe every solution using $y=t$. Which values of $t$ leave both quantities nonnegative?]

#block(breakable:false)[
#example("1.7",title:"A third receipt",solution:[
  The first two bills already force a unique pair. It predicts CHF 18.70. The new bill is CHF 0.30 higher. Equivalently, subtract the 30-page equation from the 50-page equation to obtain $20p=7.30$. Earlier we had $20p=7.00$. Subtracting gives $0=0.30$, an impossibility. The observations alone cannot identify the cause.
])[Suppose a fictional third customer pays CHF 19 for 50 pages. Can all three bills follow one exact tariff?]
]

#activity("1.7")[In Activity 1.3, classify the effect of a third trip of 7 km costing (a) CHF 20 or (b) CHF 21. Can adding an equation create a second solution? Explain.]

Every added equation filters existing candidates. It can keep them all, discard some or discard all. In Unit 4 we will return to these three receipts and ask a different question. Which tariff makes the sum of squared discrepancies smallest?

#h2[Three unknowns]
A studio records the hours spent editing, mixing and reviewing a podcast as $x,y,z$. The first two stages took five hours together and the last two took four. Unlike the tariff graph, a candidate is now a triple. Each equation with at least one nonzero coefficient describes a plane in three-dimensional space.

#block(breakable:false)[
#example("1.8",title:"What does a total add?",solution:[
  Let $y=t$. The two reports force $x=5-t$ and $z=4-t$. They leave one free choice, with $0 <= t <= 4$ for feasible times. Substitution into the total gives
  $ (5-t)+t+(4-t)=7, quad 9-t=7. $
  Hence $t=2$ and $(x,y,z)=(3,2,2)$. Check the two partial totals, $3+2=5$ and $2+2=4$, as well as the full seven hours.
])[Describe all schedules compatible with the reports. Then use the extra fact that the three stages took seven hours in total.]
]

#activity("1.8")[Instead of the total, a colleague reports $x+2y+z=9$. How many schedules remain? What if this report reads 10?]

Geometrically the first two planes meet along a line. The plane giving the seven-hour total cuts that line once. A plane containing the line would leave every candidate in place. A plane parallel to the line and disjoint from it would reject them all.

#h2(numbered:false,outlined:false)[Summary]
- Choose the unknowns and state their units. A solution must satisfy every equation.
- Preserve information by keeping enough equations to undo each elimination step.
- A contradiction excludes all candidates. An identity adds no constraint. Check the remaining equations before counting solutions.
- A mathematically valid answer can still violate a physical restriction.

The next section will package a whole list of measurements into one object, a vector.

#h2(numbered:false)[Exercises]
#prompt("1.1")[A workshop charges CHF 37 for two parts and CHF 73 for five. Find a setup fee and unit rate. Predict eight parts. Explain why doubling an order need not double its cost.]
#prompt("1.2")[Solve $3x-2y=1$ and $x+y=7$ by elimination. Check the result in both equations.]
#prompt("1.3")[Sketch $y=4-2x$. Add each line separately and classify the intersection. Use (a) $2y=8-4x$, (b) $y=5-2x$, (c) $y=x+1$.]
#prompt("1.4")[A meter reads 11 at input 3 and 23 at input 7. Assume a reading $a+b x$. A log also contains a reading of 16 at input 5. Is this compatible? Suggest one observation that would help investigate the discrepancy.]
#prompt("1.5")[A student reduces three equations to $x+y=4$, $y=1$ and $0=0$. They conclude there are infinitely many answers. Diagnose the mistake.]
#prompt("1.6")[Three traffic streams satisfy $x+y=80$ and $y+z=65$ vehicles per hour. Describe all nonnegative flows. A third counter measures $x+z=75$. Determine the streams.]
#prompt("1.7")[A delivery firm charges CHF 3 for 2 km and CHF 11 for 6 km. Test the assumption of a nonnegative fixed charge and a nonnegative rate. Distinguish the equations from the pricing model.]
#prompt("1.8")[Two jobs have page counts $m,n$ and prices $u,v$. Derive a general formula for the charges when $m != n$. Discuss both possibilities when $m=n$. Use the result to explain why one very different order may be more informative than another identical order.]
