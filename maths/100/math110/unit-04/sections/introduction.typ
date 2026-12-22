#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1

#with-margin-notes(enabled:false)[
  #h1(numbered:false,new-page:false)[Introduction]

  A sensor sends a pulse every 10 milliseconds. It therefore sends 100 pulses per second. After a small adjustment the time between pulses falls by 2%. An engineer predicts that the frequency will rise by 2%, to 102 pulses per second.

  Is that prediction accurate enough to calibrate the instrument?

  The new period is 0.0098 seconds. The exact frequency in hertz is $1/0.0098=5000/49$. Its decimal value starts with $102.040816$. A display reporting whole hertz will show 102. A calibration procedure requiring an error below 0.01 Hz will reject the same estimate.

  #panel([One calculation, several approximations])[
    Let $h$ be the fractional decrease in the period. The new frequency divided by the original frequency is $1/(1-h)$. For $h=0.02$ compare these three predictions.
    #align(center,table(columns:3,align:center,stroke:none,inset:5pt,
      fill:(i,j)=>if j==0 {rgb("#E4EFF9")},
      [Approximate factor],[Predicted frequency],[Operations on $h$],
      [$1$],[100 Hz],[None],
      [$1+h$],[102 Hz],[Addition],
      [$1+h+h^2$],[102.04 Hz],[Addition and multiplication]))
    How could we guarantee the accuracy of the last prediction without computing the decimal expansion of $5000/49$?
  ]

  In Unit 3 we found that the error in replacing $e^x$ by $1+x$ behaves like $x^2/2$ near zero. Adding that term improves the local prediction. Here we will investigate why these polynomial corrections work and how much accuracy they buy.

  Polynomials are convenient because we can evaluate them with additions and multiplications and differentiate them term by term. This makes them useful in a sensor controller, in a numerical calculation and in a model that describes a small departure from a known state.

  We will work with *finite polynomials* and measure what they leave out. Whether an infinite sequence of terms represents a function is a separate question, developed in MATH111.

  #v(1fr)
  #text(size:9pt)[Further reading · R. A. Adams and C. Essex, _Calculus: A Complete Course_, 7th edition, Chapter 4.]
]
