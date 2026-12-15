#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3


  #diagram(image("../../figures/clock-modular.svg", width: 100%, alt: "A clock face with the twelve hours marked. A gold arc runs clockwise from nine to two, with an arrowhead at two and a dot at nine. To the right, the text explains that nine plus five is fourteen, which is twelve plus two, so the dial shows two."), [Clock arithmetic. The dial is division by $12$ keeping the remainder, with $0$ written as $12$; the quotient, which counts complete turns, is discarded.])

  The dial is the case $b = 12$, with one wrinkle of notation: the remainder $0$ is written $12$, so the dial carries $1$ to $12$ rather than $1$ to $0$.

  #example(
    "4.19",
    title: "Hours and weekdays",
    solution: [
      *The clock.* It shows $7$, and we ask what it shows in $100$ hours. Since $100 = 12 times 8 + 4$, the dial has turned eight complete times and advanced four hours, so it will show $11$.

      *The week.* Today is a Wednesday, and we ask the day in $100$ days. Since $100 = 7 times 14 + 2$, it is two days after Wednesday, that is Friday.

      Both questions were answered by the remainder alone, and in both cases the discarded quotient was the larger number. That is the signature of a cyclic question: the size is irrelevant, the position in the cycle is everything.
    ],
  )[
    A twelve-hour clock shows $7$: what does it show $100$ hours later? And if today is Wednesday, what day is it in $100$ days?
  ]

  One classical application deserves its own paragraph, because it shows both the power and the weakness of the method. It is the check of an arithmetic result by *casting out nines*.

  #example(
    "4.20",
    title: "Checking a product with digit sums",
    solution: [
      Claim: $47 times 38 = 1786$. Replace each number by its remainder on division by $9$, computed from the digit sum: $47$ gives $11$, then $2$; $38$ gives $11$, then $2$; $1786$ gives $22$, then $4$. By the multiplication law the remainder of the product must be the remainder of $2 times 2 = 4$. It is, and the claim survives.

      Now the warning. Take instead the wrong answer $1795$, which differs from the right one by $9$. Its digit sum is $22$, so its remainder is $4$ as well. The check passes, and the answer is wrong. Errors of a multiple of $9$ are invisible to this test.

      So the check is a filter: it catches most slips at almost no cost, and it certifies nothing. It is worth using because it is cheap, and worth distrusting because it is partial.
    ],
  )[
    Check $47 times 38 = 1786$ by digit sums. Then find a wrong answer that passes the same check, and say what that shows about the method.
  ]

  #margin-note(title: "Filters and proofs")[
    A test that never rejects a right answer and never accepts a wrong one is a proof. A test that always accepts a right answer and sometimes accepts a wrong one is a filter. The digit-sum check is a filter, and knowing which of the two you are holding is most of the skill.
  ]

  #activity([4.5])[
    + Express each division in the form $a = b q + r$ with $0 <= r < b$: $100$ by $7$; $1000$ by $24$; $4725$ by $9$; $1024$ by $7$.
    + Find the last digit of $7^2023$ and of $4^99$, explaining how the period is found in each case.
    + A twelve-hour clock shows $7$. What does it show $100$ hours later? What would a twenty-four hour clock show?
    + Explain, with the example of a wrong answer that survives it, why a check by digit sums cannot be a proof.
  ]
