#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1

#with-margin-notes(enabled:false)[
  #h1(numbered:false,new-page:false)[Introduction]

  A laboratory pump can run two programmes. In the first, the flow starts at its maximum and tails off. In the second, it rises from zero and then subsides. With time $t$ measured in minutes, the numerical flow rates in litres per minute are
  $ r(t)=e^(-t^2) quad "and" quad s(t)=2t e^(-t^2), quad t>=0. $

  #grid(columns:(1fr,1fr),gutter:12pt,image("section01/figures/pulse.svg",width:100%),image("section01/figures/weighted.svg",width:100%))

  The technician needs the volume delivered in the first minute. Which programme would you choose if you wanted the easier calculation? Make a prediction before reading on.

  The extra factor in the second formula is a useful clue. Differentiating the exponent $-t^2$ gives $-2t$. The chain rule therefore supplies exactly the factor needed, apart from a sign. The shorter expression on the left presents the harder integration problem.

  In Unit 1 you learnt to define an integral, interpret it and evaluate it when a primitive is available. Here we shall spend more time on the decision that comes before the calculation. How do you find a promising first step when the exercise gives you no hint?

  #panel([Keep a record of your decisions])[
    For each new integral, write one line explaining your choice of method. After calculating, check the derivative or compare the result with an estimate. If a method stalls, identify the term that still needs attention.
  ]

  We begin with familiar derivatives, algebra and substitution. Later sections develop integration by parts, rational and trigonometric methods, improper integrals and numerical approximation. We shall return to the two pump programmes at the end of Section 1.
]
