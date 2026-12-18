#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let rust=rgb("#ac4924")
#let pale=rgb("#e5f4eb")
#let seg(a,b,c)=place(top+left,line(start:a,end:b,stroke:0.85pt+c))
#let mapping(title,sources,targets,links)=block(width:65mm,breakable:false)[
  #align(center,title)
  #block(width:65mm,height:47mm,{
    let Y(i,n)=(23+36*((i+0.5)/n - 0.5))*1mm
    for (x,items) in ((2,sources),(47,targets)) {
      place(top+left,dx:x*1mm,dy:1mm,rect(width:16mm,height:44mm,radius:6mm,stroke:0.7pt+ink,fill:pale))
      for (i,v) in items.enumerate() {
        place(top+left,dx:x*1mm,dy:Y(i,items.len()) - 1.9mm,block(width:16mm,align(center,v)))
      }
    }
    for (i,j) in links {
      let a=Y(i,sources.len())
      let b=Y(j,targets.len())
      let c=if calc.rem(i,2)==0 {ink} else {rust}
      seg((15mm,a),(50mm,b),c)
      let y=b+(a - b)*2.4/35
      for d in (-1,1) {seg((47.6mm,y+d*0.95mm),(50mm,b),c)}
    }
  })
]
#let pairplots(full)=block(width:64mm,height:50mm,{
  let X(i)=(9+14*i)*1mm
  let Y(j)=(42 - 11*j)*1mm
  for i in range(4) {
    let c=if i==0 {black} else {rgb("#ccded6")}
    seg((X(i),4mm),(X(i),42mm),c)
    seg((9mm,Y(i)),(57mm,Y(i)),c)
    place(top+left,dx:X(i) - 3mm,dy:44mm,block(width:6mm,align(center,str(i))))
    if i>0 {place(top+left,dx:3mm,dy:Y(i) - 1.8mm,str(i))}
  }
  for x in (1,2,3) {
    for y in (1,2,3) {
      if full or x < y {place(top+left,dx:X(x) - 1.1mm,dy:Y(y) - 1.1mm,circle(radius:1.1mm,fill:ink))}
    }
  }
  place(top+left,dx:59mm,dy:40mm,[$x$])
  place(top+left,dx:7mm,dy:-1mm,[$y$])
})

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Relations and Functions]

  At the end of Section 2 the teacher sorted seven cards by value. Suppose she puts them back on the desk and asks two questions. Which cards have the same value as card $a$? What is the value of card $a$? The first question has several answers. The second has exactly one.

  #align(center,table(columns:8,stroke:0.45pt+ink,inset:5pt,
    [*Label*],[$a$],[$b$],[$c$],[$d$],[$e$],[$f$],[$g$],
    [*Value*],[2],[2],[2],[$-2$],[2],[$-2$],[3]))

  #h2[Ordered pairs and Cartesian products]

  To record that card $a$ has value 2, write $(a,2)$. The first position holds a label and the second holds a number. Writing $\{a,2\}$ would put both objects into a set but would give neither a position.

  #definition("Ordered pair")[
    An ordered pair $(x,y)$ has a first component $x$ and a second component $y$. Two ordered pairs are equal precisely when their corresponding components are equal.
    $ (x,y)=(u,v) quad <=> quad x=u " and " y=v. $
  ]

  #block(breakable: false)[
    #example("3.1", title: "Matching positions", solution: [
      The first components give $s+1=5$, so $s=4$. The second give $2t=6$, so $t=3$. Reversing the right-hand pair would give $s=5$ and $t=5/2$.
    ])[Find $s$ and $t$ if $(s+1,2t)=(5,6)$. Would the same answers work if we reversed the right-hand pair?]
  ]

  #block(breakable: false)[
    #activity([3.1])[A student says that swapping the entries always changes an ordered pair. Give a counterexample and describe exactly when a pair is unchanged. Where are the corresponding points in the Cartesian plane?]
  ]

  #pagebreak(weak:true)
  #h3[Building all possible pairs]

  A workshop offers two days, Monday and Tuesday, and three starting times, 9, 11 and 14 hours. Write $D=\{M,T\}$ and $H=\{9,11,14\}$. Each possible slot has one day and one time.

  #align(center,table(columns:4,stroke:0.45pt+ink,inset:6pt,
    [*Day*],[*9*],[*11*],[*14*],
    [$M$],[$(M,9)$],[$(M,11)$],[$(M,14)$],
    [$T$],[$(T,9)$],[$(T,11)$],[$(T,14)$]))

  #definition("Cartesian product")[
    The Cartesian product $A times B$ is the set of all ordered pairs whose first component belongs to $A$ and whose second component belongs to $B$.
    $ A times B=\{(x,y) "|" x in A " and " y in B\}. $
    For finite sets, $|A times B|=|A| times |B|$. Each possible first component gives one row with $|B|$ entries.
  ]

  #block(breakable: false)[
    #example("3.2", title: "Reversing the schedule", solution: [
      Each contains six pairs. The pair $(M,9)$ belongs to $D times H$ but not to $H times D$, whose first components must be times. The reversed pair $(9,M)$ belongs to $H times D$. Equal sizes do not imply equal sets.
    ])[Compare $D times H$ and $H times D$. Do they have the same size? Are they equal?]
  ]

  #block(breakable: false)[
    #activity([3.2])[Take $A=\{0,1\}$ and $B=\{-1,0,1\}$. List $A times B$ and plot the points. How many columns of points do you see? What happens to the product if $B$ is replaced by $emptyset$?]
  ]

  #pagebreak(weak:true)
  #h2[Understanding mathematical relations]

  A timetable of possible slots need not be the timetable of available slots. Suppose the organiser offers Monday at 9 and 14, and Tuesday at 11. Keep just those three pairs from the full table.

  #definition("Binary relation")[
    A relation $R$ from $A$ to $B$ is a subset of $A times B$. Write $x R y$ when $(x,y) in R$. A relation *on* $A$ is a subset of $A times A$.
  ]

  #align(center,grid(columns:(65mm,65mm),gutter:4mm,
    mapping([*Possible slots*],([$M$],[$T$]),([9],[11],[14]),((0,0),(0,1),(0,2),(1,0),(1,1),(1,2))),
    mapping([*Available slots*],([$M$],[$T$]),([9],[11],[14]),((0,0),(0,2),(1,1)))))

  Each arrow represents one ordered pair. Read it from the object at its tail to the object at its head. Crossing arrows do not create new pairs.

  #block(breakable: false)[
    #example("3.3", title: "From arrows to a list", solution: [
      We have $R=\{(M,9),(M,14),(T,11)\}$. There is no arrow from Monday to 11, so $M R 11$ is false. Yet $(M,11) in D times H$. The product records the possibilities from which the organiser selected the schedule.
    ])[Write the availability relation $R$. Is $M R 11$ true? Is $(M,11)$ a possible slot?]
  ]

  #block(breakable: false)[
    #activity([3.3])[The organiser cancels Tuesday's only session and adds Monday at 11. List the new relation. Does Tuesday still belong to $D$? Can a relation leave a day with no arrow?]
  ]

  #pagebreak(weak:true)
  #h3[Reading a relation in the plane]

  Let $S=\{1,2,3\}$. The left plot shows $S times S$. The right plot retains only the pairs satisfying $x<y$. Read the first coordinate along the horizontal axis.

  #align(center,grid(columns:(64mm,64mm),gutter:5mm,
    align(center)[$S times S$],align(center)[$x<y$],
    pairplots(true),pairplots(false)))

  The equality relation on $S$ gives the three points on the diagonal $y=x$. The strict inequality selects the points above it. Changing $<$ to $<=$ adds the diagonal.

  #block(breakable: false)[
    #example("3.4", title: "Reading the missing points", solution: [
      The pairs are $(1,2),(1,3),(2,3)$. Swap the coordinates to obtain $(2,1),(3,1),(3,2)$. Geometrically this reflects the points in the diagonal $y=x$.
    ])[List the pairs in the right plot. How would you obtain the plot for $x>y$ without testing all nine pairs again?]
  ]

  #block(breakable: false)[
    #activity([3.4])[On $S$ relate $x$ to $y$ when the point $(x,y)$ lies on the circle $x^2+y^2=5$. List all pairs. Repeat with the filled disc $x^2+y^2<=5$.]
  ]

  #pagebreak(weak:true)
  #h2[Properties of relations]

  Write $x R y$ when two cards have equal values. A card has the same value as itself. Also, if card $a$ has the same value as card $c$, then card $c$ has the same value as card $a$. These two observations suggest separate tests.

  #definition("Reflexivity and symmetry")[
    A relation $R$ on $S$ is *reflexive* if $x R x$ for every $x in S$. It is *symmetric* if whenever $x R y$, we also have $y R x$.
  ]

  In a table, put a mark in row $x$ and column $y$ for each pair $(x,y)$ in the relation. Here is the table for equal card values restricted to the labels $a,c,d$.

  #align(center,table(columns:4,stroke:0.45pt+ink,inset:5pt,
    [$R$],[$a$],[$c$],[$d$],
    [$a$],[1],[1],[0],
    [$c$],[1],[1],[0],
    [$d$],[0],[0],[1]))

  #block(breakable: false)[
    #example("3.5", title: "Two tests on the table", solution: [
      All diagonal entries are 1, so the relation is reflexive. Entries reflected across the diagonal agree, so it is symmetric. Removing $(d,d)$ makes reflexivity fail at $d$. The table still agrees with its reflection, so symmetry remains.
    ])[A 1 means the pair belongs and a 0 means it does not. How can you read both properties from the table? What changes if we remove only $(d,d)$?]
  ]

  #block(breakable: false)[
    #activity([3.5])[On $S=\{1,2,3\}$ let $x R y$ mean $x<=y$. Decide whether $R$ is reflexive and symmetric. Which pairs must you add to make it symmetric?]
  ]

  #pagebreak(weak:true)
  #h3[Antisymmetry]

  For real numbers, suppose $x<=y$ and $y<=x$. Then $x=y$. A comparison in both directions forces the two objects to coincide.

  #definition("Antisymmetry")[
    A relation $R$ on $S$ is *antisymmetric* if $x R y$ and $y R x$ together imply $x=y$. Equivalently, no two distinct elements are related in both directions.
  ]

  Symmetry requires every pair to have its reverse. Antisymmetry forbids reverse pairs between different objects. To see why these properties are not logical opposites, consider a relation that contains only diagonal pairs.

  #block(breakable: false)[
    #example("3.6", title: "Can both properties hold?", solution: [
      Each diagonal pair is its own reverse. No two distinct elements are related in both directions. Both properties hold. Adding $(1,2)$ alone destroys symmetry because $(2,1)$ is missing. Antisymmetry still holds.
    ])[On $S=\{1,2,3\}$ take $R=\{(1,1),(2,2),(3,3)\}$. Test symmetry and antisymmetry. What happens if we add $(1,2)$ alone?]
  ]

  #block(breakable: false)[
    #activity([3.6])[Construct a relation on $S$ that is neither symmetric nor antisymmetric. Can you do this using just two ordered pairs?]
  ]

  #panel([A trap with the seven cards])[
    The relation “has the same value as” is symmetric. It fails antisymmetry because the distinct labels $a$ and $c$ both display 2. Equal values need not identify the same card.
  ]

  #pagebreak(weak:true)
  #h3[Transitivity]

  A train goes directly from station $a$ to $b$, and another goes directly from $b$ to $c$. You can travel from $a$ to $c$ with a change. Can you conclude that there is a direct service from $a$ to $c$?

  #definition("Transitivity")[
    A relation $R$ on $S$ is *transitive* if whenever $x R y$ and $y R z$, we also have $x R z$. The middle object must be the same in the two premises. The first and last objects may coincide.
  ]

  #block(breakable: false)[
    #example("3.7", title: "A direct service and a journey", solution: [
      The direct relation lacks $(a,c)$, so it is not transitive. The reachability relation also contains $(a,c)$. Any journey from one station to a second can be followed by a journey from the second to a third. The combined journey establishes transitivity.
    ])[Suppose the only direct services are $(a,b)$ and $(b,c)$. Compare “has a direct service to” with “can reach by one or more services”. Assume services can be combined freely.]
  ]

  #block(breakable: false)[
    #activity([3.7])[On $\{1,2\}$ let $R=\{(1,2),(2,1)\}$. Find two chains showing that transitivity fails. Add the fewest pairs needed to make it transitive without removing any existing pair.]
  ]

  #panel([How to disprove a property])[
    For reflexivity, find one missing diagonal pair. For symmetry, find one pair missing its reverse. For antisymmetry, find two different objects related both ways. For transitivity, exhibit two links and show that the required third link is absent.
  ]

  #pagebreak(weak:true)
  #h2[Equivalence and ordering]

  Return to the seven card labels. Each card has the same value as itself. If two cards agree in value, they agree whichever we read first. Finally, if $a$ agrees with $c$ and $c$ agrees with $e$, all three have the same value. These are the three properties that make the trays in Section 2 work.

  #definition("Equivalence relation and equivalence class")[
    An *equivalence relation* on a set $S$ is reflexive, symmetric and transitive. Write $x ∼ y$ when the two elements are equivalent. The *equivalence class* of $x$ is the set
    $ [x]=\{y in S "|" x ∼ y\}. $
  ]

  #block(breakable: false)[
    #example("3.8", title: "Seven labels, three classes", solution: [
      We get $[a]=[b]=[c]=[e]=\{a,b,c,e\}$, $[d]=[f]=\{d,f\}$ and $[g]=\{g\}$. There are seven ways to choose a starting label but only three distinct classes. Each is one tray in the original partition.
    ])[List the classes for equality of card values. How many different classes do we obtain if we begin once from each label?]
  ]

  #block(breakable: false)[
    #activity([3.8])[On $S=\{-3,-2,-1,0,1,2,3\}$ take $x ∼ y$ when $x^2=y^2$. Explain why this gives an equivalence relation. List the distinct classes. Which one has a single element?]
  ]

  Notice the difference between $[a]=[c]$ and $a=c$. We have two different labels. Each leads us to the same group.

  #pagebreak(weak:true)
  #h3[Why the classes form a partition]

  Section 2 gave us three checks for a partition. Each group must be nonempty, every element must occur and distinct groups must be disjoint. Reflexivity gives the first two checks at once, since $x in [x]$ for each $x$.

  To check the third, suppose $[x]$ and $[y]$ share a member $z$. Then $x ∼ z$ and $y ∼ z$. By symmetry $z ∼ y$, so transitivity gives $x ∼ y$. Now take any $w in [y]$. The chain $x ∼ y$ and $y ∼ w$ puts $w$ in $[x]$. This proves $[y] ⊆ [x]$. Interchanging the roles of $x$ and $y$ gives the reverse inclusion.

  We have shown that two classes with a common member are equal. Consequently, two distinct classes are disjoint.

  #block(breakable: false)[
    #example("3.9", title: "From groups back to pairs", solution: [
      The four diagonal pairs occur, together with $(1,4)$ and $(4,1)$. Each number shares a group with itself and the order of the two numbers is irrelevant. If two pairs share a middle number, that number has only one group. All three numbers must belong to it, giving transitivity.
    ])[Partition $\{1,2,3,4\}$ into $\{1,4\}$, $\{2\}$ and $\{3\}$. Relate numbers in the same group. List the pairs and explain why this gives an equivalence relation.]
  ]

  #block(breakable: false)[
    #activity([3.9])[On $\{1,2,3\}$ declare two numbers related if their distance is at most 1. List the neighbours of each number, including itself. Why do these groups fail to form a partition? Identify the missing relation property.]
  ]

  #pagebreak(weak:true)
  #h3[Ordering without comparing everything]

  Inclusion compares two sets in a particular direction. Each set is a subset of itself. Mutual inclusion forces equality. Also, if $A ⊆ B$ and $B ⊆ C$, then every member of $A$ belongs to $C$. These are the properties of a partial order.

  #definition("Partial and total orders")[
    A *partial order* is reflexive, antisymmetric and transitive. Two objects are *comparable* if at least one is related to the other. A partial order in which every pair is comparable is a *total order*.
  ]

  #align(center,block(width:85mm,height:43mm,{
    for x in (18mm,67mm) {
      seg((42.5mm,7mm),(x,17mm),ink)
      seg((x,25mm),(42.5mm,35mm),ink)
    }
    for (x,y,t) in ((42.5,0,[$\{a,b\}$]),(18,18,[$\{a\}$]),(67,18,[$\{b\}$]),(42.5,36,[$emptyset$])) {
      place(top+left,dx:x*1mm - 13mm,dy:y*1mm,block(width:26mm,align(center,t)))
    }
  }))

  #block(breakable: false)[
    #example("3.10", title: "Reading an inclusion diagram", solution: [
      There is a rising path from the empty set to each nonempty set. Neither singleton lies on a rising path from the other. Indeed $a$ is missing from $\{b\}$ and $b$ is missing from $\{a\}$. The singletons are incomparable.
    ])[The diagram shows the subsets of $\{a,b\}$. Read a rising path as proper inclusion. Why is this order partial but not total?]
  ]

  #block(breakable: false)[
    #activity([3.10])[Compare the usual order $<=$ on $\{1,2,3,6\}$ with the relation “divides” on that same set. Which is total? Give a reason for each property of the divisibility order.]
  ]

  #pagebreak(weak:true)
  #h2[Functions as mathematical mappings]

  In MATH002 we used a function to find an output from an input. We can now say exactly which relations do this. First specify a set $A$ of inputs and a set $B$ of possible outputs.

  #definition("Function")[
    A function $f:A arrow.r B$ assigns to every element $x$ of its *domain* $A$ exactly one element $f(x)$ of its *codomain* $B$. Its graph is the relation consisting of all pairs $(x,f(x))$ with $x in A$.
  ]

  #align(center,grid(columns:(65mm,65mm),gutter:4mm,
    mapping([*One output per input*],([$a$],[$d$],[$g$]),([$-2$],[2],[3]),((0,1),(1,0),(2,2))),
    mapping([*A different relation*],([$a$],[$d$],[$g$]),([$-2$],[2],[3]),((0,1),(0,2),(1,0)))))

  #block(breakable: false)[
    #example("3.11", title: "Counting arrows at the source", solution: [
      The left diagram gives the card values. Every input has exactly one arrow leaving it. On the right, $a$ has two outputs and $g$ has none. Even though each diagram has three arrows, only the first defines a function on all three labels.
    ])[The diagrams use the same domain and codomain. Which relation is a function? Explain both problems in the other diagram.]
  ]

  #block(breakable: false)[
    #activity([3.11])[Let $A=\{1,2,3\}$ and $B=\{0,1\}$. Does $\{(1,1),(2,0),(3,1)\}$ define a function from $A$ to $B$? What happens if we add $(2,1)$? What if we instead add 4 to $A$ without adding any pair?]
  ]

  #pagebreak(weak:true)
  #h3[Images and preimages]

  Let $U$ be the seven labels and let $v:U arrow.r ZZ$ give the number on each card. Choose a few cards and record their values. Now start from a few values and collect every label that produces one of them. The first operation follows the arrows forwards. The second reads them backwards.

  #panel([Mapping sets])[
    For $f:A arrow.r B$ and $S ⊆ A$, the *image* of $S$ is
    $ f(S)=\{f(x) "|" x in S\}. $
    The image of the entire domain, $f(A)$, is the *range*. For $T ⊆ B$, the *preimage* of $T$ is
    $ f^(-1)(T)=\{x in A "|" f(x) in T\}. $
  ]

  #block(breakable: false)[
    #example("3.12", title: "Going out and coming back", solution: [
      We obtain $v(S)=\{2,-2\}$. All six labels $a,b,c,d,e,f$ have one of those values, so all six return. The image records the values but forgets which labels supplied them. Also $v^(-1)(\{2\})=\{a,b,c,e\}$, exactly the equivalence class $[a]$ from Section 3.4.
    ])[Let $S=\{a,d\}$. Find $v(S)$ and then $v^(-1)(v(S))$. Why do we recover more labels than we chose?]
  ]

  #block(breakable: false)[
    #activity([3.12])[For $f:RR arrow.r RR$ with $f(x)=x^2$, find $f(\{-2,0,2\})$, $f^(-1)(\{4\})$ and $f^(-1)(\{-1\})$. Which outputs belong to the range?]
  ]

  The notation $f^(-1)(T)$ here returns a set of inputs. A preimage exists for every subset of the codomain, even when no inverse function exists.

  #pagebreak(weak:true)
  #h3[Injective, surjective or both?]

  Once every input has exactly one output, turn your attention to the receiving end of each arrow. Can two arrows arrive together? Does every target receive an arrow?

  #definition("Three kinds of mapping")[
    A function is *injective* if distinct inputs always have distinct outputs. It is *surjective* if every element of the codomain occurs as an output. A function with both properties is *bijective*.
  ]

  #align(center,grid(columns:(65mm,65mm),gutter:4mm,
    mapping([*Injective only*],([$p$],[$q$]),([1],[2],[3]),((0,0),(1,2))),
    mapping([*Surjective only*],([$p$],[$q$],[$r$]),([1],[2]),((0,0),(1,0),(2,1)))))

  #block(breakable: false)[
    #example("3.13", title: "Counting arrows at the target", solution: [
      On the left, 2 is unused. Restricting the codomain to $\{1,3\}$ gives a bijection. On the right, $p$ and $q$ both reach 1. No change to the codomain alone can separate those two inputs.
    ])[What prevents each function above from being bijective? Can a change of codomain fix either one without changing any arrow?]
  ]

  #block(breakable: false)[
    #activity([3.13])[Classify the card function $v:U arrow.r ZZ$. Replace the codomain by $\{-2,2,3\}$ and classify it again. Finally, choose a smaller domain that makes this second function bijective.]
  ]

  #pagebreak(weak:true)
  #h3[When can we reverse a function?]

  Reverse all the arrows of a function $f:A arrow.r B$. For the result to be a function from $B$ to $A$, every element of $B$ must now have exactly one outgoing arrow. Surjectivity supplies at least one. Injectivity supplies at most one.

  #panel([Inverse function])[
    A function $f:A arrow.r B$ has an inverse function $f^(-1):B arrow.r A$ precisely when it is bijective. The two checks are
    $ f^(-1)(f(x))=x quad "for every" x in A, $
    $ f(f^(-1)(y))=y quad "for every" y in B. $
  ]

  #block(breakable: false)[
    #example("3.14", title: "Repairing the squaring rule", solution: [
      Negative targets are missed, so restrict the codomain to $[0,infinity)$. The inputs 2 and $-2$ still have the same square. Restrict the domain to $[0,infinity)$ too. Every target $y>=0$ now has exactly one input $sqrt(y)$. The checks are $sqrt(x^2)=x$ for $x>=0$ and $(sqrt(y))^2=y$ for $y>=0$.
    ])[Start with $f:RR arrow.r RR$, $f(x)=x^2$. How must we change the sets to obtain the square root as an inverse?]
  ]

  #block(breakable: false)[
    #activity([3.14])[Keep the nonnegative codomain but restrict the squaring function to $(-infinity,0]$. Find its inverse. Test both compositions at a nonzero input of your choice. How does the answer change if both positive and negative inputs are allowed again?]
  ]

  The general theory of relations and functions will be developed in MATH101. For now, make a habit of stating both sets before deciding whether a function has an inverse.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 3]

  The product $A times B$ records every possible ordered pair with first component in $A$ and second component in $B$. A relation from $A$ to $B$ selects a subset of these pairs. A table, a set of plotted points and an arrow diagram can represent the same relation.

  #align(center,table(columns:(34mm,94mm),stroke:0.45pt+ink,inset:5pt,
    [*Property*],[*Test for a relation on one set*],
    [Reflexive],[Every element is related to itself.],
    [Symmetric],[Every pair has its reverse.],
    [Antisymmetric],[A pair and its reverse can both occur only if the components are equal.],
    [Transitive],[Whenever $(x,y)$ and $(y,z)$ occur, $(x,z)$ also occurs.]))

  An equivalence relation is reflexive, symmetric and transitive. Its distinct classes form a partition. A partial order is reflexive, antisymmetric and transitive. In a total order every two elements are comparable.

  *At the source*, a function has exactly one outgoing arrow per input. *At the target*, injectivity means at most one incoming arrow per element, and surjectivity means at least one. A bijection has exactly one and can be reversed.

  The image of a set collects its outputs. The preimage of a set collects all inputs landing in it. Both operations make sense even if the function has no inverse.

  #panel([Looking ahead])[
    Compare “every card has a value” with “every value has a card”. The first holds for our seven cards. The second depends on which values we allow as targets. In Section 4 we will examine what makes a sentence a mathematical proposition and how to decide whether it is true.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 3]

  Justify each answer. When a property fails, give specific elements or ordered pairs that demonstrate the failure.

  #block(breakable: false)[
    #prompt([3.1])[Solve $(2x-1,y+3)=(7,2x)$. Does reversing the pair on the left give another solution?]
  ]

  #block(breakable: false)[
    #prompt([3.2])[Let $A=\{a,b\}$ and $B=\{1,2,3\}$. List $A times B$. How many pairs occur in $B times A$? Give a pair in just one product.]
  ]

  #block(breakable: false)[
    #prompt([3.3])[On $S=\{1,2,3,4\}$ let $x R y$ mean $x+y=5$. Plot the pairs, describe the line containing them and decide whether $R$ defines a function from $S$ to $S$.]
  ]

  #block(breakable: false)[
    #prompt([3.4])[Test the relation in Exercise 3.3 for reflexivity, symmetry, antisymmetry and transitivity.]
  ]

  #block(breakable: false)[
    #prompt([3.5])[On $\{a,b,c\}$ start with $(a,b)$ and $(b,c)$. Add the fewest pairs needed to obtain a reflexive and transitive relation. Is the resulting relation antisymmetric?]
  ]

  #block(breakable: false)[
    #prompt([3.6])[Group the integers from 0 to 7 by their remainder on division by 3. List the classes and explain why having the same remainder is an equivalence relation.]
  ]

  #block(breakable: false)[
    #prompt([3.7])[On $\{1,2,3,6,12\}$ draw the divisibility order with larger multiples higher up. Omit links already represented by rising paths. Which pair is incomparable?]
  ]

  #block(breakable: false)[
    #prompt([3.8])[A relation from $\{a,b,c\}$ to $\{1,2\}$ contains exactly $(a,1),(a,2),(b,2)$. Make it a surjective function by removing one pair and adding one. Can it be bijective?]
  ]

  #block(breakable: false)[
    #prompt([3.9])[Let $f:ZZ arrow.r ZZ$ be given by $f(n)=n^2$. Find the image of $\{-3,-1,1,2\}$ and the preimage of $\{1,2,9\}$.]
  ]

  #block(breakable: false)[
    #prompt([3.10])[Classify $g:ZZ arrow.r ZZ$ given by $g(n)=2n+1$. Change only the codomain to obtain a bijection and give its inverse.]
  ]

  #block(breakable: false)[
    #prompt([3.11])[Suppose $f:A arrow.r B$ is a function and $S ⊆ A$. Explain why $S ⊆ f^(-1)(f(S))$. Give an example where the inclusion is proper.]
  ]

  #block(breakable: false)[
    #prompt([3.12])[For the seven cards, define $x R y$ when $v(x)<=v(y)$. Which partial order property fails? Replace each label by its value class. Explain how to order the three classes.]
  ]

]
