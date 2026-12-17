#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Understanding Functions]

  Two people return their boats. One has been out for 35 minutes, the other for 55. Both pay CHF 12. Can the price list be correct?

  The sign at the jetty says “CHF 6 for each half-hour started. Maximum hire two hours.” The first half-hour takes you up to and including minute 30. Both rowers have started a second half-hour. A clerk who knows the duration can write out the bill. A clerk who finds just the bill has a harder job.

  #h2[Relationships between quantities]

  Start with a simpler price list. A kiosk sells bottles of water at CHF 2 each. You can choose how many to buy. Once you have chosen, the cashier knows the total. The number of bottles is a count and the price is an amount of money. Both are *quantities*, things we can count or measure.

  #align(center)[#data-table(
    columns: 6,
    [Bottles $n$], [0], [1], [2], [3], [4],
    [Cost $C$ (CHF)], [0], [2], [4], [6], [8],
  )]

  Read down a column to answer a question about one purchase. Read across the two rows together to see what changes from one purchase to the next. The rule $C=2n$ lets you carry the table as far as the stock permits.

  #block(breakable: false)[
    #definition("Input and output")[
      A *variable* represents a quantity that can take different values. We choose an *input*, the independent variable, and study the *output*, the dependent variable. A relationship is *deterministic* in this direction if fixing the input fixes the output under the stated conditions.
    ]
  ]

  #margin-note(title: "Choosing a direction")[
    “Independent” tells you which quantity you start with. It need not be something you control.
  ]

  #block(breakable: false)[
    #example("1.1", title: "How far in ten minutes?", solution: [
      At 60 metres per minute the walker covers $60 times 10=600$ metres. At 90 metres per minute the distance is 900 metres. Time alone leaves two possible answers. If we specify a steady speed of 60 metres per minute throughout, then $d=60t$ gives a single distance in metres for every elapsed time $t$ in minutes.
    ])[Two walkers set off from the jetty. Each walks for ten minutes. Must they cover the same distance? What extra condition would allow you to predict the distance from the time?]
  ]

  #block(breakable: false)[
    #activity([1.1])[A tap delivers 3 litres per minute into a tank that already holds 4 litres. During the first five minutes there is no overflow or leak. Make a table for 0, 1, 2 and 5 minutes. Name the input and output, give their units and write a rule.]
  ]

  #block(breakable: false)[
    #example("1.2", title: "A price at the boundary", solution: [
      At 30 minutes one block is complete and the next has yet to begin. At 31 minutes a second block has begun. At 60 minutes exactly two blocks have been used. The charges are CHF 6, CHF 12 and CHF 12 respectively.
    ])[Use the sign at the jetty to price hires of 30, 31 and 60 minutes.]
  ]

  #block(breakable: false)[
    #activity([1.2])[Work out the charges for 1, 59, 61, 90, 91 and 120 minutes. A rower claims that doubling the time always doubles the charge. Use two of your entries to test this claim, or add a new entry if needed.]
  ]

  #h2[From relationships to functions]

  Imagine writing each hire duration on a card. Put the possible charges on a second set of cards. Join each duration to its charge by an arrow. For the moment suppose the only durations on offer are 15, 35 and 55 minutes.

  #block(breakable: false)[
    #align(center)[
      #box(width: 86mm, height: 33mm)[
        #place(top+left, dx: 4mm)[*Time (min)*]
        #place(top+left, dx: 54mm)[*Price (CHF)*]
        #for (i, value) in (15, 35, 55).enumerate() {
          let y = 10mm + i * 9mm
          place(top+left, dx: 11mm, dy: y - 2.5mm, str(value))
          let end = if i == 0 { 10mm } else { 23.5mm }
          place(top+left, line(start: (19mm, y), end: (58mm, end), stroke: 0.85pt + rgb("#2D6A4F")))
          place(top+left, dx: 57mm, dy: end - 1.5mm, polygon(fill: rgb("#2D6A4F"), (0mm, 0mm), (3mm, 1.5mm), (0mm, 3mm)))
        }
        #place(top+left, dx: 63mm, dy: 7.5mm)[6]
        #place(top+left, dx: 63mm, dy: 21mm)[12]
      ]
    ]
    In this *mapping diagram* two arrows end at 12. Trace them with your finger. How many arrows leave 35? How many leave 55?
  ]

  #block(breakable: false)[
    #definition("Relation and function")[
      A *relation* pairs inputs with outputs. A *function* is a relation that assigns *exactly one* output to *each* admissible input. In a mapping diagram every input must have one outgoing arrow. Several inputs may share an output.
    ]
  ]

  There are two checks hidden in “exactly one”. First, every allowed input must receive an answer. Second, two different answers for the same input are forbidden. Start by listing the inputs you promised to handle.

  #block(breakable: false)[
    #example("1.3", title: "Reading the arrows backwards", solution: [
      Starting at 6 we arrive at 15. Starting at 12 we can arrive at 35 or 55. Both are genuine possibilities, so this reversed relation fails the second check. In the original direction each duration has a single price.
    ])[Reverse every arrow in the diagram. Does the resulting relation give a function from charges to durations?]
  ]

  #block(breakable: false)[
    #activity([1.3])[The inputs are A, B and C. The arrows are $A arrow.r 2$, $B arrow.r 2$ and $B arrow.r 5$. Identify both faults. Repair the diagram by moving the start of just one arrow.]
  ]

  #block(breakable: false)[
    #example("1.4", title: "A rule you can look up", solution: [
      Each of the three keys has one recorded colour. The assignment is a function even though two keys have the same colour. We can evaluate it by looking at the register. The key numbers serve as labels.
    ])[A register lists key 17 as blue, key 23 as red and key 41 as blue. Does the register define a function on these three keys? How would you find an output?]
  ]

  #block(breakable: false)[
    #activity([1.4])[Take the words lake, boat and oar as inputs. Draw the arrows for “give the first letter”. Then replace the rule by “give a letter occurring in the word”. Which rules define functions?]
  ]

  #h2[Function notation]

  Give the boat tariff a short name, say $B$. We can now record the result for 35 minutes in a single statement $B(35)=12$.
  Read this aloud as “B of thirty-five equals twelve”. The parentheses tell you which input to use. The units here are minutes for the input and francs for the output.

  #block(breakable: false)[
    #definition("Function, argument and value")[
      In $f(x)$, the letter $f$ names the function, $x$ is its *argument* or input, and $f(x)$ denotes its *value* at that input. To *evaluate* a formula, replace every occurrence of the input variable by the supplied argument.
    ]
  ]

  #margin-note(title: "Reading parentheses")[
    In $3(x+1)$ the 3 multiplies the bracket. In $f(x+1)$ the function $f$ acts on the whole argument $x+1$.
  ]

  #block(breakable: false)[
    #example("1.5", title: "Replacing every occurrence", solution: [
      First write $f(square)=square^2-3 square$ with two spaces for the same number. Filling both with $-2$ gives
      $ f(-2)=(-2)^2-3(-2)=4+6=10. $
      For an expression we use the same procedure,
      $ f(t+1)=(t+1)^2-3(t+1)=t^2-t-2. $
      Check with $t=-3$. The argument is then $-2$ and the last expression gives $9+3-2=10$.
    ])[Let $f(x)=x^2-3x$. Find $f(-2)$ and $f(t+1)$.]
  ]

  #block(breakable: false)[
    #activity([1.5])[For $g(u)=2u^2+1$, calculate $g(-3)$, $g(2+1)$ and $g(2)+1$. Explain the difference between the last two instructions.]
  ]

  In MATH001 you solved equations such as $x^2-3x=10$. We can now put three related questions side by side. The expression $x^2-3x$ gives a calculation. The function $f$ assigns its result to each real input. The equation $f(x)=10$ asks which inputs lead to a particular result. Since $(x-5)(x+2)=0$, both 5 and $-2$ do. This is the same issue we met when reading a ticket backwards.

  #block(breakable: false)[
    #activity([1.6])[For $h(x)=x^2+1$ on the real numbers, evaluate $h(3)$ and solve $h(x)=10$. Why do the two answers to the equation cause no difficulty for the function?]
  ]

  #block(breakable: false)[
    #definition("Parameter")[
      A *parameter* is a quantity held fixed while we use a particular function. Changing it can select another member of a *family of functions*.
    ]
  ]

  #block(breakable: false)[
    #example("1.6", title: "Choosing a price list", solution: [
      With $p=2$ the rule is $C_2(n)=4+2n$, so $C_2(3)=10$. With $p=5$ it is $C_5(n)=4+5n$, so $C_5(3)=19$. The subscript labels the price list. The number in parentheses gives the size of the order.
    ])[A supplier charges CHF 4 for delivery and CHF $p$ per box. Write $C_p(n)=4+p n$ for the cost of ordering $n$ boxes. Compare orders of three boxes at unit prices of CHF 2 and CHF 5.]
  ]

  #block(breakable: false)[
    #activity([1.7])[A tank starts with $a$ litres and gains 3 litres each minute. Write $V_a(t)$, find $V_4(2)$ and $V_7(2)$, then find the starting volume for which $V_a(2)=20$.]
  ]

  #h2[Domain, codomain and range]

  A boat club prints four prices on its tickets, CHF 6, 12, 18 and 24. On a windy afternoon the club limits every trip to one hour. Which prices can the clerk actually use?

  #block(breakable: false)[
    #definition("Three sets associated with a function")[
      We write $f: D arrow.r Y$ to say that $f$ assigns to each member of $D$ one member of $Y$.
      - The *domain* $D$ consists of all admissible inputs.
      - The *codomain* $Y$ is the specified set into which the function sends its inputs.
      - The *range* $f(D)$ is the set of outputs actually attained as the input runs through $D$.
    ]
  ]

  #block(breakable: false)[
    #example("1.7", title: "A shorter afternoon", solution: [
      Let $t$ be the duration in minutes, allowing fractions of a minute. The domain is $0<t<=60$. We keep the printed codomain ${6,12,18,24}$. The first 30 minutes cost CHF 6 and any longer permitted hire costs CHF 12. Both prices occur, for instance at 10 and 40 minutes. The range is therefore ${6,12}$.
    ])[Give the three sets for the afternoon tariff. Each hire lasts a positive amount of time.]
  ]

  The range always lies inside the codomain. They can be equal. You can read the range from a complete mapping diagram by looking for arrowheads. To read the codomain you must include even the listed targets with no arrows arriving.

  #block(breakable: false)[
    #activity([1.8])[Let $q(x)=x^2$ with domain ${-2,-1,0,1,2}$ and codomain ${0,1,2,3,4,5}$. Draw every arrow, give the range and name the unused targets. Could we use ${0,1,2,3}$ as codomain?]
  ]

  #h3[Which real inputs can a formula accept?]

  When we work with real numbers and only a formula is given, we usually start with the largest set of real inputs for which the calculation gives a real value. This is the *natural real domain*. Inspect each operation before simplifying. Two familiar operations deserve particular attention.

  #block(breakable: false)[
    #example("1.8", title: "A missing input", solution: [
      Division by zero is undefined. Here $x-3=0$ precisely when $x=3$. For all other real inputs we can write
      $ (x^2-9)/(x-3)=((x-3)(x+3))/(x-3)=x+3. $
      The original rule still excludes 3. The formula $x+3$ on all of $RR$ would fill the gap with the value 6.
    ])[Find the natural real domain of $r(x)=(x^2-9)/(x-3)$. Does cancellation allow you to calculate $r(3)$?]
  ]

  #block(breakable: false)[
    #activity([1.9])[Find the natural domain of $p(t)=5/(2t+1)$. Check your exclusion in the original expression. Is zero an admissible input?]
  ]

  #block(breakable: false)[
    #example("1.9", title: "Can the endpoint stay?", solution: [
      The real square root requires $8-2x>=0$. Subtracting 8 and dividing by $-2$ reverses the inequality, giving $x<=4$. At $x=4$ the root equals zero. That is a valid value for $u$, but it would put zero in the denominator of $v$. Hence $u$ accepts $x<=4$ and $v$ accepts $x<4$.
    ])[Compare the natural real domains of $u(x)=sqrt(8-2x)$ and $v(x)=1/sqrt(8-2x)$.]
  ]

  #block(breakable: false)[
    #activity([1.10])[Find the domain of $w(x)=sqrt(x+2)/(x-1)$. Test $-2$, 0 and 1 individually. Sketch the allowed values on a number line.]
  ]

  #h3[Choosing a smaller domain]

  A formula may accept a number that makes little sense in the situation it describes. Even when a number makes sense, we may choose to study only a restricted set of inputs. The choice can change the range.

  #block(breakable: false)[
    #example("1.10", title: "How large can a square be?", solution: [
      The expression $s^2$ accepts every real number. A square cut from this sheet must have $0<s<=5$ in centimetres. Its area therefore satisfies $0<A<=25$ in square centimetres. To check that every such area occurs, choose $s=sqrt(A)$. This gives a positive length at most 5 and produces exactly the requested area.
    ])[A square is cut with its sides parallel to the edges of a sheet measuring 5 cm by 8 cm. Compare the natural domain of $A(s)=s^2$ with the practical domain and find the practical range. Ignore the width of the cut.]
  ]

  #block(breakable: false)[
    #activity([1.11])[Now allow only whole centimetres for the side of the square. List the new domain and range. Can you make a square of area 12 square centimetres under each of the two cutting rules?]
  ]

  #h2[Representations of functions]

  A small ferry takes at most four bicycles. A group pays CHF 2 for a reservation plus CHF 3 per bicycle. A reservation for passengers travelling without bicycles still costs CHF 2. We can describe this one arrangement in five ways.

  #block(breakable: false)[
    *Words* explain what the two charges buy. A *formula* gives a short way to calculate the price in francs,
    $ P(n)=2+3n, quad n in {0,1,2,3,4}. $
    A *table* lets a passenger look up any permitted booking.
    #align(center)[#data-table(columns: 6,
      [Bicycles $n$], [0], [1], [2], [3], [4],
      [Price $P(n)$ (CHF)], [2], [5], [8], [11], [14],
    )]
    A *mapping diagram* makes each assignment visible. Here we can write the arrows side by side.
    $ 0 arrow.r 2 quad 1 arrow.r 5 quad 2 arrow.r 8 quad 3 arrow.r 11 quad 4 arrow.r 14 $
  ]

  A *graph* shows each input and its output as a point. Start at the input along the bottom, move upwards to the dot and read across to the price. Try doing this for three bicycles before you check the table.

  #block(breakable: false)[
    #align(center)[#box(width: 104mm, height: 62mm)[
      #place(top+left, dx: 2mm)[*Price (CHF)*]
      #for i in range(5) {
        let y = (47 - 9*i) * 1mm
        let x = (16 + 18*i) * 1mm
        place(top+left, line(start: (16mm,y), end: (94mm,y), stroke: 0.45pt + luma(200)))
        place(top+left, dx: 5mm, dy: y - 2mm, box(width: 8mm, align(right, str(2+3*i))))
        place(top+left, dx: x - 2mm, dy: 55mm, box(width: 4mm, align(center, str(i))))
        place(top+left, line(start: (x,53mm), end: (x,54mm), stroke: 0.7pt))
      }
      #place(top+left, line(start: (16mm,7mm), end: (16mm,53mm), stroke: 0.7pt))
      #place(top+left, line(start: (16mm,53mm), end: (94mm,53mm), stroke: 0.7pt))
      #for i in range(5) {
        place(top+left, dx: (14.7 + 18*i)*1mm, dy: (45.7 - 9*i)*1mm, circle(radius: 1.3mm, fill: rgb("#2D6A4F")))
      }
    ]]
    #align(center)[*Number of bicycles*]
  ]

  #block(breakable: false)[
    #example("1.11", title: "A tempting extra point", solution: [
      The point would be halfway between 2 and 3 bicycles, at CHF 9.50. The arithmetic $2+3(2.5)=9.5$ works, but the ferry takes whole bicycles. Joining the dots would suggest that the group could book half a bicycle. We leave the five points separate.
    ])[What would a point halfway between the bookings for two and three bicycles mean? Should we join the dots?]
  ]

  #block(breakable: false)[
    #activity([1.12])[Change the reservation fee to CHF 5 and keep the other conditions. Write a rule, make the full table and sketch the new points on a copy of the graph. How has each point moved?]
  ]

  #h3[How much does a table tell you?]

  The ferry table covers its entire domain. A table of temperatures recorded once an hour leaves out all the intervening times. The distinction matters whenever you try to infer a rule from a pattern.

  #block(breakable: false)[
    #example("1.12", title: "Two rules through the same points", solution: [
      At both 0 and 1 the extra term $x(x-1)$ vanishes. Both rules give 2 and 5 respectively. At 2 the first gives 8 and the second gives $8+2(1)=10$. The two entries alone cannot decide which rule the machine uses. If the domain consisted of just 0 and 1, the two rules would agree everywhere on it.
    ])[A machine accepts every real number. Its display gives 2 for 0 and 5 for 1. Could its rule be $f(x)=2+3x$? Could it be $g(x)=2+3x+x(x-1)$? Predict each display for 2.]
  ]

  #block(breakable: false)[
    #activity([1.13])[A sensor reads 18 degrees at noon and 22 degrees at 2 pm. Sketch two plausible temperature graphs that fit the readings but give different temperatures at 1 pm. What extra assumption would give 20 degrees at 1 pm?]
  ]

  #h2(numbered: false)[Summary of Section 1]

  Imagine handing someone your function. Could they tell which inputs they may use, where the outputs belong and how to find the unique answer for each input? If so, you have described an assignment they can use.

  - Check every input for a missing answer or competing answers. Different inputs may share a value.
  - In $f(a)$, $f$ names the function and $a$ supplies the argument. A parameter selects a member of a family.
  - The domain lists the allowed inputs. The codomain specifies the target set. The range contains precisely the targets reached.
  - Check denominators, even roots and the practical meaning of the input. Test boundary values separately.
  - Words give context, tables give values, formulas support calculation, arrows show assignments and graphs reveal patterns. A partial table can fit several rules.

  Return to the two rowers. Their equal bills are entirely consistent with a function from duration to charge. To recover a unique duration from a bill, the clerk would need more information.

  #h2(numbered: false)[Exercises for Section 1]

  #block(breakable: false)[
    #prompt([1.1])[A boat costs CHF 6 per half-hour started, for up to two hours. Allow any positive real duration in minutes up to the limit.
      + Make a table of the four charges and the interval of times for each.
      + Which times give CHF 18? Can CHF 15 occur?
      + A clerk knows only that a hire cost CHF 12. Explain what can be inferred about its duration.]
  ]

  #block(breakable: false)[
    #prompt([1.2])[On inputs ${-1,0,1}$ consider the relation $y^2=x^2$ with real outputs.
      + Draw all arrows. Does it define a function?
      + Repeat with the additional requirement $y>=0$. Give the range.
      + Reverse the arrows in your second diagram. Does the result define a function on that range?]
  ]

  #block(breakable: false)[
    #prompt([1.3])[Let $F_k(x)=k x^2-2x$ for real $x$.
      + Find $F_3(-2)$ and $F_3(0)$.
      + Expand $F_3(t+1)$ and compare it with $F_3(t)+1$.
      + Find $k$ if $F_k(-2)=24$.]
  ]

  #block(breakable: false)[
    #prompt([1.4])[Find the natural real domain of each rule. Explain what happens at every excluded boundary or gap.
      + $a(x)=sqrt(5-2x)$
      + $b(x)=1/sqrt(5-2x)$
      + $c(x)=sqrt(5-2x)/(x+1)$
      + $d(x)=(x^2-1)/(x+1)$]
  ]

  #block(breakable: false)[
    #prompt([1.5])[A rectangle has perimeter 20 cm. Its width is $w$ cm.
      + Express its length and area in terms of $w$. Give the practical domain for positive side lengths.
      + Restrict both lengths to whole centimetres. Make a complete area table and give the range.
      + With this restriction, is width a function of area? Explain using a pair of rectangles.]
  ]

  #block(breakable: false)[
    #prompt([1.6])[A ticket machine accepts 0, 1, 2 or 3 extra bags. You observe charges of CHF 4, 7 and 10 for 0, 1 and 2 bags respectively.
      + Give two different complete functions consistent with these observations. Draw their graphs on the same axes.
      + What additional information would justify predicting CHF 13 for three bags?
      + Give a single codomain suitable for both of your functions and compare their ranges.]
  ]
]
