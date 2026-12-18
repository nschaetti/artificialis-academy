#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink=rgb("#18654e")
#let pale=rgb("#e5f4eb")
#let chart(n,..cells)=align(center,table(columns:n,align:center,stroke:0.45pt+ink,inset:(x:7pt,y:4pt),fill:(x,y)=>if y==0 {pale},..cells.pos()))
#let rust=rgb("#a44922")
#let unit-square()=align(center,block(width:78mm,height:43mm,{
  place(top+left,dx:20mm,dy:2mm,rect(width:34mm,height:34mm,stroke:0.9pt+ink,fill:pale))
  place(top+left,line(start:(20mm,36mm),end:(54mm,2mm),stroke:1.3pt+rust))
  place(top+left,dx:20mm,dy:2mm,rect(width:4mm,height:4mm,stroke:0.65pt+ink))
  place(top+left,dx:15mm,dy:17mm,[$1$])
  place(top+left,dx:36mm,dy:37mm,[$1$])
  place(top+left,dx:40mm,dy:22mm,[$d$])
}))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Proof by Contrapositive and Contradiction]

  In Section 1 we proved that the square of an odd integer is odd. A reader now asks, “If I tell you that the square of my integer is even, can you tell me whether my integer is even?”

  We already have everything we need. The interesting step is to recognise how a result about odd numbers can answer a question about even ones.

  #h2[Revisiting implication and negation]

  #definition("Contrapositive")[
    The contrapositive of $P ==> Q$ is $not Q ==> not P$. We reverse the direction and negate both statements. In classical logic the two implications are equivalent.
  ]

  An implication fails precisely when its hypothesis is true and its conclusion is false. The contrapositive fails when $not Q$ is true and $not P$ is false. These are exactly the same circumstances.

  #block(breakable: false)[
    #example("4.1", title: "Which direction is safe?", solution: [
      The contrapositive says that an odd integer cannot be divisible by 4. This follows from the given implication. The converse says that every even integer is divisible by 4. The number 6 refutes the converse and leaves the original implication intact.
    ])[Start with “If an integer is divisible by 4, then it is even.” Write the contrapositive and the converse. Which follows from the given implication?]
  ]

  #block(breakable: false)[
    #activity([4.1])[For real $x$, write the contrapositive and the converse of “If $x>3$, then $x^2>9$.” Test each statement at $x=-4$.]
  ]

  #pagebreak(weak:true)
  #h3[What would make the statement false?]

  In a proof by contrapositive we replace an implication by an equivalent one. To negate an implication we have a different task. We must describe an actual failure of the claim.

  #chart(2,[Statement],[Negation],
    [$P ==> Q$],[$P and not Q$],
    [$forall x in S, P(x)$],[$exists x in S, not P(x)$],
    [$exists x in S, P(x)$],[$forall x in S, not P(x)$],
    [$P or Q$],[$not P and not Q$],
    [$P and Q$],[$not P or not Q$])

  #block(breakable: false)[
    #example("4.2", title: "Negating a whole claim", solution: [
      The negation asserts the existence of an integer $n$ whose square is even and which is itself odd. One such integer would refute the claim. The contrapositive says that if $n$ is odd then $n^2$ is odd. Proving this for every integer establishes the original claim.
    ])[Negate “For every integer $n$, if $n^2$ is even then $n$ is even.” Compare your answer with the contrapositive of the implication inside the statement.]
  ]

  #block(breakable: false)[
    #activity([4.2])[Negate “For every real $x$, there exists an integer $m$ such that $m>x$.” Explain why one particular choice of $m$ that fails to exceed $x$ would not establish your negation.]
  ]

  Notice the boundary in the last activity. The negation of “greater than” includes equality. Dropping that one possibility can invalidate a whole argument.

  #pagebreak(weak:true)
  #h2[Proof by contrapositive]

  #definition("Method of contraposition")[
    To prove $P ==> Q$, assume $not Q$ and derive $not P$. This establishes the contrapositive. Since the two implications have the same truth conditions, the original implication follows.
  ]

  #block(breakable: false)[
    #example("4.3", title: "Recovering parity from a square", solution: [
      We prove the contrapositive. Suppose $n$ is odd. Then $n=2k+1$ for some integer $k$, so
    $ n^2=4k^2+4k+1=2(2k^2+2k)+1. $
    The expression in parentheses is an integer. Thus $n^2$ is odd. This proves the contrapositive and hence the claim.
    ])[Prove that if the square of an integer is even, then the integer is even.]
  ]

  Why did we change direction? Starting with $n^2=2r$ gives information about a square. Taking a square root does not immediately give an integer $s$ with $n=2s$. Starting with an odd $n$ gives us an expression we can square at once.

  #block(breakable: false)[
    #activity([4.3])[Prove by contrapositive that if $a b$ is odd for integers $a,b$, then both factors are odd. State the negation of “both factors are odd” before starting the calculation.]
  ]

  #panel([A result to keep])[
    We now have the implication “$n^2$ even implies $n$ even”. We will use it twice in the proof about the diagonal of a unit square. Each time, check that the number being squared is an integer.
  ]

  #pagebreak(weak:true)
  #h3[Choosing a useful direction]

  Divisibility gives us another opportunity to use the remainder calculations from Section 3. Consider the claim that a square divisible by 3 must come from an integer divisible by 3.

  #block(breakable: false)[
    #example("4.4", title: "What if the divisor is 3?", solution: [
      Suppose 3 does not divide $n$. Then $n=3k+1$ or $n=3k+2$ for some integer $k$. Squaring gives
    $ (3k+1)^2 &= 3(3k^2+2k)+1, \
      (3k+2)^2 &= 3(3k^2+4k+1)+1. $
    In both cases the square leaves remainder 1, so 3 does not divide $n^2$. This proves the required implication by contraposition.
    ])[Prove that for every integer $n$, $3 ∣ n^2$ implies $3 ∣ n$.]
  ]

  Now reverse the question. If $3 ∣ n$, then $n=3k$ for some integer $k$, giving $n^2=3(3k^2)$. The direct argument is shorter in this direction. Together the two arguments establish an equivalence.

  #block(breakable: false)[
    #activity([4.4])[Does the statement in Example 4.4 remain true when 3 is replaced by 4? Check the possible non-zero remainders and give a decisive answer.]
  ]

  When a proposed proof stops at one case, examine that case closely. It may reveal a false claim rather than a missing algebraic trick.

  #pagebreak(weak:true)
  #h2[Understanding proof by contradiction]

  Imagine that someone claims to have found the largest integer. Instead of asking for its value, ask what must be true of any number that deserves this title.

  #definition("Proof by contradiction")[
    To prove a statement $S$, assume temporarily that $not S$ holds. Deduce an impossibility using that assumption and accepted facts. This rules out $not S$. In classical mathematics we may then conclude $S$.
  ]

  #block(breakable: false)[
    #example("4.5", title: "The largest integer", solution: [
      Suppose there is a largest integer $M$. Then every integer is at most $M$. Since $M+1$ is an integer, this gives $M+1<=M$. But $1>0$ implies $M+1>M$. The two inequalities cannot both hold. Hence there is no largest integer.
    ])[Prove that there is no largest integer.]
  ]

  The contradiction is quite specific. The assumed property of $M$ requires $M+1<=M$, while the order laws give the opposite strict inequality. Neither a surprising answer nor an awkward calculation is enough.

  #block(breakable: false)[
    #activity([4.5])[Prove that there is no smallest positive real number. Explain why the same argument cannot establish that there is no smallest positive integer.]
  ]

  #panel([Keeping track of assumptions])[
    Mark the temporary assumption in your draft. At the end, identify the two incompatible facts and explain how the temporary assumption led to them. Then state the original claim without that assumption.
  ]

  #pagebreak(weak:true)
  #h3[Contradicting a hypothesis]

  To prove an implication by contradiction, assume that the implication fails. This means keeping the hypothesis and adding the negation of the conclusion. If you drop the hypothesis, you may be trying to prove something much stronger.

  #block(breakable: false)[
    #example("4.6", title: "A number and its reciprocal", solution: [
      Suppose $x>1$ and $1/x>=1$. Since $x$ is positive, multiplying the second inequality by $x$ gives $1>=x$. This contradicts $x>1$. Therefore $1/x<1$ whenever $x>1$.
    ])[Let $x$ be real and $x>1$. Prove by contradiction that $1/x<1$.]
  ]

  We used the hypothesis twice. It licensed multiplication without reversing the inequality, and it supplied the fact contradicted at the end. In this example a direct proof is also brief. Divide $1<x$ by the positive number $x$.

  #block(breakable: false)[
    #activity([4.6])[Let $a,b$ be real numbers with $a+b>10$. Prove by contradiction that $a>5$ or $b>5$. Why is it important to negate the whole disjunction?]
  ]

  In the largest-integer argument we contradicted an order law by using a supposed extremal property. Here we arrived at a statement incompatible with a given hypothesis. In both settings the proof excludes every situation in which the proposed claim would fail.

  #pagebreak(weak:true)
  #h2[Classical examples of contradiction]

  A square of side 1 has diagonal length $d$ with $d^2=1^2+1^2=2$ by Pythagoras' theorem. Is there a fraction of two integers that measures the diagonal exactly?

  #unit-square()

  #block(breakable: false)[
    #example("4.7", title: "The irrationality of the square root of two", solution: [
      Suppose $sqrt(2)$ is rational. Write $sqrt(2)=a/b$ with positive integers $a,b$ having no common factor greater than 1. We may choose such a fraction by cancelling all common factors.

    Squaring and multiplying by $b^2$ gives $a^2=2b^2$. Hence $a^2$ is even. By Example 4.3, $a$ is even. Write $a=2k$ for an integer $k$. Substitution gives
    $ 4k^2=2b^2, quad "so" quad b^2=2k^2. $
    Now $b^2$ is even. Example 4.3 gives that $b$ too is even. Thus 2 divides both $a$ and $b$, contradicting our choice of a fraction in lowest terms. Therefore $sqrt(2)$ is irrational.
    ])[Prove that $sqrt(2)$ is irrational.]
  ]

  #block(breakable: false)[
    #activity([4.7])[A proof starts with an arbitrary fraction $a/b$ and ends by showing that $a$ and $b$ are both even. What has it actually shown? Give an example illustrating the gap and state the missing condition.]
  ]

  #pagebreak(weak:true)
  #h3[An impossible difference of squares]

  A puzzle asks for two integers whose squares differ by 2. Trying consecutive squares leaves a gap between 1 and 3 in the list of positive differences. How can we rule out pairs of integers that are far apart?

  #block(breakable: false)[
    #example("4.8", title: "A search that can stop", solution: [
      Suppose such integers exist. Rearranging gives $a^2=b^2+2$. By Section 3, $b^2$ leaves remainder 0 or 1 on division by 4. Adding 2 produces remainder 2 or 3. Thus $a^2$ has remainder 2 or 3, contradicting the same result about integer squares. No such pair exists.
    ])[Prove that there are no integers $a,b$ with $a^2-b^2=2$.]
  ]

  #chart(3,[Remainder of $b^2$],[Remainder of $b^2+2$],[Possible for $a^2$?],
    [0],[2],[No],[1],[3],[No])

  #block(breakable: false)[
    #activity([4.8])[Use the same method to rule out $a^2-b^2=14$. Which feature of 14 matters? Show with an example why the conclusion cannot be extended to every even difference.]
  ]

  This contradiction comes from an established theorem about all integer squares. It rules out negative inputs as well as positive ones. There is no need to set an upper limit on the integers to be searched.

  #pagebreak(weak:true)
  #h3[Euclid's argument for infinitely many primes]

  If a list contains all primes, every integer greater than 1 must have a divisor on the list. To see why, take the smallest divisor greater than 1 of such an integer. If that divisor were composite, one of its proper factors greater than 1 would be a smaller divisor. Hence the smallest divisor greater than 1 is prime.

  #block(breakable: false)[
    #example("4.9", title: "Escaping a finite list", solution: [
      Suppose there are only finitely many primes. List them as $p_1,...,p_k$. The list is non-empty because 2 is prime. Form the integer
    $ N=p_1 p_2 dots p_k+1. $
    Each listed prime divides the product, so division of $N$ by any listed prime leaves remainder 1. None divides $N$.

    But $N>1$, so it has a prime divisor. By the assumption that our list was complete, that divisor must appear on the list. This contradicts the preceding calculation. Hence the primes cannot be listed in a finite list.
    ])[Prove that there are infinitely many prime numbers.]
  ]

  #block(breakable: false)[
    #activity([4.9])[Start with the list $2,3,5,7,11,13$. Form $N$ and check the factorisation $N=59 times 509$. Why does this calculation support the argument even though $N$ is composite?]
  ]

  #panel([What was assumed?])[
    There is nothing contradictory about writing down a finite list of primes. The temporary assumption was that a finite list contains *every* prime. The constructed number forces a prime divisor that the list missed.
  ]

  #pagebreak(weak:true)
  #h3[An impossible triangle]

  A drawing can suggest that a geometric configuration is impossible. To prove impossibility we need a property that every configuration of the proposed kind would have to obey.

  #block(breakable: false)[
    #example("4.10", title: "Two right angles?", solution: [
      Suppose such a triangle exists. Write its interior angles as $alpha,beta,gamma$, with $alpha>=90 degree$ and $beta>=90 degree$. Then $alpha+beta>=180 degree$. Since the third angle is strictly positive,
    $ alpha+beta+gamma>180 degree. $
    This contradicts the Euclidean triangle angle sum. Thus at most one interior angle can be right or obtuse.
    ])[Show that a non-degenerate Euclidean triangle cannot have two angles that are each at least $90 degree$.]
  ]

  #block(breakable: false)[
    #activity([4.10])[Three proposed side lengths are 4 cm, 7 cm and 11 cm. A student argues that the longest side is no greater than the sum of the others. Prove that these lengths cannot form a non-degenerate triangle. What would happen if the endpoints were placed on a line?]
  ]

  Notice where the geometry enters. The first proof uses the angle sum and positivity of all three angles. The second uses the strict triangle inequality. In each, writing down the exact inequality exposes the boundary case a rough picture can hide.

  #pagebreak(weak:true)
  #h2[Selecting between indirect proof techniques]

  Consider the statement “If $a b$ is odd, then $a$ and $b$ are both odd.” Let $P$ denote the hypothesis and $Q$ the conclusion. The two indirect methods begin in different places.

  #chart(3,[Method],[Assume],[Aim],
    [Direct],[$P$],[$Q$],
    [Contrapositive],[$not Q$],[$not P$],
    [Contradiction],[$P and not Q$],[Incompatible facts])

  #block(breakable: false)[
    #example("4.11", title: "The same calculation in two proofs", solution: [
      *Contrapositive.* Suppose at least one factor is even. The product has the form $2k m$ for integers $k,m$, so it is even. This proves the contrapositive.

    *Contradiction.* Suppose the product is odd and at least one factor is even. The same calculation shows that the product is even. No integer is both odd and even. Thus an odd product must have two odd factors.
    ])[For integers $a,b$, prove the statement about an odd product by both indirect methods. Where do the arguments differ?]
  ]

  #block(breakable: false)[
    #activity([4.11])[For integers $a,b$, prove “If $a$ is even then $a b$ is even.” Which proof method would you choose? Explain what an additional assumption of oddness of the product would contribute.]
  ]

  If the negated conclusion already gives you a useful algebraic form, try the contrapositive. If the interaction of several assumptions is the key, a contradiction may make that interaction easier to see.

  #pagebreak(weak:true)
  #h3[Finding a hidden circle in a proof]

  A contradiction is only as reliable as the deductions leading to it. Check especially whether one of the cited facts already depends on the statement being proved.

  #panel([A proposed argument])[
    “Suppose there are only finitely many primes. Then there is a largest prime $p$. But there is always a prime greater than any given prime. This contradicts the choice of $p$.”
  ]

  #block(breakable: false)[
    #example("4.12", title: "What is missing?", solution: [
      The third sentence would rely on the conclusion we are trying to prove. Instead form $p!+1$. It has a prime divisor $q$. If $q<=p$, then $q$ divides $p!$ and therefore cannot divide $p!+1$. Hence $q>p$, contradicting maximality. The factorial supplies an independent reason for a larger prime to exist.
    ])[Why would this argument be circular if the only justification for its third sentence were that there are infinitely many primes? Repair the argument without using that assertion.]
  ]

  #block(breakable: false)[
    #activity([4.12])[A student tries to prove that $sqrt(2)$ is irrational by assuming it rational and writing “Its decimal expansion never ends, so we have a contradiction.” Find two gaps. Give a rational number with a never-ending decimal expansion.]
  ]

  When you read “this is a contradiction”, pause and name the exact pair of incompatible statements. If neither statement has been independently justified, return to the last deduction you can verify.

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 4]

  *Check the direction.* The contrapositive $not Q ==> not P$ is equivalent to $P ==> Q$ in classical logic. The converse $Q ==> P$ needs its own proof. A counterexample to the original implication must satisfy $P$ and fail $Q$.

  *Negate the whole statement.* To deny that every object has a property, assert that some object lacks it. To deny an existence claim, show that every candidate fails. Remember the equality case when negating a strict inequality.

  *Use the contrapositive* when the negated conclusion gives a useful starting point. For integers, the negation of evenness gives the explicit form $2k+1$.

  *Use contradiction* by temporarily assuming the negation of the target. For an implication this means assuming $P$ together with $not Q$. Identify the exact impossibility that follows and state the conclusion after rejecting the temporary assumption.

  *Check the dependencies.* An argument may cite a definition, an accepted fact or a result proved independently. An unsupported restatement of the target cannot justify a contradiction.

  #panel([Three details worth remembering])[
    The proof for $sqrt(2)$ needs a fraction in lowest terms. Euclid's argument needs a prime divisor of the constructed integer. The triangle argument needs a strictly positive third angle. In each proof, removing that detail breaks the final inference.
  ]

  Section 5 considers claims that an object exists, that it is unique, or that two conditions are equivalent. Each claim asks for a different kind of evidence.

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 4]

  Write out the temporary assumptions in each indirect argument. When using a contradiction, identify the incompatible statements.

  #block(breakable: false)[
    #prompt([4.1])[For integers, write the converse, contrapositive and negation of “Every multiple of 12 is divisible by 3.” Decide which statements are true.]
  ]

  #block(breakable: false)[
    #prompt([4.2])[Negate “For every real $x$ there is a positive real $y$ with $y>x$.” Then give a choice of $y$ showing why that negation is false.]
  ]

  #block(breakable: false)[
    #prompt([4.3])[Prove by contrapositive that if $n^2$ is odd then the integer $n$ is odd.]
  ]

  #block(breakable: false)[
    #prompt([4.4])[For integers $a,b$, prove by contraposition that if $a+b$ is odd, then $a$ and $b$ have different parity.]
  ]

  #block(breakable: false)[
    #prompt([4.5])[Prove by contradiction that no smallest rational number greater than 2 exists. Make clear why your proposed smaller number is still rational and greater than 2.]
  ]

  #block(breakable: false)[
    #prompt([4.6])[Let $x,y$ be real numbers with $x+y<0$. Prove by contradiction that at least one of them is negative. Explain why assuming both are positive would leave a gap.]
  ]

  #pagebreak(weak:true)
  #h3(numbered:false)[Classical arguments and proof analysis]

  #block(breakable: false)[
    #prompt([4.7])[Use Example 4.4 to prove that $sqrt(3)$ is irrational. Indicate exactly where you use the example twice.]
  ]

  #block(breakable: false)[
    #prompt([4.8])[A student replaces 2 by 4 in the proof that $sqrt(2)$ is irrational. Identify the invalid implication if the student argues from $4 ∣ a^2$ to $4 ∣ a$. Explain why a contradiction should not be possible here.]
  ]

  #block(breakable: false)[
    #prompt([4.9])[Show that no two integers satisfy $a^2+b^2=4k+3$ for any integer $k$. Use the possible remainders of squares on division by 4.]
  ]

  #block(breakable: false)[
    #prompt([4.10])[Given a positive integer $m>=2$, prove that $m!+1$ has a prime divisor larger than $m$. Does your argument show that $m!+1$ is prime? Test $m=5$.]
  ]

  #block(breakable: false)[
    #prompt([4.11])[Prove that a non-degenerate Euclidean triangle must have an angle at most $60 degree$ and an angle at least $60 degree$. Why may these be equal in measure?]
  ]

  #block(breakable: false)[
    #prompt([4.12])[A student claims that if $a+b$ is rational, then $a$ and $b$ are rational. The proposed proof adds two fractions and obtains a fraction. Identify the implication actually proved. Settle the original claim using Example 4.7.]
  ]

]
