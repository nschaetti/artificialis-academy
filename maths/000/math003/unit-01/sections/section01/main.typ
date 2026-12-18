#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let rust=rgb("#b44d25")
#let numberline(discrete:false,lclosed:false,rclosed:true)=align(center,block(width:126mm,height:18mm,breakable:false,{
  let X(i)=(44+17*i)*1mm
  place(top+left,dy:6mm,line(length:124mm,stroke:0.75pt+black))
  for i in range(-2,5) {
    place(top+left,dx:X(i),dy:4.7mm,line(end:(0mm,2.6mm),stroke:0.7pt+black))
    place(top+left,dx:X(i) - 5mm,dy:9mm,block(width:10mm,align(center,str(i))))
  }
  if not discrete {place(top+left,dx:X(-1),dy:6mm,line(length:68mm,stroke:2pt+ink))}
  for i in range(-1,4) {
    let closed=if i==-1 {lclosed} else if i==3 {rclosed} else {true}
    if (discrete and closed) or (not discrete and (i==-1 or i==3)) {
      place(top+left,dx:X(i) - 1.2mm,dy:4.8mm,circle(radius:1.2mm,stroke:0.9pt+ink,fill:if closed {ink} else {white}))
    }
  }
}))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Mathematical Objects and Sets]

  #h2[Understanding mathematical objects]

  Put a coin on a sheet of paper and draw around it. Lift the coin. You now have a coin, a pencil mark and an idea of a circle. Which of these has a thickness? Which has every point at exactly the same distance from a centre?

  The coin and the mark are physical objects. A mathematical circle consists of all the points in a plane at a fixed positive distance from a centre. A pencil stroke has width and small irregularities. We can still use it to reason about the ideal circle, provided we know which properties belong to the drawing.

  #definition("Mathematical object")[
    A *mathematical object* is something we can describe and reason about mathematically. Numbers, points, circles, expressions and functions are examples. A *representation* is a way of presenting an object, for instance by a symbol, a formula or a diagram.
  ]

  #block(breakable: false)[
    #example("1.1", title: "One number, several inscriptions", solution: [
      The number is 2. It is positive and even. The inscription uses a fraction. If we replace it with $1+1$, the number keeps both properties, while the way it is written changes.
    ])[A card reads $4/2$. Which properties belong to the number and which belong to the inscription? Consider “positive”, “even” and “written as a fraction”.]
  ]

  #block(breakable: false)[
    #activity([1.1])[A map marks a town with a red dot at coordinates $(3,5)$. A second print uses a larger blue dot at the same coordinates on the same grid. What has changed? Would plotting $(5,3)$ instead make the same change?]
  ]

  #pagebreak(weak:true)
  #h3[Expressions and functions as objects]

  Sometimes the very thing we want to study is a representation. The expressions $x(x+1)$ and $x^2+x$ have different structures. The first is a product, the second a sum. Expanding the product shows that they have the same value for every real $x$.

  A function includes a rule assigning an output to each allowed input. The expression $x^2+x$ can supply the rule. To describe the function fully we also specify its domain and the set in which its outputs are taken.

  #block(breakable: false)[
    #example("1.2", title: "Three questions about a formula", solution: [
      The object $f$ is a function. Its value $f(2)=2^2+2=6$ is a number. The point $(2,6)$ records the input and its output in that order.
    ])[Write $RR$ for the real numbers. Let $f: RR arrow.r RR$ be given by $f(x)=x^2+x$. What kind of object is $f$? What is $f(2)$? What point on the graph records this calculation?]
  ]

  #block(breakable: false)[
    #activity([1.2])[Compare $g(x)=(x-1)^2$ and $h(x)=x^2-2x+1$, both defined on all real numbers with real outputs. Are the written expressions identical? Do they define the same function? What if we restrict the domain of $h$ to nonnegative numbers?]
  ]

  #panel([Choosing a useful representation])[
    The form $(x-1)^2$ shows that the minimum is zero at $x=1$. The form $x^2-2x+1$ makes the coefficient of $x$ easy to read. A change of representation can reveal a property that was hard to see.
  ]

  #pagebreak(weak:true)
  #h2[Understanding sets]

  Return to the six cards in the introduction. Suppose we want a record of the numerical values that occur. If someone asks whether 2 occurs, we can answer yes. If someone asks whether 3 occurs, we can answer no. These are questions about membership.

  #definition("Set and element")[
    A *set* is a well-defined collection of distinct objects. The objects belonging to it are its *elements* or *members*. For a set $A$, write $x in A$ to say that $x$ belongs to $A$ and $x in.not A$ to say that it does not.
  ]

  The values on the cards form the set $V=\{-2,2\}$. Read the braces as “the set consisting of”. Thus $2 in V$, $-2 in V$ and $0 in.not V$. Even though the inscription $6/3$ does not appear on a card, the statement $6/3 in V$ is true. It asks about a number.

  #block(breakable: false)[
    #example("1.3", title: "Which cards belong?", solution: [
      The first, second, third and fifth cards have value 2. Thus $C=\{a,b,c,e\}$. The label $b$ belongs to $C$. The number 2 is a value, so it belongs to $V$, but it is not one of the labels in $C$.
    ])[Label the cards from left to right $a,b,c,d,e,f$. Let $C$ be the set of labels of cards whose value is 2. List its members and compare $b in C$ with $2 in C$.]
  ]

  #block(breakable: false)[
    #activity([1.3])[Let $W$ be the set of letters in the word LEVEL. List the elements of $W$. Decide whether each of the following belongs to it, treating a letter and a string of two letters as different objects. Consider L, V, A and EL.]
  ]

  #pagebreak(weak:true)
  #h3[When does a description determine a set?]

  Consider “the large numbers on the cards”. One reader may take every positive value. Another may want values above 100. Without an agreed meaning of large, the description does not determine a single set.

  A precise rule can be useful even when finding the members takes work. For example, the set of prime numbers between 100 and 200 has a clear membership condition. We can understand the condition before listing any of its members.

  #block(breakable: false)[
    #example("1.4", title: "Repairing an ambiguous description", solution: [
      Taking numbers at distance at most 1 from 5 gives $\{4,5,6\}$. Taking numbers at distance less than 1 gives $\{5\}$. The membership of 4 distinguishes the interpretations. The boundary matters even though both rules use the same distance.
    ])[A student asks for the whole numbers “near 5”. Give two precise interpretations and show that they select different sets.]
  ]

  #block(breakable: false)[
    #activity([1.4])[A survey asks for “the interesting books in our library”. Replace this with a rule based on a named reader's ratings, then with a rule based on dates. What information would let another person reproduce each selection?]
  ]

  #panel([A useful question])[
    Could two people agree on all the relevant facts and still disagree about whether a particular object belongs? If so, look for a missing condition. If they disagree about a fact, first check the evidence for it.
  ]

  #pagebreak(weak:true)
  #h2[Representing sets]

  Consider the integers greater than $-1$ and at most 3. A verbal description gives a membership test. Listing the members gives $A=\{0,1,2,3\}$. A third representation puts the test inside the braces.

  #definition("Set-builder notation")[
    Write $A=\{x in ZZ "|" -1<x<=3\}$. Read this as “the set of all integers $x$ such that $-1<x<=3$”. The symbol $ZZ$ denotes the integers. The vertical bar means “such that”. The part before it tells us which objects to consider, and the part after it states the condition.
  ]

  #numberline(discrete:true)

  The four filled dots are a fourth representation of $A$. There is no segment between 1 and 2, because no integer lies strictly between them.

  #block(breakable: false)[
    #example("1.5", title: "Translating a description", solution: [
      The list is $\{2,4,6,8\}$. A rule is $\{n in ZZ "|" 0<n<10 " and " n " is even"\}$. Changing the upper condition to $n<=10$ adds 10. Zero still fails the lower condition.
    ])[Represent the positive even integers below 10 by a list and by a rule. Explain the effect of replacing “below” with “at most”.]
  ]

  #block(breakable: false)[
    #activity([1.5])[Write $B=\{n in ZZ "|" n^2<10\}$ in words and as a list. Mark the points on a number line. Would changing the condition to $n^2<=10$ change the set?]
  ]

  #pagebreak(weak:true)
  #h3[Drawing a collection]

  A closed curve can show which objects pass a test. The diagram below uses the labels of the six cards. The rectangle contains all the labels under consideration. The oval encloses just the labels in $C$, the cards with value 2.

  #align(center,block(width:112mm,height:45mm,stroke:0.7pt+black,{
    place(top+left,dx:9mm,dy:5mm,ellipse(width:65mm,height:35mm,stroke:1pt+ink,fill:rgb("#eef8f1")))
    for (x,y,t) in ((25,13,[$a$]),(49,11,[$b$]),(31,27,[$c$]),(57,22,[$e$]),(85,10,[$d$]),(93,28,[$f$])) {
      place(top+left,dx:x*1mm,dy:y*1mm,t)
    }
    place(top+left,dx:9mm,dy:2mm,text(fill:ink,[$C$]))
  }))

  #block(breakable: false)[
    #example("1.6", title: "Reading a boundary", solution: [
      The first move preserves every membership decision. The second adds $d$ to the displayed set. Since card $d$ has value $-2$, the revised diagram no longer agrees with the stated rule.
    ])[A student moves the label $c$ nearer to $a$ but keeps it inside the oval. Another moves $d$ into the oval. Which move changes the set shown?]
  ]

  #block(breakable: false)[
    #activity([1.6])[Draw a new oval for the labels of cards with a negative value. Give a list and a verbal description of the labels left outside it. Would moving the entire diagram to a different part of the page affect your answer?]
  ]

  Compare this with a number line. The distance between the marks 1 and 3 carries numerical information. In the oval the space between two labels has no numerical meaning.

  #pagebreak(weak:true)
  #h2[Equality and cardinality]

  Two students record the values on the six cards. One writes $A=\{2,-2\}$. The other writes $B=\{-2,2,-2,2\}$. Can you find an object that belongs to one set and fails to belong to the other?

  #definition("Equality of sets")[
    Two sets are *equal* if they have exactly the same elements. To establish $A=B$, show that every member of $A$ belongs to $B$ and every member of $B$ belongs to $A$. To disprove equality, one object belonging to just one of the sets is enough.
  ]

  Each list above contains the values 2 and $-2$ and no others. Changing the order or repeating an entry leaves the membership test unchanged. Thus $A=B$.

  #block(breakable: false)[
    #example("1.7", title: "Comparing a rule with a list", solution: [
      Both listed numbers square to 4, so every member of $T$ belongs to $S$. Conversely, a solution must satisfy $(x-2)(x+2)=0$, so one factor is zero. Hence $x=2$ or $x=-2$, and every member of $S$ is in $T$. Substitution alone would leave open the possibility of further solutions.
    ])[Let $S=\{x in RR "|" x^2=4\}$ and $T=\{-2,2\}$. Show that $S=T$. Why is it insufficient just to evaluate the squares of the two listed numbers?]
  ]

  #block(breakable: false)[
    #activity([1.7])[Compare $A=\{1,4,9\}$ with $B=\{n^2 "|" n in ZZ " and " -3<=n<=3\}$. Read the second rule as “take the squares of the integers from $-3$ to 3”. Are the two sets equal? Change one condition in the rule to make them equal.]
  ]

  #pagebreak(weak:true)
  #h3[How many elements?]

  A camera records the label of the card shown at each of five successive instants. The record is $(a,b,a,c,b)$. A technician needs to know which labels appeared. A second technician needs to replay the recording. Can one set answer both requests?

  #definition("Cardinality of a finite set")[
    The *cardinality* of a finite set $A$, written $|A|$, is the number of distinct elements in $A$. For example, $|\{a,b,c\}|=3$.
  ]

  The set of labels is $\{a,b,c\}$. It tells the first technician everything requested. To replay the recording, the second technician needs an ordered list containing all five entries, including the repetitions.

  #block(breakable: false)[
    #example("1.8", title: "Equal size, different members", solution: [
      Each has cardinality 3. The sets $P$ and $Q$ are equal. The element 1 belongs to both but is absent from $R$. Equal sets always have equal cardinality. Equal cardinality alone cannot tell us which objects belong.
    ])[Let $P=\{1,2,3\}$, $Q=\{3,2,1,1\}$ and $R=\{2,3,4\}$. Which sets are equal? Which have equal cardinality?]
  ]

  #block(breakable: false)[
    #activity([1.8])[Give two different ordered pairs whose entries form the set $\{2,5\}$. Plot each point. Now consider $(2,2)$. How many coordinates does it have, and how many distinct numbers appear in them?]
  ]

  #panel([Read the symbol before comparing])[
    $2 in \{2,5\}$ makes a claim about a member. $\{2,5\}=\{5,2\}$ compares two sets. $|\{2,5\}|=2$ counts elements. The numeral 2 plays a different role in each statement.
  ]

  #pagebreak(weak:true)
  #h2[Important types of sets]

  How many real numbers solve $x^2=-1$? How many solve $x^2=0$? In one case zero is the number of solutions. In the other it is a solution.

  #definition("Empty set and singleton")[
    The *empty set*, denoted by $emptyset$, has no elements. A *singleton* is a set with exactly one element. Thus $|emptyset|=0$ and $|\{0\}|=1$.
  ]

  A real square cannot be negative, so the first solution set is empty. The only real number whose square is zero is 0, so the second solution set is $\{0\}$.

  #block(breakable: false)[
    #example("1.9", title: "Can a set be a member?", solution: [
      The first contains nothing, so it has cardinality 0. The second has one element, namely $emptyset$. The third has two elements, the number 0 and the empty set. Both the second and third sets contain $emptyset$ as a member.
    ])[Compare $emptyset$, $\{emptyset\}$ and $\{0,emptyset\}$. Count their elements and decide which contain the empty set as a member. Treat the number 0 and the empty set as distinct objects in this course.]
  ]

  #block(breakable: false)[
    #activity([1.9])[Let $F=\{1,\{1\},\{1,2\}\}$. List the three elements separately. Decide whether each of $1$, $2$, $\{1\}$ and $\{2\}$ belongs to $F$.]
  ]

  A helpful way to read nested braces is to pause at commas in the outermost list. The comma between 1 and 2 inside $\{1,2\}$ separates two members of that inner set. It does not split the inner set into two entries of $F$.

  #pagebreak(weak:true)
  #h3[Finite and infinite sets of numbers]

  A set is *finite* if it has exactly $n$ elements for some nonnegative integer $n$. The empty set is finite. A set that is not finite is *infinite*. The natural numbers cannot be exhausted by a finite list. Any nonempty finite list of natural numbers has a largest entry, and adding 1 to it gives a natural number missing from that list.

  #panel([Number sets used in this course])[
    $NN=\{0,1,2,3,dots\}$ denotes the natural numbers. We include zero. Some authors start at 1.

    $ZZ=\{dots,-2,-1,0,1,2,dots\}$ denotes the integers.

    $QQ$ denotes the rational numbers. They can be written as $p/q$ for integers $p,q$ with $q!=0$.

    $RR$ denotes the real numbers, represented by points on the number line. These include the rationals and irrational numbers such as $sqrt(2)$ and $pi$.
  ]

  #block(breakable: false)[
    #example("1.10", title: "Classifying a number by its value", solution: [
      Since $-6/3=-2$, the number is an integer, a rational number and a real number. It is outside $NN$. The value $sqrt(9)=3$ belongs to all four sets. How a number is written can hide some of its memberships.
    ])[Which of the four sets contain $-6/3$? What changes if we replace it by $sqrt(9)$?]
  ]

  #block(breakable: false)[
    #activity([1.10])[Classify $0$, $-1/2$, $0.125$ and $pi$ using the four number sets. Is the set of all negative integers finite? Give a reason.]
  ]

  #pagebreak(weak:true)
  #h3[Intervals on the real line]

  In Section 1.3 we marked the integers satisfying $-1<x<=3$. Change just one symbol in the rule and the picture changes dramatically.

  #align(center)[$A=\{x in ZZ "|" -1<x<=3\}$]
  #numberline(discrete:true)

  #align(center)[$B=\{x in RR "|" -1<x<=3\}=(-1,3]$]
  #numberline()

  An *interval* contains every real number between any two of its members. The interval $B$ is a subset of $RR$, meaning that each of its elements is real. A filled endpoint or square bracket includes the endpoint. A hollow endpoint or round bracket excludes it.

  #block(breakable: false)[
    #example("1.11", title: "A bounded set with infinitely many members", solution: [
      For example, $1/2 in B$ but $1/2 in.not A$. The numbers $1,1/2,1/3,1/4,dots$ are distinct members of $B$. There is one for every positive integer, so a finite list cannot contain them all.
    ])[Find a member of $B$ that is missing from $A$. How can $B$ have infinitely many members if it fits between two marks?]
  ]

  #block(breakable: false)[
    #activity([1.11])[Write the set of real numbers at least 2 but less than 5 in interval and set-builder notation. Which integers belong? How would you write the real numbers at least 2 with no upper bound?]
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 1]

  An object can have several representations. The expressions $2+2$ and $2^2$ have different structures, yet each represents the same number. Decide what counts as an object before you count the members of a collection.

  #align(center,table(columns:(31mm,49mm,49mm),inset:5pt,stroke:0.45pt+ink,
    [*Question*],[*Notation*],[*How to decide*],
    [Membership],[$x in A$],[Does $x$ pass the test for $A$?],
    [Equality],[$A=B$],[Do they have exactly the same members?],
    [Cardinality],[$|A|=n$],[Are there $n$ distinct members?]))

  A set records which elements occur. It discards order and repetitions. A list, a verbal description, a membership rule and a diagram can all describe the same set. In set-builder notation, always read the restriction on the objects first.

  The empty set has no elements. A singleton has one, even when that one element is itself a set. A finite set can be listed in full. An infinite set may have a short description even though no finite list exhausts it.

  #panel([Return to the six cards])[
    The ordered record of values is $(2,2,2,-2,2,-2)$. The set of values is $V=\{-2,2\}$. There are six card positions, four cards worth 2 and two distinct values. Each count answers a different question.
  ]

  In Section 2 we will ask how two collections are related. For example, every card worth 2 is also a card with a positive value. Would those two collections still be equal if we added a card worth 3?

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 1]

  Give reasons for your answers. If a statement is false, identify a specific object or property that shows why.

  #block(breakable: false)[
    #prompt([1.1])[A board displays $3/4$, $0.75$, $75%$ and $0.750$. How many different inscriptions and how many different real numbers are displayed? Give a fifth inscription for the same number.]
  ]

  #block(breakable: false)[
    #prompt([1.2])[For $f: RR arrow.r RR$ given by $f(x)=x^2-1$, describe the objects $f$, $f(3)$, $(3,f(3))$ and $\{f(3)\}$.]
  ]

  #block(breakable: false)[
    #prompt([1.3])[Explain why “the small positive integers” needs clarification. Give two precise versions that disagree on the membership of 5.]
  ]

  #block(breakable: false)[
    #prompt([1.4])[Write the set of letters in BANANA. Give its cardinality. Can you recover the original word from that set alone?]
  ]

  #block(breakable: false)[
    #prompt([1.5])[List $S=\{n in ZZ "|" -3<=n<4 " and " n^2<=4\}$. Mark the members on a number line and give a shorter verbal description.]
  ]

  #block(breakable: false)[
    #prompt([1.6])[Compare $A=\{-1,0,1\}$, $B=\{0,1,-1,1\}$ and $C=\{0,1,2\}$. State every equality between different named sets and compare their cardinalities.]
  ]

  #block(breakable: false)[
    #prompt([1.7])[For $T=\{0,\{0\},emptyset\}$, decide whether $0$, $\{0\}$, $emptyset$ and $\{emptyset\}$ belong to $T$. Give $|T|$.]
  ]

  #block(breakable: false)[
    #prompt([1.8])[Find the real solution sets of $x^2+1=0$, $(x-1)^2=0$ and $x^2=1$. Give the cardinality of each.]
  ]

  #block(breakable: false)[
    #prompt([1.9])[Classify $-8/4$, $sqrt(16)$, $0.03$ and $sqrt(2)$ by membership in $NN, ZZ, QQ$ and $RR$.]
  ]

  #block(breakable: false)[
    #prompt([1.10])[Write $-1<x<=3$ as a real interval. Replace the real domain by $QQ$. Give one member lost in the change and explain whether the remaining set is finite.]
  ]

  #block(breakable: false)[
    #prompt([1.11])[A robot visits $(0,1)$, $(1,0)$, $(0,1)$ and $(1,1)$ in that order. Give the set of visited points and the set of first coordinates. Can either set tell you where the robot finished?]
  ]

  #block(breakable: false)[
    #prompt([1.12])[A seventh card worth 3 is added to the original six. Give the new set of values and its cardinality. Which changes if we then add another card worth 3, the set of values or the set of card labels? Assume every card gets a fresh label.]
  ]

]
