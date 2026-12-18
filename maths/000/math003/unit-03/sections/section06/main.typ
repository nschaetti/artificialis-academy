#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))
#let ochre=rgb("#b75324")
#let masses(values,colour:ink)=block(width:54mm,height:47mm,{
  let y(p)=(38 - 50*p)*1mm
  for p in (0,0.2,0.4,0.6) {
    place(top+left,dx:0pt,dy:y(p)-2mm,text(size:8pt,str(p)))
    place(top+left,line(start:(7mm,y(p)),end:(53mm,y(p)),stroke:0.45pt+rgb("#a6bbb2")))
  }
  for (i,p) in values.enumerate(){
    let x=(15+15*i)*1mm
    place(top+left,dx:x - 4mm,dy:y(p),rect(width:8mm,height:p*50mm,fill:colour,stroke:none))
    place(top+left,dx:x - 6mm,dy:y(p)-5mm,box(width:12mm,align(center,text(size:9pt,str(p)))))
    place(top+left,dx:x - 6mm,dy:39mm,box(width:12mm,align(center,text(size:10pt,str(i)))))
  }
})
#let compare()=align(center,grid(columns:2,column-gutter:8mm,row-gutter:2mm,align:center,
  [Without replacement], [With replacement],
  masses((0.1,0.6,0.3)),masses((0.16,0.48,0.36),colour:ochre),
  grid.cell(colspan:2)[#text(size:9pt)[Number of red counters in two draws]]))
#let mapping()=align(center,block(width:91mm,height:46mm,{
  let tag(x,y,t)=place(top+left,dx:x*1mm,dy:y*1mm - 3.5mm,box(width:16mm,height:7mm,fill:pale,align(center+horizon,t)))
  for (i,s) in ("BB","BR","RB","RR").enumerate(){
    let y=6+11*i
    let k=(0,1,1,2).at(i)
    tag(7,y,s)
    place(top+left,line(start:(23mm,y*1mm),end:(66mm,(6+16.5*k)*1mm),stroke:0.8pt+ink))
  }
  for k in range(3) {tag(66,6+16.5*k,str(k))}
}))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Random Variables and Expected Values]

  A games club awards one point for each red counter drawn. You draw twice from the bag of three red and two blue counters. The organiser claims that you can expect 1.2 points per game. A player objects, “I have played a hundred times and I have never scored 1.2.”

  Could they both be right? And if the organiser lets you replace the first counter before the second draw, will your average score change?

  #h2[From outcomes to numerical quantities]

  Begin without replacement. Each counter still in the bag is equally likely to be drawn. Record the colours in order, using R for red and B for blue. The set of possible records is $Omega=\{"BB","BR","RB","RR"\}$.

  #definition("Random variable")[
    A random variable $X$ assigns one real number $X(omega)$ to each outcome $omega$ in a sample space $Omega$. In the function notation of MATH002 we write $X: Omega arrow.r RR$. A discrete random variable takes values in a finite or countably infinite set. Here we work with finite sets of values.
  ]

  #block(breakable: false)[
    #example("6.1", title: "From colours to points", solution: [
      Both results contain one red, so $X("BR")=X("RB")=1$. A function must assign exactly one output to each input. Different inputs may share that output. The score is uncertain before the draw, but once we know the record, the rule fixes the score.
    ])[Let $X$ be the number of reds. Find $X("BR")$ and $X("RB")$. Does getting the same answer twice cause a problem for the function definition?]
  ]

  #block(breakable: false)[
    #activity([6.1])[Let $Y$ count blue counters in the same two draws. List its values for BB, BR, RB and RR. Give a formula for $Y$ in terms of $X$.]
  ]

  #pagebreak(weak:true)
  #h3[Reading a function in reverse]

  Follow a line from a colour record to the score it produces. Then start from the score 1 and trace all the lines that reach it.

  #mapping()

  #block(breakable: false)[
    #example("6.2", title: "What does a score tell us?", solution: [
      The score 1 could come from BR or RB. The event $X=1$ is the set $\{"BR","RB"\}$. The event $X>=1$ also includes RR. Neither event tells us which colour appeared first.
    ])[If the scoreboard reads 1, can we recover the order of the draws? Describe the event $X=1$ and compare it with $X>=1$.]
  ]

  The capital letter $X$ stands for the function. A lower-case $x$ often stands for a particular value. The notation $P(X=x)$ asks for the probability of the entire set of outcomes mapped to $x$.

  #block(breakable: false)[
    #activity([6.2])[A new score $S$ awards two points for a red on the first draw and one for a red on the second. Find the set of possible scores and describe $S>=2$ in terms of the first draw. Can you recover the order from $S$?]
  ]

  Changing the score changes what we can infer from the display. It leaves the probabilities of the four colour records untouched.

  #pagebreak(weak:true)
  #h2[Elementary probability distributions]

  Without replacement the five labelled counters give $5 times 4=20$ equally likely ordered pairs. The colour records group these pairs together. We now group them once more by score.

  #chart(5,[Record],[BB],[BR],[RB],[RR],
    [Pairs],[2],[6],[6],[6],
    [Score $X$],[0],[1],[1],[2])

  #block(breakable: false)[
    #example("6.3", title: "Building the score table", solution: [
      Only BB gives zero, with probability $2/20$. The two mixed records together give $12/20$ for one point. Only RR gives two, with probability $6/20$. The three scores collect different numbers of equally likely pairs.
    ])[Find the probability of each score. Why would assigning probability $1/3$ to each of the three scores give the wrong model?]
  ]

  #chart(4,[$x$],[0],[1],[2],[$P(X=x)$],[0.10],[0.60],[0.30])

  #definition("Probability mass function")[
    The probability mass function of $X$ is $p_X(x)=P(X=x)$. Its values describe the probability distribution of $X$. Each mass is non-negative and the masses sum to 1, because every outcome contributes to exactly one value. Outside the set of possible values the mass is zero.
  ]

  #block(breakable: false)[
    #activity([6.3])[Write the distribution of the score $S$ from the previous activity. Find $P(S>=2)$ and $P(S=4)$. Check that the masses sum to 1.]
  ]

  #pagebreak(weak:true)
  #h3[Comparing probability graphs]

  Now put the first counter back and mix the bag before drawing again. There are $5 times 5=25$ equally likely labelled pairs. Four give BB, twelve give a mixed pair and nine give RR. Call the new red count $Z$.

  #compare()

  The height of each bar is the probability of its label. The gaps remind us that a value such as 1.5 has no probability mass. The two graphs use the same vertical scale.

  #block(breakable: false)[
    #example("6.4", title: "Where did the probability go?", solution: [
      The mass at zero rises by $0.16-0.10=0.06$. The mass at two also rises by $0.36-0.30=0.06$. Together these gains account for the drop of 0.12 at one. Both distributions have total mass 1.
    ])[Which scores become more likely with replacement? Account for the entire change in the probability of scoring one point.]
  ]

  #block(breakable: false)[
    #activity([6.4])[A proposed distribution on 0, 1 and 2 has masses 0.16, $q$ and 0.36. Find $q$. Could another distribution on these values have masses 0.65, $q$ and 0.40? Explain.]
  ]

  Replacing the first counter makes both extreme scores more likely. Before reading on, decide whether you think this makes the average score larger, smaller or unchanged.

  #pagebreak(weak:true)
  #h2[Expected value]

  Imagine a score sheet containing each of the twenty equally likely labelled pairs exactly once. Two rows score zero, twelve score one and six score two. The total is 24 points. The average across the sheet is
  $ frac(2 times 0+12 times 1+6 times 2,20)
    =0 times 2/20+1 times 12/20+2 times 6/20. $

  Each score is multiplied by its share of the sheet. The same calculation works directly with probability weights, even when we have no list of equally likely cases.

  #definition("Expected value")[
    For a random variable with possible values $x_1,...,x_m$, the expected value or mean is
    $ mu=E(X)=sum_(i=1)^m x_i P(X=x_i). $
    Multiply each value by its probability and add the contributions. The result has the same units as the variable.
  ]

  #block(breakable: false)[
    #example("6.5", title: "Can we expect an impossible score?", solution: [
      The weighted average is $E(X)=0(0.10)+1(0.60)+2(0.30)=1.20$ points. The most likely score is 1, with probability 0.60. An average of 1.2 points can describe a collection of games even though no single game gives 1.2 points.
    ])[Calculate the mean score without replacement. Which score is most likely?]
  ]

  #block(breakable: false)[
    #activity([6.5])[Calculate $E(Z)$ for play with replacement. Explain why shifting 0.06 of the mass from 1 to 0 and another 0.06 from 1 to 2 has this effect.]
  ]

  #pagebreak(weak:true)
  #h3[From a model mean to a running average]

  Suppose the club restores the original bag after every game and mixes it thoroughly. Within each game the two draws are made without replacement. In $n$ games let $n_0,n_1,n_2$ count how often the three scores occur.

  The observed average score is
  $ frac(0 n_0+1 n_1+2 n_2,n)=0 frac(n_0,n)+1 frac(n_1,n)+2 frac(n_2,n). $
  As in Section 3, in a long run of independent games under the same conditions, the relative frequencies tend to settle near their model probabilities. This explains why the observed average tends to settle near $E(X)$.

  #block(breakable: false)[
    #example("6.6", title: "A short run", solution: [
      The scores 0 and 1 occur once each, and 2 occurs three times. The observed weights are 0.20, 0.20 and 0.60. The mean is $7/5=1.4$ points. The player scored two more frequently than the model proportion of 0.30. A short record can differ substantially from the model.
    ])[A player scores 1, 2, 0, 2 and 2. Find the average and compare the frequency weights with the model weights.]
  ]

  #block(breakable: false)[
    #activity([6.6])[In the next five games the player scores 1, 1, 0, 1 and 2. Find the average across all ten games. Does agreement with the predicted mean imply that the observed frequencies match the distribution?]
  ]

  The organiser and the player in the opening question can both be right. A mean of 1.2 describes the scoring rule and the probability model. It makes no promise about any particular sequence of five or ten games.


  #pagebreak(weak:true)
  #h2[Variability of random quantities]

  Both games have the same mean. Yet a player who needs exactly one point would prefer the game without replacement. To describe how the scores spread out around the mean, begin by measuring how far each score falls above or below it.

  #chart(4,[Score $x$],[0],[1],[2],
    [Deviation $x-1.2$],[$-1.2$],[$-0.2$],[0.8],
    [Distance $|x-1.2|$],[1.2],[0.2],[0.8],
    [Squared distance],[1.44],[0.04],[0.64])

  #block(breakable: false)[
    #example("6.7", title: "Why not average the deviations?", solution: [
      The calculation gives
    $ (-1.2)(0.10)+(-0.2)(0.60)+(0.8)(0.30)
    =-0.12-0.12+0.24=0. $
    The negative contributions cancel the positive one. In fact every score differs from 1.2, so this zero tells us very little about the spread.
    ])[Take the signed deviations for the game without replacement. Find their weighted average. Would a value of zero mean that every score was equal to the mean?]
  ]

  #block(breakable: false)[
    #activity([6.7])[Repeat the signed calculation for $Z$ with weights 0.16, 0.48 and 0.36. Then calculate the weighted average of the absolute distances for both games. Which game has the larger average distance?]
  ]

  Absolute values avoid cancellation. Squaring also does this and gives greater weight to larger distances. For example, a distance of 0.8 is four times a distance of 0.2, but its square is sixteen times as large.

  #pagebreak(weak:true)
  #h3[Variance as a weighted average]

  #definition("Variance")[
    For a finite random variable $X$ with mean $mu=E(X)$, the variance is the expected squared distance from the mean.
    $ "Var"(X)=E((X-mu)^2)=sum_(i=1)^m (x_i-mu)^2 P(X=x_i). $
    Each contribution is non-negative. A constant score has variance zero.
  ]

  #block(breakable: false)[
    #example("6.8", title: "Scoring without replacement", solution: [
      Use $mu=1.2$ and multiply the squared distances by their probabilities.
    #chart(4,[$x$],[$(x-mu)^2$],[$P(X=x)$],[Contribution],
      [0],[1.44],[0.10],[0.144],
      [1],[0.04],[0.60],[0.024],
      [2],[0.64],[0.30],[0.192])
    Adding the last column gives $0.360$ square points. Zero is the most distant score, but two occurs three times as often and contributes more to the weighted sum.
    ])[Calculate the variance of $X$. Which score contributes most to the variance?]
  ]

  #block(breakable: false)[
    #activity([6.8])[Find the variance with replacement by keeping the squared distances and changing the probability column. Explain why reusing the distances is legitimate.]
  ]

  Notice the order of operations. Square the deviations first and then average. Averaging the signed deviations first and squaring afterwards would give zero for both games.

  #pagebreak(weak:true)
  #h3[Standard deviation and the scale of a score]

  If a quantity is measured in minutes, its variance is measured in square minutes. To express the spread on the original scale we take the square root.

  #definition("Standard deviation")[
    The standard deviation of $X$ is the non-negative square root of its variance,
    $ sigma_X=sqrt("Var"(X)). $
    It is a measure of spread in the units of $X$.
  ]

  #block(breakable: false)[
    #example("6.9", title: "Comparing the two games", solution: [
      Without replacement $sigma_X=sqrt(0.36)=0.60$ points. With replacement $sigma_Z=sqrt(0.48) approx 0.693$ points. Both means are 1.2. The second graph moves probability from the closest score, 1, to the two more distant scores. The larger standard deviation reflects this change.
    ])[Find both standard deviations. How could you explain the difference to someone who has seen only the two probability graphs?]
  ]

  #compare()

  #block(breakable: false)[
    #activity([6.9])[Suppose the organiser doubles every score in the game without replacement. Find the new mean, variance and standard deviation. Explain why the variance increases by a factor of four.]
  ]

  A standard deviation is neither a maximum distance nor a guarantee about the next score. In the first game, scoring zero puts the player 1.2 points below the mean, twice the standard deviation.

  #pagebreak(weak:true)
  #h2[Elementary probabilistic models]

  Sometimes the only question is whether a target was reached. A player wins a badge for drawing at least one red in the game without replacement. The three scores can now be reduced to two results.

  #definition("Bernoulli experiment")[
    A Bernoulli experiment has two recorded results, called success and failure. The associated variable $I$ takes value 1 on success and 0 on failure. If the success probability is $p$, then
    $ P(I=1)=p, quad P(I=0)=1-p. $
    We choose what to call a success according to the question.
  ]

  #block(breakable: false)[
    #example("6.10", title: "A badge for at least one red", solution: [
      The badge event is $X>=1$. Only BB fails, so $p=1-0.10=0.90$. A game awards either zero or one badge. Its expected award is $0(0.10)+1(0.90)=0.90$ badges. Two reds still earn just one badge.
    ])[Express the badge rule in terms of $X$. Find the probability of a badge and the mean number of badges per game.]
  ]

  #block(breakable: false)[
    #activity([6.10])[Change the badge rule to exactly one red. Find the new mean and variance of the badge variable. Which original score values does the badge record now merge?]
  ]

  For any event $A$, the variable that equals 1 on $A$ and 0 elsewhere is its *indicator*. Its mean is $0(1-p)+1 times p=p$, where $p=P(A)$. Thus an average of indicators in a record of games is precisely the relative frequency of the event.

  #pagebreak(weak:true)
  #h3[Counting successes in repeated trials]

  Consider a new game. Draw one counter, record its colour, replace it and mix the bag. Repeat until you have made three draws. Assume each draw is independent of the preceding results. Each trial has red probability $p=3/5$.

  #block(breakable: false)[
    #example("6.11", title: "Exactly two reds in three draws", solution: [
      The paths are RRB, RBR and BRR. Each contains two factors of $3/5$ and one of $2/5$, in different orders. Each therefore has probability $18/125$. The paths are disjoint, giving
    $ P(K=2)=binom(3,2)(3/5)^2 (2/5)=54/125. $
    The coefficient counts the choices of two positions for the reds.
    ])[Let $K$ count red results. List the paths giving $K=2$ and calculate their total probability.]
  ]

  #chart(4,[$k$],[Paths],[Weight per path],[$P(K=k)$],
    [0],[1],[$8/125$],[$8/125$],
    [1],[3],[$12/125$],[$36/125$],
    [2],[3],[$18/125$],[$54/125$],
    [3],[1],[$27/125$],[$27/125$])

  #block(breakable: false)[
    #activity([6.11])[Check the total mass in the table. Find $P(K>=2)$ and $E(K)$. How does this mean compare with three times the red probability?]
  ]

  The path counts are row three of Pascal's triangle. Just as in the expansion of $(a+b)^3$, we choose which positions supply the first factor and which supply the second.

  #pagebreak(weak:true)
  #h3[When does the binomial model apply?]

  #definition("Binomial model")[
    Fix a number $n$ of independent Bernoulli trials, each with the same success probability $p$. Let $K$ count successes. For $0<p<1$ and $k=0,1,...,n$,
    $ P(K=k)=binom(n,k)p^k (1-p)^(n-k). $
    Each sequence with $k$ successes has the same probability, and $binom(n,k)$ counts these sequences. If $p=0$ or $p=1$, the count is always 0 or always $n$, respectively.
  ]

  Adding the masses gives the binomial expansion of $(p+(1-p))^n=1$. This checks that we have accounted for all possible counts.

  #block(breakable: false)[
    #example("6.12", title: "Same bag, different experiment", solution: [
      The formula predicts $(2/5)^3=8/125$ for zero reds. But only two blue counters are available, so three blues are impossible. The draws are dependent. Of the $binom(5,3)=10$ equally likely selections, $binom(3,2)binom(2,1)=6$ have two reds. The probability is $6/10$.
    ])[A player uses the binomial formula for three draws without replacement. Test the prediction for zero reds. Then calculate the probability of exactly two reds using selections.]
  ]

  #block(breakable: false)[
    #activity([6.12])[Instead play four separate two-draw games. Within each game draw without replacement. Restore the bag and mix thoroughly between independent games. A success means exactly one red in a game. Find the probability of exactly three successful games. What is one trial here?]
  ]

  Deciding what constitutes one trial is part of building the model. A rule about replacing counters has different consequences depending on whether we count draws or complete games.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 6]

  *From an outcome to a value.* A random variable is a function. To find $P(X=x)$, collect all outcomes producing $x$ and add their probabilities.

  *From values to a distribution.* A discrete probability distribution assigns non-negative masses with total 1. A bar graph shows how the mass is distributed among the possible values.

  *From a distribution to a mean.* For the finite models in this section,
  $ mu=E(X)=sum_x x P(X=x). $
  The sum runs over the possible values. The mean need not be one of them. It describes the average we expect over many independent repetitions under a fixed model.

  *From a mean to a measure of spread.* Compute the squared distance of each value from the mean. Average using the original probability weights and take the square root to recover the original units.
  $ "Var"(X)=sum_x (x-mu)^2 P(X=x), quad sigma_X=sqrt("Var"(X)). $

  *From one trial to a count.* A Bernoulli variable records a success as 1 and a failure as 0. For a fixed number of independent trials with a common success probability, count the positions of the successes and multiply by the probability of one such sequence.

  #panel([Back to the games club])[
    Both rules give 1.2 points on average. Without replacement, the standard deviation is 0.60 points. With replacement it is about 0.69 points. A player who wants exactly one red prefers the first rule. A player who wants two reds prefers the second.
  ]

  In Section 7 we turn to recorded data. We will ask how to organise and summarise observations when the probabilities that produced them may be unknown.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 6]

  Give the possible values of each new variable and justify the probabilities you use.

  #block(breakable: false)[
    #prompt([6.1])[Two coins give four equally likely ordered results. Let $X$ count heads and $Y$ be 1 if the two faces match and 0 otherwise. List both functions on the four results. Can you recover $X$ from $Y$?]
  ]

  #block(breakable: false)[
    #prompt([6.2])[Two dice give 36 equally likely ordered pairs. Let $M$ be the larger face value, using the common value for a double. Find $P(M<=3)$ and $P(M=3)$.]
  ]

  #block(breakable: false)[
    #prompt([6.3])[A variable takes values $-1,0,2$ with respective masses $q,2q,0.4$. Determine $q$, sketch the probability bars and find the probability of a non-negative value.]
  ]

  #block(breakable: false)[
    #prompt([6.4])[A fair die awards 6 points for a 6, 2 points for a 4 or 5, and zero otherwise. Find the mean award. What entry fee in points would give zero mean net gain?]
  ]

  #block(breakable: false)[
    #prompt([6.5])[A machine takes 2, 3 or 5 minutes with probabilities 0.5, 0.3 and 0.2. Find its expected time. A record of ten jobs has counts 4, 5 and 1 respectively. Compare the observed mean with the prediction.]
  ]

  #block(breakable: false)[
    #prompt([6.6])[Game A always pays 3 points. Game B pays 0 or 6 with equal probability. Compare their means and standard deviations. Which offers a chance of at least 5 points?]
  ]

  #pagebreak(weak:true)
  #h3(numbered:false)[Spread and repeated trials]

  #block(breakable: false)[
    #prompt([6.7])[A variable takes values 0, 1 and 4 with probabilities 0.25, 0.50 and 0.25. Find its mean, variance and standard deviation. Which value contributes most to the variance?]
  ]

  #block(breakable: false)[
    #prompt([6.8])[Add five points to every score in Exercise 6.7. Find the new mean and standard deviation without computing the entire table again. Explain your method.]
  ]

  #block(breakable: false)[
    #prompt([6.9])[An indicator $I$ is 1 with probability $p$ and 0 otherwise. Starting from the squared deviations, show that its variance is $p(1-p)$. Find the standard deviation for $p=0.20$.]
  ]

  #block(breakable: false)[
    #prompt([6.10])[Five independent shots each hit a target with probability 0.4. Let $H$ count hits. Find the probabilities of exactly two hits and of at least one hit. Explain the coefficient in the first calculation.]
  ]

  #block(breakable: false)[
    #prompt([6.11])[Four cards are drawn uniformly without replacement from six red and four black cards. A student models the number of red cards using four independent trials with $p=0.6$. Compare the predicted and actual probabilities of four reds.]
  ]

  #block(breakable: false)[
    #prompt([6.12])[Three independent attempts each succeed with probability $1/4$. Construct the distribution of the number of successes. Compute the expected count from the table and compare it with the most likely count or counts.]
  ]

]
