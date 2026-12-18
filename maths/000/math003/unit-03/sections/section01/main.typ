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
#let tree() = align(center,block(width:93mm,height:51mm,{
  let node(x,y,t)=place(left+top,dx:x*1mm,dy:y*1mm-2.6mm,box(width:12mm,height:5.2mm,fill:pale,align(center+horizon,t)))
  let edge(x,y,u,v)=place(left+top,line(start:(x*1mm,y*1mm),end:(u*1mm,v*1mm),stroke:0.8pt+ink))
  for (i,a) in ("A","B").enumerate() {
    let y=12+27*i
    edge(12,25.5,34,y)
    node(34,y,a)
    for j in range(3) {
      let z=y+9*(j - 1)
      edge(46,y,73,z)
      node(73,z,a+str(j+1))
      place(left+top,dx:61mm,dy:(y+(z - y)*0.63 - 2.3)*1mm,box(fill:white,inset:1pt,text(size:9pt,str(j+1))))
    }
  }
  node(0,25.5,[Start])
}))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Fundamental Counting Principles]

  #h2[Understanding counting problems]

  Suppose the dice have landed. You can photograph them, write down the two numbers or record just the total. Those records preserve different amounts of information. Which one will answer the question you have in mind?

  #definition("Outcome and count")[
    An outcome is one possible result, described at the level of detail specified by the question. The number of distinct elements of a finite set $S$ is its cardinality, written $|S|$. An exhaustive list includes every possible outcome. To count by the length of a list, each outcome must appear exactly once.
  ]

  #block(breakable: false)[
    #example("1.1", title: "One total, several outcomes", solution: [
      For a red value $r$, the blue value must be $7-r$. Taking $r$ from 1 to 6 gives
    $ (1,6), (2,5), (3,4), (4,3), (5,2), (6,1). $
    Each blue value is allowed. Every possible red value occurs once, and no two entries have the same first coordinate. There are six outcomes and one total.
    ])[Record the red die first and the blue die second. List all outcomes giving a total of 7. How do you know when to stop?]
  ]

  #block(breakable: false)[
    #activity([1.1])[List the ordered pairs giving a total of 8. Which red value fails? Explain why exchanging the numbers in $(4,4)$ cannot add an outcome.]
  ]

  #pagebreak(weak:true)
  #h3[Making omissions visible]

  Arrange the possible red values down the left and the blue values across the top. The number inside each cell is the sum. Trace the two highlighted diagonals with a finger.

  #dice()

  #block(breakable: false)[
    #example("1.2", title: "Reading the grid", solution: [
      The row and column together identify the outcome. Each pair has a unique cell. Six cells contain 7 and five contain 8. If all 36 cells are equally likely, choosing 7 gives the better chance. The grid alone cannot tell us whether the dice actually make all cells equally likely.
    ])[Why can we count cells even though the same number occurs in several places? What does this tell us about the game?]
  ]

  #block(breakable: false)[
    #activity([1.2])[A player lists $(4,6),(5,5),(6,4),(4,6)$ for a total of 10. Use the grid to check for omissions and duplicates. How many possibilities remain if the record keeps only the smaller and larger values in that order?]
  ]

  The recorded total compresses a whole diagonal into one number. Giving every total the same chance would give the single cell containing 2 as much weight as all six cells containing 7 together.

  #pagebreak(weak:true)
  #h2[The addition principle]

  Imagine covering the grid with a sheet of paper and uncovering one diagonal at a time. When you reveal the cells containing 8, can you uncover a cell already counted for 7?

  #definition("Addition principle")[
    Two sets are disjoint if they have no common element. If a finite collection of outcomes splits into disjoint parts, its size is the sum of their sizes. For two finite sets,
    $ A inter B=emptyset quad ==> quad |A union B|=|A|+|B|. $
  ]

  #block(breakable: false)[
    #example("1.3", title: "Two winning totals", solution: [
      A pair has only one total, so the two winning sets are disjoint. Joining their lists gives $6+5=11$ pairs. We know that every winner is included because the rule specifies exactly these two totals.
    ])[A new rule lets you win on either 7 or 8. How many ordered pairs win?]
  ]

  #block(breakable: false)[
    #activity([1.3])[Count the ordered pairs whose total is less than 5. Split the count by total and check it by grouping the same cells by red value.]
  ]

  For three or more parts, check every pair of parts for overlap. Having no outcome common to all three still allows an outcome to belong to two of them.

  #pagebreak(weak:true)
  #h3[Making the cases disjoint]

  The word “or” tells us which outcomes qualify. It leaves us to check whether the descriptions overlap. Throughout this section “or” allows both conditions to hold.

  #block(breakable: false)[
    #example("1.4", title: "A six on either die", solution: [
      The pair $(6,6)$ occurs in both lists. Keep all six pairs with a red 6. Then add only the pairs with a blue 6 and a red value below 6. There are five of these. The two cases account for $6+5=11$ winners.
    ])[Six cells have a red 6 and six have a blue 6. A player counts twelve winners. Find the extra entry and rewrite the rule as two disjoint cases.]
  ]

  #block(breakable: false)[
    #activity([1.4])[A pair wins if its two numbers are equal or its total is 8. Keep all doubles in the first case. Describe the second case and count the winners.]
  ]

  #panel([A test for a proposed split])[
    Choose an arbitrary winner. Can you always put it in a case? Can you put it in two cases? A successful split gives you a reason to answer yes to the first question and no to the second.
  ]

  #pagebreak(weak:true)
  #h2[The multiplication principle]

  At a games evening, each player receives a badge. Choose a letter from $L=\{A,B\}$ and then a digit from $D=\{1,2,3\}$. Follow a path from left to right to read one badge.

  #tree()

  #block(breakable: false)[
    #example("1.5", title: "Counting the ends of the branches", solution: [
      The branch starting with A has three endings. The branch starting with B has three different endings. Adding gives $3+3=6$. Both groups have size three, so we can also write $2 times 3=6$. Each complete path spells exactly one badge and each badge determines its path.
    ])[How many badges are available? Explain the count using both addition and multiplication.]
  ]

  #block(breakable: false)[
    #activity([1.5])[Redraw the tree with the digit chosen first. Keep the printed badge in letter–digit order. How many branches leave the starting point? How many leave each next point?]
  ]

  #pagebreak(weak:true)
  #h3[From paths to products]

  #definition("Multiplication principle")[
    If there are $m$ first choices and exactly $n$ continuations for each, there are $m n$ complete paths. This also counts outcomes provided each outcome corresponds to exactly one path. For more stages, multiply the numbers of choices when each stage has a fixed number of options for every preceding path.
  ]

  When the same set $D$ is available for every letter, the paths form the *Cartesian product* $L times D$. Its elements are ordered pairs $(l,d)$ with $l in L$ and $d in D$. Thus $|L times D|=|L| times |D|$.

  #block(breakable: false)[
    #example("1.6", title: "From two dice to ten", solution: [
      Every value on the first die can be followed by any of six values on the second. This gives $6 times 6=36$ ordered pairs. Each extra die extends every existing record in six ways. Ten dice give $6^10=60 thin 466 thin 176$ records.
    ])[Each die is labelled with its position in a row. How many records are possible with two dice? With ten?]
  ]

  #block(breakable: false)[
    #activity([1.6])[A badge has a letter from A, B, C, a digit from 0 to 4 and a circle or a square. How many badges are possible? How many have a square and an even digit?]
  ]

  Counting paths requires no assumption about their chances. A badge maker might favour A1 almost every time and still be able to print all six badges.

  #pagebreak(weak:true)
  #h2[Counting with restrictions]

  A keypad accepts three symbols chosen from 0, 1, 2 and 3. A code is a string of symbols, so 012 is a valid three-symbol code. As an ordinary number it would be written 12. This distinction matters whenever zero can come first.

  #block(breakable: false)[
    #example("1.7", title: "Three versions of a rule", solution: [
      With unrestricted repetition there are $4^3=64$ codes. With all symbols distinct the successive counts are 4, 3 and 2, giving 24. With unequal neighbours, only the last symbol used is forbidden at each new step. This gives $4 times 3 times 3=36$. The code 010 satisfies the last rule but fails the all-distinct rule.
    ])[Count codes when repetition is unrestricted, when all symbols must differ and when only neighbouring symbols must differ.]
  ]

  #chart(4,[Prefix],[Next symbols],[Choices],[Example],
    [01],[0, 2, 3],[3],[010],
    [02],[0, 1, 3],[3],[021],
    [13],[0, 1, 2],[3],[132])

  The table uses the unequal-neighbours rule. The list changes with the prefix. Its length stays at three, which is why the product works.

  #block(breakable: false)[
    #activity([1.7])[Using the same four digits, count ordinary three-digit numbers with all digits different. Explain why the second position has as many choices as the first.]
  ]

  #pagebreak(weak:true)
  #h3[Choosing a useful first step]

  A restriction on the final position can be easier to handle if we fill it first. The order in which we make decisions need not be the order in which the answer is written.

  #block(breakable: false)[
    #example("1.8", title: "An even number with distinct digits", solution: [
      The final digit is 0 or 2. With 0 fixed at the end, we have three choices for the first digit and two for the middle, giving six. With 2 fixed at the end, the first digit is 1 or 3. Two choices remain for the middle, giving four. The final digits separate the cases, so the answer is $6+4=10$.
    ])[How many three-digit even numbers can we make from 0, 1, 2 and 3 without repeating a digit?]
  ]

  #chart(2,[Ends in 0],[Ends in 2],
    [120, 130],[102, 132],
    [210, 230],[302, 312],
    [310, 320],[—])

  #block(breakable: false)[
    #activity([1.8])[Count the odd three-digit numbers under the same restrictions. Check your answer against the previous activity. Why can you multiply without splitting into two cases here?]
  ]

  #panel([When branches differ in size])[
    Write a count beside each first branch. If the counts differ, add the branch totals. You can still multiply within a branch whenever its next stages have fixed numbers of choices.
  ]

  #pagebreak(weak:true)
  #h2[Avoiding overcounting]

  At the games evening, 14 people play chess, 11 play cards and 5 play both. Two organisers each bring a list of names. How many name badges should they print for the players?

  #definition("Inclusion–exclusion for two sets")[
    For finite sets $A$ and $B$,
    $ |A union B|=|A|+|B|-|A inter B|. $
    An element in both sets is counted twice in the sum. Subtracting the intersection removes one copy. Elements belonging to only one set keep their single copy.
  ]

  #block(breakable: false)[
    #example("1.9", title: "Two lists of names", solution: [
      The two lists give $14+11-5=20$ people. Separately, nine play chess only, five play both and six play cards only. These three disjoint groups also give $9+5+6=20$.
    ])[Count the players and check your answer by separating the lists into disjoint groups.]
  ]

  #block(breakable: false)[
    #activity([1.9])[Return to the dice. Count pairs with a red 6 or a total of 8. Identify the intersection explicitly. Then count pairs with a red 6 or a total of 5.]
  ]

  Equal answers can hide different reasoning. In the second count we could use the addition principle directly. The first count needs a correction for the common cell.

  #pagebreak(weak:true)
  #h3[Three overlapping sets]

  A third organiser brings a list of people who played a puzzle game. Let $A,B,C$ stand for chess, cards and puzzles respectively. Each pairwise intersection includes anyone who played all three games.

  #chart(4,[Games played],[Initial copies],[Copies removed],[Copies left],
    [One],[1],[0],[1],
    [Two],[2],[1],[1],
    [Three],[3],[3],[0])

  Someone who played all three appears on three lists and in all three pairwise intersections. After subtracting the pairwise counts, we have erased that person altogether. Restore one copy for each such player.

  $ |A union B union C| &= |A|+|B|+|C| \
    &quad - |A inter B|-|A inter C|-|B inter C| \
    &quad + |A inter B inter C|. $

  #block(breakable: false)[
    #example("1.10", title: "Restoring a missing player", solution: [
      Adding the lists gives 34 entries. Subtracting $5+4+3=12$ leaves 22. The two people who played all three have each lost every copy. Adding them back gives 24 distinct players.
    ])[There are 14 chess players, 11 card players and 9 puzzle players. The pair counts for chess and cards, chess and puzzles, and cards and puzzles are 5, 4 and 3. Two people played all three. How many played at least one game?]
  ]

  #block(breakable: false)[
    #activity([1.10])[With the same data, how many people played exactly two games? How many played chess alone?]
  ]

  #pagebreak(weak:true)
  #h3[Counting what is missing]

  Sometimes there are many ways to succeed and just one simple description of failure. For instance, a code containing at least one zero might have one, two or three zeros. A code that fails the condition uses only non-zero digits.

  #definition("Complementary counting")[
    Fix a finite universe $U$ of allowed outcomes. If $A subset.eq U$, its complement $U without A$ contains the outcomes outside $A$. The two parts are disjoint and cover $U$, so
    $ |A|=|U|-|U without A|. $
  ]

  #block(breakable: false)[
    #example("1.11", title: "A zero somewhere", solution: [
      There are $4^3=64$ codes, including those starting with zero. With no zero each position has three choices, giving $3^3=27$. The required count is $64-27=37$.
    ])[How many three-symbol codes from 0, 1, 2 and 3 contain at least one zero? Repetition is allowed.]
  ]

  #block(breakable: false)[
    #activity([1.11])[Check the answer by grouping codes according to the position of the first zero. Why would grouping by the position of a zero, without specifying “first”, cause a problem?]
  ]

  Try applying both methods to the two dice. At least one 6 occurs in $6+6-1=11$ pairs. Equally, there are $36-5^2=11$ pairs outside the five-by-five square containing no 6. The second approach extends easily to ten dice, where the answer is $6^10-5^10$.

  #pagebreak(weak:true)
  #h3[Combining the methods]

  The organiser changes the rules again. You win if the total is 7 or 8, or if at least one die shows 6. Before calculating, mark the winning cells on a copy of the grid. Which cells have you marked twice?

  #block(breakable: false)[
    #example("1.12", title: "Two ways to win the same game", solution: [
      The two diagonals contain eleven pairs altogether. The last row and last column together also contain eleven pairs. Four cells belong to both groups, namely $(1,6),(6,1),(2,6),(6,2)$. There are $11+11-4=18$ winners.

    For another count, keep the eleven pairs containing a 6. Inside the remaining five-by-five square there are four pairs totalling 7 and three totalling 8. This gives $11+4+3=18$.
    ])[Count the winning pairs. Check the count by first setting aside every pair containing a 6.]
  ]

  #block(breakable: false)[
    #activity([1.12])[Replace “at least one die shows 6” by “the dice show equal numbers”. Keep the two winning totals. Count the winning and losing pairs. A player argues that six new winning pairs have been added to the two diagonals. Which cell settles the disagreement?]
  ]

  #panel([What does a second count check?])[
    The first method corrects a repeated count. The second method prevents it by choosing disjoint regions. If the answers differ, look first at the cells where two winning rules meet.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 1]

  *Specify one outcome.* Say what is recorded, whether order matters and whether repetition is allowed. An exhaustive enumeration gives every outcome. Check that each appears just once.

  *Add across disjoint cases.* Each outcome must belong to exactly one case. For the dice, different totals give disjoint diagonals.

  *Multiply along successive choices.* If each of $m$ initial choices has $n$ continuations, there are $m n$ paths. Check that the paths correspond exactly to the outcomes. A change in the available options is harmless when their number stays fixed.

  *Use restrictions to guide the order of decisions.* For even numbers it can help to choose the last digit first. If the branches have different sizes, calculate their sizes separately and add.

  *Correct for overlaps.* Add the two set sizes and subtract the common part once. For three sets subtract all three pairwise intersections, then restore the triple intersection once.

  *Consider the complement.* To count outcomes satisfying “at least one”, it may be easier to count those satisfying “none” and subtract from the total.

  #panel([Back to the game])[
    If all ordered pairs are equally likely, choose 7 over 8. Six pairs give 7 and five give 8. The equal-likelihood assumption connects the count to the decision. A short run of games may still produce more eights than sevens.
  ]

  In Section 2 we will investigate a different source of repeated counting. If we select three players one at a time, how many paths through the choices lead to the same team?

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 1]

  Give a reason for each count. Unless stated otherwise, a roll records the red die first and the blue die second. Each has faces numbered 1 to 6.

  #block(breakable: false)[
    #prompt([1.1])[List the outcomes giving a total of 9. How many records remain if you sort the two entries into increasing order?]
  ]

  #block(breakable: false)[
    #prompt([1.2])[A player counts six ways to obtain an absolute difference of 2. Check the claim by listing outcomes in two disjoint groups.]
  ]

  #block(breakable: false)[
    #prompt([1.3])[Count the outcomes with total at most 4 or at least 10. Explain why the addition principle applies.]
  ]

  #block(breakable: false)[
    #prompt([1.4])[A café offers three sandwiches and two soups. A customer takes one sandwich or one soup, then one of four drinks. Draw a tree or describe its branches and count the lunches.]
  ]

  #block(breakable: false)[
    #prompt([1.5])[Two different players are to be captain and deputy from a group of six. Count the appointments. Why is the second factor the same whichever captain is chosen?]
  ]

  #block(breakable: false)[
    #prompt([1.6])[A four-symbol code uses A, B and C. Count codes with no equal neighbours. How many of these begin and end with A?]
  ]

  #block(breakable: false)[
    #prompt([1.7])[How many ordinary three-digit even numbers use digits from 0, 1, 2, 3 and 4 without repetition?]
  ]

  #block(breakable: false)[
    #prompt([1.8])[A code is either two letters or one letter followed by two digits. Use A to D and 0 to 9. Repetition is allowed. How many codes are there?]
  ]

  #block(breakable: false)[
    #prompt([1.9])[Among 40 visitors, 23 attended a talk and 19 attended a workshop. Seven attended neither. How many attended both?]
  ]

  #block(breakable: false)[
    #prompt([1.10])[From 1 to 30 inclusive, count the integers divisible by 2, 3 or 5. Include all pairwise and triple intersections.]
  ]

  #block(breakable: false)[
    #prompt([1.11])[Three distinguishable dice are rolled. How many outcomes have at least one 6? How many have exactly one 6?]
  ]

  #block(breakable: false)[
    #prompt([1.12])[A four-digit string may start with zero. Count strings containing both 0 and 1. Explain why subtracting the strings missing 0 and those missing 1 requires a correction.]
  ]

]
