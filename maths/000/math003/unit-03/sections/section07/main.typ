#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))
#let rust=rgb("#aa4821")
#let scores=(1,2,0,2,2,1,1,0,1,2)
#let times=(3,5,2,6,4,4,14,3,4,5)
#let plot(kind,data,xs,ys,caption,base:0)=block(width:57mm,height:54mm,{
  let xx(v)=(8+46*(v - xs.first())/(xs.last() - xs.first()))*1mm
  let yy(v)=(40 - 35*(v - base)/(ys.last() - base))*1mm
  let tag(x,y,t)=place(top+left,dx:x - 4mm,dy:y,box(width:8mm,align(center,text(size:8pt,str(t)))))
  for y in ys {
    tag(4mm,yy(y)-1.8mm,y)
    place(top+left,line(start:(8mm,yy(y)),end:(54mm,yy(y)),stroke:0.45pt+rgb("#afc8bf")))
  }
  for x in xs {if kind=="bar" {if x < 2 {tag(xx(x+0.5),41.5mm,x+0.5)}} else {tag(xx(x),41.5mm,x)}}
  if kind in ("bar","hist") {
    let w=46mm/data.len()
    for (i,n) in data.enumerate(){
      if n>base {
        let gap=if kind=="bar" {w*0.19} else {0pt}
        place(top+left,dx:8mm+i*w+gap,dy:yy(n),rect(width:w - 2*gap,height:40mm - yy(n),fill:if kind=="bar" {ink} else {rgb("#b5e0ca")},stroke:0.55pt+ink))
      }
    }
  } else {
    for (i,p) in data.enumerate(){
      let (x,y)=p
      if kind=="line" and i>0 {
        let prev=data.at(i - 1)
        place(top+left,line(start:(xx(prev.first()),yy(prev.last())),end:(xx(x),yy(y)),stroke:0.8pt+ink))
      }
      place(top+left,dx:xx(x)-1mm,dy:yy(y)-1mm,circle(radius:1mm,fill:if kind=="scatter" {rust} else {ink}))
    }
  }
  place(top+left,dy:47mm,box(width:57mm,align(center,text(size:9pt,caption))))
})
#let pair(a,b)=align(center,grid(columns:2,column-gutter:6mm,a,b))
#let scatter(pts)=plot("scatter",pts,(0,2,4,6,8),(0,2,4,6,8),[Practice rounds])
#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Descriptive Statistics and Data]

  The games club has twenty minutes left. Can it fit in four more games? One organiser says that a typical game takes four minutes. Another says that the last ten games took fifty minutes altogether. Could both reports be accurate?

  #h2[Understanding data]

  Here are the ten scores from Section 6, in playing order. We have added illustrative times in minutes, rounded to the nearest minute. The times are invented for this investigation.

  #chart(11,[Game],..range(1,11).map(str),[Score],..scores.map(str),[Time],..times.map(str))

  #definition("Observations and variables")[
    An observational unit is the individual object or occasion being studied. A statistical variable is a characteristic recorded for each unit. The values recorded for one unit form an observation. A population comprises all the units of interest. A sample is the collection of units examined to learn about that population.
  ]

  #block(breakable: false)[
    #example("7.1", title: "What does one column represent?", solution: [
      Each unit is a game. The population of interest consists of all games of this type during the season. These ten games form our sample. Game 7 scored one point and took about 14 minutes. The number 7 identifies its position in the record.
    ])[The committee wants to plan games throughout the season. Identify the units, the population and the sample. Describe the seventh observation.]
  ]

  A score is a discrete numerical variable. Duration is continuous because a game can finish between any two whole minutes. Rounding affects its recorded precision. A category such as the room name labels a group.

  #block(breakable: false)[
    #activity([7.1])[The club adds a room code, the number of players and the first counter colour. Classify each variable. Would numbering the rooms make the average room code meaningful?]
  ]

  #pagebreak(weak:true)
  #h2[Organising and representing data]

  A frequency table answers “how often?” A relative frequency divides each count by the total number of observations. We can use the same layout to compare records of different lengths.

  #chart(4,[Score],[0],[1],[2],[Frequency],[2],[4],[4],
    [Relative frequency],[0.20],[0.40],[0.40])

  #block(breakable: false)[
    #example("7.2", title: "What disappears in a table?", solution: [
      Eight out of ten games scored at least one point. The two zeros could occupy any two positions without changing a single frequency. We need the original order to see that they occurred in games 3 and 8.
    ])[How many games scored at least one point? Could you use the frequency table alone to decide whether the two zeros occurred consecutively?]
  ]

  #pair(plot("bar",(2,4,4),(-0.5,0.5,1.5,2.5),(0,1,2,3,4),[Score]),
    plot("line",range(10).map(i=>(i+1,scores.at(i))),(1,2,3,4,5,6,7,8,9,10),(0,1,2),[Game number]))

  The bar chart on the left counts games at each score. The line graph on the right shows the score in playing order. The segments guide the eye between successive games. No score was recorded between games.

  #block(breakable: false)[
    #activity([7.2])[The club reverses the order of the ten columns. Which graph changes? Find the first three points of the new line graph. Would a line graph be appropriate for comparing three room names?]
  ]

  #pagebreak(weak:true)
  #h3[Grouping measurements into intervals]

  A histogram groups numerical measurements into adjacent intervals. We use intervals that include the left endpoint and exclude the right. A recorded time of 4 minutes goes into $[4,6)$.

  #block(breakable: false)[
    #example("7.3", title: "Building a histogram", solution: [
      In ascending order the times are
    $ 2,3,3,4,4,4,5,5,6,14. $
    The counts from $[0,2)$ through $[14,16)$ are 0, 3, 5, 1, 0, 0, 0 and 1. The final game in the sorted list occupies a bin of its own. The empty bins preserve its distance from the rest.
    ])[Group the ten recorded times into intervals of width two minutes starting at zero. What happens to the 14-minute game?]
  ]

  #let bins(w)=range(0,16,step:w).map(a=>times.filter(t=>a <= t and t < a+w).len())
  #pair(plot("hist",bins(2),(0,2,4,6,8,10,12,14,16),(0,1,2,3,4,5),[Minutes, width 2]),
    plot("hist",bins(4),(0,4,8,12,16),(0,1,2,3,4,5,6),[Minutes, width 4]))

  Both vertical scales show counts. Within each graph the widths are equal, so bar areas are proportional to counts. With unequal widths, use frequency divided by width as the height to preserve that property.

  #block(breakable: false)[
    #activity([7.3])[Read the four frequencies from the second histogram. Can you tell from that graph alone how many times were exactly 4 minutes? Explain what information was lost.]
  ]

  #pagebreak(weak:true)
  #h2[Measures of central tendency]

  What does a typical game look like? The answer depends on whether we are sharing out the total time, looking for the middle observation or asking which duration appeared most often.

  #definition("Three measures of centre")[
    The arithmetic mean $bar(x)$ is the sum of the observations divided by their number. The median is the middle value after sorting, or the average of the two middle values for an even number of observations. A mode is a value with the highest frequency. Several values can tie.
  ]

  #block(breakable: false)[
    #example("7.4", title: "Four minutes or five?", solution: [
      The total is 50 minutes, giving a mean of $50/10=5$ minutes. The fifth and sixth sorted values are both 4. The median is therefore 4 minutes. The mode is also 4, with three observations. The first organiser can cite the median or mode. The second has correctly reported the total.
    ])[Find the mean, median and mode of the ten recorded times. Which report in the opening question can each organiser defend?]
  ]

  #block(breakable: false)[
    #activity([7.4])[Suppose a check of the original record shows that 14 was a typing error for 4. Recalculate all three measures. Which changed? Would an unusually long game alone justify making this correction?]
  ]

  For the rest of the section we keep the original 14. Four games at the observed mean would fill twenty minutes exactly. These ten observations give no guarantee that the next four games will fit.

  #pagebreak(weak:true)
  #h3[Weighting group means]

  The first six games took 24 minutes. The remaining four took 26 minutes. Imagine receiving only the group sizes and means. How much of the original calculation can you recover?

  #chart(4,[Games],[Count],[Mean in min],[Total in min],
    [1 to 6],[6],[4],[24],[7 to 10],[4],[6.5],[26])

  #block(breakable: false)[
    #example("7.5", title: "Combining two reports", solution: [
      That calculation gives the two groups equal influence. To give each game equal influence, reconstruct each total and divide by the combined count.
    $ bar(x)=frac(6 times 4+4 times 6.5,6+4)=5. $
    The first mean receives more weight because it describes more games.
    ])[An organiser averages 4 and 6.5 to obtain 5.25 minutes. Why does the result differ from the overall mean?]
  ]

  A *weighted mean* with non-negative weights $w_i$ of positive total is
  $ frac(sum_i w_i x_i,sum_i w_i). $
  The weights may be counts. Dividing them by their total turns them into relative frequencies, as in the observed score average in Section 6.

  #block(breakable: false)[
    #activity([7.5])[A second evening has 15 games with a mean of 6 minutes. Combine this record with the first ten games. Can you also recover the median of all 25 games from the two means and group sizes?]
  ]

  #pagebreak(weak:true)
  #h2[Measures of dispersion]

  Return to the sorted times. Separate the lower five observations from the upper five and locate the middle of each half.

  #chart(5,[2],[3],[3],[4],[4],[4],[5],[5],[6],[14])

  #definition("Range and quartiles")[
    The range is the maximum minus the minimum. The quartiles $Q_1,Q_2,Q_3$ describe the lower quarter, middle and upper quarter positions. Here $Q_2$ is the median. We take the medians of the two halves for $Q_1$ and $Q_3$, omitting the overall middle observation when the size is odd. The interquartile range is $"IQR"=Q_3-Q_1$.
  ]

  #block(breakable: false)[
    #example("7.6", title: "Describing the middle half", solution: [
      The range is $14-2=12$ minutes. The two halves have medians 3 and 5, giving an interquartile range of $5-3=2$ minutes. Raising the maximum increases the range to 22 minutes. The middle positions and quartiles stay fixed.
    ])[Find the range and interquartile range. How would they respond if the longest time rose from 14 to 24 minutes?]
  ]

  A percentile locates a value in an ordered distribution. For a requested percentile $p$ with $0<p<=100$, we use the nearest-rank convention here. Take position $ceil(n p/100)$, rounding upwards and counting from 1. Different conventions can give different answers on small datasets. Use the stated halves rule for quartile questions.

  #block(breakable: false)[
    #activity([7.6])[Find the 90th and 95th percentiles of the recorded times using this rule. Explain why a five-point change in the requested percentile produces such a large jump.]
  ]

  #pagebreak(weak:true)
  #h3[Measuring spread around the mean]

  To use every observation, measure its deviation from $bar(x)$. The mean absolute deviation averages the absolute distances. Descriptive variance averages the squared distances.

  #chart(5,[$x$],[Count $f$],[$x-5$],[$f |x-5|$],[$f(x-5)^2$],
    [2],[1],[$-3$],[3],[9],
    [3],[2],[$-2$],[4],[8],
    [4],[3],[$-1$],[3],[3],
    [5],[2],[0],[0],[0],
    [6],[1],[1],[1],[1],
    [14],[1],[9],[9],[81],
    [Total],[10],[—],[20],[102])

  #block(breakable: false)[
    #example("7.7", title: "How much does the long game contribute?", solution: [
      The mean absolute deviation is $20/10=2$ minutes. The variance is $102/10=10.2$ square minutes. Its square root is the standard deviation, about 3.19 minutes. The 14-minute game contributes 81 of the 102 squared units, almost four fifths of the total.
    ])[Calculate the mean absolute deviation, descriptive variance and standard deviation. Interpret the units.]
  ]

  #panel([Which denominator?])[
    To describe the complete list in front of us, divide $sum_i (x_i-bar(x))^2$ by $n$. When estimating a population variance from an independent random sample with the same distribution, the corrected sample variance uses $n-1$ for $n>1$. Here it would give $102/9 approx 11.33$ square minutes. MATH140 and MATH250 develop the estimation theory.
  ]

  #block(breakable: false)[
    #activity([7.7])[For the list 2, 4, 6 find both variances and the descriptive standard deviation. Why must the corrected variance be larger for this list?]
  ]

  #pagebreak(weak:true)
  #h2[Relationships between variables]

  Suppose we record the number of practice rounds and the number of puzzles solved in a fixed time for each of several players. A *paired observation* keeps the two measurements for the same player together. On a scatter plot each point represents one player.

  #pair(scatter(((1,1),(2,3),(3,2),(4,4),(5,6),(6,5),(7,7))),
    scatter(((1,7),(2,5),(3,6),(4,4),(5,2),(6,3),(7,1))))

  The vertical axis gives the number of puzzles solved. These illustrative groups have the same seven practice counts and the same seven scores. Look at the direction of the pattern in each group.

  #block(breakable: false)[
    #example("7.8", title: "Can two lists of means show the relationship?", solution: [
      Both means are 4 in both groups. On the left, larger practice counts generally accompany larger scores, a positive association. On the right, larger practice counts generally accompany smaller scores, a negative association. Separate means discard the pairing that distinguishes the groups.
    ])[Compare the two groups. What would we miss if we reported only the mean practice count and the mean score?]
  ]

  #block(breakable: false)[
    #activity([7.8])[The left group includes the point $(5,6)$. Explain its meaning. A student sorts the two columns separately and then pairs entries in order. Describe the new graph and explain the error.]
  ]

  #pagebreak(weak:true)
  #h3[Looking beyond a straight line]

  Linear correlation describes the direction and strength of a straight-line association. Points close to a rising line suggest strong positive correlation. A weak linear correlation can hide a regular curved pattern.

  #pair(scatter(((1,1),(2,4),(3,6),(4,7),(5,6),(6,4),(7,1))),
    scatter(((1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(8,0))))

  Again the vertical axis gives puzzles solved. The two groups are illustrative. Before explaining a pattern, check what happens at both ends of the horizontal scale.

  #block(breakable: false)[
    #example("7.9", title: "A curve and an unusual player", solution: [
      The left scores rise and then fall symmetrically. A single straight line misses the peak at four rounds. On the right, the first six points lie exactly on a rising line. The final point departs sharply from that pattern. It is an outlier and is influential because including it changes the apparent linear relationship substantially.
    ])[Describe the left plot. On the right, what happens to the apparent trend if you cover the point $(8,0)$?]
  ]

  #block(breakable: false)[
    #activity([7.9])[A coach concludes from the rising pattern in the first six points that extra practice causes higher scores. Give another explanation and suggest a way to investigate the unusual observation before deciding how to report it.]
  ]

  Association alone does not establish causation. For a more informative comparison, the club could randomly assign willing players to different amounts of practice, give them equivalent puzzles and keep the playing time the same.

  #pagebreak(weak:true)
  #h2[Statistical reasoning and misleading conclusions]

  An organiser wants to know what fraction of visitors finish a puzzle within five minutes. The stopwatch is available only at the final table, which players reach after winning two earlier rounds.

  #block(breakable: false)[
    #example("7.10", title: "Who is missing?", solution: [
      The observed proportion is $18/24=0.75$ among the timed finalists. Other visitors had no chance to enter the record. Stronger players may be overrepresented. Timing more finalists can describe finalists more precisely while leaving this selection bias intact.
    ])[At the final table, 18 of 24 players finish within five minutes. What can the organiser report? Would timing 240 finalists solve the problem?]
  ]

  #definition("Selection bias")[
    Selection bias arises when the way observations enter a sample systematically favours some outcomes or groups relevant to the question. A large sample can still be unrepresentative of the target population.
  ]

  #block(breakable: false)[
    #activity([7.10])[Suggest a sampling plan for all visitors. If a recorded time is 5 minutes to the nearest minute, can it be classified with certainty as at most five minutes? Give two actual times that support your answer.]
  ]

  The recorded fraction is a fact about the observed group. Using it as a probability for a future visitor adds assumptions about selection, the timing method and whether the conditions will be similar.

  #pagebreak(weak:true)
  #h3[Reading a headline and its scale]

  Two evenings each had 200 attempts. On the first evening 80 attempts succeeded. On the second, 90 succeeded. The organiser reports a 12.5% increase in the success rate. A player says the increase was only five percentage points.

  #let rates(low)=block(width:55mm,height:49mm,{
    let y(t)=(40 - 34*(t - low)/(50 - low))*1mm
    for v in (if low==0 {(0,10,20,30,40,50)} else {(35,40,45,50)}) {
      place(top+left,dy:y(v)-2mm,text(size:8pt,str(v)+"%"))
      place(top+left,line(start:(10mm,y(v)),end:(54mm,y(v)),stroke:0.4pt+ink))
    }
    for (i,t) in (40,45).enumerate(){
      place(top+left,dx:(15+21*i)*1mm,dy:y(t),rect(width:12mm,height:40mm - y(t),stroke:none,fill:if low==0 {ink} else {rust}))
      place(top+left,dx:(15+21*i)*1mm,dy:42mm,box(width:12mm,align(center,text(size:9pt,"Day "+str(i+1)))))
    }
  })
  #pair(rates(0),rates(35))

  #block(breakable: false)[
    #example("7.11", title: "Which report is accurate?", solution: [
      The rates are $80/200=40%$ and $90/200=45%$. The absolute change is five percentage points. Relative to the original rate the change is $(45-40)/40=0.125$, or 12.5%. On the right the bars start at 35%, so their visible lengths are in the ratio 5 to 10. The rate itself did not double.
    ])[Explain both figures. Why does the second chart make the change look so large?]
  ]

  #block(breakable: false)[
    #activity([7.11])[Suppose the second evening had 90 successes in 250 attempts instead. Compare the number of successes and the success rate with the first evening. Write one sentence that reports both changes.]
  ]

  For a bar chart, use a zero baseline when lengths encode magnitudes. Whenever a headline quotes a percentage change, identify the starting value and the population to which it refers.

  #pagebreak(weak:true)
  #h2[Course connections and synthesis]

  In the introduction we asked whether a player should choose 7 or 8 as a winning total. Return to the red and blue dice. Let $D=\{1,2,3,4,5,6\}$. Our set of possible outcomes is $D times D$. The function $T(r,b)=r+b$ assigns a total to each ordered pair.

  #chart(4,[Total],[Pairs],[Model probability],[Observed in 1000],
    [7],[6],[$6/36$],[157],
    [8],[5],[$5/36$],[141],
    [Other],[25],[$25/36$],[702])

  #block(breakable: false)[
    #example("7.12", title: "From a set to a decision", solution: [
      Counting equally likely pairs gives about 0.1667 for 7 and 0.1389 for 8. The observed proportions are 0.157 and 0.141. Both comparisons favour 7. For the next roll we rely on the assumption that all 36 pairs remain equally likely regardless of the earlier results. The record alone cannot establish that assumption.
    ])[Use the simulation from Section 3 to compare model probabilities with observed relative frequencies. What justifies choosing 7 for the next roll?]
  ]

  #block(breakable: false)[
    #activity([7.12])[After 200 simulated rolls there were 29 sevens and 30 eights. Find the relative frequencies in the remaining 800 rolls. Did the later rolls have to compensate for the early lead of 8?]
  ]

  The set tells us what can happen. Counting and the probability assumptions assign weights. The function turns pairs into totals. Statistics describes the record we obtained. Each step answers a different question about the same game.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 7]

  *Identify the units.* Say what one observation describes, what was measured and how units entered the sample. Record measurement precision and distinguish numerical values from category labels.

  *Choose a display.* Separate bars compare categories or discrete scores. Histograms group measurements into intervals. Line graphs preserve an ordered sequence. Scatter plots preserve the pairing of two numerical variables.

  *Choose a centre.* The mean shares out the total. The median locates the middle of an ordered record. The mode identifies a most frequent value. When combining group means, weight by group sizes.

  *Describe the spread.* The range uses both extremes. The interquartile range $Q_3-Q_1$ describes the width of the middle half. For $n$ observations with mean $bar(x)$, the mean absolute deviation and descriptive variance are respectively
  $ frac(1,n) sum_(i=1)^n |x_i-bar(x)| quad "and" quad frac(1,n) sum_(i=1)^n (x_i-bar(x))^2. $
  Taking the square root of the variance restores the original units.

  *Check the claim.* Look for selection bias, rounding, influential observations and misleading scales. Distinguish a change in percentage points from a relative change. A relationship between two recorded variables can have several explanations.

  #panel([At the end of Unit 3])[
    In the dice game, “six ordered pairs give 7” is a counting result. “The probability of 7 is one sixth” uses a model. “There were 157 sevens” describes a particular simulation. Decide which kind of statement you are making before choosing the evidence that supports it.
  ]

  In Unit 4 we will turn to proof. We will ask how a mathematical argument can establish a claim for every case covered by its assumptions.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 7]

  State units where appropriate. Use the median-of-halves convention for quartiles and the nearest-rank convention for percentiles.

  #block(breakable: false)[
    #prompt([7.1])[A library samples 40 loans made on Monday to describe all loans that month. It records a book code, the number of renewals and the time until return. Identify the units, population, sample and variable types. Give a possible source of bias.]
  ]

  #block(breakable: false)[
    #prompt([7.2])[A player records scores $0,1,2,1,1,0,2,1$. Construct a frequency table with relative frequencies. Choose displays for comparing counts and for locating consecutive equal scores.]
  ]

  #block(breakable: false)[
    #prompt([7.3])[A histogram uses intervals $[0,2)$, $[2,6)$ and $[6,8)$ minutes with frequencies 6, 8 and 4. Calculate heights that make bar areas equal to counts. Why is the tallest bar different from the most populated interval?]
  ]

  #block(breakable: false)[
    #prompt([7.4])[Six games take 3, 4, 4, 5, 6 and 20 minutes. Find the mean, median and mode. Replace 20 by 8 and compare. Which measure would you multiply by six to recover total time?]
  ]

  #block(breakable: false)[
    #prompt([7.5])[One room has 12 players averaging 7 points and another has 8 averaging 12 points. Find the combined mean. Why does averaging the two means give a different answer?]
  ]

  #block(breakable: false)[
    #prompt([7.6])[For the ordered data $1,2,3,4,6,8,9,11,19$, find the median, quartiles, range, interquartile range and 80th percentile.]
  ]

  #pagebreak(weak:true)
  #h3(numbered:false)[Interpreting evidence and connecting models]

  #block(breakable: false)[
    #prompt([7.7])[Four waits are 1, 3, 3 and 5 minutes. Calculate the mean absolute deviation, descriptive variance, descriptive standard deviation and corrected sample variance. Include units.]
  ]

  #block(breakable: false)[
    #prompt([7.8])[Plot the pairs $(1,2),(2,4),(3,6),(4,8),(9,1)$ for practice time and points. Describe the association with and without the last observation. Is removing it justified by the plot alone?]
  ]

  #block(breakable: false)[
    #prompt([7.9])[A training app surveys only users who completed every lesson. Of these, 84% say they improved. Explain why the claim “the app improves performance for 84% of new users” goes beyond the data. Suggest a better study.]
  ]

  #block(breakable: false)[
    #prompt([7.10])[The share of games completed on time rises from 60% to 72%. Give the absolute and relative changes. A bar chart starts at 54%. Compare the visible bar heights with the actual rate ratio.]
  ]

  #block(breakable: false)[
    #prompt([7.11])[Select two counters uniformly without replacement from three red and two blue. Let $X$ count reds. Derive its distribution using combinations. In 50 games the counts for 0, 1 and 2 reds are 4, 32 and 14. Compare the means and the probability and frequency of exactly one red.]
  ]

  #block(breakable: false)[
    #prompt([7.12])[A model treats each round as three independent fair coin tosses. In 80 rounds, the counts for 0, 1, 2 and 3 heads are 8, 28, 34 and 10. Derive the model probabilities, compare the mean counts of heads and assess the claim that the record proves the coin favours heads.]
  ]

]
