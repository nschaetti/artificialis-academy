#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))
#let layer(n)={
  let side=6mm
  grid(columns:(side,)*(n+1),rows:(side,)*(n+1),..range((n+1)*(n+1)).map(i=>{
    let x=calc.rem(i,n+1)
    let y=calc.quo(i,n+1)
    rect(width:side,height:side,stroke:0.45pt+ink,fill:if x==n and y==n {rgb("#f4b37b")} else if x==n or y==n {rgb("#72b89b")} else {pale})
  }))
}
#let layers()=align(center,grid(columns:3,column-gutter:9mm,row-gutter:2mm,align:center+horizon,
  layer(1),layer(2),layer(3),[3 new cells],[5 new cells],[7 new cells]))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Understanding Mathematical Proofs]

  The machine in the introduction gave us two claims about the same expression. One failed at 40. The other is still open. What would convince a reader who is free to choose an input far beyond anything we have checked?

  #h2[What is a mathematical proof?]

  #definition("Mathematical proof")[
    A proof is a sequence of justified deductions establishing a claim from stated assumptions, definitions and results already accepted or proved. Each step must follow from the information available at that point.
  ]

  Start with a smaller question. Suppose someone hands you an integer and says it is a multiple of 6. Without seeing it, can you guarantee that it is even?

  #block(breakable: false)[
    #example("1.1", title: "A hidden integer", solution: [
      By the definition of divisibility, $m=6k$ for some integer $k$. Regrouping gives $m=2(3k)$. Since $3k$ is an integer, this is twice an integer. By the definition of evenness, $m$ is even.
    ])[Let $m$ be an integer divisible by 6. Prove that $m$ is even.]
  ]

  The hypothesis lets us introduce $k$. The conclusion tells us what form to aim for. In between, we used the established fact that a product of integers is an integer. That fact is easy to overlook because it is so familiar.

  #block(breakable: false)[
    #activity([1.1])[Replace 6 by 10 in the claim. Write the proof and underline the expression playing the role of $3k$. Does the proof cover negative multiples of 10?]
  ]

  #pagebreak(weak:true)
  #h3[What does the word “every” require?]

  Compare “some multiples of 6 are divisible by 4” with “every multiple of 6 is divisible by 4”. A calculation with 12 is relevant to both statements. Its force depends on the word at the start.

  #block(breakable: false)[
    #example("1.2", title: "One calculation, two claims", solution: [
      The calculation supplies one multiple of 6 that is also divisible by 4. This establishes the claim beginning with “some”. For the universal claim, take 6 itself. It is a multiple of 6, but dividing it by 4 leaves remainder 2. The universal claim is false.
    ])[Which of the two claims does $12=6 times 2=4 times 3$ establish? Settle the other claim.]
  ]

  #chart(2,[Claim],[What would establish it?],
    [Some object has a property],[One verified example],
    [Every object has a property],[An argument covering them all],
    [The universal claim is false],[One verified counterexample])

  #block(breakable: false)[
    #activity([1.2])[A student proposes 9 as a counterexample to “every multiple of 6 is divisible by 4”. Explain the defect. Then give a counterexample greater than 50.]
  ]

  #panel([Audit a counterexample])[
    First check membership of the domain. Next verify every hypothesis. Finally show that the conclusion fails. If you leave out the second check, you may be answering a different question.
  ]

  #pagebreak(weak:true)
  #h2[The structure of mathematical knowledge]

  When a proof cites an earlier result, we can ask how that result was obtained. Following the chain backwards takes us to starting assumptions and the meanings of the terms.

  #definition("Axioms and definitions")[
    An axiom is a starting statement accepted within a mathematical system. A definition fixes the meaning of a term. A hypothesis is an assumption made for the particular claim under discussion.
  ]

  For example, in an axiomatic treatment of real arithmetic we can take the distributive law $a(b+c)=a b+a c$ as an axiom. In this course we take the familiar laws of arithmetic as established. We define an odd integer to be an integer of the form $2k+1$ with $k in ZZ$.

  #block(breakable: false)[
    #example("1.3", title: "Where does each line come from?", solution: [
      Oddness is the local hypothesis. The definition supplies an integer $k$ with $m=2k+1$. Adding 2 and simplifying gives the second equality. Distributivity justifies the third. Since $k+1$ is an integer, the definition now tells us that $m+2$ is odd.
    ])[Suppose $m$ is odd. Explain the status of the steps $m=2k+1$, $m+2=2k+3$ and $m+2=2(k+1)+1$. What can we conclude?]
  ]

  #block(breakable: false)[
    #activity([1.3])[A student says “By definition, the sum of two even integers is even.” Write down what the definition actually supplies for integers $a$ and $b$, and supply the missing deduction.]
  ]

  Why use two letters, $r$ and $s$? Using the same letter in both places would impose $a=b$, an extra assumption the question never gave us.

  #pagebreak(weak:true)
  #h3[From a conjecture to a corollary]

  A *conjecture* is a claim proposed for investigation whose truth has yet to be settled in the discussion. A proved result may be presented as a *proposition* or, when given special prominence, a *theorem*. A *lemma* is a result proved to help establish another result. A *corollary* follows readily from a result we already have.

  These names describe the roles of results in an exposition. A lemma needs just as much justification as a theorem. The same fact can be the main result of one discussion and a useful lemma in another.

  #block(breakable: false)[
    #example("1.4", title: "A short chain of results", solution: [
      Write the integers as $m-1,m,m+1$. The identity $(m-1)+(m+1)=2m$ is our lemma. Adding the middle term gives $3m$. Since $m$ is an integer, this proves the theorem. As a corollary, $100+101+102$ is divisible by 3, with quotient 101.
    ])[Organise the following argument around the theorem “The sum of three consecutive integers is divisible by 3.” First show that the two outer numbers sum to twice the middle one. Then deduce a result for three consecutive positive integers starting at 100.]
  ]

  #block(breakable: false)[
    #activity([1.4])[Use the same lemma to prove that the mean of three consecutive integers equals the middle one. State a numerical corollary involving a negative middle term.]
  ]

  #panel([Reading a reference to a lemma])[
    Find the precise statement of the lemma. Check its assumptions against the objects in the current argument. Then identify which conclusion the author is entitled to use.
  ]

  #pagebreak(weak:true)
  #h2[Reading a mathematical statement]

  Before reading a proof, try to rewrite its claim as instructions. Which objects can the reader choose? What conditions must those objects satisfy? What must the writer deliver?

  #block(breakable: false)[
    #example("1.5", title: "Unpacking a divisibility claim", solution: [
      The domain is $ZZ$. The indefinite article “an” carries a universal meaning here. For every integer $n$, if $n$ is odd, then $n^2$ is odd. The hypothesis concerns $n$. The conclusion concerns $n^2$. A suitable last line would give $n^2=2t+1$ with $t$ an integer.
    ])[Read “The square of an odd integer is odd.” Identify the domain, quantifier, hypothesis and conclusion. What would the final line of a proof have to show?]
  ]

  #chart(2,[Part of the statement],[Instruction for the writer],
    [For every integer $n$],[Take an arbitrary $n in ZZ$],
    [If $n$ is odd],[Write $n=2k+1$, $k in ZZ$],
    [Then $n^2$ is odd],[Find an integer $t$ with $n^2=2t+1$])

  #block(breakable: false)[
    #activity([1.5])[Unpack “The difference of two multiples of 5 is a multiple of 5.” Use separate letters for the two objects. What must you exhibit for the conclusion?]
  ]

  The opening and closing forms need different letters. Nothing in the statement says that the integer used to express $n$ must also be the one used to express $n^2$.

  #pagebreak(weak:true)
  #h3[Which choice comes first?]

  In Unit 1 we distinguished “for every” from “there exists”. When both appear, their order determines whether a choice may depend on a previous one.

  #block(breakable: false)[
    #example("1.6", title: "A larger integer", solution: [
      For the first, the reader may choose any $n$. We can then give $m=n+1$, an integer greater than $n$. For the second, we have to fix $m$ before the reader chooses $n$. The reader can take $n=m$, making $m>n$ false. No single integer works.
    ])[Compare the following statements.
    $ forall n in ZZ, quad exists m in ZZ, quad m>n. $
    $ exists m in ZZ, quad forall n in ZZ, quad m>n. $
    Who chooses first in each case? Which statement is true?]
  ]

  #block(breakable: false)[
    #activity([1.6])[Compare “Every integer has an additive inverse” with “One integer is an additive inverse for every integer”. Write the two claims using $x+y=0$ and settle each one.]
  ]

  #panel([A useful test])[
    If you see a proposed answer involving $n$, check that $n$ has already been given when the answer must be chosen. An expression such as $n+1$ cannot supply a fixed answer before $n$ is known.
  ]

  #pagebreak(weak:true)
  #h3[Domains and implicit conventions]

  The same string of symbols can express different claims in different settings. For this unit we take $NN=\{0,1,2,...\}$ and write “positive integer” when zero is excluded. Unless a different domain is specified, the square root of a non-negative real number denotes its non-negative square root.

  #block(breakable: false)[
    #example("1.7", title: "A missing restriction", solution: [
      The square root is non-negative. Taking $x=-3$ gives $sqrt(9)=3$, so the equality fails over $RR$. We can restrict the domain to $x>=0$, or retain all real inputs and write $sqrt(x^2)=|x|$.
    ])[A student writes “For every $x$, $sqrt(x^2)=x$.” Interpret the statement over the real numbers. Which convention matters, and how could you repair the claim?]
  ]

  #block(breakable: false)[
    #activity([1.7])[Consider “Every non-zero number $x$ has a number $y$ with $x y=1$.” Read both variables first as integers, then as rational numbers. Explain the difference.]
  ]

  Before simplifying an expression, check where it is defined. For example, an instruction to divide by $x$ introduces a requirement that $x!=0$. Make sure an assumption or an earlier deduction supplies that fact.

  #pagebreak(weak:true)
  #h2[Reading a mathematical proof]

  Return to the claim about the square of an odd integer. Read the following proof once to see its overall direction. Read it again and try to supply a reason for each numbered line.

  #panel([Proposition. The square of every odd integer is odd.])[
    (1) Let $n$ be an arbitrary odd integer.

    (2) There is an integer $k$ such that $n=2k+1$.

    (3) Squaring gives $n^2=4k^2+4k+1$.

    (4) Therefore $n^2=2(2k^2+2k)+1$.

    (5) The number $2k^2+2k$ is an integer.

    (6) Hence $n^2$ is odd.
  ]

  #block(breakable: false)[
    #example("1.8", title: "Which line does the work?", solution: [
      Line 2 uses the definition of oddness. Line 3 expands $(2k+1)^2$. Line 4 takes a common factor of 2 from the first two terms. Line 5 uses closure of the integers under multiplication and addition. Lines 4 and 5 together give the required form $2t+1$ with $t$ an integer.
    ])[What justifies lines 2 to 5? Which two lines together allow us to conclude oddness?]
  ]

  #block(breakable: false)[
    #activity([1.8])[A reader suggests shortening the argument by ending at line 3 with “The expression ends in $+1$, so it is odd.” Why is that reason insufficient? Give an even integer written as something plus 1, then repair the reason.]
  ]

  The letter $n$ was arbitrary. The proof works for every odd integer because none of its steps depends on a special choice of $n$.

  #pagebreak(weak:true)
  #h3[Checking that the conclusion matches the claim]

  A reader can agree with every line of a calculation and still have a reason to reject it as a proof of the stated claim. Try comparing the first and last lines of the next argument before reading the algebra.

  #panel([A proposed proof])[
    *Claim.* For any real numbers $a$ and $b$, $a^2=b^2$ if and only if $a=b$.

    *Argument.* Suppose $a=b$. Multiplying both sides by $a$ gives $a^2=a b$. Substituting $b$ for $a$ in the product gives $a^2=b^2$. This proves the claim.
  ]

  #block(breakable: false)[
    #example("1.9", title: "How much was established?", solution: [
      The calculation proves $a=b ==> a^2=b^2$. The words “if and only if” also require $a^2=b^2 ==> a=b$. For $a=2$ and $b=-2$, the squares agree while the numbers differ. The reverse implication is false over the reals.
    ])[Identify the implication that was proved. What remains? Can the missing part be proved over the stated domain?]
  ]

  #block(breakable: false)[
    #activity([1.9])[Keep the real domain. Replace the right side of the claim by “$a=b$ or $a=-b$”. Use $a^2-b^2=(a-b)(a+b)$ and the fact that a real product is zero only if at least one factor is zero. Check both directions.]
  ]

  #panel([Two questions for a second reading])[
    Did the writer assume anything beyond the hypotheses? Did the conclusion deliver everything promised, including both directions of an equivalence and every case in the domain?
  ]

  #pagebreak(weak:true)
  #h2[Discovery versus proof]

  Imagine placing square tiles to make a larger square. Add a column on the right, a row below and a single corner tile. Count only the new tiles in each drawing.

  #layers()

  #block(breakable: false)[
    #example("1.10", title: "A pattern at the edge", solution: [
      The next count appears to be 9. The general conjecture is $2n+1$. Each new strip beside the old square contains exactly $n$ tiles. They leave one corner uncovered. The two strips and that corner are disjoint and exhaust the new region. This proves the count $n+n+1=2n+1$ for arbitrary $n$.
    ])[Predict the number of new tiles needed to enlarge a square of side 4 to one of side 5. Form a conjecture for a square of side $n$. Then explain why it works for every positive integer $n$.]
  ]

  #block(breakable: false)[
    #activity([1.10])[A student draws two strips of length $n+1$ and obtains $2n+2$. Locate the extra tile in the drawing. Correct the count and verify it by subtracting the two areas.]
  ]

  The three pictures suggested an odd-number pattern. The proof rests on a description of how to partition the added region for any side length. You can now explain the count even for a square too large to draw.

  #pagebreak(weak:true)
  #h3[When can checking examples settle a claim?]

  Think back to the Lean example in Unit 3. We checked that 4 was even and greater than three. To establish which faces on a six-sided die satisfy both conditions, we could check each face. The crucial point is knowing the full domain.

  #block(breakable: false)[
    #example("1.11", title: "An exhaustive check", solution: [
      The only even faces are 2, 4 and 6. The face 2 fails the second test, while 4 and 6 pass it. We have dealt with every even face, and all other faces fail the first test. Exactly two qualify.
    ])[Prove that among the six faces numbered 1 to 6, exactly two numbers are even and greater than three. Which step makes the argument exhaustive?]
  ]

  #block(breakable: false)[
    #activity([1.11])[A student checks that $n^2+n+41$ is prime for $n=0,1,...,7$. Give a claim that these checks prove if the primality tests are correct. Give a stronger claim that the checks leave unsettled, and settle it by another argument.]
  ]

  #panel([How can we check a prime?])[
    If an integer $N>1$ is composite, write $N=a b$ with integers $1<a<=b$. Then $a^2<=N$, so $a<=sqrt(N)$. Thus to verify that 97 is prime we need only rule out integer divisors from 2 to 9. A larger factor would have to come with a smaller one.
  ]

  This last argument explains why a short calculation can suffice. It supplies a reason why no untested factor could change the answer.

  #pagebreak(weak:true)
  #h3[Returning to the prime machine]

  The second claim from the introduction was that $f(n)=n^2+n+41$ is always odd. Before reading the proof, look for an earlier result that would be useful if you rewrote the first two terms as a product.

  #block(breakable: false)[
    #example("1.12", title: "What survives the failed conjecture?", solution: [
      Write $f(n)=n(n+1)+41$. If $n$ is even, the product has an even factor. If $n$ is odd, write $n=2k+1$ for an integer $k$. Then $n+1=2(k+1)$ is even. In either case the product is twice an integer, say $2r$. Hence
    $ f(n)=2r+2 times 20+1=2(r+20)+1. $
    Since $r+20$ is an integer, $f(n)$ is odd.
    ])[Prove that $f(n)$ is odd for every non-negative integer $n$. You may use the fact that every integer is even or odd.]
  ]

  #block(breakable: false)[
    #activity([1.12])[Does the argument still work for negative integers? Replace 41 by a fixed integer $c$. Determine exactly which values of $c$ make $n^2+n+c$ odd for every integer $n$. Explain why your condition is necessary as well as sufficient.]
  ]

  At $n=40$ the output is both odd and composite. A single result can destroy one conjecture while fitting another perfectly. The proof of oddness tells us which feature of the formula is responsible and why replacing 41 by any odd integer preserves it.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 1]

  *State the claim precisely.* Identify the objects, their domain, the hypotheses and the required conclusion. Read the quantifiers in order. Check whether a choice is allowed to depend on one made earlier.

  *Separate the starting points.* Axioms supply accepted starting statements. Definitions give terms their meanings. Hypotheses describe the conditions of the particular claim. Previously proved results can be used after their assumptions have been checked.

  *Read the deductions.* Ask what each line follows from. A useful intermediate result may be stated as a lemma. A corollary follows readily from a result already established.

  *Check the scope.* An example can establish existence. A counterexample can refute a universal claim. To establish a universal claim, account for every allowed case. A finite check succeeds when we justify that the list is exhaustive.

  *Use patterns to discover questions.* A diagram may suggest a conjecture. An explanation that applies to an arbitrary diagram of the specified kind can establish it. Numerical tests may guide the search for a useful factorisation.

  #panel([Before you accept a proof])[
    Read the statement again with the argument covered. Write the form that the conclusion must take. Uncover the last few lines. Can you identify the exact step that delivers each part of the conclusion?
  ]

  In Section 2 you will build direct proofs of your own. The first step will often come from unpacking a hypothesis, and the last from recognising the form required by a definition.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 1]

  Give reasons for your answers. When an argument is incomplete, identify what it does establish before explaining what remains.

  #block(breakable: false)[
    #prompt([1.1])[A student verifies $18=3 times 6$. Which claims does this calculation alone establish? “Some multiple of 3 is even.” “Every multiple of 3 is even.” “Every multiple of 6 is divisible by 3.” Settle the other claims.]
  ]

  #block(breakable: false)[
    #prompt([1.2])[Someone offers 15 as a counterexample to “Every even multiple of 3 is divisible by 12.” Explain the defect and give a valid counterexample.]
  ]

  #block(breakable: false)[
    #prompt([1.3])[A writer defines a multiple of 4, proves that each multiple of 4 is even, uses that result to show that the sum of two multiples of 4 is even, and deduces that $28+44$ is even. Identify a definition, lemma, main result and corollary.]
  ]

  #block(breakable: false)[
    #prompt([1.4])[Express “Every rational number has a larger integer” using quantifiers. Reverse the two quantifiers without changing the inequality. Give a reason why the reversed claim fails.]
  ]

  #block(breakable: false)[
    #prompt([1.5])[For which of the domains $NN$, $ZZ$ and $RR$ is $x^2>=x$ true for every $x$? Use $x^2-x=x(x-1)$.]
  ]

  #block(breakable: false)[
    #prompt([1.6])[A student writes “Let $a$ and $b$ be odd. Then $a=2k+1$ and $b=2k+1$, so their sum is even.” What extra assumption was made? Repair the proof.]
  ]

  #pagebreak(weak:true)
  #h3(numbered:false)[Reading and testing arguments]

  #block(breakable: false)[
    #prompt([1.7])[Read the proof “If $n$ is divisible by 8, then $n=8k=4(2k)$, so $n$ is divisible by 4.” Supply the implicit domain and explain the justification for each step. Does this also establish the converse?]
  ]

  #block(breakable: false)[
    #prompt([1.8])[A proof claims that for real $x$, $x^2=9$ if and only if $x=3$. It starts with $x=3$ and squares both sides. Which direction has been checked? Repair the claim and justify both directions.]
  ]

  #block(breakable: false)[
    #prompt([1.9])[Use the divisor bound from this section to verify that 97 is prime. Explain why it suffices to test 2, 3, 5 and 7 among the integers from 2 to 9.]
  ]

  #block(breakable: false)[
    #prompt([1.10])[A new machine returns $g(n)=n^2+n+11$. Check the inputs 0 through 4. Use a factorisation to find a non-negative input for which the result is composite. Must you find the first such input to disprove universal primality?]
  ]

  #block(breakable: false)[
    #prompt([1.11])[A rectangle with sides $n$ and $n+1$ grows to a rectangle with sides $n+1$ and $n+2$. For positive integer $n$, count the extra unit cells geometrically and algebraically. Explain how to avoid counting a corner twice.]
  ]

  #block(breakable: false)[
    #prompt([1.12])[A student claims that $n^2+n+c$ is prime for every non-negative integer $n$ whenever $c$ is prime. Decide the claim for an arbitrary prime $c$ by choosing an input depending on $c$. Explain why the argument covers $c=2$.]
  ]

]
