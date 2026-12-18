#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))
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
  #h1(new-page:false)[Conditional Probability and Independence]

  A camera checks parts on a production line. It flags 90% of the defective parts. A part has just been flagged. Would you give it a 90% chance of being defective?

  Keep your first answer. We will return to the camera after looking at a simpler question about two dice. In both problems the crucial step is deciding which outcomes should go in the denominator.

  #h2[Understanding conditional information]

  Roll a red die and a blue die. Assume that all 36 ordered pairs are equally likely. Your friend can see both dice and tells you the total, as agreed before the roll. You want to know whether the red die shows 6.

  #block(breakable: false)[
    #example("5.1", title: "The total is ten", solution: [
      Before the announcement, six of the 36 pairs have a red 6. After it, only three equally likely pairs remain.
    $ (4,6), quad (5,5), quad (6,4). $
    Just one has a red 6. The probability changes from $6/36=1/6$ to $1/3$. The dice have stayed still. Our information has changed.
    ])[How likely is a red 6 before the announcement? What changes when your friend announces 10?]
  ]

  #definition("Conditional probability")[
    Write $P(A ∣ B)$ for the probability of $A$ given that $B$ has occurred. Read the condition to the right of the bar first. It specifies the group of outcomes within which we assess $A$.
  ]

  #block(breakable: false)[
    #activity([5.1])[Let $A$ mean “red shows 6”. Find the probability of $A$ given a total of 5, then given a total of 12. Explain both answers using ordered pairs.]
  ]

  #pagebreak(weak:true)
  #h3[What exactly were you told?]

  Before a new roll, your friend agrees to answer one fixed yes-or-no question truthfully. Compare “Does the red die show 6?” with “Does at least one die show 6?” Suppose the answer is yes. How likely is a double six?

  #let grid6(red-only)={
    let cells=()
    for r in range(1,7) {
      for b in range(1,7) {
        let keep=r==6 or (not red-only and b==6)
        cells.push(table.cell(fill:if r==6 and b==6 {rgb("#ffdfbc")} else if keep {rgb("#a8dbc4")} else {white},if keep {[(#r,#b)]} else {[]}))
      }
    }
    text(size:8pt,table(columns:(9mm,)*6,rows:(6mm,)*6,align:center+horizon,inset:0pt,stroke:0.4pt+ink,..cells))
  }
  #align(center,grid(columns:2,column-gutter:6mm,row-gutter:2mm,align:center,
    grid6(true),grid6(false),[Red shows 6],[At least one 6]))

  #block(breakable: false)[
    #example("5.2", title: "One winning cell, two denominators", solution: [
      On the left there are six possible pairs and one double six, giving $1/6$. On the right the last row and last column together contain eleven pairs, giving $1/11$. Their common cell $(6,6)$ describes one outcome, even though both dice satisfy the condition.
    ])[Use the shaded cells to answer the two questions. Why does the orange cell appear only once on the right?]
  ]

  #block(breakable: false)[
    #activity([5.2])[Using the same two conditions, find the probability of a total of 8 in each diagram. Which condition gives the larger probability this time?]
  ]

  The question was fixed in advance. If a friend looks at both dice and then chooses which fact to announce, we may also need to know how that choice was made.

  #pagebreak(weak:true)
  #h2[Calculating conditional probabilities]

  Assume first that the outcomes in $Omega$ are equally likely. Once we know $B$, there are $|B|$ remaining outcomes. Of these, $|A inter B|$ satisfy $A$. Dividing both counts by $|Omega|$ gives
  $ frac(|A inter B|,|B|)=frac(|A inter B| slash |Omega|,|B| slash |Omega|)=frac(P(A inter B),P(B)). $

  #definition("Conditional probability formula")[
    For events $A$ and $B$ with $P(B)>0$,
    $ P(A ∣ B)=frac(P(A inter B),P(B)). $
    The numerator is the *joint probability* that both events occur. The denominator is the probability of the condition.
  ]

  The formula also works with unequal weights. Discard the outcomes outside $B$. The remaining weights sum to $P(B)$, so divide each by $P(B)$ to make them sum to 1. This preserves their relative sizes.

  #block(breakable: false)[
    #example("5.3", title: "A weighted spinner", solution: [
      The odd results have total weight $0.20+0.50=0.70$. Of that weight, 0.50 belongs to 3. The answer is $0.50/0.70=5/7$. The two remaining numbers have different weights, so counting one out of two would mislead us.
    ])[A spinner gives 1, 2 or 3 with probabilities 0.20, 0.30 and 0.50. Given that the result is odd, what is the probability of 3?]
  ]

  #block(breakable: false)[
    #activity([5.3])[Find the probability of 2 given a result below 3. What happens if the condition is a result above 3?]
  ]

  #pagebreak(weak:true)
  #h3[Three questions about one table]

  A games club records whether each of 80 visitors played chess or cards, allowing both. Choose one visitor uniformly. Let $C$ mean “played chess” and $K$ mean “played cards”.

  #chart(4,[],[Cards],[No cards],[Total],
    [Chess],[18],[12],[30],
    [No chess],[27],[23],[50],
    [Total],[45],[35],[80])

  #block(breakable: false)[
    #example("5.4", title: "Which total goes underneath?", solution: [
      The 18 people in the top left cell played both games. Out of all visitors they give $P(C inter K)=18/80$. Among chess players they give $P(K ∣ C)=18/30=3/5$. Among card players they give $P(C ∣ K)=18/45=2/5$. The group we start from changes each time.
    ])[Find $P(C inter K)$, $P(K ∣ C)$ and $P(C ∣ K)$. Explain why all three calculations start with 18.]
  ]

  #block(breakable: false)[
    #activity([5.4])[Find the probability that a visitor played neither game. Then find the probability of no chess given no cards, and the probability of no cards given no chess.]
  ]

  #panel([A reading habit])[
    Cover every row or column ruled out by the condition. Count the people still visible. Before calculating, say aloud “Among these people, how many satisfy the other condition?” This tells you which way round to read the bar.
  ]

  #pagebreak(weak:true)
  #h2[The multiplication rule]

  In the club table, 30 of 80 visitors played chess and 18 of those 30 played cards. Multiplying the two fractions cancels the intermediate total.
  $ 30/80 times 18/30=18/80. $

  #definition("Multiplication rule")[
    Multiplying the conditional probability formula by the probability of the condition gives
    $ P(A inter B)=P(A) P(B ∣ A) quad "if" P(A)>0. $
    We may also start with $B$ and use $P(B) P(A ∣ B)$ when $P(B)>0$.
  ]

  #block(breakable: false)[
    #example("5.5", title: "Recovering an attendance figure", solution: [
      The probability of both events for a uniformly chosen entrant is $0.40 times 0.25=0.10$. In counts, 80 entrants reached the second round and 20 of those won. Dividing 20 by 200 gives the same 10%.
    ])[Of 200 entrants, 40% reached a second round. Of those who reached it, 25% won a prize. What fraction of entrants reached that round and won?]
  ]

  #block(breakable: false)[
    #activity([5.5])[A workshop has 150 participants. Of these, 60% tried a puzzle and one third of those solved it. Find the probability that a randomly chosen participant tried it and did not solve it. Check by counting people.]
  ]

  The second factor refers to the group selected by the first factor. In a tree this group is represented by the node we have reached.

  #pagebreak(weak:true)
  #h3[From a branch to a complete path]

  Recall the bag of three red and two blue counters. Draw twice without replacement, choosing uniformly from the available counters. Let $R_i$ and $B_i$ denote red and blue respectively on draw $i$.

  #drawtree(false)

  #block(breakable: false)[
    #example("5.6", title: "Two different probabilities for blue", solution: [
      After red, there are two blue counters among four. The branch from R to RB gives $P(B_2 ∣ R_1)=2/4$. Starting from the root, the whole path has probability $P(R_1 inter B_2)=3/5 times 2/4=6/20$. Half the probability reaching R continues to RB.
    ])[Find the probability of blue on the second draw given red on the first. Then find the probability of red followed by blue. Locate each answer on the tree.]
  ]

  #block(breakable: false)[
    #activity([5.6])[Suppose there is a third draw without replacement. Find the probability of the sequence RBR. Then find the probability of red on the third draw given the first two colours were RB.]
  ]

  When extending a path, keep the whole history in mind. After RB the bag has two reds left. After BB it has three, even though both histories end in blue.


  #pagebreak(weak:true)
  #h2[Independent events]

  Sometimes new information leaves a probability unchanged. Suppose we draw from the bag, put the counter back and mix thoroughly. Whatever colour we saw, the second draw again offers three reds out of five.

  #definition("Independence")[
    Events $A$ and $B$ are independent if
    $ P(A inter B)=P(A) P(B). $
    Otherwise they are dependent. For $P(B)>0$, dividing the equality by $P(B)$ shows that independence is equivalent to $P(A ∣ B)=P(A)$.
  ]

  The product condition treats both events symmetrically. It also works when one event has probability zero, even though we cannot condition on that event using the ratio formula.

  #block(breakable: false)[
    #example("5.7", title: "Does the first draw tell us anything?", solution: [
      With replacement, $P(R_2 ∣ R_1)=3/5=P(R_2)$. The events are independent. Without replacement, $P(R_2 ∣ R_1)=2/4$, which differs from $3/5$. They are dependent. Indeed the probability of two reds falls from $9/25$ to $6/20$.
    ])[Compare the events $R_1$ and $R_2$ with and without replacement. In each experiment the second position has probability $3/5$ of being red, since each labelled counter has the same chance to occupy it.]
  ]

  #block(breakable: false)[
    #activity([5.7])[Roll one fair die. Let $A$ mean “even” and $B$ mean “a multiple of three”. Use the product condition to decide whether they are independent. Check by looking only at the multiples of three.]
  ]

  #pagebreak(weak:true)
  #h3[Independence and mutual exclusion]

  In everyday conversation, two activities that never happen together might be described as entirely separate. In probability, knowing that one happened tells us something very definite about the other.

  #block(breakable: false)[
    #example("5.8", title: "Two incompatible tickets", solution: [
      The tickets cannot win together, so $P(A inter B)=0$. Yet $P(A)P(B)=1/3 times 1/3=1/9$. They are dependent. The news that $B$ won changes the chance of $A$ from one third to zero.
    ])[On a fair die, ticket $A$ wins on 1 or 2 and ticket $B$ wins on 5 or 6. Are the wins independent?]
  ]

  #chart(3,[Question],[Test],[Interpretation],
    [Disjoint?],[$A inter B=emptyset$],[No common outcome],
    [Independent?],[$P(A inter B)=P(A)P(B)$],[Product gives joint weight])

  For disjoint events of positive probability, the joint probability is zero and the product is positive. Such events can never be independent. If one event is impossible, both sides of the product test are zero.

  #block(breakable: false)[
    #activity([5.8])[Let $A$ mean “even” on a fair die. Find an event that overlaps $A$ and is dependent on it. Then give an event disjoint from $A$ that is independent of it. Explain the second choice.]
  ]

  #panel([Choosing a multiplication rule])[
    To find a joint probability, start with $P(A)P(B ∣ A)$ when $P(A)>0$. Replace the second factor by $P(B)$ only when you have a reason to assume or establish independence.
  ]

  #pagebreak(weak:true)
  #h2[Total probability and elementary Bayesian reasoning]

  Suppose a visitor draws a counter from one of two bags. A spinner selects bag A with probability $3/4$ and bag B with probability $1/4$. The visitor then draws uniformly from the selected bag.

  #chart(4,[Bag],[Red],[Blue],[Chance of red in bag],
    [A],[2],[3],[$2/5$],[B],[4],[1],[$4/5$])

  #block(breakable: false)[
    #example("5.9", title: "Combining two routes to red", solution: [
      The path through A contributes $(3/4)(2/5)=6/20$. The path through B contributes $(1/4)(4/5)=4/20$. Exactly one bag is chosen, so the two paths give $10/20=1/2$. A simple average gives $3/5$ and would assign equal chances to the bags. Here A is three times as likely as B.
    ])[Before the spinner turns, what is the probability of drawing red? Why would averaging the two red fractions give a different answer?]
  ]

  #definition("Law of total probability")[
    Suppose $H_1,...,H_n$ are disjoint events covering the sample space, each with positive probability. For any event $E$,
    $ P(E)=sum_(i=1)^n P(H_i)P(E ∣ H_i). $
    Each term counts the part of $E$ inside one case. Together these parts cover $E$ exactly once.
  ]

  #block(breakable: false)[
    #activity([5.9])[Use the same bags but choose A with probability $1/4$ and B with probability $3/4$. Calculate the probability of red. Explain why the answer must lie between $2/5$ and $4/5$.]
  ]

  #pagebreak(weak:true)
  #h3[Reversing the question]

  Return to the original spinner, which chooses A with probability $3/4$. A screen hides the spinner and both bags. A red counter appears. Which bag was more likely to have supplied it?

  #block(breakable: false)[
    #example("5.10", title: "Where did the red come from?", solution: [
      Of the total probability $10/20$ assigned to red, $6/20$ came through A and $4/20$ through B. Among the red outcomes, A therefore accounts for $(6/20) slash (10/20)=3/5$. A is still the more likely source, although the evidence has lowered its probability from $3/4$ to $3/5$.
    ])[Bag B contains a larger proportion of reds. Does this make B the more likely source of the red counter?]
  ]

  Let $H$ be a proposed explanation and $E$ the observed evidence. Assume both have positive probability. We can count the same intersection in either order.
  $ P(H ∣ E)P(E)=P(H inter E)=P(E ∣ H)P(H). $

  #definition("Bayes' rule")[
    Dividing by $P(E)$ gives
    $ P(H ∣ E)=frac(P(E ∣ H)P(H),P(E)). $
    The *prior probability* $P(H)$ describes our model before the evidence. The *posterior probability* $P(H ∣ E)$ describes it after the evidence. The likelihood $P(E ∣ H)$ measures how probable the evidence is under that explanation.
  ]

  #block(breakable: false)[
    #activity([5.10])[A blue counter appears instead. Find the probability that it came from A. Does seeing blue raise or lower the probability of A?]
  ]

  #pagebreak(weak:true)
  #h3[What does a warning mean?]

  We can now investigate the camera from the opening question. Suppose that in a batch of 10000 parts, 1% are defective. The camera flags 90% of defective parts and 5% of sound parts. Choose one part uniformly from this batch.

  Let $D$ mean “defective” and $F$ mean “flagged”. The *base rate* $P(D)$ is the proportion defective before we inspect the camera's decision. A flag on a sound part is a *false positive*. A missed defect is a *false negative*.

  #chart(4,[],[Flagged],[Unflagged],[Total],
    [Defective],[90],[10],[100],
    [Sound],[495],[9405],[9900],
    [Total],[585],[9415],[10000])

  #block(breakable: false)[
    #example("5.11", title: "Among the flagged parts", solution: [
      There are 90 genuine detections among the 100 defective parts. But there are also $0.05 times 9900=495$ false positives. A flagged part belongs to a group of 585, of which only 90 are defective. Hence
    $ P(D ∣ F)=90/585=2/13 approx 0.154. $
    The 90% figure is $P(F ∣ D)$. It starts from the 100 defective parts, whereas our question starts from the flagged column.
    ])[How likely is a flagged part to be defective? Explain why 90% answers a different question.]
  ]

  #block(breakable: false)[
    #activity([5.11])[Find the probability that a defective part escapes detection. Then find the probability that an unflagged part is defective. Identify the denominator in each calculation.]
  ]

  #pagebreak(weak:true)
  #h3[Changing the base rate]

  Suppose the camera now inspects a batch sent for extra checks. In this batch 10% of parts are defective. Assume the camera still flags 90% of defective parts and 5% of sound ones. Before calculating, predict whether a warning now carries more or less weight.

  #block(breakable: false)[
    #example("5.12", title: "Same camera, different batch", solution: [
      There are two routes to a flag. Their probabilities give
    $ P(F)=0.10 times 0.90+0.90 times 0.05=0.135. $
    The defective route contributes 0.09. Hence $P(D ∣ F)=0.09/0.135=2/3$. In a batch with these exact proportions, 900 genuine detections and 450 false positives give 900 defects among 1350 flagged parts.
    ])[Calculate the probability of a defect given a flag using total probability and Bayes' rule. Check with a batch of 10000 parts.]
  ]

  #align(center,grid(columns:(26mm,78mm),row-gutter:5pt,align:left+horizon,
    [1% defective],box(width:78mm,height:7mm,fill:rgb("#ffdfbc"),rect(width:78mm*2/13,height:7mm,fill:ink,stroke:none)),
    [10% defective],box(width:78mm,height:7mm,fill:rgb("#ffdfbc"),rect(width:78mm*2/3,height:7mm,fill:ink,stroke:none))))
  #align(center)[#text(size:9pt)[Each bar represents all flagged parts in one batch. Green marks genuine defects.]]

  #block(breakable: false)[
    #activity([5.12])[In a third batch, 5% of parts are defective. Keep both flagging rates fixed. Are more than half the flagged parts defective? Use a convenient number of parts to justify your answer.]
  ]

  In a real inspection we would check whether both flagging rates remain stable across batches. The calculation isolates the effect of changing the base rate by holding those rates fixed.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 5]

  *Start with the condition.* In $P(A ∣ B)$ the reference group is $B$. For $P(B)>0$,
  $ P(A ∣ B)=frac(P(A inter B),P(B)). $
  Reversing the bar keeps the intersection but usually changes the denominator.

  *Follow a path.* The multiplication rule gives $P(A inter B)=P(A)P(B ∣ A)$ when $P(A)>0$. A branch probability describes the next step from the current node. A path probability starts at the root.

  *Check independence.* The test is $P(A inter B)=P(A)P(B)$. If two events with positive probabilities exclude each other, learning that one occurred rules out the other. They are dependent.

  *Combine routes.* For a partition into cases with positive probabilities, weight each conditional probability by the probability of its case and add. With two cases this gives
  $ P(E)=P(H)P(E ∣ H)+P(H^c)P(E ∣ H^c). $

  *Update after observing evidence.* Bayes' rule divides the contribution from the proposed explanation by the total probability of the evidence.
  $ P(H ∣ E)=frac(P(H)P(E ∣ H),P(E)). $

  #panel([A check before reporting a percentage])[
    Complete the sentence “Among all ... , the proportion that ... is ...”. For the first camera batch, 90% of defective parts were flagged, while about 15.4% of flagged parts were defective. The words after “among” determine which figure to report.
  ]

  In Section 6 we will assign a number to each outcome. For instance, two draws from a bag can produce zero, one or two red counters. What number of reds should we expect on average?

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 5]

  State the reference group for each conditional probability. For dice, assume all 36 ordered pairs of red and blue values are equally likely.

  #block(breakable: false)[
    #prompt([5.1])[Given that the total is 9, find the probability that the red die shows an even number. Reverse the condition and find the probability of a total of 9 given an even red value.]
  ]

  #block(breakable: false)[
    #prompt([5.2])[A spinner has outcomes A, B, C and D with weights 0.10, 0.25, 0.40 and 0.25. Given that D did not occur, find the probability of B. Why would the same method fail if D had weight 1?]
  ]

  #block(breakable: false)[
    #prompt([5.3])[Of 120 entrants, 72 entered a quiz, 50 entered a puzzle contest and 30 entered both. Choose an entrant uniformly. Construct a two-way table. Find the joint probability and both conditional probabilities for participation in the two contests.]
  ]

  #block(breakable: false)[
    #prompt([5.4])[Suppose $P(A)=0.60$, $P(B)=0.50$ and $P(B ∣ A)=0.35$. Find $P(A inter B)$, $P(A ∣ B)$ and $P(A union B)$.]
  ]

  #block(breakable: false)[
    #prompt([5.5])[A bag holds four white and three black counters. Draw twice uniformly without replacement. Find the probability of white followed by black and the probability of white first given black second.]
  ]

  #block(breakable: false)[
    #prompt([5.6])[Using the same bag, draw three times without replacement. Find the probability of exactly two white counters. Check using unordered selections.]
  ]

  #pagebreak(weak:true)
  #h3(numbered:false)[Independence and updating]

  #block(breakable: false)[
    #prompt([5.7])[On a fair die let $A$ mean “even”, $B$ mean “above 4” and $C$ mean “above 3”. Test $A$ and $B$ for independence, then $A$ and $C$. Explain the difference using the remaining faces.]
  ]

  #block(breakable: false)[
    #prompt([5.8])[Two events have probabilities 0.40 and 0.25. Find their union probability if they are disjoint and then if they are independent. Could both descriptions apply?]
  ]

  #block(breakable: false)[
    #prompt([5.9])[Three machines supply 50%, 30% and 20% of a factory's output. Their defect rates are 1%, 2% and 5% respectively. Find the defect probability for a uniformly selected part. Which machine contributes the most defects?]
  ]

  #block(breakable: false)[
    #prompt([5.10])[In Exercise 5.9 a defective part is found. Find the probability that it came from each machine. Check the sum and interpret the third answer.]
  ]

  #block(breakable: false)[
    #prompt([5.11])[A filter flags 80% of unwanted messages and 4% of ordinary messages. Of 2500 messages, 5% are unwanted. Use these exact rates to count genuine and false flags. What fraction of flagged messages are unwanted?]
  ]

  #block(breakable: false)[
    #prompt([5.12])[A different filter flags 90% of unwanted messages and 10% of ordinary messages. Let $p$ be the fraction of all messages that are unwanted. For which $p$ are exactly half the flagged messages unwanted? Verify with 1000 messages.]
  ]

]
