#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "sticks.typ": sticks, row, diagrams, bend, square

#with-margin-notes(enabled:false)[
  #h1(numbered:false,new-page:false)[Introduction]

  You have twelve matches. Lay them along the lines of a square grid, one match per unit edge. Can you make four small squares, each one match wide, using every match? Matches may form a common side, but they may not overlap. Try a sketch before reading on.

  A student starts with one square and adds another at the end of the row. Each new square borrows a side from its neighbour. Count the matches in the three drawings.

  #diagrams((sticks(row(1)),[4 matches]),(sticks(row(2)),[7 matches]),(sticks(row(3)),[10 matches]))

  The student stops. “Four, seven, ten. The next one takes thirteen. We are one short.” The calculation is correct. What assumption has slipped into the argument?

  #diagrams((sticks(bend,shared:true),[A turn]),(sticks(square,shared:true),[A compact arrangement]))

  In the first drawing the row turns a corner, but there are still only three shared sides. In the second there are four. Four separate squares would require sixteen matches. Each shared side saves one match, so the second drawing uses exactly twelve. Count the four small squares. The larger square around them has side length two and does not enter our count.

  A calculation that seemed to rule out a solution has led us to one. It also suggests a new question. Could we make four small squares with only eleven matches? Finding a drawing settles what is possible. Failing to find one leaves us wondering whether we have tried enough arrangements.

  In Unit 1 you learnt to express claims precisely. Here you will learn how to investigate them. We will change assumptions, look for patterns, propose explanations and check what follows. Later in this unit you will see Lean check a short chain of deductions.

  #panel([Working through this unit])[
    Keep your first sketches, including the unsuccessful ones. Beside each sketch, write what you tried and what it tells you. When you change your mind, mark the assumption or example that changed it. All activities and exercises can be done on paper.
  ]
]
