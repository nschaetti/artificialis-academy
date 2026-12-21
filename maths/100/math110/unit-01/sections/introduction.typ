#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1

#with-margin-notes(enabled:false)[
  #h1(numbered:false,new-page:false)[Introduction]

  A camera takes a picture of a trolley every second. A ruler fixed to the rail lets you read the position of the front wheel in each picture.

  #align(center,table(columns: 6,align:center,stroke:none,inset:5pt,fill:(x,y)=>if y==0 {rgb("#e4eff9")},
    [Time (s)],[0],[1],[2],[3],[4],
    [Position (m)],[0],[1],[4],[9],[16]))

  Cover the last two columns. In the second leading up to the photograph at two seconds, the trolley travels three metres. Now uncover the next column. In the following second it travels five metres.

  If the trolley carried a speedometer, what would it read at the instant of the middle photograph? You might guess four metres per second. What makes that a plausible answer? Could you be sure from the photographs alone?

  Imagine running the experiment in reverse. The camera now records the speedometer, and the ruler has been removed. How far has the trolley travelled? If its speed stayed constant, you could multiply speed by time. When the speed changes, you could split the journey into short stages and add estimates for the distances travelled on each stage.

  The first question leads to *differentiation*. We start with position and seek a rate. The second leads to *integration*. We start with a rate and seek the accumulated change. In both cases we can improve an estimate by taking a shorter time step. We need a way to describe what happens as that step approaches zero.

  #panel([Working through Unit 1])[
    In Section 1 you will use a model to predict what a faster camera would record. Keep a distinction in your notes between what you observe, what you assume and what you can deduce. Later in this unit you will use limits to make these deductions precise and investigate what it means for a function to be continuous.
  ]

  #v(1fr)
  #text(size:9pt)[Further reading · R. A. Adams and C. Essex, _Calculus: A Complete Course_, 7th edition, Chapter 1, especially §1.1.]
]
