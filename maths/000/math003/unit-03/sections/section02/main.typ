#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))
#let rust=rgb("#a44922")
#let tiles(word)=box(grid(columns:word.len(),gutter:1.5pt,..word.clusters().map(c=>box(width:6mm,height:6mm,fill:if c=="A" {pale} else {rgb("#ffdfbc")},align(center+horizon,strong(c))))))
#let pascal() = {
  let rows = ()
  let line = (1,)
  for n in range(7) {
    let entries = line.enumerate().map(((k,v))=>box(width:12mm,height:7mm,fill:if (n==5 and k in (1,2)) {rgb("#ffdfbc")} else if n==6 and k==2 {rgb("#a5d9be")} else {pale},align(center+horizon,str(v))))
    rows.push(grid(columns:n+1,gutter:2pt,..entries))
    let left=(0,)+line
    let right=line+(0,)
    line=range(n+2).map(i=>left.at(i)+right.at(i))
  }
  align(center,grid(columns:1,align:center,row-gutter:2pt,..rows))
}

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Permutations and Combinations]

  Four players, Ana, Ben, Chi and Dan, have arrived for the games evening. The organiser calls out “Ana, Chi, Ben”. A moment later a second organiser calls out “Ben, Ana, Chi”. Has anything changed?

  #h2[Arrangements and selections]

  If the names announce a team, both organisers have picked the same three people. If the names give the order of play, all three players have changed places. We will use the initials A, B, C and D to keep a record of the choices.

  #definition("Arrangement and selection")[
    An arrangement records which object occupies each position. An unordered selection records which objects are included. For distinct objects chosen without repetition, we can represent an arrangement by a list and an unordered selection by a set.
  ]

  #block(breakable: false)[
    #example("2.1", title: "How many lists describe one team?", solution: [
      Group the lists by the first name.
    #chart(3,[A first],[B first],[C first],[ABC],[BAC],[CAB],[ACB],[BCA],[CBA])
    Each first name leaves exactly two ways to order the remaining names. This gives $3 times 2=6$ lists, all describing the same team.
    ])[Fix the team $\{A,B,C\}$. List every possible order in which its members could be called. How do you know that your list is complete?]
  ]

  #block(breakable: false)[
    #activity([2.1])[Write all the teams of three from the four players. Use alphabetical order within each team. Explain how you can check completeness without writing any more lists.]
  ]

  #pagebreak(weak:true)
  #h3[Which exchanges make a difference?]

  A team may have some positions with special duties. Imagine exchanging two names in your record. Does the exchange change anyone's job? Try this with more than one pair of names.

  #block(breakable: false)[
    #example("2.2", title: "A captain and two teammates", solution: [
      Put the captain first. ABC and ACB both appoint A to lead B and C. Similarly BAC and BCA appoint B, while CAB and CBA appoint C. The six lists fall into three pairs. Each of the four possible teams has three captains to choose from, giving $4 times 3=12$ appointments.
    ])[The three players A, B and C need a captain. How many different appointments can they make? How many are possible if the team itself is chosen from all four players?]
  ]

  #chart(3,[Record],[What matters],[Count from four],
    [Team],[Membership],[4],
    [Team with captain],[Membership and leader],[12],
    [Order of play],[Every position],[24])

  #block(breakable: false)[
    #activity([2.2])[Check the middle entry by choosing the captain first. Then explain what changes if one of the other two players must be designated as deputy.]
  ]

  In the table we used the same four people and chose three each time. The three counts differ because we kept different information. A quick sketch of a completed entry form can be more useful than trying to recognise a formula from the wording of a question.

  #pagebreak(weak:true)
  #h2[Factorials]

  Suppose all four players take part in a relay. Write one empty space for each leg. There are four choices for the first leg. Once a player has been assigned, that player is unavailable for the remaining legs.

  #chart(5,[Leg],[First],[Second],[Third],[Fourth],
    [Choices],[4],[3],[2],[1])

  #definition("Factorial")[
    For a positive integer $n$, the factorial of $n$, read “$n$ factorial”, is
    $ n! = n times (n-1) times ... times 2 times 1. $
    The product includes each integer from 1 to $n$ exactly once. In particular $1! = 1$. We also define $0! = 1$.
  ]

  #block(breakable: false)[
    #example("2.3", title: "A relay order", solution: [
      Successive choices give $4 times 3 times 2 times 1=4! = 24$. Each complete assignment determines one order. With Dan fixed last, the other three fill the first three places in $3! = 6$ orders. The four possible last runners account for four groups of six.
    ])[How many orders are available for four players? If Dan must run last, how many remain?]
  ]

  #block(breakable: false)[
    #activity([2.3])[Five different books are to be placed in a row. Count all orders. Then count the orders in which one particular book is at either end. Why can you add the two end counts?]
  ]

  The same argument works for any positive number of distinct objects. Place one object at a time, using each once. The successive numbers of choices run from $n$ down to 1, so the number of complete orders is $n!$.

  #pagebreak(weak:true)
  #h3[An empty list and a rapidly growing count]

  To see why zero appears in the definition, imagine completing a relay list one name at a time. After the last name has been written, how many ways are there to complete the list without adding any names?

  #block(breakable: false)[
    #example("2.4", title: "The final step", solution: [
      For zero runners, a blank list uses every runner exactly once. There is exactly one such list. By contrast, if a runner is required to be both first and last among four different runners, no list works. The first situation has count one, the second count zero. Hence $0! = 1$ counts the empty arrangement.
    ])[Distinguish an empty list of runners from having no valid list. Use the distinction to explain $0!$.]
  ]

  Choosing the first object and arranging the rest gives $n! = n times (n-1)!$ for $n>=1$. At $n=1$ this reads $1! = 1 times 0!$, in agreement with our count.

  #chart(6,[$n$],[4],[5],[6],[7],[8],
    [$n!$],[24],[120],[720],[5040],[40320])

  #block(breakable: false)[
    #activity([2.4])[A machine inspects one arrangement per second. How long would it need for eight objects and for nine? Use the table and express each answer in hours and minutes.]
  ]

  We will often need a ratio of factorials. Before multiplying large numbers, look for a common tail. For example,
  $ frac(10!,8!)=frac(10 times 9 times 8!,8!)=90. $

  #pagebreak(weak:true)
  #h2[Permutations]

  A race has eight finalists. Only the first three places are printed on the results board. How much of the full finishing order does the board preserve?

  #definition("Permutations without repetition")[
    An ordered list of $k$ distinct objects chosen from $n$ distinct objects is a permutation of length $k$. For integers $0<=k<=n$, the number of such lists is
    $ P(n,k)=frac(n!,(n-k)!). $
    When $k=n$, this is a permutation of all the objects.
  ]

  #block(breakable: false)[
    #example("2.5", title: "Three places on the board", solution: [
      There are eight choices for first place, seven for second and six for third. This gives $8 times 7 times 6=336$. For any fixed board, the five unlisted runners can finish in $5!$ orders. Grouping the $8!$ full orders by their boards therefore gives $8! slash 5! = 336$.
    ])[Count the possible boards if there are no ties. Why does dividing the number of full finishing orders by $5!$ give the same answer?]
  ]

  In general each list of $k$ names can be completed in $(n-k)!$ ways. The groups of complete lists have equal size, which justifies the division. When all places are shown, the only completion is the empty list.

  #block(breakable: false)[
    #activity([2.5])[Six speakers are available for a morning slot and an afternoon slot. Nobody speaks twice. Count the programmes directly and by grouping orders of all six speakers. What does $P(6,0)$ count?]
  ]

  #pagebreak(weak:true)
  #h3[Reusing symbols and arranging identical copies]

  Compare two instructions. In the first, you may write A or B in each of four positions. In the second, you must use the four tiles A, A, B and B. Try listing the results of the second instruction.

  #align(center,grid(columns:3,gutter:4mm,..("AABB","ABAB","ABBA","BAAB","BABA","BBAA").map(tiles)))

  #block(breakable: false)[
    #example("2.6", title: "Why six strings?", solution: [
      Free choice gives $2^4=16$ strings. With the tiles labelled $A_1,A_2,B_1,B_2$ there are $4!$ orders. Erase the labels. For any visible string, the two A labels could be assigned in $2!$ ways and the B labels in $2!$ ways. Each string represents four labelled orders. The count is $4! slash (2! times 2!)=6$.
    ])[How many strings does each instruction allow? Explain the second count by temporarily labelling the tiles.]
  ]

  In general, $k$ positions with $n$ freely reusable symbols give $n^k$ strings. With a fixed supply of $n$ tiles, use $n!$ labelled orders and divide by a factorial for each group of identical copies.

  #block(breakable: false)[
    #activity([2.6])[Count the different arrangements of the letters of LEVEL. Then count five-letter strings using L, E and V if each letter is freely available and need not occur.]
  ]

  A second way to count the six strings in the diagram is to choose the two positions occupied by A. Once those positions are fixed, the remaining positions must contain B. This turns an arrangement problem into a selection problem.

  #pagebreak(weak:true)
  #h2[Combinations]

  Eight players volunteer for a team of three. Imagine asking each team to submit every possible ordering of its members. How many lists would arrive from each team?

  #block(breakable: false)[
    #example("2.7", title: "From a podium to a team", solution: [
      We discard the ranking but keep the three names. Each team appears in exactly $3! = 6$ orders. Two different teams cannot give the same list, and every team can be listed. The 336 boards therefore represent $336 slash 6=56$ teams.
    ])[Use the 336 boards from the race to count teams of three from eight. Which information do we discard?]
  ]

  #definition("Combination and binomial coefficient")[
    A combination of $k$ objects from $n$ distinct objects is a selection of $k$ of them without repetition or regard to order. For integers $0<=k<=n$, the binomial coefficient, read “$n$ choose $k$”, counts these selections.
    $ binom(n,k)=frac(P(n,k),k!)=frac(n!,k!(n-k)!). $
  ]

  #block(breakable: false)[
    #activity([2.7])[Choose two players from seven to form a pair. Give the count if the pair has no assigned roles and if one must serve first. Explain the factor relating the answers.]
  ]

  The two factorials in the denominator do different jobs. The factor $(n-k)!$ removes the order of the people left out of a full list. The factor $k!$ removes the order of those chosen.

  #pagebreak(weak:true)
  #h3[Choosing who stays behind]

  On a trip with eight volunteers, six people travel and two stay behind. A list of the two who stay tells us exactly who travels. Conversely, every list of travellers determines a unique pair who stay.

  #block(breakable: false)[
    #example("2.8", title: "The shorter calculation", solution: [
      Choose the two who stay. This gives
    $ binom(8,6)=binom(8,2)=frac(8 times 7,2 times 1)=28. $
    Every pair left behind gives one group of six. Counting either side of this correspondence gives the same answer.
    ])[How many groups of six can travel? Explain why the calculation can use just two factors in the numerator.]
  ]

  Taking the complement of a selection in a fixed set gives the symmetry rule
  $ binom(n,k)=binom(n,n-k). $
  There is one way to choose nobody and one way to choose everybody. Choosing one person gives $n$ possibilities. Thus for $n>=1$,
  $ binom(n,0)=binom(n,n)=1 quad "and" quad binom(n,1)=binom(n,n-1)=n. $

  #block(breakable: false)[
    #activity([2.8])[A display has twelve distinct photographs. Ten will remain on the wall. How many choices are there? If one particular photograph must remain, how does the count change?]
  ]

  Compare the two counts in the activity. The difference, eleven, counts precisely the choices in which the protected photograph would have been removed. That observation suggests a way of calculating a large selection count from two smaller ones.

  #pagebreak(weak:true)
  #h2[Pascal's triangle and the binomial theorem]

  Start with a single 1 in row zero. Begin and end every subsequent row with 1. Fill each interior position by adding its two neighbours immediately above. Count positions from zero on the left.

  #block(above:8pt,below:8pt)[
    #set block(spacing:0pt)
    #pascal()
  ]

  #block(breakable: false)[
    #example("2.9", title: "Why does five plus ten give fifteen?", solution: [
      With Ana included we choose one of the other five, giving $binom(5,1)=5$. Without her we choose two of the five, giving $binom(5,2)=10$. These cases are disjoint and exhaustive. Their sum $binom(6,2)=15$ is the highlighted entry in row six.
    ])[Choose two people from six, one of whom is Ana. Count the pairs containing Ana and the pairs without her. Locate all three counts in the triangle.]
  ]

  The same split works for any chosen person. To select $k$ people from $n$, either include that person and choose $k-1$ more, or leave that person out and choose all $k$ from the rest. This gives *Pascal's identity* for $1<=k<n$.
  $ binom(n,k)=binom(n-1,k-1)+binom(n-1,k). $

  #block(breakable: false)[
    #activity([2.9])[Construct row seven. Explain the entry at position three by counting teams with and without Ana. Why does the next entry have the same value?]
  ]

  #pagebreak(weak:true)
  #h3[Choosing a term from each factor]

  Write $(a+b)^4$ as four factors. A single contribution to the expansion comes from choosing one term in each factor and multiplying the four choices. The positions of the factors distinguish the choices even when the products simplify to the same expression.

  #block(breakable: false)[
    #example("2.10", title: "Where does the 6 come from?", solution: [
      Choose the two factors supplying $b$. Their positions can be
    $ \{1,2\}, \{1,3\}, \{1,4\}, \{2,3\}, \{2,4\}, \{3,4\}. $
    Every remaining factor supplies $a$. All six choices give $a^2 b^2$, so its coefficient is $binom(4,2)=6$. These are the same six patterns as the arrangements of AABB.
    ])[Find the coefficient of $a^2 b^2$ in $(a+b)^4$ without multiplying out all four brackets.]
  ]

  Reading across row four gives
  $ (a+b)^4=a^4+4a^3 b+6a^2 b^2+4a b^3+b^4. $

  #definition("Binomial theorem")[
    For a positive integer $n$, choosing $b$ from exactly $k$ of the $n$ factors gives $binom(n,k)$ copies of $a^(n-k)b^k$. Adding over every possible $k$ gives
    $ (a+b)^n=sum_(k=0)^n binom(n,k) a^(n-k)b^k. $
  ]

  The summation sign instructs us to take $k=0,1,...,n$ in turn and add the resulting terms. The first term is $a^n$ and the last is $b^n$.

  #block(breakable: false)[
    #activity([2.10])[Expand $(x-2)^3$ using row three. Explain the sign of the term in $x$ and check your result at $x=2$.]
  ]

  #pagebreak(weak:true)
  #h2[Selecting appropriate counting methods]

  A tournament desk needs a team of four from nine volunteers, a captain for that team and a three-digit access code. Zero may come first and digits may repeat. It is tempting to look for one formula for the whole task. Try filling out a registration form instead.

  #chart(2,[Field],[One possible entry],
    [Team members],[A, C, D, H],
    [Captain],[D],
    [Access code],[007])

  #block(breakable: false)[
    #example("2.11", title: "Counting completed forms", solution: [
      There are $binom(9,4)=126$ teams. Each has four possible captains and $10^3$ codes. There are $126 times 4 times 1000=504000$ registrations. Alternatively choose one of nine captains and three of the other eight people. This gives $9 times binom(8,3)=504$ teams with a captain, before choosing the code.
    ])[How many distinct registrations are possible? Treat the names in the team field as an unordered set. Check the count by choosing the captain first.]
  ]

  #block(breakable: false)[
    #activity([2.11])[Keep the same team and captain rules. Require the three digits to be distinct and the first to be non-zero. Count the new registrations. Why are there nine choices in each of the first two positions?]
  ]

  The captain's name must come from the team. This dependence changes the available names, but every team still offers the same number of choices. The product counts each form once because its three fields recover the choices we made.

  #pagebreak(weak:true)
  #h3[Handling a restriction in two ways]

  A team of four will be selected from six new players and three experienced players. The organiser wants at least one experienced player on the team. No special roles are assigned.

  #block(breakable: false)[
    #example("2.12", title: "Count the exceptions or split into cases?", solution: [
      There are $binom(9,4)=126$ teams before the restriction. The $binom(6,4)=15$ all-new teams are the only exclusions. This leaves 111.

    Alternatively, group teams by their exact number of experienced players. Choose each group separately and multiply.
    #chart(3,[Experienced],[Choices],[Teams],
      [1],[$binom(3,1) binom(6,3)$],[60],
      [2],[$binom(3,2) binom(6,2)$],[45],
      [3],[$binom(3,3) binom(6,1)$],[6])
    The three cases give $60+45+6=111$.
    ])[Find the number of eligible teams by two methods.]
  ]

  #block(breakable: false)[
    #activity([2.12])[Someone chooses one experienced player first and then any three of the remaining eight. Which teams are counted twice? Which are counted three times? Explain what the product $3 binom(8,3)$ would count correctly.]
  ]

  Here the amount of overcounting varies from team to team. Dividing 168 by a single supposed number of orders would overlook that variation. Before dividing a count, ask how many times each outcome has been represented.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 2]

  Start by writing one possible outcome. Try exchanging two entries and decide whether the outcome changes. Check whether an object can be reused and whether any roles or restrictions distinguish particular positions.

  #chart(2,[Task],[Number of outcomes],
    [Arrange $n$ distinct objects],[$n!$],
    [Fill $k$ places without reuse],[$P(n,k)=frac(n!,(n-k)!)$],
    [Fill $k$ places with free reuse],[$n^k$],
    [Choose $k$ of $n$ distinct objects],[$binom(n,k)=frac(n!,k!(n-k)!)$])

  The last three rows assume $n$ distinct objects are available. Without reuse we need $0<=k<=n$. The empty arrangement gives $0! = 1$.

  *Identical copies.* Temporarily label the copies, count the labelled orders and divide by the number of labellings of each visible order. For example, two identical pairs in four positions give $4! slash (2! times 2!)$ orders.

  *Pascal's triangle.* Entry $k$ in row $n$ is $binom(n,k)$, with both indices starting at zero. Complementary selections explain the symmetry. Including or excluding one fixed object explains the sum of the two entries above an interior position.

  *Binomial powers.* The coefficient of $a^(n-k)b^k$ in $(a+b)^n$ counts the ways to select the $k$ factors supplying $b$.

  #panel([A final check])[
    To add counts, check that the cases cover every outcome once. To multiply, check the number of continuations at each stage. To divide, explain why every outcome has the same number of representations.
  ]

  In Section 3 we will ask when a proportion of outcomes can be interpreted as a probability. The answer depends on how the outcomes arise.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 2]

  Give a reason for each count. State which exchanges, if any, leave an outcome unchanged.

  #block(breakable: false)[
    #prompt([2.1])[Five players choose two representatives. How many pairs are possible? How does the answer change if one representative must chair the meeting?]
  ]

  #block(breakable: false)[
    #prompt([2.2])[Simplify $frac(12!,9!)$ without evaluating either factorial. Describe a counting problem with this answer.]
  ]

  #block(breakable: false)[
    #prompt([2.3])[Six distinct books stand in a row. Two particular books must be next to each other. How many orders are possible?]
  ]

  #block(breakable: false)[
    #prompt([2.4])[Four different speakers fill four consecutive slots from a pool of seven. One particular speaker must appear. Find the count by fixing that speaker's slot and by subtraction.]
  ]

  #block(breakable: false)[
    #prompt([2.5])[A five-symbol code uses A, B, C and D. Count all codes with free repetition and then those in which neighbouring letters differ.]
  ]

  #block(breakable: false)[
    #prompt([2.6])[Count distinct arrangements of BANANA. Check by choosing positions for the three As and then for the two Ns.]
  ]

  #block(breakable: false)[
    #prompt([2.7])[A committee of four is chosen from ten people. Two particular people cannot both serve. How many committees are possible?]
  ]

  #block(breakable: false)[
    #prompt([2.8])[Count teams of five from twelve with one designated captain. Use two orders of selection and write the resulting equality.]
  ]

  #block(breakable: false)[
    #prompt([2.9])[Use the entries 21 and 35 in row seven of Pascal's triangle to find $binom(8,3)$. Explain the addition using a particular player.]
  ]

  #block(breakable: false)[
    #prompt([2.10])[Expand $(2x+y)^4$. Check the sum of the coefficients by choosing suitable values for $x$ and $y$.]
  ]

  #block(breakable: false)[
    #prompt([2.11])[Find the coefficient of $x^3$ in $(1-2x)^5$. Explain both the numerical factor and the sign.]
  ]

  #block(breakable: false)[
    #prompt([2.12])[Eight people may each join a trip or stay home. Count all groups, including the empty group, in two ways. Explain how the result also follows from the binomial theorem.]
  ]

]
