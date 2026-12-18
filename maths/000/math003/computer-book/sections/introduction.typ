#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled:false)[
#h1(numbered:false,new-page:false)[Introduction]
Imagine that you have written “4 is even and greater than 3”. A reader asks for your reasons. You explain that dividing 4 by 2 leaves no remainder, and that 4 comes after 3. Now imagine a reader who insists on checking every single step, including what you meant by “and”.

That is the role Lean will play in this book. You will learn to write a precise claim, offer evidence and use the feedback to locate a missing step. You can begin without having written a computer program.

#panel([Two things to keep open])[
  Keep this book beside the folder `MATH003-Lean`. The file `Examples.lean` contains the numbered examples in reading order. Each session has a working area in `Practice`. The corresponding files in `Answers` contain complete solutions. For Session 1, use `Practice/Session01.lean`. In the repository, the same project is the folder `computer-book/lean`.

  Start with the mathematics. Predict what Lean should ask you for. Then type the code, move the cursor through it and compare the display with your prediction.
]

Sessions 1 and 2 introduce the editor and the language. Sessions 3 to 8 revisit the six proofs in the course units. Each time, we will slow down at a different point in the argument. Session 9 asks you to put the pieces together.

#h2(numbered:false,outlined:false)[How to use the exercises]

Select an exercise number to visit its solution at the back. Select the solution number to come back. Try the task before following the link. In particular, a useful first attempt can be one line that changes the goal in the way you predicted.

Some experiments deliberately break a working proof. Make the change in a practice file, read the message and undo the change. The numbered listings themselves are complete.
]
