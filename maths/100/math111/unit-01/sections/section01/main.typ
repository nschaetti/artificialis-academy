#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let readings(n, ..cells) = align(center, table(columns:n, align:center, stroke:none,
  inset:5pt, fill:(x,y)=>if y==0 or x==0 {rgb("#e4eff9")}, ..cells.pos()))
#let pair(a,b,left,right) = block(breakable:false)[
  #grid(columns:(1fr,1fr),gutter:7pt,
    image("figures/"+a+".svg",width:100%),image("figures/"+b+".svg",width:100%),
    align(center,left),align(center,right))
]

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Accumulation and Finite Sums]
  #h2[Understanding accumulated quantities]

  Imagine placing an empty measuring jug under the outlet of the pump. At the end of each minute you empty the jug into a tank and record the amount you poured. Here is one possible record.

  #readings(5,[Minute],[First],[Second],[Third],[Fourth],
    [Water added (L)],[1],[3],[5],[7],
    [Total added so far (L)],[1],[4],[9],[16])

  Cover the last row. To recover its third entry you need the first three contributions, $1+3+5=9$. To recover the fourth, simply add 7 to the previous total. This process of building a total from successive contributions is called *accumulation*.

  #h3[Which interval does a number describe?]

  The number 5 describes the water collected between times 2 and 3 minutes. The number 9 describes all the water collected between times 0 and 3. Adding 5 to 9 would count the third minute twice.

  If $A(t)$ records the amount added since time zero, the contribution over an interval from $a$ to $b$ is $A(b)-A(a)$. Everything collected before $a$ occurs in both readings and cancels.

  #example("1.1",title:"Starting with water in the tank",solution:[
    The last two minutes contribute $16-4=12$ litres. The tank now holds $20+16=36$ litres. The initial 20 litres enter the second calculation only.
  ])[The tank held 20 litres before the first jug was emptied. How much was added during the last two minutes? How much is now in the tank? Assume no losses.]

  #activity([1.1])[A meter shows cumulative deliveries of 0, 4, 8, 12 and 16 litres at the same five times. Recover the four contributions. At which intermediate time is the difference between the two cumulative deliveries greatest?]

  #pagebreak(weak:true)
  #h2[Accumulation from constant rates]

  Replace the jug with a flow meter. A reading of 12 litres per minute tells you how rapidly water is entering. It does not specify a volume until you tell us how long the flow continues.

  If the flow stays constant at 12 L/min, each minute adds 12 L. Half a minute adds 6 L. For an interval of length $Delta t=b-a$ minutes, the volume added is
  $ Delta V = r Delta t, quad "with units" quad "L"/"min" times "min" = "L". $

  #align(center,image("figures/constant.svg",width:64%))

  The shaded rectangle has width 4 minutes and height 12 L/min. Its area represents $12 times 4=48$ litres. The units on the axes tell you what the area means. If the vertical axis gave speed in metres per second and the horizontal axis gave seconds, the area would represent metres.

  #example("1.2",title:"A short ride",solution:[
    The elapsed time is $50-15=35$ seconds. The displacement is $6 times 35=210$ metres. Since the cyclist rides in one direction, this is also the distance travelled.
  ])[A cyclist rides east at a constant 6 m/s between readings of 15 s and 50 s on a stopwatch. How far does she travel?]

  #activity([1.2])[The pump runs at 12 L/min from 09:02:30 until 09:06:00. Find the volume delivered, first using minutes and then using seconds. What height would the rectangle have with seconds on the time axis and flow measured in L/s?]

  #pagebreak(weak:true)
  #h2[Accumulation from varying rates]

  Suppose the pump has three settings. You can still use multiplication, provided you start a new calculation each time the setting changes.

  #example("1.3",title:"Unequal running times",solution:[
    The three widths are 1, 2 and 1 minutes. The three contributions are therefore $2 times 1$, $5 times 2$ and $8 times 1$ litres. Together they give 20 litres. The middle setting lasts twice as long as either of the others.
  ])[The flow is 2 L/min for the first minute, 5 L/min for the next two minutes and 8 L/min for the final minute. Find the total delivery.]

  #activity([1.3])[Keep the three settings but run them for 2, 1 and 1 minutes respectively. Find the new total and the constant rate that would deliver the same amount in four minutes. Why does taking the ordinary mean of the three settings give a misleading result here?]

  #h3[What if the flow never settles?]

  Return to the question in the introduction. This time we have a model. At time $t$ minutes the numerical value of the flow in litres per minute is $r(t)=t^2$, for $0 <= t <= 4$. The readings below describe instants. Compare their units with those in the table in Section 1.1.

  #readings(6,[$t$ (min)],[0],[1],[2],[3],[4],
    [$r(t)$ (L/min)],[0],[1],[4],[9],[16])

  During the third minute, from $t=2$ to $t=3$, the flow rises from 4 to 9 L/min. Holding it at 4 for the whole minute would deliver 4 litres. Holding it at 9 would deliver 9 litres. The true contribution lies between these amounts.

  Notice what makes this argument work. The formula tells us that the flow increases throughout the interval. Five isolated readings would leave open the possibility of a sudden surge between observations.

  #pagebreak(weak:true)
  #h3[Two estimates from the same readings]

  Draw vertical boundaries at each whole minute. In the first diagram use the flow at the beginning of each minute as the rectangle height. In the second use the flow at the end. Follow the top edge of each rectangle and compare it with the orange curve.

  #pair("left","right",[Left endpoints],[Right endpoints])

  #example("1.4",title:"Bracketing the delivery",solution:[
    Each width is one minute. Using the four starting rates gives
    $ L_4 = (0+1+4+9) times 1 = 14. $
    Using the four finishing rates gives
    $ U_4 = (1+4+9+16) times 1 = 30. $
    On every interval the first rectangle underestimates the contribution and the second overestimates it. Adding preserves these inequalities, so the volume delivered lies between 14 and 30 litres.
  ])[Find lower and upper bounds for the total delivery in four minutes.]

  The first rectangle on the left has height zero. It is easy to overlook because it has no visible area. There are five readings but only four intervals. Using all five readings as heights of one-minute rectangles would account for five minutes of pumping.

  #activity([1.4])[A second pump slows down according to $s(t)=16-t^2$ on the same interval, in the same units. Write down the five readings. Which endpoints now give the lower estimate? Find both bounds.]

  #pagebreak(weak:true)
  #h3[Halving the interval width]

  We can obtain a better estimate without changing the model. Read the flow every thirty seconds. The graph below shows how the new left rectangles cover some of the space missed by the old ones.

  #pair("left","fine",[Four intervals],[Eight intervals])

  #example("1.5",title:"The missing half-minute factor",solution:[
    The starting times are $0, 0.5, 1, dots, 3.5$. Squaring them gives the heights. The first two rectangles, for example, contribute $0 times 0.5+0.25 times 0.5=0.125$ litres. For the whole run,
    $ L_8 &= 0.5(0+0.25+1+2.25 \
          &quad +4+6.25+9+12.25) = 17.5. $
    The sum of the heights alone is 35 L/min. The width converts this sum into a volume.
  ])[Use eight left rectangles to estimate the volume in litres.]

  To switch from left to right endpoints, cross out the first height, 0, and append the last height, 16. Every other height appears once in each list. The change in the estimate is $0.5(16-0)=8$ litres. We now have
  $ 17.5 <= Delta V <= 25.5 quad "(litres)". $

  #activity([1.5])[Predict the gap for sixteen equal intervals. Without calculating any new squares, decide whether the eight-interval calculation already guarantees a delivery of at least 18 litres. Explain the difference between a plausible claim and a guaranteed bound.]

  Writing out sixteen products is tedious. We need a way to describe the calculation for any number of intervals, even before we choose how many to use.
  #pagebreak(weak:true)
  #h2[Reviewing finite sums]

  The eight heights in Example 1.5 follow a simple rule. Number the starting times from 0 to 7. Starting time $k$ is $k/2$ minutes and its corresponding height is $(k/2)^2$. The entire calculation fits on one line:
  $ L_8 = sum_(k=0)^7 (k/2)^2 dot 1/2. $

  The Greek capital letter $Sigma$ instructs you to add. The *index* $k$ starts at the lower bound and increases by one until it reaches the upper bound, inclusive. The expression being added is the *summand*. Here the factor $1/2$ is the width of every rectangle.

  #h3[Counting terms and changing names]

  For integers $m <= n$, there are $n-m+1$ terms from $m$ to $n$. To see why, count the steps from $m$ to $n$ and include the starting point. The index has no role outside the sum. It is called a *dummy variable*:
  $ sum_(k=2)^4 k^2 = 2^2+3^2+4^2 = sum_(j=2)^4 j^2. $

  #example("1.6",title:"Numbering rectangles from one",solution:[
    Put $j=k+1$. The old values $k=0$ and $k=7$ become $j=1$ and $j=8$. Since $k=j-1$, we get
    $ L_8 = 1/2 sum_(j=1)^8 ((j-1)/2)^2. $
    At $j=1$ the height is 0. At $j=8$ it is $3.5^2$. These are precisely the old first and last heights.
  ])[Rewrite the left estimate with indices running from 1 to 8. Check both ends of your new sum.]

  #activity([1.6])[Expand $sum_(k=3)^6 (2k-1)$. Rewrite it with an index starting at zero. A student merely replaces the bounds by 0 and 3. Which four terms does the student obtain?]

  #pagebreak(weak:true)
  #h3[Separating contributions]

  A pump has a base flow and a booster. You could add the two contributions minute by minute, or keep a separate total for each pump and combine the totals at the end. Both calculations add the same numbers.

  For constants $a$ and $b$ this observation gives the *linearity* of finite sums:
  $ sum_(k=1)^n (a u_k+b v_k)
    = a sum_(k=1)^n u_k + b sum_(k=1)^n v_k. $
  To verify the identity, expand the left side, collect the $u$ terms and the $v$ terms, then factor out $a$ and $b$. You can move a factor outside only if it stays constant as the index runs through its values.

  #example("1.7",title:"A fixed contribution at every step",solution:[
    The fixed part contributes 3 litres on each of five occasions. The variable part contributes twice the sum of the first five integers. Thus
    $ sum_(k=1)^5 (3+2k) &= 5 dot 3 + 2 sum_(k=1)^5 k \
      &= 15+2(15) = 45. $
    Check directly by adding $5+7+9+11+13$.
  ])[On delivery $k$ a machine dispenses $3+2k$ litres. How much does it dispense on deliveries 1 to 5?]

  #activity([1.7])[You are given $sum_(k=1)^6 u_k=21$. Find $sum_(k=1)^6 (4u_k-3)$. Can the same information determine $sum_(k=1)^6 u_k^2$? Try two different lists of six numbers.]

  #panel([A useful check])[
    A constant contribution $c$ repeated $n$ times has sum $n c$. In particular, $sum_(k=1)^n 1=n$. If a constant appears inside a sum, count how many times it occurs before moving it outside.
  ]

  #pagebreak(weak:true)
  #h2[Summation formulas and limits]

  How could we estimate a delivery with a million rectangles without adding a million numbers? For the quadratic flow, the essential calculation is the sum of consecutive squares. We shall build a formula for it from a simpler one.

  #h3[Pairing the first and last terms]

  Write $S_1(n)=1+2+dots+n$. Write the same sum again in reverse order and add corresponding entries:
  $ mat(delim:#none,
    1,2,dots,n-1,n;
    n,n-1,dots,2,1) $
  Every column adds to $n+1$. The two rows together therefore give $2 S_1(n)=n(n+1)$, so
  $ S_1(n)=sum_(k=1)^n k=(n(n+1))/2. $
  This argument also works for odd $n$. The middle entry appears once in each row and pairs with itself.

  #example("1.8",title:"An increasing delivery",solution:[
    The total in litres is
    $ sum_(k=1)^20 (2k-1)=2 dot (20 dot 21)/2 -20=400. $
    After $n$ deliveries the same calculation gives $n(n+1)-n=n^2$. At $n=4$ this recovers the 16 litres in our first table.
  ])[A machine delivers 1, 3, 5, 7, … litres in successive batches. Find the total after 20 batches and then after $n$ batches.]

  #activity([1.8])[Find the sum of the integers from 31 to 70 inclusive in two ways. First subtract two sums beginning at 1. Then pair the outside terms. How many pairs are there?]

  #pagebreak(weak:true)
  #h3[Making intermediate terms cancel]

  To obtain squares, start with a difference of cubes. Expanding $(k-1)^3$ gives
  $ k^3-(k-1)^3=3k^2-3k+1. $
  Why introduce cubes? The leading cubic terms cancel, leaving exactly the square we want. A second cancellation happens when we add the differences. For four terms the left side becomes
  $ (1^3-0^3)+(2^3-1^3)+(3^3-2^3)+(4^3-3^3)=4^3. $
  Every interior cube appears with both signs. A sum that collapses in this way is called a *telescoping sum*. With $n$ terms only $n^3-0^3$ survives.

  Write $S_2(n)=sum_(k=1)^n k^2$. Adding the right sides by linearity gives $n^3=3S_2(n)-3S_1(n)+n$. Solve for the unknown sum:
  $ 3S_2(n) &= n^3+3(n(n+1))/2-n \
             &= (2n^3+3n^2+n)/2. $
  Factor out $n$ and divide by 3 to obtain
  $ S_2(n)=(n(n+1)(2n+1))/6. $

  #example("1.9",title:"Checking the eight rectangles",solution:[
    The first square is zero and the largest is $7^2$. Pulling out the width and the scale factor in the heights gives
    $ L_8 = 1/8 sum_(k=1)^7 k^2 = 1/8 dot (7 dot 8 dot 15)/6 = 17.5. $
    Using $S_2(8)$ instead would include $8^2$ and give the right estimate.
  ])[Use the formula for squares to check Example 1.5.]

  #activity([1.9])[Compute $sum_(k=5)^10 k^2$ by subtracting two sums. Then evaluate $sum_(k=5)^10 (k^3-(k-1)^3)$ by cancellation. Why does the second sum retain a term involving 4?]

  #pagebreak(weak:true)
  #h3[Why a sum of cubes is a square]

  Let $T_k=k(k+1)/2$ be the sum of the first $k$ integers, with $T_0=0$. The first few values are $0,1,3,6,10$. Square these to get $0,1,9,36,100$. The successive increases are $1,8,27,64$. Do you recognise them?

  Factor the difference of two consecutive squares:
  $ T_k^2-T_(k-1)^2 = (T_k-T_(k-1))(T_k+T_(k-1)). $
  The first factor is $k$, the new integer added to the total. The second is
  $ (k(k+1))/2+(k(k-1))/2=k^2. $
  Their product is $k^3$. Summing from 1 to $n$ now makes the intermediate squares cancel. We have proved
  $ sum_(k=1)^n k^3=T_n^2-T_0^2=((n(n+1))/2)^2. $

  #example("1.10",title:"A cubic rate",solution:[
    Each width is $1/4$ hour. The finishing times are $k/4$ for $k=1,2,3,4$. The estimate in grams is
    $ 1/4 sum_(k=1)^4 (k/4)^3
      = 1/4^4 sum_(k=1)^4 k^3 = 10^2/256 = 25/64. $
    The fourth factor of $1/4$ comes from the width. The other three come from cubing the time.
  ])[A feeder supplies nutrient at $t^3$ grams per hour, where $t$ is measured in hours. Estimate the mass supplied in the first hour using four equal intervals and right endpoints.]

  #activity([1.10])[For the feeder, replace 4 by $n$ and simplify the right estimate. Divide the numerator and denominator by the highest power of $n$. What value does the estimate approach?]

  #pagebreak(weak:true)
  #h3[Returning to the pump]

  For $n$ equal intervals in four minutes, the width is $4/n$ and the finishing times are $(4k)/n$ for $k=1,dots,n$. Keep the width visible while you write the sum. It becomes small at the same time as the number of terms becomes large.

  #example("1.11",title:"From bounds to an exact volume",solution:[
    The right estimate, in litres, is
    $ U_n &= sum_(k=1)^n ((4k)/n)^2 4/n
           = 64/n^3 dot (n(n+1)(2n+1))/6 \
          &= 64/3 + 32/n + 32/(3n^2). $
    The two lists of heights differ only at their ends. Thus
    $ U_n-L_n = 4/n (16-0)=64/n. $
    Subtraction gives $L_n=64/3-32/n+32/(3n^2)$. As $n$ grows, both $1/n$ and $1/n^2$ tend to zero. Both bounds approach $64/3$. Since the same volume lies between them for every $n$, it must be $64/3$ litres.
  ])[Find the exact volume supplied by the pump with flow $r(t)=t^2$ over the first four minutes.]

  #readings(4,[$n$],[Lower (L)],[Upper (L)],[Gap (L)],
    [4],[14],[30],[16],[8],[17.5],[25.5],[8],
    [16],[19.375],[23.375],[4],[64],[20.836],[21.836],[1])

  The last row is rounded to three decimal places. The exact answer is $21 1/3$ litres. The argument uses the squeeze principle from MATH110. We never set the width equal to zero.

  #activity([1.11])[How many equal intervals are needed to make the gap strictly less than 0.1 litre? If you report the midpoint of the two bounds, how large could its error be?]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 1]

  Accumulation combines contributions over successive intervals. A cumulative reading includes earlier contributions, so subtract two readings to isolate the change between them. Add the initial quantity once if you need the final amount.

  #panel([From a rate to a quantity])[
    - For a constant rate, the contribution is exactly $r Delta t$.
    - For a changing rate, use a representative rate on each interval and multiply by that interval's width.
    - An increasing rate gives lower estimates on the left and upper estimates on the right. A decreasing rate reverses these roles.
    - If lower and upper estimates approach the same limit, that limit determines the accumulated quantity.
  ]

  *Finite sums to keep at hand*

  For a positive integer $n$, the following sums all start at 1 and end at $n$.

  #readings(2,[Summand],[Sum],
    [$1$],[$n$],
    [$k$],[$n(n+1)/2$],
    [$k^2$],[$(n(n+1)(2n+1))/6$],
    [$k^3$],[$(n(n+1)/2)^2$])

  When reindexing, change both bounds and the summand. Check the first and last terms. When taking a limit, simplify the entire sum before letting $n$ tend to infinity.

  *Looking ahead*

  The pump model gave us a convenient increasing function and equal intervals. What happens when a curve rises and falls, or when the intervals have different widths? In Section 2 we shall use these questions to connect accumulation with the area of a region under a curve.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 1]

  #prompt([1.1])[A rain gauge records cumulative depths of 0, 2, 7, 7 and 10 mm at hourly intervals from noon to 16:00. Find the four hourly contributions. How much rain falls between 13:00 and 15:00?]

  #prompt([1.2])[A conveyor carries 450 grams per second for 2 minutes 20 seconds. Find the mass transported in kilograms. Draw a rate graph with time in minutes and rate in kilograms per minute. Label both dimensions of the rectangle.]

  #prompt([1.3])[A runner travels east at 3 m/s for 40 s, rests for 10 s and runs west at 2 m/s for 30 s. Sketch the signed velocity. Find the displacement and the total distance. Which rectangles change sign when you calculate distance?]

  #prompt([1.4])[A flow increases throughout a test. At times 0, 1, 3 and 6 minutes the readings are 2, 4, 5 and 9 L/min. Find lower and upper bounds for the delivery. Explain why multiplying the sum of the first three readings by 2 is unreliable.]

  #prompt([1.5])[Write $3^2+5^2+7^2+9^2+11^2$ in sigma notation twice, starting at 0 and at 1. Use linearity and the sum formulas to evaluate it.]

  #prompt([1.6])[A student writes $sum_(k=1)^n (k+1)^2 = sum_(k=1)^n k^2+1$. Test the claim at $n=2$. Find the correct difference between the two sums of squares by cancelling shared terms.]

  #prompt([1.7])[For $r(t)=t^2$ over four minutes, estimate the delivery using the midpoint of each of four equal time intervals as the sampling time. Compare the result with $64/3$. Is this the same as averaging the two endpoint estimates?]

  #prompt([1.8])[A particle moves at speed $v(t)=2t+1$ m/s for $0 <= t <= 3$, with $t$ in seconds. Use $n$ equal intervals to obtain both endpoint estimates. Find the distance by taking limits.]

  #prompt([1.9])[Two pumps have flow rates $p(t)=4t$ and $q(t)=t^2$ in L/min over four minutes. Verify that their initial and final readings agree. Which supplies more water? Use a geometric argument for $p$ and explain why the ordering is predictable before calculating.]
]
