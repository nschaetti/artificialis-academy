#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Percentages and Relative Change]

  The walking club has twenty places left on its next outing. Is that a lot? If the coach seats twenty-five people, it is nearly empty. If the club has booked two hundred places on a train, it has already filled most of them.

  A count tells the organiser how many more bookings to accept. A fraction tells her how much of the available space is still free. In this section we shall express such comparisons on a common scale, then see what happens when the quantity we use as our reference changes.

  #h2[Understanding percentages]

  At the end of Section 4 we made a drink from one part concentrate and four parts water. Picture a jug marked in five equal divisions. The concentrate fills one division. If we split each division into twenty smaller ones, the same concentrate now fills twenty of the hundred divisions.

  #block(breakable: false)[
    #definition("Percentage")[The words *per cent* mean *per hundred*. The symbol $%$ records that division by one hundred. Thus $p% = p/100$. The reference quantity is the amount represented by $100%$.]
  ]

  #diagram(image("../../figures/drink-hundredths.svg", width: 100%, alt: "The whole grid represents the drink. The two dark rows contain twenty of its hundred equal parts."), [The whole grid represents the drink. The two dark rows contain twenty of its hundred equal parts.])

  #block(breakable: false)[
    #example("5.1", title: "One drink, three descriptions", solution: [
      The concentrate occupies $1/5=20/100=0.20=20%$ of the drink. The other four fifths give $4/5=80/100=80%$. The two percentages add to $100%$ because they describe all the contents of the same jug.
    ])[
      Write the fraction of concentrate as a decimal and as a percentage. What percentage of the drink is water?
    ]
  ]

  #block(breakable: false)[
    #activity([5.1])[
      A different drink contains one part juice to three parts water. Sketch a hundred-square grid and mark the juice. Explain why the answer is not one third.
    ]
  ]

  A percentage need not be a whole number. A hundred-square grid is a convenient picture, but there is nothing to stop us dividing a cell into smaller pieces.

  #block(breakable: false)[
    #example("5.2", title: "A fraction of a hundredth", solution: [
      Since $1/8=0.125=12.5/100$, one eighth is $12.5%$. In the other direction, $0.5%=0.5/100=5/1000=1/200$. Half of one per cent is only half a cell on the grid.
    ])[
      Write $1/8$ as a percentage. Then write $0.5%$ as a fraction in lowest terms.
    ]
  ]

  #block(breakable: false)[
    #activity([5.2])[
      Write $3/8$ as a percentage, $0.06$ as a percentage and $0.06%$ as a decimal. How do the last two quantities compare?
    ]
  ]

  #block(breakable: false)[
    #example("5.3", title: "Twenty empty places", solution: [
      For the coach $20/25=80/100$, so $80%$ of places are free. For the train $20/200=10/100$, so only $10%$ are free. Both statements refer to twenty places. The reference quantities are different.
    ])[
      Express the empty places in the opening question as percentages of the two capacities.
    ]
  ]

  #block(breakable: false)[
    #activity([5.3])[
      A small hall has $15$ empty seats out of $60$. A larger hall has $24$ empty seats out of $120$. Which has more empty seats? Which has a greater fraction empty?
    ]
  ]

  If we count a subset of a group, its size cannot exceed the whole group. When we compare an achievement with a target, however, we may go beyond the target.

  #block(breakable: false)[
    #example("5.4", title: "Beyond the target", solution: [
      The target represents $100%$. The ratio of the collection to the target is $100/80=1.25=125%$. The extra twenty books represent $20/80=25%$ of the target. Reaching $125%$ of a target means exceeding it by $25%$.
    ])[
      The club aimed to collect $80$ books and received $100$. What percentage of the target did it reach?
    ]
  ]

  #block(breakable: false)[
    #activity([5.4])[
      A team walks $18$ km against a plan of $12$ km. Give its distance as a percentage of the plan and state by what percentage it exceeded the plan.
    ]
  ]

  #h2[Calculating percentages]

  A club notice says that $30%$ of its $240$ members are attending a walk. We could ask how many people are going, what fraction of the club they represent, or how large the club must be if we know the first two answers. All three questions belong to one proportion.

  #block(breakable: false)[
    #definition("Percentage relationship")[Let $B$ be a positive reference amount, $A$ the amount being compared with it and $p$ the number written before the percentage sign. Then
    $ A/B=p/100. $
    The two amounts must be measured in the same unit.]
  ]

  #block(breakable: false)[
    #example("5.5", title: "Finding the amount", solution: [
      One tenth of $240$ is $24$, so three tenths give $72$. Alternatively, multiply both sides of $A/240=30/100$ by $240$ to get $A=240 times 0.30=72$.
    ])[
      How many of the $240$ members will attend? Give two ways of calculating the answer.
    ]
  ]

  #block(breakable: false)[
    #activity([5.5])[
      Find $15%$ of $360$ by splitting the percentage into two familiar parts. Check using a decimal multiplier.
    ]
  ]

  #block(breakable: false)[
    #example("5.6", title: "Finding the percentage", solution: [
      For the first question use $72$ as the base. The result is $18/72=0.25=25%$. For the second use $240$. Now $18/240=0.075=7.5%$. The phrase “of those attending” determines the first denominator.
    ])[
      Of those attending, $18$ have never walked with the club before. What percentage of the walkers are new? What percentage of the entire club do these same people represent?
    ]
  ]

  #block(breakable: false)[
    #activity([5.6])[
      A walker covers $750$ m of a $2.5$ km route. What percentage of the route is complete? Explain why dividing $750$ by $2.5$ directly would mislead.
    ]
  ]

  To work backwards, label the known amount with its own percentage before filling in the value at one hundred. The marks on the two lines below correspond to equal fractions of the same group.

  #diagram(image("../../figures/members-double-scale.svg", width: 100%, alt: "The top line shows percentages. The lower line counts members. Three equal steps account for seventy-two people."), [The top line shows percentages. The lower line counts members. Three equal steps account for seventy-two people.])

  #block(breakable: false)[
    #example("5.7", title: "Recovering the reference amount", solution: [
      Three steps of $10%$ represent $72$ members. One step represents $24$ and ten steps represent $240$. In one calculation, $0.30 times B=72$ gives $B=72 div 0.30=240$.
    ])[
      A report gives only the attendance of $72$ and the attendance rate of $30%$. Recover the total membership.
    ]
  ]

  #block(breakable: false)[
    #activity([5.7])[
      A survey has $84$ replies from $35%$ of the people invited. How many invitations were sent? Check by calculating $35%$ of your answer.
    ]
  ]

  #block(breakable: false)[
    #example("5.8", title: "Working from one share to another", solution: [
      Four equal steps represent $6$ km. Each $10%$ step is $1.5$ km. Seven steps give $10.5$ km. Equivalently the required distance is $6 times 70/40$. We can go directly from one share to another because both refer to the same route.
    ])[
      A route marker says that $40%$ of the walk covers $6$ km. How far from the start is the $70%$ marker?
    ]
  ]

  #block(breakable: false)[
    #activity([5.8])[
      On a different walk, $12%$ of the distance is $900$ m. How long is the final $28%$? Find a small percentage step common to both numbers.
    ]
  ]

  #h2[Percentage increase and decrease]

  One walking group grows from twenty to thirty members. Another grows from two hundred to two hundred and ten. Each group needs ten additional places at its annual dinner. Would you describe both groups as growing equally quickly over the year?

  #block(breakable: false)[
    #definition("Absolute and relative change")[For a positive initial value $B$ and final value $F$, the absolute change in the original units is $F-B$. The relative change is $(F-B)/B$. Here “absolute” means expressed in the original units. We retain the sign to show direction.]
  ]

  #block(breakable: false)[
    #example("5.9", title: "The same gain in two groups", solution: [
      The first group gains $30-20=10$ members, a relative increase of $10/20=50%$. The second also gains ten members, but $10/200=5%$. Relative to its starting size, the first group grew ten times as fast over the year.
    ])[
      Compare the two increases in membership.
    ]
  ]

  #block(breakable: false)[
    #activity([5.9])[
      Bookings fall from $160$ to $136$. Give the signed change in bookings, the signed relative change and the percentage decrease as a positive number.
    ]
  ]

  To increase a quantity by a fraction of itself, keep the original and add the new part. The distributive law allows us to combine the two operations.

  #block(breakable: false)[
    #definition("Growth and reduction factors")[Write the rate as a non-negative decimal $r$. An increase gives $B+r B=(1+r)B$. A decrease gives $B-r B=(1-r)B$. The multiplier is called the growth or reduction factor. For a non-negative quantity a reduction cannot exceed $100%$.]
  ]

  #block(breakable: false)[
    #example("5.10", title: "Of, up by and down by", solution: [
      The part is $0.15 times 80=12$ km. The increased distance is $1.15 times 80=92$ km. The reduced distance is $0.85 times 80=68$ km. Each result answers a different question.
    ])[
      Starting with $80$ km, compare $15%$ of the distance, an increase by $15%$ and a decrease by $15%$.
    ]
  ]

  #block(breakable: false)[
    #activity([5.10])[
      A trail is shortened by $12.5%$ to $21$ km. What fraction of its length remains? Recover the original distance.
    ]
  ]

  When two changes follow one another, pause between them and label the new reference amount. The next percentage acts on whatever is there at that stage.

  #diagram(image("../../figures/successive-percentages.svg", width: 100%, alt: "The dashed line marks the starting value. The rise adds twenty units and the fall removes twenty-four."), [The dashed line marks the starting value. The rise adds twenty units and the fall removes twenty-four.])

  #block(breakable: false)[
    #example("5.11", title: "Does an equal fall undo a rise?", solution: [
      The rise gives CHF 120. The fall takes $20%$ of CHF 120, or CHF 24, leaving CHF 96. The combined factor is $1.20 times 0.80=0.96$. Every positive starting price therefore falls by $4%$ overall, before any rounding.
    ])[
      A price of CHF 100 rises by $20%$ and then falls by $20%$. Find the overall change. Would a different starting price alter the overall percentage?
    ]
  ]

  #block(breakable: false)[
    #activity([5.11])[
      Start at CHF 250 and reverse the order of the two changes. Find the intermediate price, the final price and the overall percentage change. Why does reversing the order preserve the final price?
    ]
  ]

  #block(breakable: false)[
    #example("5.12", title: "Undoing a fall", solution: [
      The fall is $20/80=25%$. To restore the missing twenty units from a base of sixty requires $20/60=1/3$, or $33 thin 1/3 %$. The restoring factor is $80/60=4/3$, the reciprocal of $3/4$.
    ])[
      A reservoir falls from $80$ to $60$ units of water. What percentage rise would restore the original amount?
    ]
  ]

  #block(breakable: false)[
    #activity([5.12])[
      A quantity grows by $25%$. Find the percentage decrease that cancels this growth. Then explain why no finite percentage increase can undo a fall of $100%$.
    ]
  ]

  There is a related limit to the relative-change formula. A new club that goes from zero members to ten has gained ten members. Its percentage growth from zero is undefined because the required division would have a zero denominator.

  #block(breakable: false)[
    #example("5.13", title: "When the base is zero", solution: [
      The increase is two cancellations. The proposed relative change would be $2/0$, which is undefined. Report both counts. If the numbers of scheduled walks are known, cancellation rates may also be useful.
    ])[
      Last week no walks were cancelled. This week two were cancelled. Can we call that a $200%$ increase?
    ]
  ]

  #block(breakable: false)[
    #activity([5.13])[
      Last week none of twenty walks was cancelled. This week two of twenty were cancelled. Find the fraction cancelled each week. Does this make the relative increase in the number cancelled computable?
    ]
  ]

  #h2[Percentage points and relative percentages]

  In spring, $40%$ of the club’s members travelled to walks by train. In autumn the figure was $50%$. One report says that the share rose by ten points. A second says that it grew by a quarter. To decide whether the reports agree, draw the two shares on the same scale.

  #diagram(image("../../figures/percentage-points.svg", width: 100%, alt: "One extra block spans ten percentage points. It is one quarter as wide as the original four shaded blocks."), [One extra block spans ten percentage points. It is one quarter as wide as the original four shaded blocks.])

  #block(breakable: false)[
    #definition("Percentage point")[One percentage point is one step of size $1%$ on a percentage scale. A move from $p%$ to $q%$ is a change of $q-p$ percentage points. To find the relative change in the share, divide this difference by the original number of points $p$, provided $p>0$.]
  ]

  #block(breakable: false)[
    #example("5.14", title: "Two reports of the same change", solution: [
      The gap is $50-40=10$ percentage points. Relative to the initial share, it is $10/40=0.25=25%$. Both reports are correct. A relative increase of $10%$ would multiply $40%$ by $1.10$, giving $44%$.
    ])[
      Check both reports about train travel. What would a relative increase of only $10%$ have produced?
    ]
  ]

  #block(breakable: false)[
    #activity([5.14])[
      A survey response rate drops from $80%$ to $60%$. Give the fall in points and as a percentage of the original rate. What relative rise would take it back to $80%$?
    ]
  ]

  There are two different denominators in a report about a changing share. First we count the people in each group to obtain its share. Then we use the earlier share as the reference for relative change. If the group sizes differ, the counts and the shares can even move in opposite directions.

  #block(breakable: false)[
    #example("5.15", title: "More passengers or a larger share?", solution: [
      The spring count was $0.40 times 200=80$. The autumn count was $0.50 times 140=70$. The share went up while the count fell by ten, a relative fall of $10/80=12.5%$. The figures alone do not tell us which individuals changed their travel habits.
    ])[
      In spring the club had $200$ members. In autumn it had $140$. How many used the train in each season?
    ]
  ]

  #block(breakable: false)[
    #activity([5.15])[
      In one year $30$ of $150$ members cycle. The next year $36$ of $240$ cycle. Compare both counts and both shares.
    ]
  ]

  #block(breakable: false)[
    #example("5.16", title: "Reading a headline", solution: [
      The share rose by one percentage point, which is a relative increase of $100%$. We can say that the *share* doubled. To know whether the number doubled we need both totals. We should also check that “late” was defined the same way in both periods.
    ])[
      A headline says “Late arrivals double”. The share of late arrivals rose from $1%$ to $2%$. What can you report with confidence?
    ]
  ]

  #block(breakable: false)[
    #activity([5.16])[
      A report says “Complaints fall by half”. You learn that the rate fell from four complaints per thousand bookings to two per thousand. Rewrite the claim precisely. What if bookings rose from $1000$ to $3000$?
    ]
  ]

  #h2[Applications of percentages]

  A shop label, a bill and a population table can all contain the same percentage. Before choosing a multiplier, complete the sentence “This percentage is taken of …”. The prices and rates below are invented for practice.

  #block(breakable: false)[
    #example("5.17", title: "A discount in reverse", solution: [
      The sale price represents $80%$ of the original, so the original was CHF $96 div 0.80=120$. Adding $20%$ of CHF 96 would give CHF 115.20. The actual discount was CHF 24, calculated on CHF 120.
    ])[
      A jacket sells for CHF 96 after a $20%$ discount. A customer adds $20%$ to the sale price to estimate the original. Check the method.
    ]
  ]

  #block(breakable: false)[
    #activity([5.17])[
      A shop offers $30%$ off an item marked CHF 180, followed by an additional $10%$ off the reduced price. Find the final price and the single equivalent discount.
    ]
  ]

  #block(breakable: false)[
    #example("5.18", title: "Tax included", solution: [
      The receipt represents $108%$ of the price before tax. Divide by $1.08$ to get CHF 150. The tax is CHF $162-150=12$. Check that $0.08 times 150=12$. Taking eight per cent of the receipt would use the wrong base.
    ])[
      A fictional sales tax is $8%$ of the price before tax. A receipt shows CHF 162 including tax. How much of this amount is tax?
    ]
  ]

  #block(breakable: false)[
    #activity([5.18])[
      A service costs CHF 250 before the same tax. Find the amount paid. What fraction of the total payment is tax? Give the fraction in lowest terms.
    ]
  ]

  Imagine setting aside CHF 500 for three years. At the end of each year a payment is calculated at $4%$. The crucial detail is whether the next payment is based on the original CHF 500 or on the growing balance.

  #block(breakable: false)[
    #definition("Simple interest")[The initial amount is called the principal. With simple interest, each period earns the same fraction $r$ of the original principal $P$. Over $n$ equal periods the interest is $n times r times P$, so the total including interest is $P(1+n r)$.]
  ]

  #block(breakable: false)[
    #example("5.19", title: "A fixed yearly payment", solution: [
      Each year earns CHF $0.04 times 500=20$. Over three years this gives CHF 60 in interest and CHF 560 in total. The factor over the three years is $1+3 times 0.04=1.12$.
    ])[
      Find the total after three years at $4%$ simple interest on CHF 500. Assume no fees or other transactions.
    ]
  ]

  #block(breakable: false)[
    #activity([5.19])[
      A principal of CHF 800 earns CHF 72 in simple interest over three years. Find the annual percentage rate.
    ]
  ]

  #block(breakable: false)[
    #definition("Compound growth")[When a fixed rate $r$ is applied to the updated amount each period, every step multiplies the current value by $1+r$. Interest that is added to the balance and itself earns interest is called compound interest.]
  ]

  #data-table(columns: (1fr, 1.5fr, 1.7fr),
    table.header([Year], [Simple (CHF)], [Compound (CHF)]),
    [$0$], [$500$], [$500$],
    [$1$], [$520$], [$520$],
    [$2$], [$540$], [$540.80$],
    [$3$], [$560$], [$562.432$],
  )

  #block(breakable: false)[
    #example("5.20", title: "When does the difference appear?", solution: [
      In year two the extra CHF 20 earned in year one earns $0.04 times 20=0.80$ francs of its own. In year three multiply CHF 540.80 by $1.04$ to obtain CHF 562.432. Rounded to the nearest hundredth, the balance is CHF 562.43.
    ])[
      Explain the extra CHF 0.80 after two years. Calculate the compound balance after three years to the nearest hundredth of a franc, rounding only at the end.
    ]
  ]

  #block(breakable: false)[
    #activity([5.20])[
      A collection of $400$ digital photographs grows by $10%$ each month for two months. Compare the final count with adding forty photographs every month.
    ]
  ]

  #block(breakable: false)[
    #example("5.21", title: "Comparing populations", solution: [
      Town A grows by $200/2000=10%$ and B by $400/8000=5%$. A grows faster in relative terms, although B adds more residents. Together they gain $600$ on a base of $10 000$, giving $6%$. Averaging the two rates equally would give the smaller town too much weight.
    ])[
      Town A grows from $2000$ to $2200$ residents. Town B grows from $8000$ to $8400$. Which grows faster in relative terms? Find the percentage increase for the two towns together.
    ]
  ]

  #block(breakable: false)[
    #activity([5.21])[
      A village of $1000$ loses $10%$ of its residents while a town of $4000$ gains $10%$. Find the combined change in people and as a percentage. Explain why the two changes do not cancel.
    ]
  ]

  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    Write down what represents $100%$ before you calculate. If a second change follows the first, write down the reference amount again. Much of the reasoning lies in deciding whether it has changed.
  ]

  - A percentage is a fraction with denominator one hundred. A comparison can exceed $100%$ when the reference is a target or an earlier value.
  - To find a part, multiply the base by the decimal rate. To recover the base, divide the part by its non-zero rate.
  - For a positive starting value, divide the signed change by that starting value to obtain the relative change. Growth from zero has no defined percentage.
  - Combine successive changes by multiplying their factors. Undo a change by dividing by its non-zero factor.
  - Subtract percentages to obtain a difference in percentage points. For a relative change in a share, use the original share as the base.
  - When groups differ in size, combine counts and reference amounts before calculating an overall percentage.

  The three-year compound calculation used $500 times 1.04 times 1.04 times 1.04$. In Section 6 we shall write the repeated factor as a power and explore how powers describe growth and scale.

  #pagebreak(weak: true)
  #h2(numbered: false)[Exercises for Section 5]

  #prompt([5.1])[
    + Express $7/20$, $0.008$ and $1.35$ as percentages.
    + Write $2.5%$ as a decimal and as a fraction in lowest terms.
    + A collection reaches $140%$ of a target of $250$ items. How many items were collected and how many were above target?
  ]

  #prompt([5.2])[
    + A box contains $48$ green counters, which are $30%$ of all the counters. Find the total.
    + Blue counters account for $45%$ of the same box. Find their number without using the total from the first part.
    + The rest are red. What percentage of the non-green counters are red? Give an exact answer.
  ]

  #prompt([5.3])[
    + A price rises from CHF 80 to CHF 92. Calculate the absolute and relative changes.
    + It then falls by $15%$. Find the final price and the overall relative change from CHF 80.
    + What factor, applied to CHF 92, would restore CHF 80 exactly?
  ]

  #prompt([5.4])[
    + A library survey finds that $60$ out of $300$ respondents used audiobooks in spring and $75$ out of $250$ in autumn. Calculate both shares.
    + Express the change in share in percentage points and as a relative percentage.
    + An article says “Audiobook users up by half”. Compare the change in respondent counts with the change in shares. Write a more precise headline.
  ]

  #prompt([5.5])[
    + An item marked CHF 300 receives a $20%$ discount. A fictional $5%$ tax is then charged on the reduced price. Find the final bill.
    + A second item costs CHF 189 after the same discount and tax. Recover its marked price.
    + Compare two years of simple and compound interest on CHF 1000 at $5%$ per year. Explain the difference.
  ]
]
