#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "../section02/graph.typ": graph

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Sequences and Discrete Functions]

  A small open-air theatre has 12 rows. The front row seats 14 people, and each successive row has two extra seats. A carpenter needs to know how many seats to fit in the last row. The box office needs to know how many tickets it can sell. Would the same calculation answer both questions?

  Sketch the first three rows. Keep your sketch handy as we work from a list of numbers to a rule for any row, and finally to a count of every seat in the theatre.

  #h2[Understanding sequences]

  Reading from front to back, the seat counts begin $14,16,18,20, dots.c$. The order carries information. Rearranging the rows would leave the total capacity unchanged but could give the carpenter the wrong plan.

  #block(breakable: false)[
    #definition("Sequence, index and term")[
      A *sequence* is a function whose inputs are successive integers, usually starting at 1 or 0. We write $a_n$ for the value at index $n$ and $(a_n)$ for the sequence. The number $a_n$ is a *term*.
  
      A finite sequence has a last index. An infinite sequence assigns a term to every natural number from its starting index onwards.
    ]
  ]

  #align(center)[#data-table(columns:(1.6fr,1fr,1fr,1fr,1fr,1fr),
    [Row $n$],[1],[2],[3],[4],[5],
    [Seats $a_n$],[14],[16],[18],[20],[22],
  )]

  #block(breakable: false)[
    #example("6.1", title: "Reading the subscript", solution: [
      The entry under 4 gives $a_4=20$. The entry 18 sits under 3, so $n=3$. There are only 12 rows. Extending the pattern to 13 would describe an additional row outside this plan.
    ])[Find $a_4$, solve $a_n=18$ and explain whether $a_(13)$ exists for this theatre.]
  ]

  #block(breakable: false)[
    #activity([6.1])[A steward records the numbers of empty seats in the first five rows as $3,0,3,1,0$. Call this sequence $(e_n)$, starting at 1. List all indices with $e_n=0$. Does the repeated 3 prevent this being a function? Could you invert it on its range?]
  ]

  #h3[Plotting a sequence]

  The theatre graph consists of separate points. Cover the horizontal axis labels and look at the gap between the second and third points. A line segment would put 17 seats at row 2.5. There is no such row.

  #graph((0,6,1),(0,24,4),[Row number],[Seats],height:44mm,(path,dot,label)=>{
    for n in range(1,6) { dot(n,12+2*n) }
  })

  Some sequences start at 0 because the first observation is made before any changes have taken place. Always identify the starting index before counting steps.

  #block(breakable: false)[
    #example("6.2", title: "A reading before the first interval", solution: [
      The points are $(0,8),(1,6),(2,6),(3,5)$. The third reading is $b_2=6$ because the first was $b_0$. With the new labels $c_1=8$ and $c_3=b_2=6$. In general $c_n=b_(n-1)$ for $1<=n<=4$.
    ])[A queue is counted when the doors open and then every minute for three minutes. Counts are 8, 6, 6 and 5. Write the plotted points using elapsed minutes. Relabel the readings starting at 1.]
  ]

  #block(breakable: false)[
    #activity([6.2])[Sketch the first five points of $u_n=(-1)^n$ for $n=0,1,2,dots.c$. How many different heights occur? How many terms are there? What would a straight line between the first two points suggest incorrectly?]
  ]

  #h2[Explicit and recursive definitions]

  Suppose a volunteer walks up the aisle, placing a card at each row to show its capacity. Adding two to the previous card is convenient. Someone printing a replacement card for row 11 might prefer to go straight to the answer.

  #block(breakable: false)[
    #definition("Two ways to specify a sequence")[
      An *explicit rule* gives the term directly from its index. A *recursive rule* gives a term using earlier terms. Supply enough *initial conditions* to start the recursion, and specify where the rule applies.
    ]
  ]

  #block(breakable: false)[
    #example("6.3", title: "Printing a replacement card", solution: [
      The recursive instructions are
      $ a_1=14, quad a_(n+1)=a_n+2 quad (1<=n<=11). $
      They produce 14, 16, 18 and 20. Row $n$ is $n-1$ steps beyond row 1, giving the explicit rule
      $ a_n=14+2(n-1) quad (1<=n<=12). $
      Substituting 1, 2, 3 and 4 gives the same list. Row 11 needs $14+2 times 10=34$ seats.
    ])[Write both rules for the theatre, check their first four terms and make the card for row 11.]
  ]

  #block(breakable: false)[
    #activity([6.3])[A delivery starts with 50 programmes. At each stop exactly 6 are handed out. Let $p_n$ be the number left after $n$ complete stops. Give both rules, starting at 0. How many complete stops are possible?]
  ]

  #h3[How much information starts a rule?]

  The instruction “add two” could start at 14 or at 100. A rule using the previous two terms may need two starting values. Try covering the second starting value in the next example and see where the calculation stops.

  #block(breakable: false)[
    #example("6.4", title: "Looking back two places", solution: [
      The third term is $2+1=3$. The next three are $3+2=5$, $5+3=8$ and $8+5=13$. With only $v_1$ known we could choose, for instance, $v_2=4$, giving $v_3=5$ instead.
    ])[Let $v_1=1$, $v_2=2$ and $v_(n+2)=v_(n+1)+v_n$ for $n>=1$. Find the next four terms. Would the first value alone suffice?]
  ]

  #block(breakable: false)[
    #activity([6.4])[Start with $w_1=2$, $w_2=5$ and use $w_(n+2)=w_(n+1)-w_n$. Find terms 3 to 8. Which pair of consecutive terms tells you what happens next?]
  ]

  #h3[Can you predict the next term?]

  A finite list can suggest several rules. When you propose a pattern, explain the assumption behind your prediction. A drawing or a description of the construction may settle a question that the numbers alone cannot.

  #block(breakable: false)[
    #example("6.5", title: "Two designs for a light display", solution: [
      A strip that gains two lights each time gives $2,4,6,8,dots.c$. A controller that repeats the three settings gives $2,4,6,2,dots.c$. Both reproduce every observation. Knowing that the controller cycles through exactly three settings would select the second.
    ])[A display shows 2, 4 and 6 lights on its first three beats. Give two plausible predictions for beat 4.]
  ]

  #block(breakable: false)[
    #activity([6.5])[Three mosaics contain 1, 4 and 9 tiles. If each mosaic is square and the side grows by one tile each time, give an explicit rule and predict the next count. Find a different continuation by repeating the last two increases in turn.]
  ]

  #h2[Arithmetic sequences]

  Look at the differences between neighbouring seat counts. Subtract the earlier count from the later one each time. All the differences equal 2. The same idea works when a quantity falls by a fixed amount at each step.

  #block(breakable: false)[
    #definition("Arithmetic sequence")[
      In an *arithmetic sequence* the difference $a_(n+1)-a_n$ has the same value $d$ for every consecutive pair. We call $d$ the *common difference*.
    ]
  ]

  Beginning at index 1, write out the first few additions.
  $ a_2 &= a_1+d, \
    a_3 &= (a_1+d)+d=a_1+2d, \
    a_4 &= a_1+3d. $
  Each move adds one more copy of $d$. There are $n-1$ moves from 1 to $n$, so
  $ a_n=a_1+(n-1)d. $
  If we begin at 0 instead, there are $n$ moves and $a_n=a_0+n d$.

  #block(breakable: false)[
    #example("6.6", title: "The last row", solution: [
      From row 1 to row 12 there are 11 increases. Hence $a_(12)=14+11 times 2=36$. A row with 30 seats satisfies $14+2(n-1)=30$. Thus $n-1=8$, giving row 9. A count of 31 would require $n=9.5$, outside the domain.
    ])[Answer the carpenter's question. Is there a row with 30 seats? What about 31?]
  ]

  #block(breakable: false)[
    #activity([6.6])[A stack contains 83 tickets before sales begin. A group buys 7 tickets at a time. Find the common difference and the number left after 9 groups. When are fewer than 10 tickets left for the first time?]
  ]

  #h3[Finding the rule from two terms]

  Rewrite the formula as $a_n=d n+(a_1-d)$. This is an affine function sampled at integer inputs. A positive $d$ gives a strictly increasing sequence, a negative $d$ a strictly decreasing one, and zero a constant sequence. The intercept of the extended line is the value at 0, even when the sequence begins at 1.

  #graph((0,7,1),(0,16,2),[Index $n$],[Term],height:43mm,(path,dot,label)=>{
    path(((0,16),(7,2)),dashed:true)
    for i in range(1,8) { dot(i,16-2*i) }
  })

  #block(breakable: false)[
    #example("6.7", title: "Counting intervals on the graph", solution: [
      From index 2 to index 6 there are four steps. The total change is $4-12=-8$, so $d=-8/4=-2$. Stepping back from 12 gives $a_1=14$. Hence $a_n=14-2(n-1)=16-2n$. The dashed line meets the vertical axis at 16, one step before the first dot.
    ])[Recover the arithmetic rule from $a_2=12$ and $a_6=4$. Explain the intercept in the diagram.]
  ]

  #block(breakable: false)[
    #activity([6.7])[An arithmetic sequence has $b_3=7$ and $b_8=22$. Find $d$, $b_1$ and $b_(20)$. Would these two observations alone establish that a sequence is arithmetic?]
  ]

  #h2[Geometric sequences]

  After the performance the sound technician tests a digital echo. Each repeat has half the amplitude of the preceding sound. Starting at 80 units gives $80,40,20,10,5$. The drops are 40, 20, 10 and 5. What stays constant?

  #block(breakable: false)[
    #definition("Geometric sequence")[
      A *geometric sequence* satisfies $a_(n+1)=r a_n$ for a fixed multiplier $r$, the *common ratio*. Whenever $a_n != 0$, we can recover $r$ by dividing $a_(n+1)$ by $a_n$.
    ]
  ]

  Repeated substitution gives $a_2=a_1 r$, $a_3=a_1 r^2$ and $a_4=a_1 r^3$. Counting multiplications gives
  $ a_n=a_1 r^(n-1) quad "or, starting at zero," quad a_n=a_0 r^n. $
  At the starting index simply use the given initial value. In particular, multiplying by zero leaves every subsequent term zero.

  #block(breakable: false)[
    #example("6.8", title: "Which sound is the fourth echo?", solution: [
      Write $E_0=80$ for the original sound. Then $E_n=80(1/2)^n$. The fourth echo has amplitude $80/16=5$. The fourth sound includes the original in the count and has amplitude $E_3=10$.
    ])[Find the amplitude of the fourth echo. Is it the fourth sound heard?]
  ]

  #block(breakable: false)[
    #activity([6.8])[Another setting retains 75% of the amplitude at each repeat. Start at 64. Find the next three amplitudes and the first echo below 25 units. How would the rule change if the amplitude fell by 75% each time?]
  ]

  #h3[Growth, decay and a change of sign]

  For a positive first term, $r>1$ produces growth, $0<r<1$ produces decay and $r=1$ keeps the value fixed. With a negative first term the inequalities reverse when you multiply by it. For instance, $-8,-4,-2$ increases even though the multiplier is $1/2$.

  A negative ratio changes the sign of each non-zero term. To see what happens to its size, look at absolute values. They are multiplied by $abs(r)$ at each step.

  #grid(columns:(1fr,1fr),
    graph((0,4,1),(0,16,4),[$n$],[$2^n$],width:43mm,height:43mm,(path,dot,label)=>{
      for i in range(5) { dot(i,calc.pow(2,i)) }
    }),
    graph((0,4,1),(-8,16,4),[$n$],[$(-2)^n$],width:43mm,height:43mm,(path,dot,label)=>{
      for i in range(5) { dot(i,calc.pow(-2,i)) }
    })
  )

  #block(breakable: false)[
    #example("6.9", title: "Equal sizes, different signs", solution: [
      On the left the terms are $1,2,4,8,16$. On the right they are $1,-2,4,-8,16$. Both double in absolute value. The second sequence falls, rises, falls and rises again. Its absolute values increase strictly, while its terms are neither increasing nor decreasing.
    ])[Compare the plotted sequences at even and odd indices. Does doubling in size imply an increasing sequence?]
  ]

  #block(breakable: false)[
    #activity([6.9])[Start at $a_1=24$ and use $r=-1/2$. List five terms. Describe the odd-indexed and even-indexed terms separately. What multiplier takes you from $a_n$ to $a_(n+2)$?]
  ]

  #h3[Choosing between addition and multiplication]

  Two sequences can start with the same pair of terms. A useful question is what the process does at every step. A fixed number of extra seats suggests addition. A fixed percentage of the current quantity suggests multiplication.

  #block(breakable: false)[
    #example("6.10", title: "Two forecasts from the same opening pair", solution: [
      Adding 4 gives $8,12,16,20$. Multiplying by $12/8=1.5$ gives $8,12,18,27$. A third value of 18 fits the second model and rules out the first. It cannot establish what will happen at every later step.
    ])[A counter shows 8 and then 12. Predict the fourth reading using each model. What could a third reading of 18 tell us?]
  ]

  #block(breakable: false)[
    #activity([6.10])[A geometric sequence has $a_1=3$ and $a_3=12$. Find every possible real ratio. What extra observation would decide between them?]
  ]

  #h2[Finite sums and summation notation]

  The carpenter now knows that the last row needs 36 seats. To open ticket sales we need $14+16+18+dots.c+36$. A compact way to record exactly which terms to add is to use the Greek capital letter sigma, $sum$.

  #block(breakable: false)[
    #definition("A finite sum")[
      For integers $p<=q$ in the index interval, write
      $ sum_(k=p)^q a_k = a_p + a_(p+1) + dots.c + a_q. $
      Read this as “sum the terms from $k=p$ to $k=q$”. Include both ends. There are $q-p+1$ terms. When $p=q$ the sum is just $a_p$.
    ]
  ]

  The letter $k$ is a temporary counter. Changing every occurrence of $k$ in the sum to $j$ leaves its value unchanged. By contrast, changing a bound can change which rows are included.

  #block(breakable: false)[
    #example("6.11", title: "Reserving a block of rows", solution: [
      The rule is $a_k=12+2k$. The number of seats is
      $ sum_(k=3)^6 (12+2k)=18+20+22+24=84. $
      There are $6-3+1=4$ rows. As a check, $a_6=24$ counts the last of these rows alone.
    ])[A school reserves rows 3 to 6 inclusive. Express the number of seats using sigma notation, then evaluate it.]
  ]

  #block(breakable: false)[
    #activity([6.11])[Write out $sum_(j=0)^3 (5+2j)$. Rewrite it with a counter $k$ starting at 1, keeping exactly the same terms. What is the total?]
  ]

  #h3[Pairing the ends of an arithmetic sequence]

  Write the theatre total twice, the second time in reverse order. Read down each column.
  $ S &= 14 + 16 + 18 + dots.c + 34 + 36 \
    S &= 36 + 34 + 32 + dots.c + 16 + 14. $
  Each step to the right adds 2 on the top line and subtracts 2 on the bottom line. Every column therefore totals 50. The 12 columns count every seat twice, giving $2S=12 times 50$.

  The cancellation works for any common difference. In column $k$, the terms are $a_1+(k-1)d$ and $a_n-(k-1)d$. Their sum is always $a_1+a_n$. Dividing the total of the two lines by 2 gives
  $ S_n=sum_(k=1)^n a_k=n/2 (a_1+a_n). $
  In words, multiply the number of terms by the average of the two ends. The two-line argument works even for an odd number of terms because the central term is counted twice too.

  #block(breakable: false)[
    #example("6.12", title: "Opening the box office", solution: [
      The theatre seats $12(14+36)/2=300$ people. The school has 84 seats, leaving $300-84=216$ tickets. As a check, the average row has 25 seats, between the capacities of rows 6 and 7.
    ])[How many tickets can the theatre issue in all? How many are available to the public after the school reservation?]
  ]

  #block(breakable: false)[
    #activity([6.12])[The last five rows are closed for a rehearsal. Find the number of unavailable seats by pairing the ends. Check your answer by subtracting the capacity of the first seven rows from 300.]
  ]

  #h3[Shifting a geometric sum by one place]

  A lighting test uses 64 flashes in the first round, then 32, 16, 8 and 4. Multiplying the entire sum by $1/2$ shifts each term to the next position. Compare the two lines.
  $ S &= 64+32+16+8+4, \
    1/2 S &= 32+16+8+4+2. $
  Subtracting removes the four shared terms. We obtain $S/2=64-2=62$, so $S=124$. The 2 is the first term beyond the test.

  For $n$ terms with first term $a$ and common ratio $r$, the same shift gives
  $ S_n &= a+a r+dots.c+a r^(n-1), \
    r S_n &= a r+a r^2+dots.c+a r^n. $
  Subtract the second line from the first. Only the first term of the original sum and the final term of the shifted sum survive.
  $ (1-r)S_n=a-a r^n quad ==> quad S_n=a (1-r^n)/(1-r) quad (r != 1). $
  If $r=1$, division by $1-r$ would fail. Each term equals $a$, so the total is simply $n a$.

  #block(breakable: false)[
    #example("6.13", title: "Counting the first round", solution: [
      There are six terms, with powers from 0 to 5. Thus
      $ sum_(k=0)^5 3 times 2^k=3 (1-2^6)/(1-2)=189. $
      The last round alone uses $3 times 2^5=96$ flashes. Adding the preceding rounds gives $3+6+12+24+48=93$, which checks the total.
    ])[A second test starts with 3 flashes and doubles the count each round. How many flashes are used over six rounds?]
  ]

  #block(breakable: false)[
    #activity([6.13])[Evaluate $sum_(k=0)^4 8(-1/2)^k$ by writing out the terms and by using the geometric sum formula. What would the total be with ratio 1?]
  ]

  #h3[Terms and running totals]

  Let $S_n$ be the total after $n$ rounds and put $S_0=0$. Going from $S_(n-1)$ to $S_n$ adds precisely the new term. We can therefore recover individual counts from a cumulative display by subtraction.
  $ S_n=S_(n-1)+a_n quad ==> quad a_n=S_n-S_(n-1). $

  #block(breakable: false)[
    #example("6.14", title: "Reading a cumulative display", solution: [
      The differences from the initial zero are $3,6,12,24$. These double each time. The totals themselves have successive ratios $9/3=3$ and $21/9=7/3$, so they are not geometric. If the doubling continues, the next display reads $45+48=93$.
    ])[A counter shows totals of 3, 9, 21 and 45 flashes. Which sequence is geometric, the totals or the round counts? Predict the next total under that model.]
  ]

  #block(breakable: false)[
    #activity([6.14])[A booking system shows cumulative seat counts of 14, 30, 48 and 68 after rows 1 to 4. Recover the four row counts. Predict the next total if the row counts remain arithmetic.]
  ]

  #h2(numbered: false)[Summary of Section 6]

  A sequence assigns a value to each allowed index. Plot separate points. An explicit rule goes directly to the chosen term. A recursive rule uses previous terms and needs starting values.

  #align(center)[#data-table(columns:(1.1fr,1.4fr,1.4fr),
    [Starting at 1],[Arithmetic],[Geometric],
    [Next term],[$a_n+d$],[$r a_n$],
    [Term $n$],[$a_1+(n-1)d$],[$a_1 r^(n-1)$],
    [First $n$ terms added],[$n/2 (a_1+a_n)$],[$a_1 (1-r^n)/(1-r)$ for $r != 1$],
  )]

  For $r=1$ the sum is $n a_1$. Count steps for a term and count entries for a sum. From index 0 through index 5 there are five steps but six entries. Recover a single term from running totals by taking their difference.

  #h2(numbered: false)[Exercises for Section 6]

  #block(breakable: false)[
    #prompt([6.1])[Plot $a_n=6-2n$ for $n=0,1,2,3,4$. Which term is the third? Solve $a_n=1$ on this domain. Explain your answer using the graph.]
  ]

  #block(breakable: false)[
    #prompt([6.2])[Start at $u_0=1$ and use $u_(n+1)=2u_n+1$. Compute through $u_4$. Form $v_n=u_n+1$. Find a direct rule for $v_n$ and hence for $u_n$.]
  ]

  #block(breakable: false)[
    #prompt([6.3])[An arithmetic sequence has $a_4=19$ and $a_(10)=1$. Find its first term and its first negative term. Does zero occur?]
  ]

  #block(breakable: false)[
    #prompt([6.4])[For each list decide whether it could begin an arithmetic sequence, a geometric sequence, both or neither. Give reasons. (a) $5,5,5$ (b) $4,0,0$ (c) $1,3,6$ (d) $-3,6,-12$.]
  ]

  #block(breakable: false)[
    #prompt([6.5])[Write $11+15+19+dots.c+47$ in sigma notation starting at 0. Count the terms and calculate the sum. Check by pairing.]
  ]

  #block(breakable: false)[
    #prompt([6.6])[An exhibition has 18 seats in the first row and three more in each successive row. What is the least number of complete rows needed for 250 visitors? How many seats remain free?]
  ]

  #block(breakable: false)[
    #prompt([6.7])[A machine cuts a 96 cm strip in half, keeps one half and cuts the remaining half again. Repeat for six cuts in all. Find the length kept at the sixth cut and the total kept. Check by measuring what remains.]
  ]

  #block(breakable: false)[
    #prompt([6.8])[Two teams install lights. Team A fits 10 on day 1 and two more each successive day. Team B fits 2 on day 1 and doubles its daily count. When does B first fit more in one day? When does B first lead in total?]
  ]

  #block(breakable: false)[
    #prompt([6.9])[A counter gives $S_n=n^2$ after $n$ rounds, starting at $S_0=0$. Recover the round counts. Use the arithmetic sum formula to check the counter for any positive integer $n$.]
  ]
]
