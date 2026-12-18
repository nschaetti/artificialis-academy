#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1

#with-margin-notes(enabled:false)[
  #h1(numbered:false,new-page:false)[Introduction]

  A friend has found a machine for making prime numbers. You enter any non-negative integer $n$ and the machine returns
  $ f(n)=n^2+n+41. $

  Try the first few inputs. A prime is an integer greater than 1 whose only positive divisors are 1 and itself.

  #align(center,table(columns:9,align:center,inset:6pt,stroke:0.5pt+rgb("#18654e"),
    [$n$],[0],[1],[2],[3],[4],[5],[6],[7],
    [$f(n)$],[41],[43],[47],[53],[61],[71],[83],[97]))

  Every output in the table is prime. Your friend has checked all the way up to $n=39$. Every one of those forty outputs is prime too. Before doing more arithmetic, look at the expression $n(n+1)+41$. Can you choose an input that makes both terms divisible by 41?

  Take $n=40$. Leaving the product visible gives
  $ f(40)=40 times 41+41=41(40+1)=41^2. $
  The machine has produced a composite number. One carefully chosen input has settled a question that forty successful trials left open.

  Your friend tries again. “At least the machine always gives an odd number.” How would you respond this time? A longer table would face the same difficulty. We need a reason that applies to every allowed input.

  In Unit 3, observations helped us judge how well a probability model described a game. Here we ask what must follow once we accept certain assumptions. A proof organises the reasons so that another reader can check the conclusion, one step at a time.

  #panel([Working through this unit])[
    Keep a sheet of paper beside you. When you meet a claim, write down what is given and what you need to establish. When you meet a proof, pause before its last line and try to supply the conclusion yourself.

    Later sections show how Lean checks arguments involving alternatives, existence and induction. All activities and exercises in this unit can be completed on paper.
  ]
]
