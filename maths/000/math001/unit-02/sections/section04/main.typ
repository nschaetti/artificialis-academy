#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Ratios, Rates and Proportions]

  A walking club is preparing a lakeside outing. Twelve people have signed up. By Friday the number has doubled. The organiser doubles the order for sandwiches. Should she also double the amount of fruit concentrate in each jug, the time allowed for the walk or the distance marked on the map?

  There is no single instruction that works for all these quantities. In each case ask what has changed, what has been held fixed and how the two quantities are connected. By the end of the section you will be able to explain when doubling one quantity doubles another, when it halves it and when neither prediction is justified.

  #h2[Understanding ratios]

  At the first lunch stop there are eight cheese sandwiches and twelve vegetable sandwiches. You could describe the difference by saying that there are four more vegetable sandwiches. Another description is that there are three vegetable sandwiches for every two cheese sandwiches. Which description would still work if you doubled the order?

  #block(breakable: false)[
    #definition("Ratio")[A ratio compares two quantities by division. We read $a:b$ as “$a$ to $b$”. For positive quantities of the same kind, first use the same unit. The quotient $a/b$ tells us how many times the second quantity fits into the first. The order matters.]
  ]

  #block(breakable: false)[
    #example("4.1", title: "A difference or a factor?", solution: [
      Initially the difference is $12-8=4$ and the factor is $12/8=3/2$. After doubling, the difference is $24-16=8$, but $24/16=3/2$ again. The vegetable count is always one and a half times the cheese count when both counts scale together.
    ])[
      Compare the vegetable sandwiches with the cheese sandwiches before and after doubling the order.
    ]
  ]

  #block(breakable: false)[
    #activity([4.1])[
      A second order has ten cheese and fourteen vegetable sandwiches. Does it preserve the difference, the ratio or both? Give the cheese-to-vegetable ratio too.
    ]
  ]

  Draw the first order in groups of four sandwiches. In the picture each box counts as one equal part. Cover the labels and try to say which boxes you would count to describe the share of the entire lunch that is cheese.

  #diagram(image("../../figures/sandwich-parts.svg", width: 100%, alt: "Two parts of cheese and three parts of vegetable sandwiches give five equal parts altogether."), [Two parts of cheese and three parts of vegetable sandwiches give five equal parts altogether.])

  #block(breakable: false)[
    #example("4.2", title: "Choosing the second quantity", solution: [
      The part-to-part comparison uses the three vegetable boxes as its reference. The part-to-whole comparison uses all five boxes. Thus cheese to total is $2:5$, and the fraction of all sandwiches that contain cheese is $2/5$, assuming the two fillings are separate.
    ])[
      Explain why cheese accounts for $2/5$ of the order even though the cheese-to-vegetable ratio is $2:3$.
    ]
  ]

  #block(breakable: false)[
    #activity([4.2])[
      A bag contains only red and blue counters. The red-to-blue ratio is $3:7$. Give the blue-to-red ratio, the red-to-total ratio and the fraction of counters that are blue.
    ]
  ]

  #block(breakable: false)[
    #definition("Equivalent ratios")[Multiplying or dividing both entries by the same positive number preserves the quotient. The resulting ratios are equivalent. To express a whole-number ratio in lowest terms, divide both entries by their greatest common divisor.]
  ]

  #block(breakable: false)[
    #example("4.3", title: "The same unit first", solution: [
      The first ribbon measures $120$ cm. The greatest common divisor of $120$ and $45$ is $15$, so $120:45=8:3$. Each part represents $15$ cm. Using $1.2:45$ directly would treat a metre and a centimetre as the same unit.
    ])[
      Compare a ribbon of length $1.2$ m with one of length $45$ cm. Write their ratio in lowest terms.
    ]
  ]

  #block(breakable: false)[
    #activity([4.3])[
      Simplify the ratio of $750$ mL to $1.25$ L. Find another equivalent ratio with second entry $40$.
    ]
  ]

  #block(breakable: false)[
    #example("4.4", title: "Reconstructing a whole", solution: [
      The five parts must share $35$ sandwiches, so each part contains seven. Order $2 times 7=14$ cheese and $3 times 7=21$ vegetable sandwiches. The total is $35$ and the reduced ratio is $2:3$.
    ])[
      The club wants $35$ sandwiches in the original cheese-to-vegetable ratio of $2:3$. How many of each should it order?
    ]
  ]

  #block(breakable: false)[
    #activity([4.4])[
      Can the club order exactly $38$ whole sandwiches in this ratio? Find the nearest feasible total and the two counts.
    ]
  ]

  #h2[Rates and unit rates]

  One group walks nine kilometres in three hours. A second walks twelve kilometres in four hours. The second group goes further, but it also has longer to walk. To compare the two journeys fairly, ask how far each group travels per hour on average.

  #block(breakable: false)[
    #definition("Rate and unit rate")[A rate relates quantities measured in different units. A unit rate expresses the first quantity per one unit of the second. The word *per* indicates division. The compound unit km/h means kilometres divided by hours.]
  ]

  #block(breakable: false)[
    #example("4.5", title: "Comparing walks", solution: [
      Divide the total distance by the elapsed time. The speeds are $9/3=3$ km/h and $12/4=3$ km/h. Both averages are the same. A group could have paused and then walked faster than three kilometres per hour while moving. The average alone cannot tell us.
    ])[
      Which group has the greater average speed? Could one group have stopped for a rest?
    ]
  ]

  #block(breakable: false)[
    #activity([4.5])[
      A group covers $7.5$ km in two hours of walking and takes one thirty-minute break. Find its average speed including the break and its average while moving.
    ]
  ]

  #block(breakable: false)[
    #example("4.6", title: "Comparing packet prices", solution: [
      Convert the masses to $0.6$ and $0.8$ kg. The prices are $3.60/0.6=6$ CHF/kg and $5.20/0.8=6.50$ CHF/kg. The smaller packet saves CHF 0.50 per kilogram. This comparison assumes all the oats can be used.
    ])[
      Oats cost CHF 3.60 for $600$ g or CHF 5.20 for $800$ g. Which packet offers the lower price per kilogram?
    ]
  ]

  #block(breakable: false)[
    #activity([4.6])[
      Compare CHF 4.50 for $750$ g with CHF 7.20 for $1.25$ kg. Which has the lower unit price? If you need only $500$ g and must buy one whole packet, which costs less today?
    ]
  ]

  A measuring jug and a watch are enough to estimate how quickly water flows from a tap. Which unit would help you plan how many bottles can be filled in a minute? Which would tell you how long to wait for one litre?

  #block(breakable: false)[
    #example("4.7", title: "Turning a rate round", solution: [
      The flow is $1.5/12=0.125$ L/s. Reversing the comparison gives $12/1.5=8$ s/L. The numbers are reciprocals. The labels tell you which one to use. At this rate one minute gives $60 times 0.125=7.5$ litres.
    ])[
      A tap delivers $1.5$ litres in $12$ seconds at a steady rate. Find the flow in litres per second and the time per litre.
    ]
  ]

  #block(breakable: false)[
    #activity([4.7])[
      A printer produces $45$ pages in $90$ seconds. Find pages per second, seconds per page and pages per minute. State an assumption needed to predict the next minute.
    ]
  ]

  #block(breakable: false)[
    #example("4.8", title: "Following both units", solution: [
      One hour contains $60 times 60=3600$ seconds and $18$ km is $18 000$ metres. The same journey therefore gives $18 000/3600=5$ m/s. Replacing just the kilometres by metres would still give a rate per hour.
    ])[
      A cyclist travels at $18$ km/h. How far does she travel each second at that speed?
    ]
  ]

  #block(breakable: false)[
    #activity([4.8])[
      Express $2.5$ m/s in kilometres per hour. Check by finding the distance covered in ten minutes using each rate.
    ]
  ]

  #h2[Direct proportionality]

  Return to the tap. If each litre takes eight seconds, two litres take sixteen seconds. Half a litre takes four. With a steady flow and no delay, every additional litre takes the same amount of time.

  #data-table(columns: (2fr, 1fr, 1fr, 1fr, 1fr, 1fr),
    table.header([Volume (L)], [$0$], [$0.5$], [$1$], [$2$], [$3.5$]),
    [Time (s)], [$0$], [$4$], [$8$], [$16$], [$28$],
  )

  #block(breakable: false)[
    #definition("Direct proportionality")[A quantity $y$ is directly proportional to $x$ when $y=k x$ for a fixed number $k$. For non-zero $x$, the quotient $y/x$ is always $k$, the constant of proportionality. If $x=0$ is allowed, the rule gives $y=0$.]
  ]

  #block(breakable: false)[
    #example("4.9", title: "Reading down and across", solution: [
      Reading down gives eight seconds per litre, so $7$ litres take $8 times 7=56$ seconds. Reading across, double the $3.5$ litres and double the $28$ seconds. At zero volume the time is zero. The quotient $0/0$ is undefined, but the rule $y=8x$ still works.
    ])[
      Use the table to find the time for $7$ litres in two ways. Why is there no need to divide in the first column?
    ]
  ]

  #block(breakable: false)[
    #activity([4.9])[
      Extend the table to $0.25$ L and $4.5$ L. Then find the volume delivered in $50$ seconds. Give the units of the constant if time is the input and volume the output.
    ]
  ]

  The multiplier that takes one column to another need not be a whole number. When it is hard to see, a useful intermediate column is the amount for one unit.

  #block(breakable: false)[
    #example("4.10", title: "An awkward batch size", solution: [
      One roll requires $420/7=60$ g. Eleven require $11 times 60=660$ g. Equivalently the batch size has changed by a factor $11/7$, and $420 times 11/7=660$.
    ])[
      Seven identical rolls require $420$ g of flour. How much flour is needed for eleven rolls if the recipe scales exactly?
    ]
  ]

  #block(breakable: false)[
    #activity([4.10])[
      At a constant price, $1.5$ kg of apples costs CHF 5.40. Find the price of $2.25$ kg by using a unit rate and then by scaling directly.
    ]
  ]

  #block(breakable: false)[
    #definition("Proportion")[A proportion is an equality of two ratios. In $a/b=c/d$, the denominators $b$ and $d$ must both be non-zero.]
  ]

  Write the two fractions with the common denominator $b times d$, just as in Section 2.
  $ (a times d)/(b times d)=(c times b)/(d times b). $
  Equal fractions with the same non-zero denominator have equal numerators. This gives $a times d=b times c$. This step is called *cross-multiplication*. It follows from the equality of the fractions. We still need a reason for setting them equal.

  #block(breakable: false)[
    #example("4.11", title: "Keeping the units in order", solution: [
      Both sides must express litres per minute, so $18/5=45/t$. Cross-multiplication gives $18t=5 times 45=225$. Divide by $18$ to get $t=12.5$ minutes. Check that $45/12.5=3.6$ L/min, the original rate.
    ])[
      A pump moves $18$ litres in $5$ minutes at a fixed rate. Use a proportion to find the time $t$ in minutes needed for $45$ litres.
    ]
  ]

  #block(breakable: false)[
    #activity([4.11])[
      A learner writes $18/5=t/45$. Explain the mismatch. Rewrite the equality using minutes per litre and recover the time.
    ]
  ]

  A few measurements can rule out a proportional model. Agreement at a few points gives evidence for the model, but the situation must justify using it elsewhere.

  #block(breakable: false)[
    #example("4.12", title: "A rate that changes", solution: [
      The first two quotients give $2$ L/min. The third gives $5/3$ L/min. A constant rate of two would have produced six litres at three minutes. The third measurement rules out the model.
    ])[
      A dispenser gives $2$, $4$ and $5$ litres after $1$, $2$ and $3$ minutes respectively. Is volume directly proportional to time across all three observations?
    ]
  ]

  #block(breakable: false)[
    #activity([4.12])[
      A supplier charges CHF 12, CHF 24 and CHF 36 for two, four and six crates. What price does a direct model predict for ten crates? What information would you seek before placing the order?
    ]
  ]

  #h2[Inverse proportionality]

  The club has twelve litres of water left. This time there is no tap nearby. If six walkers share it equally, each gets two litres. If twice as many walkers share it, the supply stays at twelve litres and each share falls to one litre.

  #diagram(image("../../figures/fixed-water.svg", width: 100%, alt: "Each strip represents the same twelve litres. The numbers in the boxes give litres per person."), [Each strip represents the same twelve litres. The numbers in the boxes give litres per person.])

  #block(breakable: false)[
    #definition("Inverse proportionality")[Two positive quantities $x$ and $y$ are inversely proportional if their product has a constant value $k$. We can write $x y=k$ or $y=k/x$. Multiplying one quantity by a positive factor divides the other by that factor.]
  ]

  #block(breakable: false)[
    #example("4.13", title: "Sharing a fixed supply", solution: [
      The number of walkers has been multiplied by $8/6=4/3$. Divide the old share by that factor to obtain $2 div (4/3)=2 times 3/4=1.5$ litres. The check is $8 times 1.5=12$ litres.
    ])[
      Find the share for eight walkers. Use the six-person row to explain the change without starting again from twelve litres.
    ]
  ]

  #block(breakable: false)[
    #activity([4.13])[
      Find the shares for four, ten and sixteen walkers. If each walker needs at least $0.8$ litre, what is the largest possible group?
    ]
  ]

  In a journey the fixed quantity may be less obvious. On a fixed route, multiplying average speed by total time reconstructs the distance. If the distance stays fixed, a larger average speed must mean a shorter journey.

  #block(breakable: false)[
    #example("4.14", title: "The same twelve kilometres", solution: [
      The distance is $4 times 3=12$ km. At the new speed the time is $12/5=2.4$ hours. The fraction of an hour is $0.4 times 60=24$ minutes, so the time is two hours and twenty-four minutes.
    ])[
      At $4$ km/h a group takes three hours to complete a route. How long would it take at $5$ km/h?
    ]
  ]

  #block(breakable: false)[
    #activity([4.14])[
      What average speed is needed to complete this route in two hours and forty minutes? Estimate first by comparing with the two journeys above.
    ]
  ]

  The same equipment can give either kind of proportionality. Compare these two experiments. On the left we change the volume at a fixed flow. On the right we change the flow for a fixed volume. Each dot represents one calculation. Start at a value on the horizontal axis, move straight up to the line or curve, then read across to the time in minutes on the vertical axis.

  #diagram(image("../../figures/time-comparisons.svg", width: 100%, alt: "Both vertical scales show time in minutes. The right-hand curve continues above the frame for flows below two litres per minute."), [Both vertical scales show time in minutes. The right-hand curve continues above the frame for flows below two litres per minute.])

  #block(breakable: false)[
    #example("4.15", title: "Which experiment?", solution: [
      On the left we fill four litres at two litres per minute, taking $4/2=2$ minutes. On the right we fill twelve litres at four litres per minute, taking $12/4=3$ minutes. In the first experiment time divided by volume stays fixed. In the second, time multiplied by flow stays fixed.
    ])[
      Read the time at the horizontal value $4$ on each graph. Explain why the answers differ.
    ]
  ]

  #block(breakable: false)[
    #activity([4.15])[
      Predict the time at $8$ on each horizontal scale. Explain why the left graph includes zero while the right graph cannot give a filling time at zero flow.
    ]
  ]

  #block(breakable: false)[
    #example("4.16", title: "A decreasing quantity", solution: [
      After one hour there are nine kilometres left. After two hours there are six. The products $1 times 9=9$ and $2 times 6=12$ differ. Doubling the time has not halved the distance remaining. The walker covers a fixed number of kilometres each hour.
    ])[
      A walker starts a $12$ km route at a steady $3$ km/h. Is the distance still to walk inversely proportional to the time already spent walking?
    ]
  ]

  #block(breakable: false)[
    #activity([4.16])[
      A candle is initially $24$ cm tall and loses $2$ cm each hour. At hours four and eight the remaining heights are sixteen and eight centimetres. Test inverse proportionality using a third time.
    ]
  ]

  #h2[Scale and proportional reasoning]

  On the route map, a short line stands for a much longer path. A scale makes this useful by specifying the same relationship for every corresponding length. Begin by expressing the drawing and the real object in the same unit.

  #block(breakable: false)[
    #definition("Length scale")[A scale of $1:n$ means that one unit on the drawing represents $n$ of the same units in reality. The scale factor from reality to the drawing is $1/n$. Going from the drawing back to reality uses the reciprocal factor $n$.]
  ]

  #block(breakable: false)[
    #example("4.17", title: "Following a route on a map", solution: [
      One centimetre represents $25 000$ cm, or $250$ m. The path represents $7.2 times 250=1800$ m, or $1.8$ km. A straight line between the endpoints would usually give a shorter distance. A level map also leaves out extra length due to slopes.
    ])[
      On a map at scale $1:25 000$, a path measures $7.2$ cm along its bends. Find the distance represented in kilometres.
    ]
  ]

  #block(breakable: false)[
    #activity([4.17])[
      On the same map, how long should a level $3.5$ km route appear? A friend enlarges the map to twice its original width and height. What is the new scale?
    ]
  ]

  Consider a rectangular sign drawn on squared paper. A designer doubles both dimensions. Predict how much more paint is needed to cover the front before counting the squares.

  #diagram(image("../../figures/scaled-sign.svg", width: 100%, alt: "Each grid cell has the same area. The enlarged sign contains four copies of the original rectangle."), [Each grid cell has the same area. The enlarged sign contains four copies of the original rectangle.])

  #block(breakable: false)[
    #example("4.18", title: "Edging and paint", solution: [
      The first perimeter is $2 times (3+2)=10$ units and the second is $2 times (6+4)=20$. The areas are $6$ and $24$ square units. Doubling each length doubles the edging but quadruples the paint. Each of the two factors in the area calculation has doubled.
    ])[
      Compare the lengths of edging and the areas to paint for the two signs. Assume the same thickness of paint.
    ]
  ]

  #block(breakable: false)[
    #activity([4.18])[
      A room measures $4$ m by $3$ m. Draw it at scale $1:100$. If the drawing is enlarged by a factor of three in both directions, how does its area on paper change?
    ]
  ]

  When we scale a recipe, the quantity to preserve is often the strength of a mixture. The question “how much concentrate?” has a different answer for a fixed jug and for a whole outing.

  #block(breakable: false)[
    #definition("Concentration by volume")[Here we measure concentration by dividing the volume of concentrate by the final volume of the drink. Use the same units for both. In the following recipes assume that the volumes add.]
  ]

  #block(breakable: false)[
    #example("4.19", title: "The drink for the outing", solution: [
      The total is $300+1200=1500$ mL. The concentrate-to-water ratio is $1:4$, but the concentrate fraction is $300/1500=1/5$. Six litres require $6/5=1.2$ L of concentrate and $4.8$ L of water.
    ])[
      A jug contains $300$ mL of concentrate and $1.2$ L of water. Find the concentration. How much concentrate is needed to make $6$ L of the same drink?
    ]
  ]

  #block(breakable: false)[
    #activity([4.19])[
      Someone pours another $500$ mL of water into the original jug. Find the new concentration. How much concentrate alone must be added to restore the original strength?
    ]
  ]

  Finally, look for fixed amounts in a bill. They can make a proportional prediction fail even if every additional item costs exactly the same.

  #block(breakable: false)[
    #example("4.20", title: "The cost of doubling an order", solution: [
      Twelve lunches cost CHF $18+6 times 12=90$. Twenty-four cost CHF $18+6 times 24=162$. Doubling CHF 90 would give CHF 180 and count delivery twice. The food charge alone is proportional to the number of lunches.
    ])[
      A caterer charges CHF 18 for delivery plus CHF 6 per lunch. Does doubling the order from twelve lunches to twenty-four double the bill?
    ]
  ]

  #block(breakable: false)[
    #activity([4.20])[
      Return to the opening question. Each walker needs one sandwich and $0.5$ L of the original drink. Compare the needs of twelve and twenty-four walkers. What changes if the route, walking speed and jug size stay fixed?
    ]
  ]

  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    Before calculating, name the quantities, write down their units and identify what stays fixed. A fixed amount per person and a fixed amount for the whole group lead to different predictions.
  ]

  - In a ratio $a:b$, order matters. If the two parts make up the whole, the first part accounts for $a/(a+b)$ of it.
  - A unit rate compares a quantity with one unit of another. To reverse a positive rate, take its reciprocal and reverse its units.
  - Direct proportionality keeps a quotient constant. Inverse proportionality keeps a product constant. Test a proposed relation against the situation as well as the data.
  - Cross-multiplication follows from equal fractions. Establish the equality before using it.
  - Scaling all lengths by a factor $k$ multiplies a rectangle’s area by $k^2$. Fixed charges and changing rates also deserve a separate check.

  The original drink contains one part concentrate in five parts of drink. On a scale of one hundred equal parts, twenty would be concentrate. Section 5 develops this way of comparing shares.

  #pagebreak(weak: true)
  #h2(numbered: false)[Exercises for Section 4]

  #prompt([4.1])[
    + A stall sells $36$ apple and $54$ pear pastries. Give the apple-to-pear ratio in lowest terms and the fraction of all pastries that are pear.
    + The baker prepares $125$ pastries in the same ratio. Find both counts.
    + A helper adds ten of each kind to the original display. Test whether the ratio is preserved.
  ]

  #prompt([4.2])[
    + A cyclist covers $24$ km in $1$ hour $20$ minutes, including a $20$ minute rest. Find the overall and moving average speeds in km/h.
    + Convert the overall average to metres per second.
    + At a shop, $450$ mL of juice costs CHF 2.25 and $750$ mL costs CHF 3.45. Compare prices per litre.
  ]

  #prompt([4.3])[
    + A machine fills identical jars one at a time at a constant rate, completing $15$ in $6$ minutes. Make a table for $0$, $2$, $6$ and $10$ minutes.
    + Use a proportion to find the time for $42$ jars. Give the answer in minutes and seconds.
    + A cleaning cycle of four minutes is required once before each batch. Is total batch time directly proportional to the number of jars?
  ]

  #prompt([4.4])[
    + A $180$ litre tank is filled at a constant flow. Find the times for $6$, $9$ and $15$ L/min and identify the invariant quantity.
    + What flow would fill the tank in $24$ minutes?
    + A leak removes $1$ L/min throughout filling. Is filling time still inversely proportional to the incoming flow? Use two numerical checks.
  ]

  #prompt([4.5])[
    + A rectangular field measures $6$ cm by $4$ cm on a plan at scale $1:500$. Find its actual dimensions and area.
    + The plan is redrawn at scale $1:250$. Find the new area on paper.
    + At an event on the field, a stall offers $60$ drinks of $250$ mL each. Concentrate and water are mixed in the ratio $2:7$. Find the required volumes in litres, assuming volumes add.
  ]
]
