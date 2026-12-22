#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1

#with-margin-notes(enabled:false)[
  #h1(numbered:false,new-page:false)[Introduction]

  Two cameras record the trolley from Unit 2 as it travels along a straight rail. This time its speedometer is hidden. All we have are two photographs.

  #align(center,table(columns:3,align:center,stroke:none,inset:7pt,
    fill:(i,j)=>if j==0 {rgb("#E4EFF9")},
    [Photograph],[Time (s)],[Position (m)],
    [A],[1],[1],
    [B],[3],[9]))

  The displacement is 8 metres in 2 seconds, giving an average velocity of 4 m/s. Must its instantaneous velocity have been exactly 4 m/s at some time between the photographs?

  If we knew that $s(t)=t^2$, we could differentiate, set $2t=4$ and answer yes at $t=2$. But the photographs alone do not establish that formula. A trolley travelling at a constant 4 m/s along $s(t)=4t-3$ would give the same two readings.

  Imagine a second trolley following this constant-velocity journey beside the first. The two start together and finish together. Suppose the first falls behind. At the instant when it is furthest behind, what can you say about the two velocities?

  #panel([A question to carry through Section 1])[
    Sketch two journeys with the recorded endpoints. Draw one with a smooth bend and one with a sharp corner. On each sketch, try to place a tangent parallel to the line joining the two readings. Which feature of the journey makes the difference?
  ]

  In Unit 2 we learned to calculate a rate at a point. Here we will use information about rates throughout an interval to draw conclusions about the whole journey. We will also work backwards, using two function values to deduce the existence of a particular rate somewhere in between.

  Later in this unit we will use these ideas to investigate the shape of graphs, choose optimal designs, relate changing quantities and approximate roots of equations.

  #v(1fr)
  #text(size:9pt)[Further reading · R. A. Adams and C. Essex, _Calculus: A Complete Course_, 7th edition, Chapter 4.]
]
