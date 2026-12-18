#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let tint=rgb("#a9dfc2")
#let rim=0.8pt+ink

// The two discs have radius 15 and centres 18 mm apart.
// Their common chord is 24 mm long. Draw the lens from the two circular arcs.
#let venn(title,regions)=block(width:66mm,breakable:false)[
  #align(center,title)
  #block(width:66mm,height:42mm,stroke:0.5pt+ink,fill:if regions.contains("outside") {tint} else {white},{
    for (x,part) in ((9,"a"),(27,"b")) {
      place(top+left,dx:x*1mm,dy:6mm,circle(radius:15mm,fill:if regions.contains(part) {tint} else {white}))
    }
    let lens=()
    for i in range(81) {
      let y= -12+0.3*i
      let w=calc.sqrt(225 - y*y) - 9
      lens.push(((33+w)*1mm,(21+y)*1mm))
    }
    let other=lens.rev().map(p=>(66mm - p.at(0),p.at(1)))
    place(top+left,polygon(..lens,..other,stroke:none,fill:if regions.contains("both") {tint} else {white}))
    for x in (9,27) {
      place(top+left,dx:x*1mm,dy:6mm,circle(radius:15mm,stroke:rim,fill:none))
    }
    for (x,y,t) in ((3,2,[$U$]),(16,1,[$A$]),(47,1,[$B$]),(18,14,[$a$]),(18,23,[$b$]),(31,14,[$c$]),(31,23,[$e$]),(45,14,[$d$]),(45,23,[$f$]),(59,33,[$g$])) {
      place(top+left,dx:x*1mm,dy:y*1mm,text(size:10pt,t))
    }
  })
]

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Subsets and Set Operations]

  #h2[Subsets and inclusion]

  Add a seventh card worth 3 to the six cards from Section 1. The teacher asks Ana to pick out the cards worth 2 and Ben to pick out the cards with positive values. Before the new card arrived they would have made identical selections. What changes now?

  #align(center,table(columns:8,stroke:0.45pt+ink,inset:5pt,
    [*Label*],[$a$],[$b$],[$c$],[$d$],[$e$],[$f$],[$g$],
    [*Value*],[2],[2],[2],[$-2$],[2],[$-2$],[3]))

  Ana selects $A=\{a,b,c,e\}$ and Ben selects $P=\{a,b,c,e,g\}$. Every label in $A$ belongs to $P$. Ben also selects $g$.

  #definition("Subset and proper subset")[
    Write $A ⊆ P$ if every element of $A$ belongs to $P$. We say that $A$ is a *subset* of $P$. If also $A != P$, write $A ⊊ P$ and call $A$ a *proper subset* of $P$.
  ]

  #block(breakable: false)[
    #example("2.1", title: "Looking for a witness", solution: [
      The label $g$ belongs to $P$ but is missing from $A$, so $P ⊆ A$ is false. Every element of $A$ is in $A$, so $A ⊆ A$ is true. This inclusion is not proper because the two sets are equal.
    ])[Is $P ⊆ A$? Is $A ⊆ A$? Decide whether either inclusion is proper.]
  ]

  #block(breakable: false)[
    #activity([2.1])[Let $S$ be the set of integers divisible by 6 and $T$ the set of integers divisible by 3. Decide which way inclusion holds. Explain why checking the first few positive multiples is insufficient.]
  ]

  #pagebreak(weak:true)
  #h3[Membership or inclusion?]

  The question “Is it in the set?” can hide two different tests. Membership looks for a single object among the elements. Inclusion takes a set apart and tests its elements one by one.

  #align(center,table(columns:2,stroke:0.45pt+ink,inset:6pt,
    [*Statement*],[*Question about $A=\{a,b,c,e\}$*],
    [$a in A$],[Is the label $a$ listed?],
    [$\{a\} ⊆ A$],[Is every member of $\{a\}$ listed?],
    [$\{a\} in A$],[Is the singleton itself listed?]))

  The first two statements are true. The last is false. The elements of $A$ are labels, and none of them is a set of labels.

  #block(breakable: false)[
    #example("2.2", title: "A set containing a set", solution: [
      The set $\{2,3\}$ is the second element of $F$, so the membership statement is true. Inclusion would require both 2 and 3 to be elements of $F$. Neither is an element on its own, so inclusion fails.
    ])[Let $F=\{1,\{2,3\}\}$. Decide whether $\{2,3\} in F$ and whether $\{2,3\} ⊆ F$.]
  ]

  #block(breakable: false)[
    #activity([2.2])[Construct a set $G$ with exactly three members such that $\{2,3\} in G$ and $\{2,3\} ⊆ G$. Could a two-element set work?]
  ]

  #panel([A useful translation])[
    For any object $x$ and set $S$, the statements $x in S$ and $\{x\} ⊆ S$ always give the same answer. The only element to check in the singleton is $x$.
  ]

  #pagebreak(weak:true)
  #h3[The empty set and equality]

  To refute $S ⊆ T$, find an element of $S$ missing from $T$. Try this with $S=emptyset$. The search cannot even begin. There is no element in the empty set that could fail the test. This is why $emptyset ⊆ T$ holds for every set $T$, including the empty set itself.

  #block(breakable: false)[
    #example("2.3", title: "Two claims about nothing", solution: [
      The inclusion holds in both cases. The set $\{4\}$ contains only 4, so the membership claim fails. The singleton $\{emptyset\}$ contains the empty set as its only member, so the second membership claim holds.
    ])[Compare $emptyset ⊆ \{4\}$ with $emptyset in \{4\}$. What happens if we replace $\{4\}$ by $\{emptyset\}$?]
  ]

  #panel([Equality by mutual inclusion])[
    To show $S=T$, establish both $S ⊆ T$ and $T ⊆ S$. The first rules out extra members of $S$. The second rules out extra members of $T$.
  ]

  #block(breakable: false)[
    #example("2.4", title: "Identifying a solution set", solution: [
      If $x in S$, then $x(x-1)=0$. Hence $x=0$ or $x=1$, giving $S ⊆ T$. Conversely, $0^2=0$ and $1^2=1$. Thus $T ⊆ S$, so the two sets are equal.
    ])[Let $S=\{x in RR "|" x^2=x\}$ and $T=\{0,1\}$. Show by mutual inclusion that $S=T$.]
  ]

  #block(breakable: false)[
    #activity([2.3])[Let $M=\{n in ZZ "|" -2<n<2\}$ and $N=\{-1,0,1\}$. Establish both inclusions. Would the same argument work with $RR$ in place of $ZZ$?]
  ]

  #pagebreak(weak:true)
  #h2[Union and intersection]

  Keep the seven labels in $U=\{a,b,c,d,e,f,g\}$. Let $A=\{a,b,c,e\}$ still mean the labels of cards worth 2. Now let $B=\{c,d,e,f\}$ be the labels in positions three to six. Which labels pass at least one test? Which pass both?

  #definition("Union and intersection")[
    The *union* $A ∪ B$ contains the elements belonging to $A$ or $B$ or both. The *intersection* $A ∩ B$ contains the elements belonging to both sets.
  ]

  #align(center,grid(columns:(66mm,66mm),gutter:4mm,
    venn([$A ∪ B$],("a","both","b")),venn([$A ∩ B$],("both",))))

  In these *Venn diagrams*, the rectangle represents all seven labels. Each circle represents one test. The shaded region shows the result. A label in the overlap passes both tests and also belongs to the union.

  #block(breakable: false)[
    #example("2.5", title: "Reading the overlap", solution: [
      The union is $\{a,b,c,d,e,f\}$ and the intersection is $\{c,e\}$. Adding $4+4$ counts $c$ and $e$ twice. Subtracting the two extra counts leaves six distinct labels.
    ])[List the union and intersection. Why does adding $|A|$ and $|B|$ give too large a count for the union?]
  ]

  #block(breakable: false)[
    #activity([2.4])[A club has 12 chess players and 9 singers. Four people do both. How many do at least one? If there are 20 members, how many do neither?]
  ]

  #pagebreak(weak:true)
  #h3[Disjoint sets and shared endpoints]

  Two sets are *disjoint* when their intersection is empty. For finite sets the overlap correction gives
  $ |A ∪ B|=|A|+|B|-|A ∩ B|. $
  If the sets are disjoint there is no double counting, and the two cardinalities simply add.

  A diagram with two overlapping circles can still represent disjoint sets. The region common to both must then contain no elements. When the sets are intervals, a single endpoint can decide the question.

  #block(breakable: false)[
    #example("2.6", title: "Do the intervals meet?", solution: [
      Any common number would have to be less than 1 and at least 1. Thus $I ∩ J=emptyset$. The number 1 belongs to $J$, so there is no gap in the union $[-2,4]$. With $I=[-2,1]$, the intersection becomes $\{1\}$ and the union stays the same.
    ])[Take $I=[-2,1)$ and $J=[1,4]$. Find $I ∩ J$ and $I ∪ J$. What changes if $I$ includes its right endpoint?]
  ]

  #block(breakable: false)[
    #activity([2.5])[Let $E$ be the even integers and $O$ the odd integers. Find $E ∪ O$ and $E ∩ O$. Now replace $O$ by the multiples of 3. Give a rule for the new intersection and find an integer outside the new union.]
  ]

  #panel([A test for inclusion])[
    When $A ⊆ B$, every element of $A$ passes both membership tests, so $A ∩ B=A$. Conversely, if $A ∩ B=A$, every element of $A$ must belong to $B$. The same inclusion can also be recognised from $A ∪ B=B$.
  ]

  #pagebreak(weak:true)
  #h2[Difference and complement]

  Suppose the teacher collects the cards in $B$ first. Which cards worth 2 are still on the desk? Start from $A$ and remove every label that also appears in $B$.

  #definition("Set difference")[
    The *difference* $A ∖ B$ consists of the elements of $A$ that do not belong to $B$. Read the symbol as “A minus B” or “A without B”.
  ]

  #align(center,grid(columns:(66mm,66mm),gutter:4mm,
    venn([$A ∖ B$],("a",)),venn([$B ∖ A$],("b",))))

  #block(breakable: false)[
    #example("2.7", title: "Changing the starting set", solution: [
      The left diagram keeps $a,b$, so $A ∖ B=\{a,b\}$. The right keeps $d,f$, so $B ∖ A=\{d,f\}$. The label $g$ is absent from both starting sets and cannot appear in either difference.
    ])[Read both differences from the diagrams. What happens to $g$?]
  ]

  #block(breakable: false)[
    #activity([2.6])[For $I=[0,5]$ and $J=(2,7)$, find $I ∖ J$ and $J ∖ I$. Check the membership of 2, 5 and 7 separately.]
  ]

  Observe that removing a label which was never present has no effect. For instance, $A ∖ \{g\}=A$. Removing all the labels in $A$ from $A$ itself leaves $emptyset$.

  #pagebreak(weak:true)
  #h3[Choosing a universe]

  The instruction “collect all the other cards” makes sense only when we know which cards are under consideration. Call this set the *universal set* or *universe*, and denote it by $U$. For $A ⊆ U$ the *complement* of $A$ in $U$ is $A^c=U ∖ A$.

  #align(center,venn([$A^c$ in the seven-card universe],("b","outside")))

  The complement includes $d$ and $f$ inside the other circle, and also $g$ outside both circles. The rectangle matters. Objects outside the universe are never part of this complement.

  #block(breakable: false)[
    #example("2.8", title: "Same set, different complements", solution: [
      Among the original six, $A^c=\{d,f\}$. Both cards are negative. In the larger universe $A^c=\{d,f,g\}$. The new card is positive but its value is 3. The correct test in either universe is “the value is different from 2”.
    ])[Keep $A=\{a,b,c,e\}$. Find its complement first among the original six labels, then among all seven labels. Can we describe the complement as “the negative cards” in both cases?]
  ]

  #block(breakable: false)[
    #activity([2.7])[Take $S=\{x in RR "|" -1<x<=3\}$. Find its complement in $RR$ and then in $[-2,5]$. Which complement contains 10?]
  ]

  #pagebreak(weak:true)
  #h3[Exactly one of two sets]

  The teacher gives a token to each card passing exactly one test. The cards in the overlap pass twice, so they do not earn a token. The cards outside both circles pass neither test.

  #align(center,venn([$A △ B$],("a","b")))

  The shaded collection is called the *symmetric difference*. We use the notation
  $ A △ B=(A ∖ B) ∪ (B ∖ A). $
  Equivalently, collect everything in the union, then remove the intersection. This gives $(A ∪ B) ∖ (A ∩ B)$.

  #block(breakable: false)[
    #example("2.9", title: "Finding changes between lists", solution: [
      The labels $a,b$ disappeared and $d,f$ appeared. The symmetric difference $\{a,b,d,f\}$ records all changes. To recover the additions alone we need the directed difference $B ∖ A=\{d,f\}$.
    ])[Suppose $A$ records the cards present on Monday and $B$ those present on Tuesday. Which labels changed status? Which were added?]
  ]

  #block(breakable: false)[
    #activity([2.8])[A survey lists 18 people who cycle and 13 who walk to work. Seven do both during the week. How many use at least one of these methods? How many use exactly one?]
  ]

  #pagebreak(weak:true)
  #h2[Properties of set operations]

  A useful way to compare two expressions is to follow a single arbitrary element $x$. If the two expressions give the same membership decision for every $x$, they describe equal sets.

  #panel([Order and grouping])[
    Union and intersection are *commutative*. Swapping the inputs changes nothing.
    $ A ∪ B=B ∪ A, quad A ∩ B=B ∩ A. $
    They are also *associative*. When the same operation occurs twice, the grouping does not matter.
    $ (A ∪ B) ∪ C=A ∪ (B ∪ C), $
    $ (A ∩ B) ∩ C=A ∩ (B ∩ C). $
  ]

  For either grouping of the union, $x$ qualifies if it belongs to at least one of the three sets. For either grouping of the intersection, $x$ must belong to all three. This reasoning applies to every element and every choice of sets.

  #block(breakable: false)[
    #example("2.10", title: "Can difference be regrouped?", solution: [
      On the left, removing $B$ leaves only 1. Removing $C$ next changes nothing. On the right, $B ∖ C=\{2\}$, so $A ∖ (B ∖ C)=\{1,3\}$. The element 3 survives on the right alone. This one example disproves associativity for difference.
    ])[Take $A=\{1,2,3\}$, $B=\{2,3\}$ and $C=\{3\}$. Compare $(A ∖ B) ∖ C$ with $A ∖ (B ∖ C)$.]
  ]

  #block(breakable: false)[
    #activity([2.9])[For the same three sets compare $A ∩ (B ∪ C)$ with $(A ∩ B) ∪ C$. Are they equal here? Replace $C$ by $\{4\}$ and repeat. What can you conclude about moving brackets when the operations differ?]
  ]

  #pagebreak(weak:true)
  #h3[Identity and absorption]

  Which set could you add by union without changing a collection? Which set could you use as an intersection test that every member is certain to pass?

  #align(center,table(columns:3,inset:5pt,stroke:0.45pt+ink,
    [*For $A ⊆ U$*],[*Union*],[*Intersection*],
    [Identity],[$A ∪ emptyset=A$],[$A ∩ U=A$],
    [Repeated set],[$A ∪ A=A$],[$A ∩ A=A$],
    [Complement],[$A ∪ A^c=U$],[$A ∩ A^c=emptyset$]))

  The empty set contributes no new elements to a union. Every member of $A$ passes the test of belonging to $U$. For the last row, each object in $U$ belongs to exactly one of $A$ and $A^c$.

  The *absorption laws* simplify expressions that look as though they depend on two sets.
  $ A ∪ (A ∩ B)=A, quad A ∩ (A ∪ B)=A. $

  #block(breakable: false)[
    #example("2.11", title: "Why does the second test disappear?", solution: [
      The overlap $\{c,e\}$ is already inside $A$, so adding it to $A$ changes nothing. In the second expression every label in $A$ is already in the union. Requiring it to belong to the union as well removes nothing. These arguments use only the inclusions $A ∩ B ⊆ A$ and $A ⊆ A ∪ B$, so they hold for any sets.
    ])[Explain both absorption laws using the seven cards.]
  ]

  #block(breakable: false)[
    #activity([2.10])[Simplify $(A ∪ emptyset) ∩ (A ∪ B)$ and $(A ∩ U) ∪ (A ∩ A^c)$. Then predict $A ∪ U$ and $A ∩ emptyset$.]
  ]

  #pagebreak(weak:true)
  #h3[Distributing one operation over another]

  A library offers a discount to students who attend a workshop or join a reading group. Let $S$ denote students, $W$ workshop participants and $R$ reading group members. We can select the eligible readers in two ways.

  First merge both attendance lists, then keep the students. Alternatively, filter each list for students and merge the results. Both procedures implement the same rule.

  #panel([Distributive laws])[
    $ S ∩ (W ∪ R)=(S ∩ W) ∪ (S ∩ R), $
    $ S ∪ (W ∩ R)=(S ∪ W) ∩ (S ∪ R). $
  ]

  #block(breakable: false)[
    #example("2.12", title: "Explaining the second law", solution: [
      A student belongs to the left side immediately and passes both union tests on the right. A non-student can enter the left side only by belonging to both groups. On the right the first union then requires workshop attendance and the second requires reading group membership. The decisions agree in both cases.
    ])[Follow a reader through the two sides of the second law. Begin by asking whether the reader is a student.]
  ]

  #block(breakable: false)[
    #activity([2.11])[Let $S=\{1,2,3\}$, $W=\{1,4\}$ and $R=\{2,4\}$. Compute both sides of the first law. A clerk instead uses $(S ∩ W) ∪ R$. Identify the extra reader and explain the error.]
  ]

  The two routes provide a way to check a calculation. They also suggest how to organise a search when some lists are much shorter than others.

  #pagebreak(weak:true)
  #h3[De Morgan’s laws]

  The instruction “select the cards that do not pass both tests” is easy to confuse with “select the cards that pass neither test”. Compare the shaded regions before reading the formulas.

  #align(center,grid(columns:(66mm,66mm),gutter:4mm,
    venn([*Not both*],("outside","a","b")),venn([*Neither*],("outside",))))

  On the left, a card qualifies if it fails at least one test. On the right, a card qualifies only if it fails both. These are *De Morgan’s laws*, with complements taken in the same universe.
  $ (A ∩ B)^c=A^c ∪ B^c, quad (A ∪ B)^c=A^c ∩ B^c. $

  #block(breakable: false)[
    #example("2.13", title: "Testing one label", solution: [
      The label $a$ belongs to $A$ and fails the test for $B$. It therefore fails to belong to both together, but it passes one test. The label $g$ is outside both circles. It fails each individual test, so it qualifies under both instructions.
    ])[Why is $a$ shaded only on the left, while $g$ is shaded on both sides?]
  ]

  #block(breakable: false)[
    #activity([2.12])[An application needs a signature and a date. Let $S$ and $D$ be the sets of signed and dated applications. Write the set requiring correction in two equivalent ways. Which applications would be missed by checking only $S^c ∩ D^c$?]
  ]

  #pagebreak(weak:true)
  #h2[Collections of subsets and partitions]

  A teacher offers a choice of two optional workshops, art and music. A pupil can choose neither, either one or both. Each choice is a subset of $S=\{a,m\}$, where the letters stand for the two workshops. What sort of object records all the possible choices?

  #definition("Power set")[
    The *power set* $cal(P)(S)$ is the set of all subsets of $S$. Its members are themselves sets. For the two workshops,
    $ cal(P)(S)=\{emptyset,\{a\},\{m\},\{a,m\}\}. $
    Both the empty set and the entire set are always included.
  ]

  #block(breakable: false)[
    #example("2.14", title: "Counting choices without listing them", solution: [
      Each of the four old choices gives one choice without drama and one with drama. The two groups cannot overlap because membership of drama distinguishes them. Removing drama recovers the original choice, so every possibility appears exactly once. There are eight choices.
    ])[A third workshop, drama, is added. How many subsets are there now? Explain why none is counted twice.]
  ]

  In general, each of $n$ distinct elements has two possibilities, included or excluded. Adding an element doubles the number of choices. Starting with one choice for the empty set gives $|cal(P)(S)|=2^n$ for a finite set with $n$ elements.

  #block(breakable: false)[
    #activity([2.13])[List $cal(P)(emptyset)$ and $cal(P)(\{emptyset\})$. Check their cardinalities using the formula. Why is the second list longer?]
  ]

  #pagebreak(weak:true)
  #h3[Classifying without overlap]

  Suppose we put the seven cards into trays according to their values. The cards worth 2 go together, those worth $-2$ go together and the card worth 3 has a tray of its own.

  #align(center,grid(columns:3,gutter:4mm,
    ..(([$2$],[$a, b, c, e$]),([$-2$],[$d, f$]),([$3$],[$g$])).map(pair=>block(width:37mm,stroke:rim,radius:2pt,inset:5pt,align(center,[
      #pair.first()
      #line(length:100%,stroke:0.5pt+ink)
      #pair.last()
    ])))))

  #definition("Partition")[
    A *partition* of $U$ is a collection of nonempty subsets of $U$ whose union is $U$ and which are *pairwise disjoint*. This means that any two distinct groups have empty intersection. Each element belongs to exactly one group.
  ]

  #block(breakable: false)[
    #example("2.15", title: "Why check every pair?", solution: [
      No. The first two share 2, the last two share 3 and the first and last share 1. An empty intersection of all three groups can conceal overlaps between pairs. Each number here has been assigned twice.
    ])[Consider the groups $\{1,2\}$, $\{2,3\}$ and $\{1,3\}$. No number belongs to all three. Do they partition $\{1,2,3\}$?]
  ]

  #block(breakable: false)[
    #activity([2.14])[Group the seven card labels by sign. Does this give a partition? What happens if a new card $h$ worth zero arrives? Would adding an empty tray for zero before it arrives count as an extra group of the original partition?]
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 2]

  Membership tests one object. Inclusion tests every element of a set. The statement $A ⊆ B$ fails as soon as we find an element of $A$ outside $B$. Mutual inclusion establishes equality. Every set contains the empty set as a subset.

  #align(center,table(columns:(35mm,91mm),inset:5pt,stroke:0.45pt+ink,
    [*Collection*],[*Include an object when it belongs to*],
    [$A ∪ B$],[At least one of $A,B$.],
    [$A ∩ B$],[Both sets.],
    [$A ∖ B$],[$A$ but not $B$.],
    [$A^c$],[The chosen universe and not $A$.],
    [$A △ B$],[Exactly one of $A,B$.]))

  Union and intersection are commutative and associative. Each distributes over the other. The identities $A ∪ emptyset=A$ and $A ∩ U=A$ describe tests that leave $A$ unchanged. Absorption removes a redundant test.

  De Morgan’s laws translate a failed combined test into individual failures.
  $ (A ∩ B)^c=A^c ∪ B^c, quad (A ∪ B)^c=A^c ∩ B^c. $

  The power set lists every subset, giving $2^n$ possibilities for $n$ elements. A partition selects nonempty groups so that each object lies in exactly one group.

  #panel([Looking ahead])[
    Card $a$ has the same value as card $c$. Card $c$ has the same value as card $e$. What can we conclude about $a$ and $e$? In Section 3 we will study relations between pairs of objects and see why some relations give rise to partitions.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 2]

  Give a reason for each answer. For Exercises 1 to 4 use $U=\{1,2,3,4,5,6,7,8\}$, $A=\{2,4,6,8\}$ and $B=\{1,2,3,4\}$.

  #block(breakable: false)[
    #prompt([2.1])[Decide whether $2 in A$, $\{2\} in A$, $\{2\} ⊆ A$, $emptyset ⊆ A$ and $B ⊊ U$ are true.]
  ]

  #block(breakable: false)[
    #prompt([2.2])[Draw a Venn diagram showing all eight numbers. List $A ∪ B$, $A ∩ B$ and the elements outside both circles.]
  ]

  #block(breakable: false)[
    #prompt([2.3])[List $A ∖ B$, $B ∖ A$, $A △ B$ and $A^c$. Which of these changes if the universe gains a ninth element 9 while $A$ and $B$ stay fixed?]
  ]

  #block(breakable: false)[
    #prompt([2.4])[Calculate $(A ∪ B)^c$ and $A^c ∩ B^c$ separately. Explain why the agreement holds for arbitrary sets in one universe.]
  ]

  #block(breakable: false)[
    #prompt([2.5])[Use mutual inclusion to show $\{x in RR "|" x^2<=1\}=[-1,1]$.]
  ]

  #block(breakable: false)[
    #prompt([2.6])[Let $I=(-2,3]$ and $J=[3,6)$. Find the union, intersection and both directed differences. Are the intervals disjoint?]
  ]

  #block(breakable: false)[
    #prompt([2.7])[In a class of 32 students, 19 study French, 15 study German and 5 study neither. How many study both? How many study exactly one?]
  ]

  #block(breakable: false)[
    #prompt([2.8])[Simplify $(A ∩ B) ∪ (A ∩ B^c)$ for arbitrary subsets of $U$. Give an algebraic and a verbal explanation.]
  ]

  #block(breakable: false)[
    #prompt([2.9])[Give a counterexample to $A ∖ B=B ∖ A$. When can the two differences be equal?]
  ]

  #block(breakable: false)[
    #prompt([2.10])[List the power set of $\{a,b,c\}$. How many of its elements contain $a$?]
  ]

  #block(breakable: false)[
    #prompt([2.11])[Partition the integers from 1 to 9 by their remainder on division by 3. Explain why these groups form a partition.]
  ]

  #block(breakable: false)[
    #prompt([2.12])[List all partitions of $\{a,b,c\}$. Organise your answer by the number of groups and justify that your list is complete.]
  ]

]
