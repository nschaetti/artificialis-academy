#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1

#with-margin-notes(enabled:false)[
  #h1(numbered:false,new-page:false)[Introduction]

  A friend offers you a choice in a dice game. Roll a red die and a blue die together. You win if the total is the number you chose. Would you choose 7 or 8?

  Take a moment to write down the ways of making each total. Here is one player's list.

  #align(center,table(columns:2,align:center,inset:8pt,stroke:0.5pt+rgb("#18654e"),
    [Total of 7],[Total of 8],
    [$1+6 quad 2+5 quad 3+4$],[$2+6 quad 3+5 quad 4+4$]))

  “Three ways each,” says the player. “It makes no difference.” Look closely at the last entry in each column. If you exchange the numbers on the two dice, what changes?

  A red 3 and a blue 4 give a different picture from a red 4 and a blue 3. A red 4 and a blue 4 give the same picture however often you exchange the numbers. That small difference matters when the pairs are equally likely.

  *Combinatorics* gives us ways to count possibilities and study their structure. If you select two players for a team, interchanging their names leaves the team unchanged. If you appoint a captain and a deputy, interchanging their names changes the appointments. Deciding what counts as one possibility comes before any calculation.

  Listing outcomes soon becomes laborious. With two distinguishable dice there are 36 possible pictures. With ten there are more than sixty million. In this unit you will learn how to count such collections without writing out every member.

  *Probability* lets us reason about uncertainty. To compare the chances of two totals we need some assumptions about how the dice behave. *Statistics* starts with observations. If 8 wins more often than 7 in twenty games, how much does that tell us about the dice?

  #panel([A record to keep])[
    Draw two columns headed “red” and “blue”. List every pair giving 7 or 8 and keep this list for Section 1. Later we will compare predictions with observed results and see how Lean can check a claim about a particular outcome. All the activities and exercises can be completed on paper.
  ]
]
