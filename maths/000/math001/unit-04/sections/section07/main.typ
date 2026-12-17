#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Mathematical Problem Solving]

  “Which plan should we build?” The garden committee has put two drawings on the table. Both use twenty metres of edging. Both leave room for the gate and the tree. One volunteer favours the square. Another favours the shorter water pipe. Each says the mathematics supports their choice.

  Before doing any calculations, write down one question you would ask the committee. Keep it beside you. At the end of this section you will have to make a recommendation of your own.

  #h2[From problems to mathematical models]

  The earlier sections often told you what to do with a given expression. Here the first task is deciding what needs to be calculated. A useful way to begin is to finish the sentence “Once I know this quantity, I can decide whether …”.

  #block(breakable: false)[
    #definition("Objective and constraints")[An *objective* tells us what we want to achieve, such as the largest growing area. A *constraint* limits the choices we may make. A *feasible* plan meets every constraint. To compare feasible plans we need an objective.]
  ]

  #block(breakable: false)[
    #example("7.1", title: "Two defensible answers", solution: [
      The areas are $25$ and $24$ square metres. Both qualify. A gives one more square metre of lawn. B saves one metre of pipe. Ask which benefit matters more, or what the committee is willing to pay for the extra area.
    ])[Plan A measures five metres by five. Plan B measures four metres across and six metres along. A straight pipe crosses the width. Both plans must provide at least $21$ square metres. Which plan should the committee choose?]
  ]

  #block(breakable: false)[
    #activity([7.1])[The pipe now has a maximum length of $4.5$ metres. Among A and B, choose the largest feasible lawn. What if the length limit rises to five metres?]
  ]

  #figure(grid(columns:(132pt,132pt),gutter:20pt,align:center+horizon,
    stack(dir:ttb,spacing:5pt,box(width:100pt,height:100pt,fill:rgb("#d7eddf"),stroke:0.8pt+rgb("#376556"))[
      #place(left+horizon,line(length:100pt,stroke:2pt+rgb("#146892")))
      #place(top+center,dy:19pt,[$25$ m²])
    ],align(center,[A · $5$ m across])),
    stack(dir:ttb,spacing:5pt,box(width:80pt,height:120pt,fill:rgb("#d7eddf"),stroke:0.8pt+rgb("#376556"))[
      #place(left+horizon,line(length:80pt,stroke:2pt+rgb("#146892")))
      #place(top+center,dy:24pt,[$24$ m²])
    ],align(center,[B · $4$ m across]))),caption:[Both drawings use the same scale. The blue segment is the pipe. Rotating B would change the required pipe length.])

  #block(breakable: false)[
    #example("7.2", title: "Making the unknown precise", solution: [
      Let $x$ be the distance across the plot in metres and $y$ its length in metres. From $2x+2y=20$ we get $y=10-x$. Once we choose $x in [4,6]$, both the pipe length $x$ and the area $A=x(10-x)$ are determined.
    ])[The site allows any width from four to six metres. Use all twenty metres of edging. Which dimensions can vary independently?]
  ]

  #block(breakable: false)[
    #activity([7.2])[If the plot has width $4.5$ m, find the other side and the area. Would a width of $5.5$ m use the same amount of pipe?]
  ]

  #block(breakable: false)[
    #example("7.3", title: "What does the drawing leave out?", solution: [
      It gives the part within the garden. With a straight connection from the tap and no slack, the total length is $L=x+0.8$ metres. The extra length changes a purchase even though it leaves the lawn unchanged.
    ])[The installer says the tap sits $0.8$ m outside the near edge, in line with the crossing. Does the blue segment still give the length to order?]
  ]

  #block(breakable: false)[
    #activity([7.3])[Allow another $0.2$ m for connections. Pipe is sold in half-metre lengths that can be joined without loss. How much must be bought for a width of $4.2$ m?]
  ]

  Sometimes the important information is a word such as “available”. It can describe a limit even when the number attached to it is exact.

  #block(breakable: false)[
    #example("7.4", title: "Changing one assumption", solution: [
      Only if we must use all the edging. If some may remain, $2(4)+2y<=20$, giving $y<=6$. The area requirement adds $4y>=21$. Any length in $[5.25,6]$ metres works if there are no further constraints.
    ])[A note says “twenty metres of edging available”. Must a plot four metres wide be six metres long?]
  ]

  #block(breakable: false)[
    #activity([7.4])[With five metres of width and the same area requirement, find all lengths using at most twenty metres of edging. Give one plan that leaves some edging unused.]
  ]

  #h2[Selecting mathematical methods]

  Set the garden aside for a moment. A school is preparing an exhibition. The volunteers bring six questions about the same event. Before reading each solution, name the information that makes your chosen method useful.

  #block(breakable: false)[
    #example("7.5", title: "Counting what is already there", solution: [
      We know every count. Arithmetic gives $6 times 8-5=43$ usable badges, leaving one spare. As a check, forty-two visitors, one spare and five damaged badges account for all forty-eight.
    ])[Six trays each hold eight badges. Five badges are damaged. Are there enough for forty-two visitors?]
  ]

  #block(breakable: false)[
    #activity([7.5])[The remaining badges go into groups of five for distribution. How many full groups can be made from the forty-three usable badges? Explain the remainder.]
  ]

  #block(breakable: false)[
    #example("7.6", title: "Scaling a recipe", solution: [
      Assuming constant coverage, one batch covers $12/3=4$ square metres. We need $30/4=7.5$ batches. If only complete batches can be bought, order eight. The proportional calculation and the purchase answer different questions.
    ])[Three identical batches of paint cover $12$ square metres. How many batches cover $30$ square metres on the same surface?]
  ]

  #block(breakable: false)[
    #activity([7.6])[A test shows that a rougher surface reduces coverage per batch by $20%$. How many whole batches cover $30$ square metres now?]
  ]

  #block(breakable: false)[
    #example("7.7", title: "Recovering a missing count", solution: [
      The fixed charge is paid once, so doubling the number of stands would not double the bill. One unknown appears to the first power. Solve $14+3n=86$ to get $n=24$. Check $14+72=86$.
    ])[A hire bill of CHF 86 includes one fixed charge of CHF 14 and CHF 3 per display stand. How many stands were hired?]
  ]

  #block(breakable: false)[
    #activity([7.7])[A second invoice under the same tariff totals CHF 88. Can the total be explained by a whole number of stands? What would you ask?]
  ]

  #block(breakable: false)[
    #example("7.8", title: "Separating two counts", solution: [
      Write $a+s=30$ and $8a+5s=192$. Subtract five times the first from the second. The extra CHF 42 above thirty student fares pays for $42/3=14$ adult upgrades. Thus $a=14$ and $s=16$. Check $112+80=192$.
    ])[Thirty visitors bought tickets costing CHF 8 for adults and CHF 5 for students. The total was CHF 192. How many of each were sold?]
  ]

  #block(breakable: false)[
    #activity([7.8])[The next group bought twenty tickets for CHF 130. Find the counts using the extra cost above twenty student fares. What information would be lost if both prices were equal?]
  ]

  #block(breakable: false)[
    #example("7.9", title: "Recognising a product of unknowns", solution: [
      The two unknown lengths are multiplied. With width $w$ metres, $w(w+3)=18$. This gives $(w+6)(w-3)=0$. The negative root is inadmissible. The display is three metres by six metres.
    ])[A rectangular display has area $18$ square metres. Its length is three metres more than its width. Which calculation determines the width?]
  ]

  #block(breakable: false)[
    #activity([7.9])[A second display has the same difference in dimensions but an area of $28$ square metres. Find its sides and check both pieces of information.]
  ]

  #block(breakable: false)[
    #example("7.10", title: "Finding every affordable choice", solution: [
      A budget is an upper bound. Combine $14+3n<=86$ with $n>=18$. Every integer from eighteen through twenty-four works. Solving the equality alone would give only the most expensive permitted choice.
    ])[The stand hire budget is CHF 86 and the organiser needs at least eighteen stands. What can be ordered?]
  ]

  #block(breakable: false)[
    #activity([7.10])[The supplier now rents stands only in groups of five at the same unit price. Which choices remain? What is the unspent amount?]
  ]

  #figure(table(columns:(1fr,1fr),align:left,inset:5pt,stroke:0.45pt+rgb("#73988b"),fill:(_,j)=>if j==0 {rgb("#daf0e6")},[*What is known?*],[*A possible first step*],[All counts and operations],[Calculate and account for the remainder],[A constant amount per unit],[Find the unit rate],[A known total with a fixed fee],[Subtract the fee],[Two types and two independent totals],[Write two equations],[Two variable lengths and an area],[Express the product using one variable],[A limit or a minimum],[Write an inequality and check the domain]),caption:[The structure of the information suggests a first step. A longer problem may use several rows.])

  #h2[Multi-stage problems]

  The committee wants to try plan B, four metres by six. Here is the caretaker's note.

  #panel([WATERING TRIAL])[
    Give the lawn the equivalent of $5$ mm of rain. The tank contains $200$ litres. Leave at least $20$ litres for the greenhouse. The pump draws $6$ litres per minute. In our trial, $80%$ of the water drawn reached the lawn. Can we finish in a half-hour slot?
  ]

  Before calculating, label each number with the place where it was measured. The tank, the pump and the lawn each tell a different part of the story. Start from the lawn and work backwards towards the pump.

  #block(breakable: false)[
    #example("7.11", title: "Turning a depth into a volume", solution: [
      The area is $4 times 6=24$ m². A depth of $5$ mm is $0.005$ m. The volume is $24 times 0.005=0.12$ m³, or $120$ litres. A useful check is that one millimetre over one square metre gives one litre.
    ])[How much water must reach the lawn? Use the fact that one cubic metre contains a thousand litres.]
  ]

  #block(breakable: false)[
    #activity([7.11])[How many litres must reach plan A for the same depth? Express the volume in cubic metres too.]
  ]

  Call the volume that reaches the lawn $V$ and the volume drawn from the tank $D$, both in litres. Distinct symbols make it easier to see which quantity is the base for a percentage.

  #block(breakable: false)[
    #example("7.12", title: "Working backwards through a loss", solution: [
      The loss is a fraction of the water drawn. The relationship is $0.8D=120$, so $D=150$ litres. Adding $20%$ to $120$ would give $144$ litres, delivering only $115.2$ litres. The missing thirty litres are one fifth of $150$ and one quarter of $120$.
    ])[For plan B, should we add $20%$ to the required volume to make up for the loss?]
  ]

  #block(breakable: false)[
    #activity([7.12])[If only $75%$ reaches the lawn, find the required draw for B. Account for every litre.]
  ]

  #figure(grid(columns:(4fr,1fr),rows:32pt,align:center+horizon,stroke:0.6pt+white,fill:(i,j)=>if i==0 {rgb("#b8dfce")} else {rgb("#f8d9ac")},[Lawn · $120$ L],[Loss · $30$ L]),caption:[The full bar represents the $150$ litres drawn. The loss is one fifth of the full bar.])

  #block(breakable: false)[
    #example("7.13", title: "Checking two limits separately", solution: [
      The tank can supply $200-20=180$ litres. Drawing $150$ leaves $50$ litres, including the reserve. Pumping takes $150/6=25$ minutes. Both limits are met if the entire slot is available for pumping. At this rate another five minutes would use precisely the thirty litres available above the reserve.
    ])[At the original $80%$ efficiency, does B meet both the reserve and the time limit?]
  ]

  #block(breakable: false)[
    #activity([7.13])[The pump now draws five litres per minute and the tank initially holds $165$ litres. Does B still work? Identify any failed condition.]
  ]

  A change to one input should not force us to start again. Writing the calculation in symbols shows which intermediate values depend on that input.

  #block(breakable: false)[
    #example("7.14", title: "Building a reusable rule", solution: [
      With these units the required litres are $V=A d$. The draw is $D=V/e$ and the time is $t=D/q$. Combining gives $ t=(A d)/(e q). $ Here $0<e<=1$ and $q>0$. For B the effective delivery rate is $0.8 times 6=4.8$ litres per minute, so $120/4.8=25$.
    ])[Let $A$ be the area in square metres, $d$ the target depth in millimetres, $e$ the fraction reaching the lawn and $q$ the draw in litres per minute. Express the running time in minutes.]
  ]

  #block(breakable: false)[
    #activity([7.14])[Apply the rule to A at the original settings. The timer accepts only whole minutes. Find the shortest setting that delivers at least the target and check the reserve.]
  ]

  #h2[Verification and critical reasoning]

  Imagine that the caretaker will follow your instructions without seeing your calculations. Which mistake would matter most? A check is particularly useful when it could detect a mistake that your first calculation would carry through unnoticed.

  #block(breakable: false)[
    #example("7.15", title: "Estimating before using a calculator", solution: [
      Even with perfect delivery, the pump needs $120/6=20$ minutes. In $2.5$ minutes only fifteen litres could leave the tank. The proposed time is impossible for any efficiency up to one.
    ])[A note gives $2.5$ minutes for plan B. Can you reject it without knowing the exact loss rate?]
  ]

  #block(breakable: false)[
    #activity([7.15])[A different note claims that the pump draws $1.5 times 10^3$ litres in the half-hour slot. Compare this with the pump rating and the initial supply.]
  ]

  #block(breakable: false)[
    #example("7.16", title: "Checking by a different route", solution: [
      Run the process forwards. In $25$ minutes the pump draws $150$ litres. One fifth, or $30$ litres, is lost. The remaining $120$ litres spread over $24$ square metres give $120/24=5$ mm. The tank contains $200-150=50$ litres. These results answer the original brief directly.
    ])[Check the $25$ minute recommendation without rearranging the time formula again.]
  ]

  #block(breakable: false)[
    #activity([7.16])[Someone recommends $26$ minutes for A because the calculated time rounds to $26$. Find the actual depth and explain why rounding to the nearest minute fails.]
  ]

  #block(breakable: false)[
    #example("7.17", title: "Testing an exceptional case", solution: [
      Then $e=0$ and the formula divides by zero. Go back to $e D=120$. This would require $0=120$. No finite draw will deliver the required volume. The correct response is to restore delivery.
    ])[What happens to the time formula if a blocked pipe delivers no water to the lawn?]
  ]

  #block(breakable: false)[
    #activity([7.17])[Suppose the target depth is zero as well as the efficiency. What does $e D=A d$ tell you now? Which draw would you recommend?]
  ]

  #block(breakable: false)[
    #example("7.18", title: "How much uncertainty can the plan tolerate?", solution: [
      The reserve and time each cap the draw at $180$ litres. Thus $180e>=120$, or $e>=2/3$. At exactly two thirds the pump must run for all thirty minutes and the reserve is exactly twenty litres. This assumes the efficiency stays constant during the run.
    ])[The $80%$ figure came from one trial. What is the smallest efficiency at which B can still receive $120$ litres within the original limits?]
  ]

  #block(breakable: false)[
    #activity([7.18])[A new trial suggests $65%$. How far short would B fall after thirty minutes? Find the greatest area that could receive $5$ mm.]
  ]

  #h2[Communicating mathematical solutions]

  The caretaker needs a timer setting. The committee needs to know whether that setting depends on an uncertain measurement. A classmate checking your work needs a calculation that can be reproduced. Think about your reader before deciding how much detail to give.

  #block(breakable: false)[
    #example("7.19", title: "Repairing a calculation", solution: [
      Each equality claims equal values on its two sides. The first product is $24$, while the next is $120$. Use separate statements. $ A=4 times 6=24, quad V=24 times 5=120. $ $ D=120/0.8=150, quad t=150/6=25. $ State the units with the answer. Plan B needs $25$ minutes of pumping at the measured efficiency.
    ])[A volunteer writes $4 times 6=24 times 5=120/0.8=150/6=25$. The last number is right. What is wrong with the line?]
  ]

  #block(breakable: false)[
    #activity([7.19])[Rewrite the faulty line $200-20=180 times 0.8=144/5=28.8$ as three labelled results. What does the last number measure?]
  ]

  #block(breakable: false)[
    #example("7.20", title: "Stating the condition behind a claim", solution: [
      “If the pump draws six litres per minute and four fifths of the water reaches the lawn uniformly, a twenty-five-minute run supplies plan B with five millimetres of water.” The revised sentence states the plan, the target and the two measured rates. Uniform coverage matters if every part of the lawn must receive the target.
    ])[Improve the sentence “The pump will water the whole garden in twenty-five minutes.”]
  ]

  #block(breakable: false)[
    #activity([7.20])[A collector under one sprinkler catches $5$ mm. Does this show that the whole lawn received $5$ mm? Suggest a way to improve the evidence.]
  ]

  #block(breakable: false)[
    #example("7.21", title: "Giving instructions to the operator", solution: [
      “Start with $200$ litres and run the pump for $25$ minutes at six litres per minute. Expect about $50$ litres to remain, and stop if the tank reaches the $20$ litre reserve sooner.” The tank check measures draw. It cannot tell us where the water went.
    ])[Write two sentences for the caretaker who will water B. Include a check that can be made at the tank.]
  ]

  #block(breakable: false)[
    #activity([7.21])[Write equivalent instructions for A using a whole-minute timer and the original trial conditions.]
  ]

  #block(breakable: false)[
    #example("7.22", title: "Explaining a recommendation", solution: [
      “Choose A to maximise growing area. Its $25$ m² exceed the area of B by one square metre. At the trial rates a $27$ minute run draws $162$ litres and leaves $38$ litres. The extra metre of pipe is acceptable provided the site allows a five-metre crossing.”
    ])[A committee member says “Use A because both plans fit.” Complete the argument if the priority is growing area.]
  ]

  #block(breakable: false)[
    #activity([7.22])[Write a recommendation for B if the priority is the shortest crossing among all feasible widths from four to six metres. Include one trade-off.]
  ]

  #h2[Course synthesis]

  On the morning of the vote a second set of measurements arrives. The committee changes the brief. Try the whole problem on paper before reading the next four examples.

  #panel([FINAL BRIEF])[
    Use all twenty metres of edging. The width may be any multiple of half a metre from four to six metres inclusive. Provide at least $21$ square metres of lawn. Allow for any delivery efficiency from $68%$ to $80%$. The pump draws six litres per minute for at most thirty minutes, in whole minutes. Start with $200$ litres and keep at least twenty. Supply at least five millimetres of water uniformly.

      Maximise the lawn area. If two plans tie, choose the shorter crossing. The operator may adjust the timer once the efficiency is known.
  ]

  This problem has two kinds of choice. The width is fixed when the garden is built. The running time may change from one day to the next. A plan that succeeds on a good day alone does not meet the brief.

  #block(breakable: false)[
    #example("7.23", title: "Which measurement should govern the design?", solution: [
      The largest draw is $180$ litres. For the same draw, a smaller efficiency always delivers less water. At $68%$ we can count on $0.68(180)=122.4$ litres in thirty minutes. Thus $5A<=122.4$, giving $A<=24.48$ square metres. Higher efficiencies can only improve delivery.
    ])[Find the water available to the lawn under the least favourable allowed conditions. Express the result as an upper bound on area.]
  ]

  #block(breakable: false)[
    #activity([7.23])[Could the square meet this requirement? Find the exact minimum efficiency it needs and compare it with the lower limit.]
  ]

  #block(breakable: false)[
    #example("7.24", title: "Finding the boundary before rounding", solution: [
      From $A=25-(x-5)^2$ we need $(x-5)^2>=0.52$. Thus $abs(x-5)>=sqrt(13)/5$. Within $[4,6]$ the permitted widths are $ [4,5-sqrt(13)/5] union [5+sqrt(13)/5,6]. $ The inner endpoints are approximately $4.279$ and $5.721$. All these widths give at least $24$ square metres, so the minimum area is satisfied.
    ])[If widths varied continuously, which would satisfy the new upper limit on area?]
  ]

  #block(breakable: false)[
    #activity([7.24])[A builder rounds the left interval's upper endpoint to $4.28$ m. Check this choice against the exact limit before considering the half-metre rule.]
  ]

  The exact boundary involves an irrational number. The site admits only five rational widths. A table can now check the complete list independently of the square-root calculation.

  #figure(table(columns:4,align:center,inset:5pt,stroke:0.45pt+rgb("#73988b"),fill:(i,j)=>if j==0 {rgb("#dcece7")} else if j==1 or j==5 {rgb("#e4f4ea")},[Width (m)],[Length (m)],[Area (m²)],[Target (L)],[4],[6],[24],[120],[4.5],[5.5],[24.75],[123.75],[5],[5],[25],[125],[5.5],[4.5],[24.75],[123.75],[6],[4],[24],[120]),caption:[All buildable widths. The two shaded plans require at most $122.4$ litres at the lawn.])

  #block(breakable: false)[
    #example("7.25", title: "Settling the vote", solution: [
      Four and six metres tie at $24$ m². The shorter crossing selects four metres, so build B. At $68%$ the effective rate is $4.08$ litres per minute. In $29$ minutes only $118.32$ litres arrive. In thirty minutes $122.4$ litres arrive and the tank retains exactly twenty. At $80%$ reduce the setting to $25$ minutes.
    ])[Recommend a width and a timer setting for the least favourable day. Show that a shorter setting would fail.]
  ]

  #block(breakable: false)[
    #activity([7.25])[If the efficiency is $72%$, find the shortest whole-minute setting for B. Check the previous minute and the reserve.]
  ]

  #block(breakable: false)[
    #example("7.26", title: "Finding the point at which advice changes", solution: [
      Thirty minutes now deliver $124.2$ litres. Widths $4.5$ and $5.5$ meet the $123.75$ litre requirement, but the square still needs $125$. The largest feasible area is $24.75$ m². Choose $4.5$ m for the shorter crossing. A one percentage point change has altered the decision.
    ])[Suppose the minimum guaranteed efficiency improves to $69%$. Does B still win?]
  ]

  #block(breakable: false)[
    #activity([7.26])[Repeat the decision at $70%$. Find the shortest whole-minute run for the winning plan at that efficiency.]
  ]

  #pagebreak(weak: true)
  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    The same garden led to three different answers. At a guaranteed $68%$ efficiency choose four metres, at $69%$ choose four and a half, and at $70%$ choose five. The calculations explain exactly which change in the evidence would justify changing the plan.
  ]

  - State the decision, the objective and the constraints. Give symbols units and specify which values are allowed.
  - Choose a representation that exposes the relationship. A drawing can reveal a missing length. A table can check every possibility when the list is finite.
  - Keep intermediate quantities separate. Before applying a percentage, identify the whole it refers to.
  - Test a result by working forwards, estimating a bound or trying a limiting case. Check the original conditions after rounding.
  - Give a recommendation with enough evidence for someone else to check it. State an assumption that could change the answer.

  #h2(numbered: false)[Looking beyond MATH001]

  At the start of this course you worked with operations on numbers. In the garden problem you used those operations to build a rule, $A=x(10-x)$, and used the rule to reason about every allowed width.

  In *MATH002 — Functions and Geometry* you will study how one quantity changes with another. Imagine plotting width against area. Why do widths equally far from five give points at the same height?

  In *MATH003 — Mathematical Thinking* you will examine what makes an argument conclusive. The five rows in our table settle the half-metre problem. Would they settle the question for every real width? The identity $x(10-x)=25-(x-5)^2$ gives you a way to explain exactly what a finite table leaves open.

  #pagebreak(weak: true)
  #h2(numbered: false)[Exercises for Section 7]

  For each problem state your assumptions, show your working and finish with a sentence answering the question. Keep exact values until you have decided which way to round.

  #block(breakable: false)[
    #prompt([7.1])[
      A community garden uses rectangular beds. On a plan at scale $1:200$, a bed measures $3$ cm by $2$ cm. A bag of compost covers $1.5$ m² at the required depth. Allow $10%$ extra compost for handling losses, calculated on the nominal requirement.
      + Find the actual dimensions and area. Explain why multiplying the drawn area by $200$ once would fail.
      + Find the least number of whole bags to order for one bed.
      + For five beds, compare pooling the order with rounding separately. Bags cost CHF 8.50. What can be saved?
    ]
  ]

  #block(breakable: false)[
    #prompt([7.2])[
      A theatre sells $120$ tickets for CHF 1530. Standard tickets cost CHF 15 and reduced tickets CHF 9. The venue retains $12%$ of ticket revenue and charges CHF 650 rent.
      + Recover the two ticket counts. Verify both totals.
      + How much remains after both charges?
      + At the same attendance, what is the least number of standard tickets needed to leave at least CHF 700? Check the adjacent count.
    ]
  ]

  #block(breakable: false)[
    #prompt([7.3])[
      A data logger stores $2.4 times 10^3$ bytes per reading. It takes one reading every $15$ seconds, starting at time zero and stopping just before the end of each run. The storage capacity is $1.2 times 10^8$ bytes, of which $10%$ must remain free. Ignore other files.
      + Find the number of readings and bytes for a continuous seven-day run.
      + Find the maximum number of complete days with the required reserve.
      + A report says doubling the interval doubles the number of complete days. Test the claim for this device.
    ]
  ]

  #pagebreak(weak: true)
  #h2(numbered: false)[Exercises for Section 7 (continued)]

  #block(breakable: false)[
    #prompt([7.4])[
      A rectangular enclosure uses $28$ metres of fencing for all four sides. A uniform path one metre wide runs around the inside. Let $x$ metres be the outside width.
      + Express the usable inner area in factorised and expanded form. State the domain for a positive inner width and length.
      + Which widths give at least $21$ m² of usable area? Check the boundaries.
      + A supplier claims that a different rectangle could give $26$ m² inside. Assess the claim for every permitted width.
    ]
  ]

  #block(breakable: false)[
    #prompt([7.5])[
      Two teams label boxes. Working separately at constant rates, A labels $90$ boxes in $45$ minutes and B labels $120$ in $80$ minutes. A begins at 09:00 and B joins at 09:15. They work on separate boxes. There are $240$ boxes.
      + Estimate a lower bound on the time from 09:00 by imagining both start immediately.
      + Find the actual finishing time and check it by counting each team's output.
      + A coordinator suggests that B can arrive ten minutes later and still finish by 10:15. Quantify the consequence.
    ]
  ]

  #block(breakable: false)[
    #prompt([7.6])[
      A school wants a square growing bed of area at least $18$ m². Side lengths come in steps of $0.25$ m. Edging is sold in two-metre strips at CHF 9 each. Offcuts can be joined without loss. Soil costs CHF 6 per square metre of actual area. The budget is CHF 195. Round final bills to cents, rounding half a cent upwards.
      + Find the smallest permitted side. Explain why rounding the exact minimum to the nearest whole metre is unsafe.
      + Write a cost calculation and recommend whether to proceed. Check the next larger side.
      + The installer now forbids using offcuts from one side on another. Reconsider the recommendation and justify it for all larger sizes.
    ]
  ]
]
