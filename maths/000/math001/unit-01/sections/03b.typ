#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled: true)[

  #h2[Inverse operations]

  Multiplication and division undo each other, exactly as addition and subtraction did, and the proof is again one line because the second statement is the definition read backwards.

  For natural numbers $a$ and $b$ with $b >= 1$,

  $ (a times b) div b = a , $

  and, whenever $a div b$ is defined,

  $ (a div b) times b = a . $

  The first says that dividing a product by one of its factors recovers the other. The second says that $a div b$ is a number which, multiplied by $b$, gives $a$ — which is precisely how it was defined.

  #margin-note(title: "Checking is the definition")[
    You were told to check a division by multiplying. The reason is not habit: the quotient was introduced as the number that multiplies back, so multiplying back is a restatement of what was claimed.
  ]

  The inverse relation is what gives licence to solve the puzzles written with a blank, and the blank's position decides the operation.

  - $7 times square = 56$: seven was multiplied, so divide by seven, giving $square = 8$.
  - $square times 9 = 63$: nine was multiplied, so divide by nine, giving $square = 7$.
  - $72 div square = 8$: the blank is the divisor, so ask instead how many eights make seventy-two, giving $square = 9$.

  The first two are the same move; the third is not, because the unknown is in the divisor and the defining equation must be read in the other direction.

  #example(
    33,
    title: "Catching an error by inverting",
    solution: [
      *First claim.* Multiply back: $47 times 38 = 1786$. The claim stands.

      *Second claim.* Multiply back: $64 times 24 = 1536$, which is not $1573$. So the division cannot be exact. Read the missing amount as a remainder: $1573 - 1536 = 37$, which exceeds $24$, so one more group of $24$ was available, leaving $13$. Correctly,

      $ 1573 = 24 times 65 + 13 . $

      As with subtraction, the check does not locate the mistake. It establishes only that one exists — which is usually enough to stop and think.
    ],
  )[
    A learner writes $1786 div 38 = 47$. Another writes $1573 div 24 = 64$ exactly. Test both claims without performing either division.
  ]

  With a remainder the inverse relation survives in a modified form, and this is the identity that should be used for every check of the written method:

  $ a = b times q + r, quad r < b . $

  Both conditions matter. A quotient with the wrong remainder satisfies the first and fails the second; the pair of conditions together pins down the answer uniquely, by the uniqueness proved in 3.3.

  We now come to the question that Section 2 left open in a different form: what fails, and how badly?

  *Division by zero.* The expression $a div 0$ has no value, and the argument does not depend on which $a$ is chosen.

  #example(
    34,
    title: "Why nothing can be divided by zero",
    solution: [
      Suppose $a div 0$ were some natural number $c$. By the definition of division, $0 times c = a$. But $0 times c = 0$ for every $c$, as proved in 3.2. Hence $a = 0$.

      So if $a$ is not zero, no candidate exists at all: the equation asks for something impossible. And if $a = 0$, the equation $0 times c = 0$ is satisfied by *every* $c$, so there is no single quotient to return.

      The operation fails in both directions: for non-zero dividends it has too few answers, for zero it has too many.
    ],
  )[
    Show that $a div 0$ has no value, whatever natural number $a$ is chosen.
  ]

  #margin-note(title: "Not a shortage of numbers")[
    $5 - 12$ has no answer in the natural numbers, but it has one in the integers, and Section 5 supplies them. $1 div 0$ has no answer in any number system obeying the usual laws: the obstruction is $0 times c = 0$, a theorem, not a gap in the supply of numbers.
  ]

  To see that last claim properly, try to legislate. One might decree a number $c$ with $0 times c = 1$. But $0 times c = 0$ was derived from the distributive law and the definition of zero, and those are not negotiable in any system containing the natural numbers. So $0 = 1$, which is false. Any system in which $1 div 0$ exists must abandon distributivity or abandon the distinction between the numbers — and a system that does either is no longer arithmetic.

  #example(
    35,
    title: "The classic false proof",
    solution: [
      The argument runs: since $9 times 0 = 0$ and $12 times 0 = 0$, we have $9 times 0 = 12 times 0$; cancelling the common factor $0$ gives $9 = 12$.

      The cancelling step is illegal. Cancelling a factor means dividing both sides by it, and dividing by zero is exactly what has no value — as 3.4 has just established.

      Every false proof of this family — of which $1 = 2$ is the most famous — hides the same division by zero. The conclusion is absurd only because the step is.
    ],
  )[
    Here is an argument: $9 times 0 = 0$ and $12 times 0 = 0$, so $9 times 0 = 12 times 0$; cancelling the zero gives $9 = 12$. Identify the illegal step and justify its illegality.
  ]

  #activity([3D])[
    (a) Find the missing numbers: $6 times square = 48$, $square times 7 = 49$, $96 div square = 12$.
    (b) Check $4218 div 42 = 100$ with remainder $18$ without dividing again, and state both conditions that make the check valid.
    (c) Explain why $0 div 5 = 0$ is legitimate while $0 div 0$ has no quotient at all.
  ]

  #h2[Written methods]

  Everything so far has been meaning. Multiplication by single digits is fast because we memorise a finite table: at most eighty-one products of digits, and the rest of arithmetic is built on them. But multiplying two numbers of several digits, or dividing one by another, needs a method — and every method in this subsection is the distributive law applied to the expanded form of Section 1.

  The first thing to notice is what multiplying by ten does. If $a$ is written in expanded form, then

  $ a times 10 = (dots.c + d_1 times 10 + d_0) times 10 = dots.c + d_1 times 100 + d_0 times 10 , $

  so every digit moves one place to the left and a zero appears on the right. The zero is not a rule about appending symbols; it is a consequence of what the places mean.

  Now compute $47 times 38$. Since $38 = 30 + 8$,

  $ 47 times 38 = 47 times 30 + 47 times 8 , $

  and each piece is handled separately.

  $ 47 times 8 = (40 + 7) times 8 = 320 + 56 = 376 , $
  $ 47 times 30 = (40 + 7) times 30 = 1200 + 210 = 1410 . $

  Adding the two partial results,

  $ 47 times 38 = 376 + 1410 = 1786 . $

  The column layout performs exactly these steps, writing the second partial product one place to the left — which is to say, multiplying it by ten — instead of writing the zero. Inside each row, a small carry may be needed when a product of digits reaches ten, and that carry is the same exchange as in Section 2: ten units of one place are one unit of the next.

  The same product can be organised in four pieces instead of two, by expanding both factors:

  $ 47 times 38 = (40 + 7) times (30 + 8) = 1200 + 320 + 210 + 56 = 1786 . $

  This is the *partial products* method, and the four numbers are the areas of the four rectangles into which the $47$ by $38$ rectangle is cut.

  #diagram(image("../figures/multiplication-methods.svg", width: 100%, alt: "On the left, the column layout of 47 times 38: 376 from multiplying by 8, 1410 from multiplying by 30, summing to 1786. On the right, a rectangle of sides 40 plus 7 and 30 plus 8 cut into four cells holding 1200, 320, 210 and 56, whose sum is also 1786."), [Two organisations of one computation. The column method forms $47 times 8$ and $47 times 30$; the area method forms the four products of the place-values. The column rows are sums of area cells: $320 + 56 = 376$ and $1200 + 210 = 1410$.])

  The two layouts differ in bookkeeping, not in mathematics. Each of them computes the four products of digits with their place values, and each of them adds them; the column method adds them in two groups of two, the area method adds all four at once. Neither is more correct, and a learner who can move between them has understood the algorithm rather than memorised its shape.

  #example(
    36,
    title: "A product checked by estimation",
    solution: [
      By the column method, $368 times 7 = 2576$ and $368 times 40 = 14 720$, so

      $ 368 times 47 = 2576 + 14 720 = 17 296 . $

      The guard is a rough product: $368$ is about $370$, and $47$ is about $50$, so the answer should be near $370 times 50 = 18 500$. The computed $17 296$ is of that size, and even the number of digits agrees.

      A result of $4296$ or $172 960$ would have been caught before any digit was re-examined. Estimation does not confirm an answer; it refuses the implausible ones.
    ],
  )[
    Compute $368 times 47$ by the column method, and guard the result against error without recomputing it.
  ]

  Division needs more care, because it must recover the digits of the quotient one at a time. The algorithm is repeated subtraction organised by place value, and it is best seen performed.

  #example(
    37,
    title: "$1573 div 24$ by long division",
    solution: [
      Set out the divisor, the dividend and the bracket. Two digits of the dividend, $15$, are smaller than $24$, so take three: $157$.

      *First step.* How many times does $24$ fit into $157$? Six, since $6 times 24 = 144$ and $7 times 24 = 168$. Write $6$ above the $7$ — the digit of the dividend just used — subtract $144$ from $157$, and $13$ remains.

      *Second step.* Bring down the next digit, $3$, giving $133$. How many times does $24$ fit into $133$? Five, since $5 times 24 = 120$ and $6 times 24 = 144$. Write $5$ above the $3$, subtract $120$, and $13$ remains.

      There are no more digits to bring down, so the quotient is $65$ and the remainder is $13$. Check: $65 times 24 + 13 = 1560 + 13 = 1573$, and $13 < 24$.
    ],
  )[
    Perform $1573 div 24$ by long division, stating the quotient and the remainder, then verify both conditions of the division theorem.
  ]

  #diagram(image("../figures/long-division.svg", width: 100%, alt: "The long division of 1573 by 24. The quotient 65 is written above the bracket. Below the dividend, 144 is subtracted leaving 13, the digit 3 is brought down to make 133, 120 is subtracted, and the final remainder 13 is shown."), [The same division in the standard layout. Each subtraction is a multiple of the divisor, and each quotient digit is placed above the last digit of the dividend it used.])

  A zero in the quotient is the commonest place to go wrong, precisely because it writes nothing.

  #example(
    38,
    title: "Two zeros that must be written",
    solution: [
      The first two digits, $42$, are exactly one divisor: write $1$, subtract $42$, and nothing remains. Bring down $1$: one is smaller than $42$, so the next quotient digit is $0$. Bring down $8$: eighteen is smaller than $42$, so the next digit is also $0$.

      The quotient is therefore $100$ with remainder $18$. Check: $42 times 100 + 18 = 4218$.

      Omitting the zeros would give the answer $1$, which fails the check at once: $42 times 1 + 18 = 60$, not $4218$. The zeros are digits of the quotient, and the place they occupy is what makes the answer the right size.
    ],
  )[
    Divide $4218$ by $42$. Explain why two quotient digits are zero, and what would go wrong if they were omitted.
  ]

  The method has an exact justification, and it is worth stating because it explains both why the algorithm works and why it stops. Write the dividend with digits $d_n dots.c d_0$.

  Suppose that after processing the first $j$ digits we hold a partial quotient $Q$ and a remainder $r$, with

  $ P = b times Q + r, quad 0 <= r < b , $

  where $P$ is the number formed by those first $j$ digits. Processing the next digit $d$ replaces $P$ by $10 P + d$, and

  $ 10 P + d = 10(b Q + r) + d = b (10 Q) + (10 r + d) . $

  Now choose the largest digit $e$ with $b e <= 10 r + d$. Such an $e$ exists, since $e = 0$ works, and it is at most $9$, since $r <= b - 1$ gives $10 r + d <= 10 b - 1 < 10 b$, so no $e >= 10$ can qualify. Then

  $ 10 P + d = b (10 Q + e) + (10 r + d - b e) , $

  and the new remainder $10 r + d - b e$ lies between $0$ and $b - 1$ by the choice of $e$. The invariant is preserved.

  Two consequences follow. The algorithm is *correct*, because the invariant is preserved at every step and at the end $P = a$ with $0 <= r < b$, which is the statement of the division theorem. And it *terminates*, because each step consumes exactly one digit of the dividend and there are finitely many digits. No step of this algorithm requires a decision that might fail: the digit $e$ always exists, and it is always unique.

  #example(
    39,
    title: "An error the remainder catches",
    solution: [
      The check destroys the claim immediately: $232 times 37 = 8584$, leaving $8624 - 8584 = 40$. But a remainder of $40$ is impossible when the divisor is $37$: it is larger than the divisor, which means another complete group was available and was not taken.

      So the quotient was too small. Taking one further group of $37$ reduces the remainder to $3$:

      $ 8624 = 37 times 233 + 3 , quad "and" quad 3 < 37 . $

      The remainder, not the product, found the error. That is what the inequality $r < b$ is for.
    ],
  )[
    A learner computes $8624 div 37 = 232$ exactly. Test the claim and, if it fails, find the correct quotient and remainder.
  ]

  The final safeguard is estimation, and it works for division as it did for subtraction. Since $1573$ is near $1600$ and $24$ is near $25$, the quotient should be near $1600 div 25 = 64$; the computed $65$ is where it should be. An answer of $6$ or $650$ would be rejected on sight.

  #activity([3E])[
    (a) Compute $63 times 47$ in columns and again by the area breakdown, and check that the two agree.
    (b) Perform $1573 div 24$ by long division, state the quotient and the remainder, and check both conditions.
    (c) Explain why the long division algorithm cannot continue forever, and what it is about the dividend that guarantees this.
  ]

  #h2(numbered: false)[End-of-section exercises]

  #prompt([3.1])[
    (a) A car park has twelve rows of fifteen spaces. Write the total as a product, say which factor counts the rows, and compute it. Then explain why fifteen rows of twelve would give the same number.
    (b) A photograph $15$ cm wide is enlarged so that every length is multiplied by $3$. Give the new width, and say what happens to the area.
    (c) List all factor pairs of $48$ and say how many factors it has. Then explain why $1$ is a factor of every number while $0$ is a factor of none.
  ]
  #prompt([3.2])[
    (a) Compute $8 times 23 times 125$ by regrouping, naming each law you use.
    (b) Using a block of cubes, explain why $(2 times 3) times 4 = 2 times (3 times 4)$, and state what the general argument requires.
    (c) A learner writes $5 times (30 + 4) = 5 times 30 + 4 = 154$. Explain the error, give the correct value, and say by how much the wrong answer differs.
  ]
  #prompt([3.3])[
    (a) Ninety-six eggs are packed in boxes of twelve. Name the dividend, the divisor and the quotient, and state the equation that confirms the packing.
    (b) Two hundred and fifty pupils travel in coaches holding fifty-two each. How many coaches are needed, and why is the remainder not the answer to this question?
    (c) Explain why $0 div 7 = 0$ but $7 div 0$ has no answer, referring to the definition of division in each case.
  ]
  #prompt([3.4])[
    (a) Find the missing numbers: $8 times square = 72$, $square times 6 = 54$, $84 div square = 7$.
    (b) Check $1786 div 38 = 47$ and $1573 div 24 = 65$ with remainder $13$, stating the conditions that make each check conclusive.
    (c) A learner argues that since $9 times 0 = 12 times 0$, it follows that $9 = 12$. Identify the illegal step and state precisely which earlier result rules it out.
  ]
  #prompt([3.5])[
    (a) Compute $368 times 47$ in columns, and list the six products of the area breakdown. Explain in one sentence why the column method needs only two rows.
    (b) Compute $4218 div 42$ by long division, explaining why two zeros appear in the quotient.
    (c) Compute $8624 div 37$, state the remainder, and check. Then explain what the check would have revealed if the remainder had come out as $40$.
  ]

  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    Multiplication counts equal groups, and its laws — commutativity, associativity, identity, annihilation by zero and distributivity — are proved from the rectangle rather than assumed. Division asks how many copies of one number make another; it is exact only when such a copy count exists, and otherwise leaves a remainder smaller than the divisor. The two operations are inverse, which makes each a check on the other; and division by zero is not forbidden but impossible.
  ]

  - Multiplication is legitimate only for groups of equal size; with unequal groups the correct tool is still addition.
  - $a times b$ counts the objects of a rectangle of $a$ rows and $b$ columns, and the rectangle is the proof of commutativity.
  - Associativity is a different slicing of a block of cubes; identity and zero are the cases of one slice and none.
  - Distributivity is the only law joining multiplication to addition, and it is what every written method applies.
  - The law for differences, $a times (b - c) = a times b - a times c$, is derived, not assumed.
  - Division is defined as the missing factor: $a div b$ is the $c$ with $b times c = a$, and it need not exist.
  - Where it does not exist, the division theorem supplies the unique pair with $a = b times q + r$ and $r < b$.
  - Each operation checks the other; for division with a remainder, the check needs both the product equation and the inequality $r < b$.
  - $a div 0$ has no value in any system obeying the usual laws, because $0 times c = 0$ is a theorem and not a gap.

  #h3(numbered: false, outlined: false)[A last check without computing]

  What is the remainder when $39 999$ is divided by $5$?

  Do not divide. Note that $40 000 = 5 times 8000$, so four hundred less than forty thousand is a multiple of five, and $39 999$ is one below that: subtracting one from a multiple of five leaves a remainder of four. Formally, $39 999 = 5 times 7999 + 4$, with $4 < 5$.

  The reasoning used nothing but the meaning of the remainder, and it would work for any number of the form $10^k - 1$ divided by $5$: the remainder is always four. Arguments of this kind are worth more than the arithmetic they replace, because they say *why* the digit appears rather than merely producing it.

  Section 5 will repair the gap that subtraction left by inventing numbers to the left of zero. The gap in division is of another kind. Nothing will repair $1 div 0$, because its obstruction is a proof rather than a shortage, and the proof — $0 times c = 0$ — came from the distributive law you used in this section. What arithmetic cannot have, it can at least explain.

]
