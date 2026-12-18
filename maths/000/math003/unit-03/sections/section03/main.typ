#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))
#let rust=rgb("#a44922")
#let dice() = {
  let cells=()
  for i in range(7) {
    for j in range(7) {
      let val=if i==0 and j==0 {[R / B]} else if i*j==0 {str(i+j)} else if i+j in (7,8) {strong(str(i+j))} else {str(i+j)}
      cells.push(table.cell(fill:if i*j==0 {pale} else if i+j==7 {rgb("#9cd6b8")} else if i+j==8 {rgb("#ffdfbc")} else {white},val))
    }
  }
  align(center,table(columns:(12mm,)*7,align:center+horizon,stroke:0.4pt+ink,inset:3pt,..cells))
}
// Reproduce the cumulative counts with Python 3 (standard library).
// import random
// rng = random.Random(3)
// totals = [rng.randint(1, 6) + rng.randint(1, 6) for _ in range(1000)]
// for n in (10, 20, 50, 100, 200, 500, 1000):
//     print(n, totals[:n].count(7), totals[:n].count(8))
#let frequencies()=align(center,block(width:116mm,height:53mm,{
  let y(p)=(43 - 100*p)*1mm
  let x(i)=(14+15*i)*1mm
  for j in range(5) {
    let p=j/10
    place(top+left,dx:0pt,dy:y(p)-2mm,text(size:9pt,str(p)))
    place(top+left,line(start:(10mm,y(p)),end:(110mm,y(p)),stroke:0.4pt+rgb("#bbcfc8")))
  }
  place(top+left,line(start:(10mm,y(1/6)),end:(110mm,y(1/6)),stroke:(paint:rust,thickness:1pt,dash:"dashed")))
  for (i,pair) in ((10,4),(20,7),(50,8),(100,16),(200,29),(500,71),(1000,157)).enumerate() {
    let (n,h)=pair
    place(top+left,dx:x(i)-1.15mm,dy:y(h/n)-1.15mm,circle(radius:1.15mm,fill:ink))
    place(top+left,dx:x(i)-6mm,dy:45mm,box(width:12mm,align(center,text(size:9pt,str(n)))))
  }
}))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Understanding Probability]

  After 200 games, the organiser checks the scores. A total of 7 has appeared 29 times and a total of 8 has appeared 30 times. Have we been recommending the wrong number since the start of this unit?

  These figures come from a simulation we will examine later. To interpret them, we need to separate three questions. What could happen? How likely is it under our assumptions? What actually happened in this run?

  #h2[Uncertainty and random experiments]

  #definition("Experiment, trial and outcome")[
    A random experiment is a procedure with specified possible results whose particular result is uncertain before it is observed. One performance of the procedure is a trial. The result recorded on that trial is its outcome.
  ]

  #block(breakable: false)[
    #example("3.1", title: "An unknown answer", solution: [
      Since $137=22 times 6+5$, every correct calculation gives 5. The input and rule determine the answer. Repeating the roll under the same stated conditions can give different faces. A model of the roll treats the observed face as uncertain even when the instructions are quite precise.
    ])[Compare finding the remainder when $137$ is divided by 6 with rolling a die and recording the upper face. Both answers may be unknown to you. What would happen if you repeated each procedure?]
  ]

  #block(breakable: false)[
    #activity([3.1])[A die is rolled under a cup. You lift the cup, cover it again without disturbing the die and look once more. How many rolls and how many observations have you made? What would you change to obtain a second trial of the rolling experiment?]
  ]

  #pagebreak(weak:true)
  #h3[Choosing a sample space]

  #definition("Sample space")[
    The sample space $Omega$ is the set of all possible outcomes at the level of detail specified by the experiment. Each trial gives exactly one member of $Omega$.
  ]

  #block(breakable: false)[
    #example("3.2", title: "Three records of one roll", solution: [
      For the pair, take $Omega_1=\{1,2,3,4,5,6\} times \{1,2,3,4,5,6\}$. For the total, take $Omega_2=\{2,3,...,12\}$. For the question, take $Omega_3=\{"yes","no"\}$. The same roll gives $(2,5)$, then 7, then “yes”. These spaces have 36, 11 and 2 elements respectively.
    ])[Roll a red die and a blue die, each numbered 1 to 6. Give a sample space for the ordered pair, the total and the answer to “Was the total 7?” What is recorded in each case if red shows 2 and blue shows 5?]
  ]

  #block(breakable: false)[
    #activity([3.2])[A coin is tossed twice. Use H for heads and T for tails. Give the sample space when order is recorded and when only the number of heads is recorded. Could you recover the original record from a count of one?]
  ]

  #panel([What survives a change of record?])[
    A total of 7 is enough to settle a bet on 7. It cannot settle a bet on the red die showing 2. Choose a sample space that retains enough information to answer the question you intend to ask.
  ]

  #pagebreak(weak:true)
  #h2[Events]

  An organiser writes “even” on a ticket. When the die lands on 4, the ticket wins. The same ticket would also win on 2 or 6. A single condition can therefore describe several possible outcomes.

  #definition("Event")[
    An event $A$ is a subset of the sample space $Omega$. It occurs on a trial if the observed outcome $omega$ belongs to $A$. An elementary event contains one outcome. A compound event contains more than one.
  ]

  #block(breakable: false)[
    #example("3.3", title: "Reading tickets as sets", solution: [
      The first event is $\{4\}$ and the second is $\{2,4,6\}$. The third is $emptyset$, the impossible event. The fourth is $Omega$, the certain event. Since 4 belongs to the first, second and fourth sets, those three tickets win.
    ])[For one die with $Omega=\{1,2,3,4,5,6\}$, describe the tickets “exactly 4”, “even”, “above 6” and “at most 6”. Which win on a roll of 4?]
  ]

  #block(breakable: false)[
    #activity([3.3])[On two dice, classify “total 7” and “total 12” as elementary or compound when the ordered pair is recorded. Repeat when only the total is recorded.]
  ]

  Keep the distinction between $4$ and $\{4\}$ in mind. For the single die, 4 is an outcome. The set $\{4\}$ is an event that occurs precisely when the outcome equals 4.

  #pagebreak(weak:true)
  #h3[Combining conditions]

  Consider a single die. Let $A$ mean “even” and $B$ mean “greater than three”. We can decide which outcomes satisfy a combined condition by examining one face at a time.

  #chart(7,[Face],[1],[2],[3],[4],[5],[6],
    [$A$],[No],[Yes],[No],[Yes],[No],[Yes],
    [$B$],[No],[No],[No],[Yes],[Yes],[Yes],
    [$A inter B$],[No],[No],[No],[Yes],[No],[Yes])

  #block(breakable: false)[
    #example("3.4", title: "Which tickets win?", solution: [
      The union $A union B=\{2,4,5,6\}$ accepts either condition, including both. The intersection $A inter B=\{4,6\}$ requires both conditions. The complement $A^c=Omega without A=\{1,3,5\}$ contains every outcome in the sample space that fails the evenness test.
    ])[List the outcomes for “even or greater than three”, “even and greater than three” and “not even”.]
  ]

  #block(breakable: false)[
    #activity([3.4])[Describe $(A inter B)^c$ and $A^c inter B^c$ in words and as sets. Find one outcome that distinguishes the two events.]
  ]

  A phrase such as “did not pass both tests” can be easy to misread. Checking a face that passes exactly one test often exposes the difference.

  #pagebreak(weak:true)
  #h3[Proof check in Lean 4 — Checking one outcome]

  #block(breakable: false)[
    #example("3.5", title: "Does 4 belong to the intersection?", solution: [
      The equality $4=2 times 2+0$ shows that division by 2 leaves remainder zero. Also $4>3$. Both tests hold, so 4 belongs to $A inter B$. We know 4 is an available face from the sample space. No assumption about how often it appears enters the argument.
    ])[Show directly that the outcome 4 satisfies “even and greater than three”. Which facts about a die do you need?]
  ]

  In Unit 2 we supplied the steps of a deduction. Here the two tests are calculations on specific natural numbers. Lean can carry them out and check a proof of their conjunction.

  #code-listing("3.1", title: "Checking one outcome", ```lean
  example : 4 % 2 = 0 ∧ 4 > 3 := by
    decide
  ```)

  #code-line("3.1", 1) states the claim. The symbol #raw("%") gives the remainder on division. The symbol #raw("∧") means “and”, so both sides have to hold.

  #code-line("3.1", 2) uses #raw("decide"). Lean has procedures for deciding these numerical comparisons and their conjunction. It evaluates the tests and checks the resulting proof.

  If we used 2 in place of 4, division by 2 would still leave remainder zero. The comparison $2>3$ would fail. A correct proof of the first part alone cannot establish the conjunction.

  #block(breakable: false)[
    #activity([3.5])[On paper, apply the two tests to 5 and to 6. Which of these outcomes belongs to the intersection? Explain why checking 4 and 6 alone would leave a gap in a claim that these are the only winning faces.]
  ]

  The code checks a claim about the number 4. It contains no information about how a die is rolled. We still need a model to say how likely a win is.

  #pagebreak(weak:true)
  #h2[Interpreting probability]

  #definition("Probability on a finite sample space")[
    A probability model assigns each outcome a non-negative weight, with all weights adding to 1. The probability $P(A)$ of an event $A$ is the sum of the weights of its outcomes. It lies between 0 and 1 inclusive.
  ]

  In this scale the impossible event has probability 0 and the certain event has probability 1. A probability of $0.25$ can also be written as $1/4$ or $25%$.

  #block(breakable: false)[
    #example("3.6", title: "From two winning faces to a probability", solution: [
      Fairness gives each face the same weight. Six equal weights must add to 1, so each is $1/6$. The two winning faces together receive $1/6+1/6=2/6=1/3$. Fairness entered when we made the weights equal.
    ])[What probability should we give the event $\{4,6\}$ on a fair six-sided die? Where does fairness enter?]
  ]

  For a finite non-empty sample space of equally likely outcomes, each weight is $1 slash |Omega|$. Adding one weight for each member of $A$ gives the *classical probability formula*
  $ P(A)=frac(|A|,|Omega|). $

  #block(breakable: false)[
    #activity([3.6])[One card is chosen uniformly from cards numbered 1 to 12. Find the probability that its number is even and greater than three. Why does the same verbal condition give a different probability here?]
  ]

  #pagebreak(weak:true)
  #h3[What does one third predict?]

  Imagine making repeated rolls under the same conditions, with each new roll unaffected by the preceding ones. The relative-frequency interpretation of $1/3$ is that in a long run we expect the proportion of wins to be near one third.

  #block(breakable: false)[
    #example("3.7", title: "A prediction for the club", solution: [
      The model gives $60 times 1/3=20$ as a reference count. A run with 21 winning rolls is perfectly possible. Even the first 21 rolls could all be winning faces. The budget gives a typical scale for planning, with no guarantee against running out.
    ])[A club pays a prize on 4 or 6. For 60 rolls of a fair die, a volunteer budgets for 20 prizes. Is that a sensible reference figure? Will 20 prizes certainly suffice?]
  ]

  #block(breakable: false)[
    #activity([3.7])[The first two rolls were 1 and 3. A player says the third roll must now win to maintain one win in three. Give a possible three-roll record that contradicts this and state the model probability of winning the next roll.]
  ]

  #panel([Two directions of reasoning])[
    Starting with a model of a fair die, we can predict a long-run proportion. Starting with records of an unfamiliar die, we can estimate a probability from the observed proportion. The second calculation depends on how the records were collected.
  ]

  #pagebreak(weak:true)
  #h2[Elementary probability calculations]

  Return to our two dice. Assume that every ordered red–blue pair has probability $1/36$. A row fixes the red value and a column fixes the blue value. The entry in a cell is the total.

  #dice()

  #block(breakable: false)[
    #example("3.8", title: "Which number should we choose?", solution: [
      The six cells containing 7 give $P("total 7")=6/36=1/6$. The five containing 8 give $P("total 8")=5/36$. Choosing 7 improves the probability by $1/36$, about 2.78 percentage points. A single extra cell accounts for the entire difference.
    ])[Calculate the chance of winning with 7 and with 8. By how much does the better choice improve the probability of a win?]
  ]

  #block(breakable: false)[
    #activity([3.8])[Find the probability of a total of 2 and of a total of 11. A friend gives both totals probability $1/11$ because there are eleven possible totals. Which assumption is hidden in that calculation?]
  ]

  We can work with totals alone if we transfer each cell's weight to its total. In this smaller sample space the eleven weights add to 1, with larger weights near the middle of the grid.

  #pagebreak(weak:true)
  #h3[When the weights differ]

  A game designer proposes a virtual die. It displays one of six faces with the following probabilities.

  #chart(7,[Face],[1],[2],[3],[4],[5],[6],
    [Weight],[0.10],[0.15],[0.10],[0.25],[0.10],[0.30])

  #block(breakable: false)[
    #example("3.9", title: "Same event, different model", solution: [
      All entries are non-negative and their sum is $0.10+0.15+0.10+0.25+0.10+0.30=1$. Faces 4 and 6 still qualify. Their weights give $0.25+0.30=0.55$. The arithmetic properties of 4 are unchanged. The chance of seeing 4 has changed.
    ])[Check that the table defines a probability model. Find the probability of an even number greater than three. Does our earlier check of the number 4 remain valid?]
  ]

  #block(breakable: false)[
    #activity([3.9])[Design a second model in which all six faces have positive probability, the probability of 4 or 6 is still 0.55, and 4 is more likely than 6. Is your answer unique?]
  ]

  #panel([A model you can picture])[
    Imagine twenty equally likely tickets. Print face 1 on two tickets, face 2 on three, face 3 on two, face 4 on five, face 5 on two and face 6 on six. Eleven of the twenty tickets win. Counting works here because we count equally likely tickets.
  ]

  #pagebreak(weak:true)
  #h2[Probability and relative frequency]

  Here are the first twenty totals in a computer simulation of our game. Each trial generated two fresh values from 1 to 6 using the uniform model. Read across the first row, then the second.

  #chart(10,[7],[7],[8],[10],[6],[6],[7],[7],[8],[9],
    [9],[10],[4],[8],[9],[7],[7],[7],[4],[4])

  #definition("Relative frequency")[
    If event $A$ occurs $h$ times in $n$ trials, its observed frequency is the count $h$. Its relative frequency is
    $ f_n(A)=h/n quad (n>0). $
    A running relative frequency uses all the observations from the first trial up to and including trial $n$.
  ]

  #block(breakable: false)[
    #example("3.10", title: "Following the score", solution: [
      In the first row there are four sevens, giving $4/10=0.40$. Three more appear in the second row, giving $7/20=0.35$ overall. This exceeds the model value $1/6 approx 0.167$. Both numbers are correct. One summarises these twenty trials and the other comes from the 36 equally likely pairs.
    ])[Compute the running relative frequency of 7 after ten and twenty trials. Compare the second value with the model probability.]
  ]

  #block(breakable: false)[
    #activity([3.10])[Find the relative frequency of 8 in the second block of ten and in the full twenty. A student obtains 0.10 and 0.15. Explain how both answers can describe the same record.]
  ]

  #pagebreak(weak:true)
  #h3[Watching the estimate change]

  The simulation continued to 1000 trials. Each row below includes all the trials in the preceding rows. The counts are cumulative, so adding down a column would count earlier observations several times.

  #chart(5,[Trials],[Sevens],[Eights],[$f_n(7)$],[$f_n(8)$],
    [10],[4],[2],[0.400],[0.200],
    [20],[7],[3],[0.350],[0.150],
    [50],[8],[7],[0.160],[0.140],
    [100],[16],[15],[0.160],[0.150],
    [200],[29],[30],[0.145],[0.150],
    [500],[71],[71],[0.142],[0.142],
    [1000],[157],[141],[0.157],[0.141])

  Here $f_n(7)$ is shorthand for the relative frequency of a total of 7. The dots below show this column. The dashed line marks $1/6$. The checkpoints are equally spaced on the page even though the numbers of intervening trials differ.

  #frequencies()
  #align(center)[#text(size:9pt)[Number of trials at each checkpoint]]

  #block(breakable: false)[
    #example("3.11", title: "Does the estimate always improve?", solution: [
      The distances are approximately 0.0067, 0.0247 and 0.0097. The estimate moves away from the target and then back towards it. At 100 trials it was closer than at 1000. A final value hides these fluctuations.
    ])[Compare the distances from $1/6$ after 100, 500 and 1000 rolls. What feature of the graph would be lost if we reported only the last value?]
  ]

  #block(breakable: false)[
    #activity([3.11])[Between trials 201 and 500 inclusive, which total appeared more often? Use the counts to explain why the two running frequencies agree at 500.]
  ]

  #pagebreak(weak:true)
  #h3[What can one more trial change?]

  Suppose the current count is $h$ after $n$ trials. A win changes the fraction to $(h+1)/(n+1)$. A loss changes it to $h/(n+1)$. As the record grows, one additional result has less influence.

  #block(breakable: false)[
    #example("3.12", title: "How far apart can the next estimates be?", solution: [
      After twenty trials the two possibilities are $8/21$ and $7/21$, a gap of $1/21$. After a thousand trials they are $158/1001$ and $157/1001$, a gap of $1/1001$. In general the gap is
    $ frac(h+1,n+1)-frac(h,n+1)=frac(1,n+1). $
    It depends only on the number of trials already recorded.
    ])[Compare the two possible running frequencies of 7 after trial 21. Repeat for trial 1001. Do we need to know the next result to find the gap?]
  ]

  #block(breakable: false)[
    #activity([3.12])[A club keeps a record only when at least one die shows 6. Would a very long record of this kind give a reliable estimate of the chance of a total of 7 among all rolls? Count the eligible cells in the grid and the sevens among them.]
  ]

  In repeated trials with fixed probabilities and no influence between trials, relative frequencies tend to settle near the model probabilities. A formal explanation of this behaviour comes later in probability theory. The shrinking gap above explains why one observation matters less. On its own it cannot tell us where a running frequency will settle.

  We can now answer the opening question. The 30 eights and 29 sevens describe the first 200 rolls. Under the stated model, 7 still gives the better chance on the next roll.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 3]

  *Specify the experiment.* Describe one trial and decide what will be recorded. A sample space lists all possible records. Recording a total can hide information about the individual dice.

  *Describe an event.* An event is a subset of the sample space. Membership determines whether it occurs. Union represents “or”, intersection represents “and” and complement represents “not”.

  *Assign probabilities.* In a finite model the outcome weights are non-negative and sum to 1. Add the weights of the outcomes belonging to an event. For equally likely outcomes this reduces to
  $ P(A)=frac(|A|,|Omega|). $

  *Read the data.* The relative frequency $h/n$ describes a particular record of $n$ trials. It may vary between runs and need not move closer to the model probability at every checkpoint. Check which trials were recorded before using the fraction as an estimate.

  #panel([Three statements about the same game])[
    *Membership.* The pair $(2,5)$ gives a total of 7. This follows by addition.

    *Model.* A total of 7 has probability $1/6$ when all 36 ordered pairs are equally likely.

    *Observation.* In the simulated record, 157 of the first 1000 totals were 7. Repeating the simulation with a different sequence of rolls could change this count.
  ]

  In Section 4 we will develop rules for calculating probabilities of combined events from information about simpler events.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 3]

  Explain the assumptions behind each probability. Where two dice are used, record red first and blue second. Each die has faces numbered 1 to 6.

  #block(breakable: false)[
    #prompt([3.1])[A student calculates $2^10$ twice, then tosses a coin twice. Explain why repeating the calculation and repeating the toss have different purposes.]
  ]

  #block(breakable: false)[
    #prompt([3.2])[A bag contains two red counters and one blue counter. Draw two without replacement. List the possible ordered colour records and the possible counts of red counters. Are the colour records equally likely if each remaining counter is equally likely at each draw?]
  ]

  #block(breakable: false)[
    #prompt([3.3])[For one die let $A$ mean “odd” and $B$ mean “at least 3”. List $A inter B$, $A union B$ and $B^c$. Which occur on a 2?]
  ]

  #block(breakable: false)[
    #prompt([3.4])[For two dice give an impossible event, a certain event and an elementary event in the ordered pair space. Could an elementary event contain two pairs?]
  ]

  #block(breakable: false)[
    #prompt([3.5])[A card is drawn uniformly from the integers 1 to 20. Find the probability that the number is a multiple of 3 and greater than 8. Explain why checking 12 alone cannot settle the probability.]
  ]

  #block(breakable: false)[
    #prompt([3.6])[Two dice give 36 equally likely pairs. Compare the probabilities of a total of 6 and a total of 10. List the pairs supporting each answer.]
  ]

  #pagebreak(weak:true)
  #h3(numbered:false)[Models and observations]

  #block(breakable: false)[
    #prompt([3.7])[Choose a team of three uniformly from five players. What is the probability that Ana belongs to it? Check by counting teams that omit her.]
  ]

  #block(breakable: false)[
    #prompt([3.8])[A spinner displays A, B, C and D with probabilities 0.15, 0.40, $x$ and 0.10 respectively. Find $x$ and the probability of a vowel. Would counting one vowel among four letters give the correct answer?]
  ]

  #block(breakable: false)[
    #prompt([3.9])[A designer proposes weights 0.6, 0.5 and $-0.1$ for three possible outcomes. Check the sum. Explain the fault and give a valid replacement keeping the first weight fixed.]
  ]

  #block(breakable: false)[
    #prompt([3.10])[A target is hit 9 times in the first 20 attempts and 15 times in the next 30. Find both block frequencies and the overall relative frequency. Why does a simple average of the two proportions fail?]
  ]

  #block(breakable: false)[
    #prompt([3.11])[In the simulation table, estimate the frequency of a total of 8 using only trials 501 to 1000. Compare this proportion with the model probability. Does the difference alone show that the simulation is faulty?]
  ]

  #block(breakable: false)[
    #prompt([3.12])[A player reports 48 wins in 100 games. The record includes only evenings on which the player won the first game. Explain the difficulty in estimating the chance of a win on an ordinary game. Suggest a better recording procedure.]
  ]

]
