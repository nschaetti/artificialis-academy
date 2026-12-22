#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1

#with-margin-notes(enabled:false)[
  #h1(numbered:false,new-page:false)[Introduction]

  A trolley passes a camera two seconds after leaving the origin. At that instant its front wheel is at the four-metre mark. A second camera, farther along the rail, records the wheel at the nine-metre mark one second later.

  What should the first photograph show on the trolley's speedometer?

  The displacement is five metres in one second. That gives an average velocity of five metres per second. To see why the speedometer might show something else, return to the model from Unit 1. The position in metres at time $t$ seconds is $s(t)=t^2$ for $0<=t<=4$.

  #align(center,table(columns:4,align:center,stroke:none,inset:6pt,
    fill:(x,y)=>if y==0 {rgb("#E4EFF9")},
    [Time interval (s)],[Displacement (m)],[Duration (s)],[Average velocity (m/s)],
    [$[1,2]$],[3],[1],[3],
    [$[1.9,2]$],[0.39],[0.1],[3.9],
    [$[2,2.1]$],[0.41],[0.1],[4.1],
    [$[2,3]$],[5],[1],[5]))

  In Unit 1 we found that the two sets of estimates approach 4 m/s as the time intervals shrink towards the instant $t=2$. The model predicts a reading of 4 m/s. The two photographs alone would have left that reading uncertain.

  Now imagine a speedometer that has to work throughout the journey. It needs an answer at every instant. If we repeat the limiting calculation at each interior time, the collection of answers defines a new function. The position function takes a time and returns a position. Its *derivative* takes a time and returns an instantaneous velocity.

  #panel([Working through this unit])[
    Start with a sketch. Mark the input that stays fixed and the one that moves. Before calculating, predict the sign of the slope. After calculating, ask what the answer measures and give its units. In Section 1 you will find derivatives at individual points. Section 2 will turn these calculations into rules for whole functions.
  ]

  #v(1fr)
  #text(size:9pt)[Further reading · R. A. Adams and C. Essex, _Calculus: A Complete Course_, 7th edition, Chapter 2.]
]
