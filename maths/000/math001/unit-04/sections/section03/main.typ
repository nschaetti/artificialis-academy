#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Mathematical Formulas and Modelling]

  A folder of receipts from the village fête arrives on your desk. The printer charged CHF 1.20 to set up each job and CHF 0.35 for each page. On one receipt you can read the total, CHF 6.10, but the page count is missing. In Section 2 you found that this job contained fourteen pages.

  Now there are thirty receipts to check. Would you solve thirty separate equations, or could you do the algebra once and use the result for every receipt? Before reading on, write down the two operations you would perform on a calculator if someone read out a total.

  #h2[Understanding mathematical formulas]

  Let $p$ be the number of pages in a job and $C$ its total cost in francs. The printer's rule is
  $ C=1.20+0.35p. $
  Read this aloud in words. Which part of the bill changes when the printer adds one page? Which part would change if the printer split the same pages into two jobs?

  #block(breakable: false)[
    #definition("Formula")[A *formula* is an equation that describes a relationship between quantities. To use it, specify what each symbol measures, which units are used and under what conditions the relationship applies.]
  ]

  #block(breakable: false)[
    #example("3.1", title: "One job or two?", solution: [
      One job costs $1.20+0.35(20)=8.20$ francs. Each smaller job costs CHF 4.70, so the pair costs CHF 9.40. The extra CHF 1.20 pays for the second setup. The total number of pages is unchanged.
    ])[Compare a single job of twenty pages with two separate jobs of ten pages each. Assume that the same price list applies throughout.]
  ]

  #block(breakable: false)[
    #activity([3.1])[Compare a single job of thirty pages with three jobs of ten. Predict the difference before calculating either total. Explain your prediction.]
  ]

  We often decide which quantity to supply and which to calculate. For a new order, you choose the page count and the printer calculates the price. When checking a receipt, you know the price and want to recover the page count.

  #block(breakable: false)[
    #definition("Independent and dependent quantities")[In a calculation, the *independent quantity* is the input we choose or supply. The *dependent quantity* is determined by that input through the rule. Which role a quantity plays depends on the question.]
  ]

  #block(breakable: false)[
    #example("3.2", title: "Following the information", solution: [
      First supply $t=5$ minutes to get $V=33$ litres. In the second question supply $V=42$ litres. The extra $24$ litres take eight minutes. Both calculations assume a constant flow, no loss and enough room in the tank.
    ])[A tank contains $18$ litres of water. A tap adds $3$ litres per minute. In $V=18+3t$, what is the input if we want the volume after five minutes? What if we want the time when the tank holds $42$ litres?]
  ]

  #block(breakable: false)[
    #activity([3.2])[A ribbon roll starts with $25$ metres. After cutting $n$ pieces of $2$ metres each, $L=25-2n$ metres remain. Find $L$ for $n=6$. Then find $n$ for $L=7$. Name the input each time.]
  ]

  A second printer might have a different setup fee and page rate. Instead of writing a new formula for every printer, we can give these two numbers names.

  #block(breakable: false)[
    #definition("Parameter")[A *parameter* is a quantity we hold fixed while using a model in one situation, but may change when moving to another. In $C=f+r p$, the setup fee $f$ is measured in francs per job and the rate $r$ in francs per page.]
  ]

  #let chart(n, ..cells) = grid(
    columns: n, align: center + horizon, inset: (x: 7pt, y: 4pt), stroke: 0.5pt + rgb("#53776d"),
    fill: (i,j) => if j == 0 { rgb("#d9eee4") },
    ..cells.pos(),
  )
  #diagram(
    chart(5, [Printer], [$f$ in CHF], [$r$ in CHF/page], [10 pages], [30 pages],
      [A], [$1.20$], [$0.35$], [CHF 4.70], [CHF 11.70],
      [B], [$3.20$], [$0.25$], [CHF 5.70], [CHF 10.70]),
    [Each row uses a fixed pair of parameters. The cheaper printer depends on the size of the job.],
  )

  #block(breakable: false)[
    #example("3.3", title: "Reading a price difference", solution: [
      B charges two francs more for setup but saves ten centimes per page. Twenty pages save exactly two francs. At that point A charges $1.20+0.35(20)=8.20$ francs and B charges $3.20+0.25(20)=8.20$ francs.
    ])[Why does printer B cost more for ten pages but less for thirty? At what page count do the prices agree?]
  ]

  #block(breakable: false)[
    #activity([3.3])[Printer A increases its setup fee by CHF 0.50. Printer B keeps its prices. Predict whether the matching order becomes larger or smaller, then find it and check the bills.]
  ]

  The units of a quantity help us interpret its role. Multiplying a price per page by a number of pages gives a price. We may add that price to another amount in francs. Adding a number of pages directly to a price would be hard to interpret.

  #block(breakable: false)[
    #example("3.4", title: "A unit check", solution: [
      The expression adds a fee per job to a rate per page. Expanding gives $f p+r p$, which charges the setup fee once for every page. For two pages at A this predicts CHF 3.10 instead of CHF 1.90.
    ])[A student proposes $C=(f+r)p$. What does this do to the setup fee?]
  ]

  #block(breakable: false)[
    #activity([3.4])[A parcel has packaging mass $b$ grams and contains $n$ items of mass $m$ grams each. Compare $b+n m$ and $n(b+m)$. Both have units of grams. When would each be appropriate?]
  ]

  #h2[Rearranging formulas]

  Return to the receipts. Each time you know $C$, you subtract the setup fee and divide by the rate. We can carry out these operations while the amounts are still represented by letters.

  #block(breakable: false)[
    #definition("Subject of a formula")[The *subject* is the quantity written alone on one side and expressed in terms of the other quantities. To change the subject, use reversible operations and record any conditions that make them valid.]
  ]

  #let tag(body, shade) = rect(width: 64pt, height: 29pt, inset: 0pt, fill: rgb(shade), stroke: 0.6pt + rgb("#315b52"), align(center + horizon, body))
  #diagram(
    grid(columns: 5, align: center + horizon, column-gutter: 5pt, row-gutter: 5pt,
      tag([$p$],"d9eee4"), [$times r arrow.r$], tag([$r p$],"d9eee4"), [$+f arrow.r$], tag([$C$],"d9eee4"),
      tag([$(C-f)/r$],"fae4be"), [$arrow.l div r$], tag([$C-f$],"fae4be"), [$arrow.l -f$], tag([$C$],"fae4be")),
    [Calculate the bill along the top row. Recover the page count by reading the lower row from right to left.],
  )

  #block(breakable: false)[
    #example("3.5", title: "A rule for all thirty receipts", solution: [
      Subtract $f$ to get $C-f=r p$. For $r != 0$ divide by $r$, giving $ p=(C-f)/r. $ The receipt gives $(6.10-1.20)/0.35=14$ pages. If $r=0$, every job costs $f$. A matching bill then tells us nothing about the page count, and any other bill contradicts the rule.
    ])[Make $p$ the subject of $C=f+r p$. Test the result on the CHF 6.10 receipt from A. What if the page rate were zero?]
  ]

  #block(breakable: false)[
    #activity([3.5])[Make $r$ the subject of $C=f+r p$. A job of forty pages costs CHF 13 with a setup fee of CHF 3. Find the rate, give its units and check the bill.]
  ]

  A fraction bar groups the whole numerator. Multiplying by the denominator first often exposes a simple linear equation. Keep track of the original denominator even if it disappears.

  #block(breakable: false)[
    #example("3.6", title: "Recovering a starting value", solution: [
      Multiplying by $A$ gives $g A=B-A$. Add $A$ and factorise to get $B=A(1+g)$. A decrease gives $g=-0.15$, so $B=80(0.85)=68$. The check is $(68-80)/80=-0.15$.
    ])[A quantity changes from $A$ to $B$. Its fractional change is $g=(B-A)/A$ with $A>0$. Make $B$ the subject. Find the new value after a decrease of $15%$ from $80$.]
  ]

  #block(breakable: false)[
    #activity([3.6])[Make $A$ the subject of $B=A(1+g)$. Recover the original price if a discount of $20%$ leaves CHF 72. Explain what happens for a discount of $100%$.]
  ]

  If the required subject occurs more than once, collect its terms and take it out as a common factor. You can then divide by the remaining factor, provided it is non-zero.

  #block(breakable: false)[
    #example("3.7", title: "A quantity on two sides", solution: [
      Subtract $s B$ from both sides. Then $B-s B=F$, so $(1-s)B=F$ and $B=F/(1-s)$ for $s != 1$. For $F=180$ and $s=1/4$, the budget is CHF 240, including CHF 60 for travel.
    ])[A club spends CHF $F$ on equipment and a fraction $s$ of its total budget $B$ on travel. It spends the whole budget on these two items. Make $B$ the subject of $B=F+s B$.]
  ]

  #block(breakable: false)[
    #activity([3.7])[A hall earns $r$ francs per ticket and spends $c$ francs per visitor plus fixed costs $F$. Its surplus is $S=r n-c n-F$. Make $n$ the subject. Find $n$ for $r=12,c=4,F=80,S=40$.]
  ]

  A square needs more care. Over the real numbers, a positive value of $x^2$ leaves two possible signs for $x$. A length already carries the condition that it cannot be negative.

  #block(breakable: false)[
    #example("3.8", title: "Choosing the appropriate square root", solution: [
      We obtain $w^2=A/2$. For positive area, the algebraic possibilities are $w=plus.minus sqrt(A/2)$. Width must be positive, so $w=sqrt(A/2)=7$ cm. The length is $14$ cm and $7 times 14=98$.
    ])[A rectangular sign is twice as long as it is wide. Its area is $A=2w^2$. Make the width $w$ the subject and find the dimensions when $A=98$ square centimetres.]
  ]

  #block(breakable: false)[
    #activity([3.8])[A square field has diagonal $d$ and side $s$ related by $d^2=2s^2$. Express $s$ in terms of the positive length $d$. Find $s$ if $d=12sqrt(2)$ metres and check.]
  ]

  #block(breakable: false)[
    #example("3.9", title: "Undoing a root", solution: [
      Since $R>=0$, squaring gives the equivalent equation $R^2=M/N$ on this domain. Hence $M=N R^2$. The value $-3$ cannot be displayed by the original rule, even though its square is nine.
    ])[A display reports $R=sqrt(M/N)$ for $M>=0$ and $N>0$. Make $M$ the subject. Could a displayed value of $-3$ be correct?]
  ]

  #block(breakable: false)[
    #activity([3.9])[Make $u$ the subject of $v=2+sqrt(u)$, keeping the condition on $v$. Test $v=5$ and $v=1$ in the original formula.]
  ]

  #h2[Direct and inverse relationships]

  Printer A charges CHF 4.70 for ten pages and CHF 8.20 for twenty. The price increases when the number of pages doubles. Does that make the price proportional to the number of pages?

  #block(breakable: false)[
    #definition("Direct proportion")[Two quantities $x$ and $y$ are *directly proportional* when $y=k x$ for a fixed number $k$, called the *constant of proportionality*. For $x != 0$ the ratio $y/x$ is constant. We write $y prop x$.]
  ]

  #block(breakable: false)[
    #example("3.10", title: "A fixed rate", solution: [
      The mass per sheet is $k=120/24=5$ grams per sheet. Therefore $m=5n$ in grams. The prediction is $375$ grams. Doubling the number of sheets doubles their mass, assuming no packaging is included.
    ])[Identical sheets weigh $120$ grams for a stack of $24$. Find the mass $m$ of $n$ sheets and predict the mass of $75$ sheets.]
  ]

  #block(breakable: false)[
    #activity([3.10])[A machine labels $84$ envelopes in seven minutes at a constant rate. Find the proportionality constant, write a formula and predict the time for $300$ envelopes. State when your prediction would be too optimistic.]
  ]

  #block(breakable: false)[
    #example("3.11", title: "The cost of an extra page", solution: [
      The charge $0.35p$ is proportional to $p$. The whole bill includes a fixed fee. The average costs are $4.70/10=0.47$ and $8.20/20=0.41$ francs per page. The falling ratio rules out direct proportion for the total cost.
    ])[Which part of printer A's bill is proportional to $p$? Compare the average cost per page for ten and twenty pages.]
  ]

  #block(breakable: false)[
    #activity([3.11])[A mobile plan costs CHF 9 per month plus CHF 2 per gigabyte. Compare the costs of three and six gigabytes. Is the total cost proportional to usage? What quantity is proportional?]
  ]

  Now imagine preparing a fixed order of $120$ programmes. If each packet contains twice as many programmes, how many packets will be needed? For the moment assume that every packet is full.

  #block(breakable: false)[
    #definition("Inverse proportion")[For positive quantities, $y$ is *inversely proportional* to $x$ when $y=k/x$ for a positive constant $k$. Equivalently, $x y=k$. Multiplying $x$ by a positive factor divides $y$ by the same factor.]
  ]

  #diagram(
    chart(4, [Programmes per packet], [Packets], [Product], [Total mass at 5 g each],
      [$5$], [$24$], [$120$], [$600$ g],
      [$10$], [$12$], [$120$], [$600$ g],
      [$15$], [$8$], [$120$], [$600$ g],
      [$20$], [$6$], [$120$], [$600$ g]),
    [The order size stays fixed while the packet size changes. Ignore the mass of the wrapping.],
  )

  #block(breakable: false)[
    #example("3.12", title: "Recovering the constant product", solution: [
      The product is $8 times 15=120$ programmes. If $s$ is the number per packet, the packet count is $120/s$. Twelve gives ten packets. Sixteen gives $7.5$, so no whole number of full packets of sixteen can hold this order exactly.
    ])[An order fills eight packets of fifteen programmes. If all packets must be full, how many packets of twelve would we use? Would packets of sixteen work?]
  ]

  #block(breakable: false)[
    #activity([3.12])[A fixed supply of rice fills eighteen bags of $0.5$ kg each. Find a formula for the number of full bags if each holds $b$ kg and there is no leftover rice. Test $b=0.75$ and $b=2$.]
  ]

  A decreasing quantity need not be inversely proportional to another. A tank holds $V=12-2t$ litres after $t$ minutes, until it empties. From minute one to minute two, time doubles but the volume falls from ten litres to eight. Test the product before deciding.

  #block(breakable: false)[
    #example("3.13", title: "Recognising a pattern in measurements", solution: [
      The products are all $48$. The inverse model $y=48/x$ fits and predicts eight. The ratios are $12,3,0.75$, ruling out direct proportion. Three measurements support the inverse model but cannot establish what happens at every other input.
    ])[For inputs $2,4,8$ the recorded outputs are $24,12,6$. Which model fits these observations? What would it predict at $x=6$?]
  ]

  #block(breakable: false)[
    #activity([3.13])[For inputs $2,4,8$, classify each row as consistent with direct proportion, inverse proportion or neither. Row A gives $6,12,24$. Row B gives $10,8,4$. Row C gives $20,10,5$. Justify each choice.]
  ]

  A single formula can describe either type of proportionality. The key question is which quantity we hold fixed.

  #block(breakable: false)[
    #example("3.14", title: "One formula, two experiments", solution: [
      At fixed height, $A=h w$ gives direct proportion between area and width, so the area doubles. At fixed positive area, $h=A/w$ gives inverse proportion between height and width, so the height halves.
    ])[A rectangular banner has area $A=w h$. Describe what happens when the width doubles, first with fixed height and then with fixed area.]
  ]

  #block(breakable: false)[
    #activity([3.14])[A job takes $t$ hours at a rate of $r$ pieces per hour and produces $N=r t$ pieces. What happens when $r$ triples if the working time is fixed? What if the order size is fixed? State an assumption.]
  ]

  #h2[Translating problems into equations]

  A formula may be supplied by a price list or a diagram. More often we have a few sentences and a question. We must decide which details matter and what we are willing to assume. A *mathematical model* is a mathematical description of selected features of a situation, built for a particular purpose.

  Consider this message from the fête committee.

  #panel([PRINT ROOM NOTE])[
    We need 180 programmes for Saturday. There are 24 usable copies left from the first print run. The printer finishes 12 programmes per minute. Someone must collect the order at 09:00. How long will the printing itself take?
  ]

  Before writing an equation, decide what its two sides will count. Here we can count the required programmes in two ways. We know the target, and we can add the existing copies to the ones still to be printed.

  #block(breakable: false)[
    #example("3.15", title: "Choosing the unknown", solution: [
      Let $t$ be the number of minutes spent printing. We assume all $24$ old copies can be used, the rate stays constant and every new copy is usable. The total is $24+12t=180$. Thus $12t=156$ and $t=13$. The collection time matters for choosing a start time, but does not determine the duration.
    ])[Which details determine the printing time? Define a symbol and construct an equation, stating your assumptions.]
  ]

  #block(breakable: false)[
    #activity([3.15])[The target rises to $216$ programmes and six of the original copies are damaged. Write an equation for the new printing time. Which number in the old equation should stay unchanged?]
  ]

  #diagram(
    grid(columns: (32pt,208pt), rows: (19pt,28pt,18pt), align: center + horizon,
      grid.cell(colspan: 2, [Target of 180 programmes]),
      rect(width: 32pt, height: 28pt, inset: 0pt, fill: rgb("#fae4be"), stroke: 0.6pt + rgb("#315b52"), align(center + horizon, [$24$])),
      rect(width: 208pt, height: 28pt, inset: 0pt, fill: rgb("#d9eee4"), stroke: 0.6pt + rgb("#315b52"), align(center + horizon, [$12t$])),
      [Ready], [Still to print]),
    [Each part of the bar counts programmes. Its total represents the same quantity as the right side of the equation.],
  )

  Some questions mention two unknown quantities but also tell us how one depends on the other. Expressing both in terms of a single letter lets us use the linear methods of Section 2.

  #block(breakable: false)[
    #example("3.16", title: "Using a comparison", solution: [
      Let $x$ count chairs in the smaller block. The larger has $x+8$. The equation $x+(x+8)=86$ gives $2x=78$, hence $x=39$. The blocks contain $39$ and $47$ chairs. Their sum is $86$ and their difference is eight.
    ])[A hall has $86$ chairs in two blocks. The larger block contains eight more chairs than the smaller. How many chairs are in each block?]
  ]

  #block(breakable: false)[
    #activity([3.16])[Two teams pack $96$ boxes. Team B packs twelve fewer than twice the number packed by team A. Express both counts in terms of one unknown, solve and verify the comparison.]
  ]

  For a percentage change, identify the quantity to which the percentage applies. A discount printed on a receipt usually refers to an earlier price. The amount paid may be the only number we know.

  #block(breakable: false)[
    #example("3.17", title: "Working back from a discounted bill", solution: [
      Let $P$ be the original printing charge in francs. The delivery fee is outside the discount. Thus $0.80P+6=54$, giving $P=48/0.80=60$. A discount of CHF 12 followed by delivery gives CHF 54.
    ])[The printer reduces the printing charge by $20%$ and then adds CHF 6 for delivery. The final bill is CHF 54. Find the original printing charge.]
  ]

  #block(breakable: false)[
    #activity([3.17])[An order costs CHF 68 after a $15%$ discount on the goods and a separate CHF 8 delivery fee. Write the equation and give the original goods price exactly, then to the nearest centime. Assume no intermediate rounding.]
  ]

  Sometimes the wording leaves a genuine choice. An estimate should tell the reader which interpretation was used. When the choice matters, compare the predictions before asking for more information.

  #block(breakable: false)[
    #example("3.18", title: "Two readings of a rate", solution: [
      If the venue charges by elapsed time, the bill is $6(2+10/60)=13$ francs. If every started hour is billed in full, three hours cost CHF 18. The notice alone leaves the treatment of a partial hour unspecified.
    ])[A notice reads “CHF 6 per hour”. How much should you allow for a booking of two hours and ten minutes?]
  ]

  #block(breakable: false)[
    #activity([3.18])[A copy shop charges CHF 4 per hundred sheets. Estimate the price of $230$ sheets under proportional billing and under billing for each started hundred. What would you ask the shop?]
  ]

  #h2[Interpreting mathematical solutions]

  The committee now knows that printing takes thirteen minutes. Can a volunteer start the job at 08:47 and hand it over at 09:00? The answer depends on whether those thirteen minutes describe everything the volunteer needs to do.

  #block(breakable: false)[
    #definition("Interpreting a solution")[Substitution checks a calculation against an equation. To check the model against the situation, also examine units, allowed values, precision and the assumptions behind the equation.]
  ]

  #block(breakable: false)[
    #example("3.19", title: "From a duration to a deadline", solution: [
      The required duration is $4+13+3=20$ minutes. The latest start is 08:40. Warming up ends at 08:44, printing ends at 08:57 and packing ends at 09:00. A start at 08:47 would leave no time for the other tasks.
    ])[The printer requires four minutes to warm up and packing takes three minutes after printing. The jobs cannot overlap. When must the volunteer start for collection at 09:00?]
  ]

  #block(breakable: false)[
    #activity([3.19])[Use the revised order from Activity 3.15, which takes $16.5$ minutes to print. Keep the same warm-up and packing times. Find the latest start to the second. If the timer accepts only whole minutes, what time should you set?]
  ]

  A decimal answer needs interpretation before rounding. Distinguish an exact target from a minimum requirement or a maximum allowance. Ordinary rounding to the nearest whole number may violate the condition you care about.

  #block(breakable: false)[
    #example("3.20", title: "How many boxes should we order?", solution: [
      The quotient is $170/24=7+2/24$. Seven boxes hold $168$, leaving two programmes. We need eight boxes for transport, but can fill only seven. Both answers follow from $170=7 times 24+2$.
    ])[Each box holds $24$ programmes. How many boxes do we need to carry $170$ programmes? How many can we fill completely?]
  ]

  #block(breakable: false)[
    #activity([3.20])[A roll is $17.8$ metres long. Each display needs a continuous length of $2.4$ metres. How many complete displays can be made from one roll, and how much remains? How many rolls are needed for sixteen displays?]
  ]

  A model may produce a value with correct units that is still physically impossible. When this happens, check the arithmetic and then look back at what the formula assumes.

  #block(breakable: false)[
    #example("3.21", title: "When a tank runs dry", solution: [
      The arithmetic is correct. The flow can continue only until $90-4t=0$, at $t=22.5$ minutes. For $0<=t<=22.5$ the rule applies. After that the tank stays empty, assuming no inflow. At $25$ minutes it holds zero litres.
    ])[A tank contains $90$ litres and drains at $4$ litres per minute. The rule $V=90-4t$ predicts $-10$ litres after $25$ minutes. Diagnose the result and give a better prediction.]
  ]

  #block(breakable: false)[
    #activity([3.21])[A machine starts with $250$ labels and uses $18$ per minute when running. Can it run for fifteen minutes without reloading? Find the last complete minute of operation and the labels left then.]
  ]

  A prediction can also fail while looking perfectly plausible. One way to test a model is to compare its predictions with observations that were not used to build it. Look at both the size and the direction of the differences.

  #diagram(
    chart(4, [New copies], [Predicted minutes], [Observed minutes], [Extra minutes],
      [$60$], [$5$], [$7$], [$2$],
      [$120$], [$10$], [$12$], [$2$],
      [$180$], [$15$], [$17$], [$2$]),
    [Three trial jobs timed from pressing “print” to the final copy. The prediction uses twelve copies per minute.],
  )

  #block(breakable: false)[
    #example("3.22", title: "Testing the constant-rate model", solution: [
      Each job takes two extra minutes, regardless of its size. A fixed delay gives $T=2+N/12$ minutes for $N$ new copies. It predicts $22$ minutes for $240$ copies. Time a fresh job and record the delay before the first copy. The table alone cannot tell us what caused the delay.
    ])[A volunteer suggests lowering the assumed print rate. What simpler explanation fits the differences in the table? Predict the elapsed time for $240$ new copies and suggest a test.]
  ]

  #block(breakable: false)[
    #activity([3.22])[A different printer takes $6,12,18$ minutes for $60,120,180$ copies. Compare these times with $N/12$. Would one fixed delay explain the differences? Propose a rule and predict the time for $240$ copies.]
  ]

  #pagebreak(weak: true)
  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    The printer's receipt records a total. A formula tells us how that total was built. A model also tells us when we may use the formula. To recover a page count we need the right price list, the number of setups and a rule for any discounts.
  ]

  - Choose the quantity you want to find and state its units. Specify which quantities will vary and which parameters will remain fixed.
  - To change the subject, undo operations in reverse order. If the subject occurs twice, try collecting its terms and factorising. Check divisors and the signs of square roots.
  - For direct proportion, look for a constant ratio. For inverse proportion, look for a constant product. Decide what is being held fixed before applying either test.
  - Translate the situation into an equation whose two sides measure the same quantity. State how you handle partial units, fixed charges and limits on capacity.
  - Substitute the answer, restore its units and check that it meets the practical requirement. Compare predictions with new observations when possible.

  #h2(numbered: false)[One receipt too few]

  Imagine a printer who has lost the price list. We now know neither the setup fee $f$ nor the page rate $r$. A ten-page receipt for CHF 4.70 gives $f+10r=4.70$. Both $(f,r)=(1.20,0.35)$ and $(2.20,0.25)$ fit.

  A second receipt turns up. Thirty pages cost CHF 11.70. Which pair survives? Can you recover both prices without being offered any pairs to try?

  In Section 4 we shall use the two receipts together. The same unknowns must satisfy two equations at once.

  #pagebreak(weak: true)
  #h2(numbered: false)[Exercises for Section 3]

  #block(breakable: false)[
    #prompt([3.1])[
      A parcel service models the cost of a single delivery by $C=f+r m$, with $m$ in kilograms and $C$ in francs. It charges CHF 4.50 per delivery and CHF 1.80 per kilogram. Assume proportional billing by mass.
      + State the units of $f$ and $r$. Calculate the charge for $2.5$ kg.
      + Rearrange the formula to find $m$ and recover the mass of a parcel costing CHF 11.70.
      + Two parcels of $2$ kg each are sent separately. Compare the bill with that for a single $4$ kg parcel. Explain the difference.
    ]
  ]

  #block(breakable: false)[
    #prompt([3.2])[
      A rectangular poster has width $w$ and height $h$. Its frame adds a uniform margin of width $b$ on every edge. All lengths are in centimetres.
      + Write the total area $A$ including the frame. Make $h$ the subject.
      + Find $h$ for $A=1200$, $w=26$ and $b=2$. Check the outer dimensions.
      + For a square poster, express its side $s$ in terms of $A$ and $b$. What must hold for a positive side when $b>=0$?
    ]
  ]

  #block(breakable: false)[
    #prompt([3.3])[
      A print shop records the times for jobs of $40$, $80$ and $160$ labels. Machine A takes $4$, $8$ and $16$ minutes. Machine B takes $6$, $10$ and $18$ minutes.
      + Test direct proportion for each machine by comparing ratios.
      + Propose a formula for each time in terms of the number $N$ of labels. Predict both times for $200$ labels.
      + For a fixed order of $200$ labels, express the printing time at rate $r>0$ labels per minute. Does adding a fixed two-minute delay preserve inverse proportion?
    ]
  ]

  #block(breakable: false)[
    #prompt([3.4])[
      A volunteer has CHF 150 to buy notebooks for a workshop. Delivery costs CHF 12 per order and each notebook costs CHF 4.80. Each participant needs two notebooks.
      + Assuming a single order, construct an equation for the number of participants that would use the budget exactly.
      + Solve and give the maximum number of fully supplied participants. Check one more participant.
      + The supplier now sells only packs of five notebooks for CHF 24. Does the maximum change? Explain.
    ]
  ]

  #block(breakable: false)[
    #prompt([3.5])[
      A tank initially contains $36$ litres. Water enters at $8$ litres per minute and leaves at $3$ litres per minute. Its capacity is $100$ litres.
      + Model the volume $V$ after $t$ minutes before the tank fills. State the assumptions and units.
      + Find when the tank fills. Express the time in minutes and seconds.
      + The flows continue for fifteen minutes in total. What volume remains and how much overflows? Check by accounting for all the water.
    ]
  ]
]
