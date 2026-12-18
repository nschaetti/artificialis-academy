#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))
#let rust=rgb("#a44922")
#let venn()=align(center,rect(width:110mm,height:49mm,inset:0pt,stroke:0.6pt+ink,{
  for (x,c) in ((19,ink),(43,rust)) {
    place(top+left,dx:x*1mm,dy:4mm,circle(radius:20mm,stroke:1pt+c,fill:c.transparentize(89%)))
  }
  for (x,y,t) in ((7,6,[$Omega$]),(34,11,[$A$]),(68,11,[$B$]),(32,24,[0.25]),(51,24,[0.30]),(70,24,[0.15]),(96,39,[0.30])) {
    place(top+left,dx:(x - 7)*1mm,dy:(y - 2.5)*1mm,box(width:14mm,align(center,t)))
  }
}))
#let drawtree(replace)=align(center,block(width:115mm,height:57mm,{
  let label(x,y,s,w:12)=place(top+left,dx:(x - w/2)*1mm,dy:(y - 3)*1mm,box(width:w*1mm,height:6mm,fill:white,align(center+horizon,s)))
  let branch(x,y,u,v,p)={
    place(left+top,line(start:(x*1mm,y*1mm),end:(u*1mm,v*1mm),stroke:0.8pt+ink))
    label((x+u)/2,(y+v)/2,text(size:10pt,p),w:10)
  }
  let nums=if replace {(3,2,3,2)} else {(2,2,3,1)}
  let d=if replace {5} else {4}
  for (i,s) in ("R","B").enumerate(){
    let y=14+29*i
    branch(11,28.5,46,y,if i==0 [3/5] else [2/5])
    for (j,t) in ("R","B").enumerate(){
      let z=y - 10+20*j
      let n=nums.at(2*i+j)
      branch(46,y,83,z,str(n)+"/"+str(d))
      label(83,z,strong(s+t))
      label(103,z,str((3 - i)*n)+"/"+str(5*d),w:17)
    }
    label(46,y,strong(s))
  }
  label(11,28.5,[Start])
}))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Probability Rules]

  At the games evening, you may draw twice from a bag containing three red counters and two blue counters. You win if you draw at least one red. The organiser lets you decide whether to put the first counter back before drawing again.

  Which rule would you choose? If you draw red first, the decision seems unimportant. If you draw blue first, look carefully at what remains in the bag. Keep your prediction until we draw the two probability trees at the end of this section.

  #h2[Fundamental probability properties]

  In Section 3 we found the probability of an event by adding the weights of its outcomes. We can use that description to check a proposed answer before doing any detailed calculations.

  #definition("Basic properties")[
    In a finite probability model, every event $A$ satisfies
    $ 0 <= P(A) <= 1, quad P(Omega)=1, quad P(emptyset)=0. $
    All outcome weights are non-negative. Adding every weight gives 1. Adding no weights gives 0.
  ]

  #block(breakable: false)[
    #example("4.1", title: "Checking a prize list", solution: [
      The three prizes are the complete set of outcomes, so their weights must sum to 1. Instead they sum to 1.10. If we retain the first two probabilities, the third must be $1-0.45-0.40=0.15$.
    ])[A game awards exactly one of three prizes. The proposed probabilities are 0.45, 0.40 and 0.25. Each lies between zero and one. Can the model work?]
  ]

  #block(breakable: false)[
    #activity([4.1])[Another designer proposes weights 0.65, 0.40 and $-0.05$. Which check does the proposal pass? Can you repair it by changing just one weight?]
  ]

  #pagebreak(weak:true)
  #h3[When one event includes another]

  A single draw is made uniformly from five counters labelled $R_1,R_2,R_3,B_1,B_2$. You could win a prize for drawing $R_1$, or play a more generous version in which any red wins.

  #block(breakable: false)[
    #example("4.2", title: "Comparing two prizes", solution: [
      Every win under $A$ remains a win under $B$. The extra winning outcomes are $R_2$ and $R_3$. Their combined weight is $2/5$, so $P(B)=1/5+2/5=3/5$.
    ])[Let $A$ mean “draw $R_1$” and $B$ mean “draw red”. How much probability do we gain by changing the winning rule from $A$ to $B$?]
  ]

  Whenever $A subset.eq B$, we can separate $B$ into $A$ and the extra outcomes $B without A$. The two parts share no outcomes. Adding their weights gives
  $ P(B)=P(A)+P(B without A) >= P(A). $
  This property is called *monotonicity*. The inequality allows equality if the extra outcomes have total weight zero.

  #block(breakable: false)[
    #activity([4.2])[In a model with outcomes $u,v,w$ and weights 0.3, 0.7 and 0, find two different events, one contained in the other, with probability 0.3. Could this happen if every outcome had positive weight?]
  ]

  #panel([Why disjoint pieces are useful])[
    Any finite collection of events with no outcome in more than one event can be combined by adding their probabilities. This is *finite additivity*. Each weight enters the sum exactly once. We will use this observation to derive the next two rules.
  ]

  #pagebreak(weak:true)
  #h2[Complementary events]

  In a game with several ways to win, it can be easier to describe every way to lose. The first step is to say precisely what failure means.

  #definition("Complement rule")[
    The complement $A^c$ contains exactly the outcomes outside $A$. Every outcome belongs to one and only one of $A$ and $A^c$. Hence
    $ 1=P(Omega)=P(A)+P(A^c), $
    which gives $P(A^c)=1-P(A)$.
  ]

  #block(breakable: false)[
    #example("4.3", title: "What counts as a loss?", solution: [
      A loss requires a total strictly below 4. The losing pairs are $(1,1),(1,2),(2,1)$. Their probability is $3/36$. The chance of winning is $1-3/36=33/36=11/12$. A total of exactly 4 belongs among the wins.
    ])[Roll two dice with all 36 ordered pairs equally likely. You win if the total is at least 4. Find the probability of winning by listing the losing outcomes.]
  ]

  #block(breakable: false)[
    #activity([4.3])[Change the rule to “greater than 4”. Identify the pairs that change sides and find the new probability. Check the direction of the change using event inclusion.]
  ]

  To check a proposed complement, look for an outcome that satisfies both descriptions or neither. The boundary value 4 is particularly useful in this example.

  #pagebreak(weak:true)
  #h3[At least one occurrence]

  Return to the two dice. You win if at least one die shows 6. A player suggests that the opposite is “at least one die does not show 6”. Try the pair $(6,2)$ before accepting this suggestion.

  #block(breakable: false)[
    #example("4.4", title: "One six or two?", solution: [
      The complement requires both dice to avoid 6. Five choices on each die give 25 losing pairs, so the chance of a win is $1-25/36=11/36$. Directly, six pairs have a red 6. Another five have a blue 6 and a red value below 6. These eleven pairs include $(6,6)$ once.
    ])[Find the probability of at least one 6 by counting the complement. Check it by counting winners directly.]
  ]

  #chart(3,[Number of sixes],[Ordered pairs],[Probability],
    [0],[25],[$25/36$],[1],[10],[$10/36$],[2],[1],[$1/36$])

  #block(breakable: false)[
    #activity([4.4])[Roll three distinguishable dice with all ordered triples equally likely. Find the probabilities of at least one 6 and of exactly one 6. What does the difference represent?]
  ]

  For exactly one 6 the direct count is short because we can choose its position. For at least one 6 the complement handles every winning count in one subtraction. The shape of the event suggests which calculation to try.

  #pagebreak(weak:true)
  #h2[Mutually exclusive events]

  #definition("Mutually exclusive events")[
    Events $A$ and $B$ are mutually exclusive, or disjoint, if $A inter B=emptyset$. They cannot occur on the same trial. In that case
    $ P(A union B)=P(A)+P(B). $
  ]

  #block(breakable: false)[
    #example("4.5", title: "Two totals on one ticket", solution: [
      One pair has exactly one total. The six pairs giving 7 and the five giving 8 therefore contribute $6/36+5/36=11/36$. A total of 2 gives neither event, so the two events are disjoint but do not cover the whole space. The complement of a total of 7 includes every other total.
    ])[The dice game now pays for a total of 7 or 8. Assume all 36 pairs are equally likely. What is the probability of winning? Is a total of 8 the complement of a total of 7?]
  ]

  #block(breakable: false)[
    #activity([4.5])[One fair die is rolled. Let $A$ be “less than 3”, $B$ be “greater than 4” and $C$ be “at least 3”. Which pairs are disjoint? Which are complementary? Find $P(A union B)$.]
  ]

  Mutual exclusion refers to one trial. A total of 7 on the first roll and a total of 8 on the second can occur in the same two-roll record. Always identify the trial before deciding which events can occur together.

  #pagebreak(weak:true)
  #h3[Splitting an event into several cases]

  A bag contains three red and two blue counters. Two different counters are chosen as an unordered pair, with all $binom(5,2)=10$ pairs equally likely. We can sort the pairs by the number of reds.

  #chart(3,[Reds],[Number of pairs],[Probability],
    [0],[$binom(2,2)=1$],[$1/10$],
    [1],[$3 times 2=6$],[$6/10$],
    [2],[$binom(3,2)=3$],[$3/10$])

  #block(breakable: false)[
    #example("4.6", title: "A matching pair", solution: [
      A matching pair contains either zero reds or two reds. These cases cannot occur together. Their probabilities add to $1/10+3/10=4/10$. The only remaining case is a mixed pair, giving the same result by $1-6/10=4/10$.
    ])[What is the probability that both counters have the same colour? Check your answer using a complement.]
  ]

  #block(breakable: false)[
    #activity([4.6])[Add a third blue counter. Choose two different counters uniformly as before. Construct the three rows of the new table. Does matching become more likely?]
  ]

  A collection of non-empty disjoint cases covering the whole sample space is called a *partition*. Here every pair has exactly one red count, so the rows form a partition. Their probabilities must add to 1. This gives a useful check on the arithmetic.

  #pagebreak(weak:true)
  #h2[Overlapping events]

  At the club, a visitor is selected uniformly from the attendance list. Let $A$ mean that the visitor played chess and $B$ that the visitor played cards. The organiser reports $P(A)=0.55$, $P(B)=0.45$ and $P(A inter B)=0.30$.

  #block(breakable: false)[
    #example("4.7", title: "Did everyone play?", solution: [
      Each visitor who played both contributed to both probabilities. The sum includes their weight twice. Removing one copy gives $0.55+0.45-0.30=0.70$. The remaining 0.30 belongs to visitors who played neither.
    ])[A volunteer adds 0.55 and 0.45 and concludes that everyone played at least one game. What happened to the visitors who played both?]
  ]

  #venn()

  The numbers in the Venn diagram give the probabilities of the four separate regions. Read the labels rather than estimating circle areas. For instance, the part of $A$ outside $B$ has probability $0.55-0.30=0.25$.

  #block(breakable: false)[
    #activity([4.7])[Use the diagram to find the probability of playing exactly one game. Compare it with the probability of playing at least one. Which region accounts for the difference?]
  ]

  #pagebreak(weak:true)
  #h3[Deriving the general addition rule]

  Imagine walking through the union from left to right. Take all of $A$ first. The only part still to collect is $B without A$. These two pieces are disjoint, so
  $ P(A union B)=P(A)+P(B without A). $
  The event $B$ itself splits into $B without A$ and $A inter B$. Subtracting the common part from $P(B)$ gives the second term above.

  #definition("General addition rule")[
    For any two events in the same probability model,
    $ P(A union B)=P(A)+P(B)-P(A inter B). $
    The word “or” includes outcomes for which both events occur.
  ]

  #block(breakable: false)[
    #example("4.8", title: "A double or a total of eight", solution: [
      Six pairs are doubles and five give 8. The pair $(4,4)$ belongs to both sets. The answer is $6/36+5/36-1/36=10/36$. The uncorrected sum $11/36$ lies below 1 but counts the weight of $(4,4)$ twice.
    ])[All ordered pairs of dice are equally likely. Find the probability of rolling a double or a total of 8. Why does a sum below 1 still need correction?]
  ]

  #block(breakable: false)[
    #activity([4.8])[Replace the total of 8 by a total of 7. Explain without listing all doubles why the correction term vanishes. Find the probability of the new event.]
  ]

  The disjoint addition rule is the case in which the intersection is empty. You can use the general rule even when you have yet to decide whether the two events overlap.

  #pagebreak(weak:true)
  #h3[How much overlap is possible?]

  Suppose two players each tell you the chance that their ticket wins. Can you work out the probability that at least one wins? Consider two different pairs of tickets on one fair die.

  #chart(4,[$A$],[$B$],[$P(A inter B)$],[$P(A union B)$],
    [$\{1,2,3\}$],[$\{4,5,6\}$],[0],[1],
    [$\{1,2,3\}$],[$\{2,3,4\}$],[$2/6$],[$4/6$])

  Each ticket wins with probability one half in both rows. The union changes because the common outcomes change.

  #block(breakable: false)[
    #example("4.9", title: "A compulsory overlap", solution: [
      The proposed union would have probability $0.70+0.60-0.15=1.15$, which is impossible. To keep the union at most 1, the overlap must be at least 0.30. This is attainable by assigning 0.40 to the first event alone, 0.30 to both and 0.30 to the second alone.
    ])[Two events have probabilities 0.70 and 0.60. Could their intersection have probability 0.15? What is the smallest possible overlap?]
  ]

  #block(breakable: false)[
    #activity([4.9])[For the same probabilities, find the largest possible overlap. Sketch a diagram attaining it. What range of values does this give for the probability of the union?]
  ]

  #panel([Checking a proposed model])[
    Try filling the four regions of a Venn diagram. A negative region exposes inconsistent data, even when every probability in the original question lies between zero and one.
  ]

  #pagebreak(weak:true)
  #h2[Multi-stage experiments]

  Return to the bag with three red counters and two blue counters. Each draw gives every counter currently in the bag the same chance. First suppose that we return the counter after the first draw and mix the bag thoroughly before drawing again.

  #definition("Probability tree")[
    A node records the history reached so far. Its outgoing branches describe the possible next results, with probabilities for that history adding to 1. A complete path records one sequence of results.
  ]

  #drawtree(true)

  Read R as red and B as blue. Branch labels give probabilities for the next draw. The fractions on the far right give the probabilities of complete paths.

  #block(breakable: false)[
    #example("4.10", title: "Why multiply along a path?", solution: [
      There are five possible first counters and, after replacement, five possible second counters. All 25 ordered pairs of labels are equally likely. Three first choices are red and two second choices are blue. Thus $P("RB")=(3 times 2)/(5 times 5)=3/5 times 2/5=6/25$.
    ])[Explain the probability beside RB using labelled counters. Why is the denominator 25?]
  ]

  #block(breakable: false)[
    #activity([4.10])[Check the four path probabilities by counting labelled pairs. Find the probability of drawing exactly one red. Why would counting two winning paths out of four give the wrong answer?]
  ]

  #pagebreak(weak:true)
  #h3[Drawing without replacement]

  This time put the first counter aside. Four counters remain. If the first was red, the bag now holds two red and two blue. If the first was blue, it holds three red and one blue. Cover the right side of the tree and predict the second branch labels.

  #drawtree(false)

  #block(breakable: false)[
    #example("4.11", title: "Why do the denominators change?", solution: [
      For RB we get $3/5 times 2/4=6/20$. For BR we get $2/5 times 3/4=6/20$. Each red–blue pair of distinct labels can be reversed to give one blue–red pair. Both counts use the same 20 equally likely ordered pairs of distinct labels.
    ])[Find the probability of RB and then of BR. The chance of red on the second draw depends on the first colour. How can the two mixed paths have equal weights?]
  ]

  #block(breakable: false)[
    #activity([4.11])[Use the tree to find the probability of matching colours. Compare it with the earlier unordered-pair calculation. Why does changing from 10 pairs to 20 sequences leave the probability unchanged?]
  ]

  Here the second branch describes what is available *after* the first result. Even though red has probability $3/5$ at the start, the two second-stage red branches carry $2/4$ and $3/4$.

  #pagebreak(weak:true)
  #h3[Choosing a rule for the game]

  For a path through either tree, the first branch gives the probability of reaching the next node. The next branch gives the probability of continuing along the path once there. Multiply those probabilities to find the probability of the complete path. Add the probabilities of distinct complete paths when several lead to a win.

  #block(breakable: false)[
    #example("4.12", title: "Should we put the counter back?", solution: [
      The only loss is BB. With replacement it has probability $2/5 times 2/5=4/25$. Without replacement it has probability $2/5 times 1/4=2/20$. The winning probabilities are therefore $21/25=0.84$ and $18/20=0.90$. Choose to leave the counter out. Adding RR, RB and BR in the second tree gives $6/20+6/20+6/20=18/20$, as expected.
    ])[You win if at least one counter is red. Compare the rules using the losing path, then check the better option by adding winning paths.]
  ]

  The choice matters only after blue on the first draw. Leaving that blue out increases the proportion of red counters from $3/5$ to $3/4$. After red on the first draw, the prize is already secure.

  #block(breakable: false)[
    #activity([4.12])[Change the prize rule to require two reds. Which procedure would you choose? By how many percentage points does it improve the chance of winning? Explain the reversal in words.]
  ]

  Section 5 will give us a notation for the probability on a branch once we know which node has been reached. The distinction between a branch and a complete path will be central.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 4]

  *Check the model.* Probabilities lie between zero and one. The empty event has probability zero and the whole space has probability one. If $A subset.eq B$, every outcome contributing to $P(A)$ contributes to $P(B)$, so $P(A)<=P(B)$.

  *Find the opposite event.* The complement covers exactly the outcomes missing from the original event.
  $ P(A^c)=1-P(A). $
  For “at least one”, the complement is “none”. Check that the two descriptions leave no gaps.

  *Add disjoint cases.* Mutually exclusive events cannot occur together. Their probabilities add. If the cases also cover the whole sample space, the sum is 1.

  *Correct for overlap.* When both events may occur, their common outcomes enter the sum twice. Remove one copy.
  $ P(A union B)=P(A)+P(B)-P(A inter B). $

  *Read a probability tree.* Start at the left. At each node ask which outcomes are still available and what their probabilities are. Multiply along a path and add across distinct winning paths.

  #panel([Before choosing a sampling rule])[
    Write down the winning paths first. In the bag game, putting back the first counter helps when two reds are needed. Leaving it out helps when one red is enough. The same pair of trees answers both questions.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 4]

  Explain each choice of rule. Where dice are used, assume all ordered pairs are equally likely and each die is numbered 1 to 6.

  #block(breakable: false)[
    #prompt([4.1])[A machine displays exactly one of four symbols with probabilities 0.18, 0.27, 0.35 and $x$. Find $x$. Could any two different symbols together have probability 0.70?]
  ]

  #block(breakable: false)[
    #prompt([4.2])[Suppose $A subset.eq B$, $P(A)=0.38$ and $P(B)=0.61$. Find the probability of $B$ without $A$ and the probability of neither event.]
  ]

  #block(breakable: false)[
    #prompt([4.3])[Find the probability that the total on two dice is at most 10. List the outcomes in the complement.]
  ]

  #block(breakable: false)[
    #prompt([4.4])[A team of three is chosen uniformly from eight players, including two siblings. Find the probability that at least one sibling is chosen. Check by separating exactly one from both.]
  ]

  #block(breakable: false)[
    #prompt([4.5])[On two dice, let $A$ mean “total 5”, $B$ mean “a double” and $C$ mean “total 6”. Which pairs are disjoint? Find $P(A union B union C)$.]
  ]

  #block(breakable: false)[
    #prompt([4.6])[Three events are pairwise disjoint and have probabilities 0.12, 0.33 and 0.40. Find the probability that none occurs. Does the given collection cover the sample space?]
  ]

  #pagebreak(weak:true)
  #h3(numbered:false)[Overlaps and successive draws]

  #block(breakable: false)[
    #prompt([4.7])[At a festival, 58% of visitors attended a concert, 42% attended a workshop and 18% attended both. Select one visitor uniformly. Label the four regions of a Venn diagram and find the probability of exactly one activity.]
  ]

  #block(breakable: false)[
    #prompt([4.8])[Suppose $P(A)=0.48$, $P(B)=0.57$ and $P(A union B)=0.81$. Find $P(A inter B)$ and the probability of $B$ alone.]
  ]

  #block(breakable: false)[
    #prompt([4.9])[Can events of probabilities 0.80 and 0.65 have intersection probability 0.40? Give the smallest and largest feasible overlaps and justify both endpoints.]
  ]

  #block(breakable: false)[
    #prompt([4.10])[A bag contains four white and two black counters. Draw twice, replacing and mixing after the first draw. Each available counter is equally likely. Draw a tree and find the probability of exactly one black.]
  ]

  #block(breakable: false)[
    #prompt([4.11])[Repeat Exercise 4.10 without replacement. Which branch probabilities change? Find the probability of exactly one black and compare the two procedures.]
  ]

  #block(breakable: false)[
    #prompt([4.12])[A box holds three gold and two silver tokens. Draw uniformly without replacement until you obtain gold or have drawn three times. List the terminal paths and their probabilities. Why is the third draw certain to give gold if it is reached?]
  ]

]
