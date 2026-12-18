#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Quantifiers and Mathematical Language]

  The teacher puts the seven cards back on the desk. Two students each make a claim. “Every card has an even value.” “Some card has an even value.” You may turn over just one card. Which claim can you settle if you turn over $g$? What if you turn over $a$ instead?

  #chart(8,[*Label*],[$a$],[$b$],[$c$],[$d$],[$e$],[$f$],[$g$],
    [*Value*],[2],[2],[2],[$-2$],[2],[$-2$],[3])

  #h2[Universal statements]

  Card $g$ settles the first claim. Its value is 3, so “every” fails. Card $a$ settles the second claim because 2 is even. Notice that seeing $a$ alone would leave the first claim open. Each word asks for a different kind of evidence.

  #definition("Universal quantifier")[
    The statement $∀ x in D, P(x)$ reads “for every $x$ in $D$, $P(x)$ holds”. It is true exactly when the truth set of $P$ is the whole domain $D$. The symbol $∀$ is the universal quantifier.
  ]

  Let $L$ be the set of labels and $v(x)$ the value of card $x$. In $v(x)>0$ the variable $x$ is free. In $∀ x in L, v(x)>0$ the quantifier binds $x$. The whole sentence now has a truth value.

  #block(breakable: false)[
    #example("6.1", title: "Changing the domain", solution: [
      Card $d$ gives $-2$, so the claim is false. Removing $d$ alone leaves $f$, also negative. Exactly $a,b,c,e,g$ have positive values, so $\{a,b,c,e,g\}$ is the largest possible subset.
    ])[Test $∀ x in L, v(x)>0$. Find the largest subset of $L$ on which the claim holds.]
  ]

  #block(breakable: false)[
    #activity([6.1])[Write “every card has a value whose square is 4” in symbols. Which labels must be removed to make it true?]
  ]

  #pagebreak(weak:true)
  #h3[What does “every” cover?]

  On a finite desk you can inspect every card. For a function on the real line, even a long table of values leaves infinitely many inputs unchecked. A useful alternative is to take an arbitrary input and reason in a way that applies to every allowed choice.

  #block(breakable: false)[
    #example("6.2", title: "A graph above an axis", solution: [
      For any real $x$, the square $(x-2)^2$ is non-negative. Adding 1 gives $f(x)>=1$, so the first claim holds. The point $(2,1)$ refutes the strict inequality in the second claim.
    ])[Let $f(x)=(x-2)^2+1$ for real $x$. Is every point of the graph at least one unit above the horizontal axis? Does every point lie more than one unit above it?]
  ]

  The *scope* of a quantifier is the part of the statement it governs. Brackets help us see which test to apply to each object. Consider the following claim about points in the plane.
  $ ∀ (x,y) in RR^2, quad (x^2+y^2=1 → x<=1). $
  The quantifier covers the whole implication. Each point is considered, but only a point on the unit circle could refute the claim. On the circle, $x^2=1-y^2<=1$, so $-1<=x<=1$.

  #block(breakable: false)[
    #activity([6.2])[Replace $x<=1$ by $x<1$. Which point of the circle refutes the new statement? Explain why $(2,0)$ cannot refute it.]
  ]

  #panel([A domain with no members])[
    Let $Z$ be the set of cards showing zero. The claim “every card in $Z$ has a red back” holds vacuously, whatever the colours of the backs. There is no card in $Z$ that could fail the test. A universal statement alone does not guarantee that its domain has a member.
  ]

  #pagebreak(weak:true)
  #h2[Existential statements]

  Suppose a student claims that some card has a negative value. You can settle this by handing the student card $d$ and pointing out that $v(d)=-2$. The fact that $f$ would have worked just as well raises no difficulty.

  #definition("Existential quantifier and witness")[
    The statement $∃ x in D, P(x)$ reads “there exists at least one $x$ in $D$ for which $P(x)$ holds”. A *witness* is a particular member of $D$ satisfying the condition.
  ]

  In mathematical writing “some” allows one, several or even all. The truth set must contain at least one member. In particular, an existential statement on the empty domain is false.

  #block(breakable: false)[
    #example("6.3", title: "Is a correct calculation enough?", solution: [
      The substitution gives $2(3/2)=3$, but $3/2$ is outside $ZZ$. Every integer double is even and 3 is odd, so no integer works. The proposed witness works over $QQ$.
    ])[A student proposes $x=3/2$ as a witness for $∃ x in ZZ, 2x=3$. What has the student checked? Can another integer work?]
  ]

  #block(breakable: false)[
    #activity([6.3])[For each domain $NN$, $ZZ$ and $RR$, decide whether $∃ x, x^2=9$ holds. List all witnesses in that domain. How many would you have to exhibit to prove existence?]
  ]

  #panel([Two checks for a witness])[
    Check membership in the domain and then check the required property. When the domain is restricted by a condition, keep both tests. For example, “some positive integer is even” asks for an integer that is both positive and even.
  ]

  #pagebreak(weak:true)
  #h3[Constructing a witness]

  A witness need not be a number you happen to spot. You can often build one from the information given. Suppose $a$ and $b$ are real numbers with $a<b$. How could you find a real number strictly between them, even if they are very close together?

  #block(breakable: false)[
    #example("6.4", title: "Room between two numbers", solution: [
      Try the midpoint $t=(a+b)/2$. This is real. The two gaps are
    $ t-a=(b-a)/2 quad "and" quad b-t=(b-a)/2. $
    Both are positive because $b>a$. Hence $a<t$ and $t<b$.
    ])[For the given $a$ and $b$, show that $∃ t in RR, a<t<b$.]
  ]

  The midpoint is one choice. The midpoint between $a$ and $t$ gives another. You can keep repeating the construction. The proof only needs the first choice, but the method reveals why there are many.

  #block(breakable: false)[
    #activity([6.4])[Given a real number $s$, construct an $x$ with $2x-3=s$ and check it by substitution. Does your construction always give an integer when $s$ is an integer?]
  ]

  Compare two ways of searching the desk for a positive odd value.
  $ ∃ x in L, (v(x)>0 ∧ v(x) " is odd") $
  $ ∃ x in L, (v(x)>0 → v(x) " is odd") $
  The first requires one card that passes both tests. Card $g$ works. The second accepts $d$ as well, since its value is negative and the implication holds vacuously. Even after removing $g$, the second statement would still be true. An implication inside an existential claim can admit unintended witnesses.

  #pagebreak(weak:true)
  #h2[Uniqueness]

  The teacher asks you to bring back *the* card showing 2. You can certainly bring back a card. Can you tell which one the teacher meant? Compare this instruction with “bring back the card showing 3”.

  #definition("Exactly one")[
    We write $∃! x in D, P(x)$ when exactly one element of $D$ satisfies $P$. There are two things to establish.

    *Existence.* At least one object satisfies the condition.

    *Uniqueness.* Any two objects satisfying it must be equal.
  ]

  The second part alone says “at most one”. A desk with no card showing zero has at most one such card, yet there is no card to bring back.

  #chart(4,[*Value*],[*Matching labels*],[*At most one?*],[*Exactly one?*],
    [0],[$emptyset$],[Yes],[No],
    [2],[$\{a,b,c,e\}$],[No],[No],
    [3],[$\{g\}$],[Yes],[Yes])

  #block(breakable: false)[
    #example("6.5", title: "Which object is unique?", solution: [
      The only positive even value is 2. The four labels $a,b,c,e$ all have that value. The value is unique, while the choice of card is not.
    ])[How many distinct positive even values occur on the desk? How many labels have a positive even value?]
  ]

  #block(breakable: false)[
    #activity([6.5])[For the real equation $x^2=c$, choose values of $c$ giving no solution, exactly one solution and more than one solution. Justify each choice.]
  ]

  #pagebreak(weak:true)
  #h3[Proving that no second answer is possible]

  Once you have a candidate $a$, you can prove uniqueness by taking an arbitrary solution $y$ and showing that it must equal $a$. In symbols the two requirements fit together as
  $ ∃ a in D, (P(a) ∧ (∀ y in D, P(y) → y=a)). $
  The first part checks the candidate. The second rules out any different candidate. This is what the shorter notation $∃!$ expresses.

  #block(breakable: false)[
    #example("6.6", title: "A unique input", solution: [
      For existence take 4. Substitution gives $3(4)+2=14$. For uniqueness let $y$ be any real solution. Subtracting 2 gives $3y=12$ and dividing by 3 gives $y=4$. Every solution must therefore be the one we found.
    ])[Prove that there is exactly one real number $x$ for which $3x+2=14$.]
  ]

  #block(breakable: false)[
    #activity([6.6])[Show that a real number has exactly one additive opposite. For a fixed real $a$, the opposite is a number $b$ satisfying $a+b=0$.]
  ]

  The same two checks appeared in Section 3. A relation from $A$ to $B$ is a function when every input has exactly one output. An input with no outgoing arrow fails existence. An input with two different outputs fails uniqueness.

  #panel([A useful distinction])[
    Several inputs may share one output. Cards $a$ and $b$ both show 2. This causes no problem for the function $v$, since each label still has a unique value. Asking whether each value comes from at most one label is a different question about injectivity.
  ]

  #pagebreak(weak:true)
  #h2[Negating quantified statements]

  Suppose someone says “every card is positive”. To disagree you need only point to $d$. You can leave all the other cards face down. Now suppose the claim is “at least one card is positive”. Pointing to $d$ no longer settles the matter. To deny this claim you have to rule out every possible witness.

  #definition("Negation rules")[
    To negate a quantified statement, exchange the quantifier and negate the condition inside its scope. Keep the same domain.
    $ ¬(∀ x in D, P(x)) ≡ (∃ x in D, ¬P(x)) $
    $ ¬(∃ x in D, P(x)) ≡ (∀ x in D, ¬P(x)) $
  ]

  On a domain with three elements, “all three pass” is a conjunction of three tests. “At least one passes” is a disjunction. Apply De Morgan's laws to see why a failure of the first needs one failed test, whereas a failure of the second needs three.

  #block(breakable: false)[
    #example("6.7", title: "Where does zero go?", solution: [
      The first negation says that some value is at most zero. The second says that every value is at least zero. A desk showing 0 and 2 satisfies both. The zero is essential because it is neither positive nor negative.
    ])[Negate “every value is positive” and “some value is negative”. Could both negations hold on the same nonempty desk?]
  ]

  #block(breakable: false)[
    #activity([6.7])[Write $¬(∃ n in ZZ, n^2<0)$ without a negation sign. Read the result aloud and decide whether it is true. Repeat for $¬(∀ n in ZZ, n^2>0)$.]
  ]

  #pagebreak(weak:true)
  #h3[Finding the right counterexample]

  To deny “every member of $A$ belongs to $B$”, find a member of $A$ outside $B$. To deny “every even number in $D$ is positive”, find an even number in $D$ that is zero or negative. Both searches use the same pattern.
  $ ¬(∀ x in D, (P(x) → Q(x))) $
  $ ≡ quad ∃ x in D, (P(x) ∧ ¬Q(x)). $
  First change “every” to “some”. Then recall the one failing row of an implication. The hypothesis must survive the negation.

  #block(breakable: false)[
    #example("6.8", title: "A claim about squares", solution: [
      We need a real $x$ with $x^2>4$ and $x<=2$. The first two candidates fail the strict hypothesis, since their squares are 0 and 4. The last works because $9>4$ and $-3<=2$.
    ])[Negate “for every real $x$, if $x^2>4$ then $x>2$”. Test $x=0$, $x=-2$ and $x=-3$ as possible counterexamples.]
  ]

  #block(breakable: false)[
    #activity([6.8])[A student says “every card with a value below 3 shows 2”. Translate its negation into symbols and find all witnesses. Would card $g$ work?]
  ]

  #panel([What if the claim says “exactly one”?])[
    There are two ways for “exactly one” to fail. There may be no witnesses, or there may be at least two distinct witnesses. The cards showing 0 illustrate the first possibility. The cards showing 2 illustrate the second.
  ]

  #pagebreak(weak:true)
  #h2[Combining quantifiers]

  Three students, Ada, Ben and Cleo, need a tutorial. A tick in the timetable means the student can attend at that time. Can each student attend a tutorial? Can we run just one tutorial that all three can attend?

  #chart(4,[*Student*],[*Monday*],[*Tuesday*],[*Friday*],
    [Ada],[$checkmark$],[$checkmark$],[–],
    [Ben],[–],[$checkmark$],[$checkmark$],
    [Cleo],[$checkmark$],[–],[$checkmark$])

  Write $S$ for the students, $T$ for the three times and $A(s,t)$ for “student $s$ can attend at time $t$”. Read the quantifiers from left to right.

  $ ∀ s in S, ∃ t in T, A(s,t) $
  Choose a student first. You may then choose a time for that student. The time may depend on the student. Look for a tick in every row.

  $ ∃ t in T, ∀ s in S, A(s,t) $
  Choose one time first. It must work for every student. Look for a column containing only ticks.

  #block(breakable: false)[
    #example("6.9", title: "A timetable that separates the claims", solution: [
      Ada can attend on Monday, Ben on Tuesday and Cleo on Friday. This proves the first statement. Each column has a gap, so the second is false. Giving Cleo availability on Tuesday makes Tuesday work for everyone.
    ])[Decide which statements hold. How could you make the second one true with a single change?]
  ]

  #block(breakable: false)[
    #activity([6.9])[Express “every time suits someone” and “someone can attend at every time” using $A(s,t)$. Read the original timetable to decide each statement.]
  ]

  #pagebreak(weak:true)
  #h3[Who chooses first?]

  Think of two people choosing numbers. At a universal quantifier your partner can choose any allowed number. At an existential quantifier you supply a witness. You may use choices already made. You cannot require a later choice to suit your answer.

  #block(breakable: false)[
    #example("6.10", title: "Is there always a larger integer?", solution: [
      In the first, once $n$ is given, choose $m=n+1$. This works for every $n$. In the second, any proposed $m$ must beat every integer. Your partner can choose $n=m$, which would require $m>m$. No proposed $m$ works.
    ])[Compare the following statements.
    $ ∀ n in ZZ, ∃ m in ZZ, m>n $
    $ ∃ m in ZZ, ∀ n in ZZ, m>n $]
  ]

  The counterargument supplies a choice of $n$ for *each* proposed $m$. In symbols we have established the negation of the second statement.
  $ ∀ m in ZZ, ∃ n in ZZ, m<=n. $
  To reach it, pass the negation through each quantifier in turn. Each quantifier changes, the order stays fixed and the final inequality is negated.

  #block(breakable: false)[
    #activity([6.10])[Negate “there is a time everyone can attend” using the notation of the timetable. Give a witness for each time. Would one student have to miss all three times?]
  ]

  #panel([A quick check on the order])[
    One common time gives a time for each student. The same time can simply be reused. Going the other way would require separate choices to agree. The original timetable shows exactly where that argument fails.
  ]

  #pagebreak(weak:true)
  #h2[Reading mathematical definitions]

  A student proposes this definition. “A function is a collection of arrows with one arrow for every point.” Which points? Do we count arrows entering or leaving? Could two arrows arrive at the same point?

  A definition needs a setting, an object in that setting and a precise test. Start with sets $A$ and $B$. The object to be tested is a relation $R ⊆ A times B$. Here is the test for being a function from $A$ to $B$.
  $ ∀ x in A, ∃! y in B, (x,y) in R. $
  For each input, count the *distinct outputs*. Each count must be one. The quantifier over $x$ allows different inputs to use the same output.

  #block(breakable: false)[
    #example("6.11", title: "Testing three relations", solution: [
      In $R$ each input has exactly one output, so it is a function. In $S$ the input $b$ has no output. In $T$ the input $a$ has two. These fail different parts of the same definition.
    ])[Take $A=\{a,b\}$ and $B=\{1,2\}$. Which relations define functions from $A$ to $B$?
    $ R=\{(a,1),(b,1)\} quad S=\{(a,1)\} $
    $ T=\{(a,1),(a,2),(b,1)\} $]
  ]

  #block(breakable: false)[
    #activity([6.11])[Keep $R$ from Example 6.11. Translate $∀ y in B, ∃ x in A, (x,y) in R$ into words. Does it hold? Change only the target set to make it hold.]
  ]

  Before using a definition, try to produce a near miss. A missing arrow tells you why existence matters. Two arrows from one input tell you why uniqueness matters. Shared outputs test whether you accidentally added an extra requirement.

  #pagebreak(weak:true)
  #h3[Repairing a missing condition]

  Consider “the maximum of a set of real numbers is a number at least as large as every member”. For $D=\{1,3,4\}$ this description accepts 4, 5 and 100. Which word or phrase would single out the intended answer?

  #definition("Upper bound and maximum")[
    Let $D ⊆ RR$. A real number $u$ is an *upper bound* of $D$ if $∀ x in D, x<=u$. A *maximum* of $D$ is an upper bound that belongs to $D$.
    $ m in D quad ∧ quad (∀ x in D, x<=m). $
  ]

  #block(breakable: false)[
    #example("6.12", title: "An endpoint that is missing", solution: [
      The number 1 is an upper bound but lies outside the interval. That alone does not rule out a smaller maximum. For any candidate $m in [0,1)$, take $t=(m+1)/2$. Then $m<t<1$ and $t>=0$. Thus $t$ is a member larger than $m$. Every candidate fails.
    ])[Does the interval $[0,1)$ have a maximum?]
  ]

  #block(breakable: false)[
    #activity([6.12])[Find the maximum of $[0,1]$. Then show that if a set of real numbers has two proposed maxima $m$ and $n$, they must be equal. Identify where membership is used.]
  ]

  #panel([Back to the cards])[
    The set of values $\{-2,2,3\}$ has maximum 3. Remove $g$ and the maximum becomes 2. Four cards now attain it. Uniqueness of the maximum tells us about the value, while the preimage of that value tells us which labels attain it.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 6]

  A quantifier turns a test on a variable into a claim about a domain. Identify the domain first. Then ask what evidence would settle the claim.

  #chart(3,[*Claim*],[*To establish it*],[*To refute it*],
    [$∀ x in D, P(x)$],[Cover all inputs.],[Give one failure.],
    [$∃ x in D, P(x)$],[Give a witness.],[Rule out every input.],
    [$∃! x in D, P(x)$],[Find one and prove #linebreak() it is unique.],[Show none work #linebreak() or give two distinct #linebreak() witnesses.])

  *Negation* keeps the domains and order of the variables. Exchange each $∀$ with $∃$ and each $∃$ with $∀$ as the negation passes through. Negate the remaining condition carefully. To refute a universal implication, keep its hypothesis and deny its conclusion.

  *Order* determines which choices are available. In $∀ x, ∃ y$, you may use $x$ to choose $y$. In $∃ y, ∀ x$, a single $y$ must work for every $x$.

  *Definitions* specify the object, the assumptions and the properties to check. Test each part separately. Being an upper bound and belonging to the set play different roles in the definition of a maximum.

  #panel([From seven cards to a mathematical statement])[
    The question at the start of this unit was “How many different numbers can you see?” We can now give a precise answer for the enlarged desk. The function $v$ has seven inputs and an image of size three. The relation “has the same value as” partitions the inputs into three classes.

    Each label has exactly one value. Each value in the image has at least one label. Only 3 has exactly one label. The same desk supports all three statements once we say which objects we are counting.
  ]

  In Unit 2, Mathematical Reasoning, we will use these distinctions to turn observations into conjectures and decide what would count as a convincing argument.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 6]

  Give reasons for each answer. State the domain of any witness you construct.

  #block(breakable: false)[
    #prompt([6.1])[Decide whether $∀ x in D, x^2>=x$ holds for $D=ZZ$ and for $D=RR$.]
  ]

  #block(breakable: false)[
    #prompt([6.2])[For $D=\{-2,0,2\}$ find the truth set of $x^2=4$. Which of $∀$, $∃$ and $∃!$ give true claims when applied to this test on $D$?]
  ]

  #block(breakable: false)[
    #prompt([6.3])[Prove that there is exactly one real $x$ with $5-2x=11$.]
  ]

  #block(breakable: false)[
    #prompt([6.4])[Negate “every point $(x,y)$ on $y=x^2$ has $y>0$”. Give a witness. Would the witness still work if $x=0$ were excluded?]
  ]

  #block(breakable: false)[
    #prompt([6.5])[Write “no integer lies strictly between 4 and 5” using $¬∃$, then using $∀$ without a negation sign. Explain why it holds.]
  ]

  #block(breakable: false)[
    #prompt([6.6])[For $D=emptyset$, decide $∀ x in D, x=0$ and $∃ x in D, x=0$. Explain why the answers are compatible.]
  ]

  #block(breakable: false)[
    #prompt([6.7])[Compare $∀ x in RR, ∃ y in RR, x+y=0$ and $∃ y in RR, ∀ x in RR, x+y=0$. Negate the second in symbols.]
  ]

  #block(breakable: false)[
    #prompt([6.8])[Does $(2,5]$ have a maximum? Does it have a minimum, defined by reversing the inequality in the definition of maximum?]
  ]

  #h3(numbered:false)[Synthesis]

  #block(breakable: false)[
    #prompt([6.9])[Let $A=\{1,2,4\}$ and $B=\{2,4,6\}$. Express $A ⊆ B$ using an implication over $ZZ$. Negate it and find its witnesses in $A without B$.]
  ]

  #block(breakable: false)[
    #prompt([6.10])[On $D=\{0,1,2\}$ let $x R y$ mean $x+y<=2$. List the pairs. Test $∀ x in D, ∃ y in D, x R y$ and decide whether $R$ defines a function.]
  ]

  #block(breakable: false)[
    #prompt([6.11])[Express injectivity of $v$ on the seven labels as a quantified implication. Negate it. Give a pair witnessing the negation and describe its equivalence class under equality of values.]
  ]

  #block(breakable: false)[
    #prompt([6.12])[Remove card $g$ and call the remaining labels $K$. Test $∃! x in K, ∀ y in K, v(y)<=v(x)$. Rewrite the claim so it asserts uniqueness of the greatest *value* instead. Justify the new claim.]
  ]

]
