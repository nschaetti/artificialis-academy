#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let worked(n,title,question,answer) = block(breakable:false)[
  #example("4."+str(n),title:title,solution:answer)[#question]
]
#let task(n,body) = block(breakable:false)[#activity("4."+str(n))[#body]]
#h1[Gaussian elimination]
A workshop has recorded the materials used during a shift. The order sheet is missing. Can we reconstruct it from the totals? Section 3 gave us a way to check a proposed order. We now need a systematic way to find every order that passes the check.

#h2[Augmented arrays]
Start with the printer. If the two prices are unknown, the receipts give
$ mat(1,10;1,30) vec(f,p)=vec(4.70,11.70). $
Keep the unknowns in the order $f,p$. We can store everything else in one rectangular array by attaching the right-hand side to the coefficient matrix.
$ mat(1,10,4.70;1,30,11.70,augment:#2) $
The vertical line separates the coefficients from the observed values. This is the *augmented matrix*, denoted by $[A mid b]$ for the system $A x=b$. Read each row as one equation. The last column is never an extra price to be found.

#worked(1,"A missing term",[
  Write $x+2z=7$ and $3y-x=4$ as an augmented matrix in the order $x,y,z$.
],[
  Supply a zero for each absent variable. Put the terms of the second equation into the agreed order.
  $ cases(x+0y+2z=7,-x+3y+0z=4)
    quad arrow.r.double quad mat(1,0,2,7;-1,3,0,4,augment:#3). $
  The coefficient matrix is $2 times 3$. The augmented matrix is $2 times 4$. There are still just three unknowns.
])
#task(1)[Write $2z-y=5$ and $x=3z+1$ in the order $x,y,z$. Give the size of the augmented matrix. Read the second row back as an equation.]

#pagebreak()
For the missing order, suppose three kinds of assembly use the following resources. Each column describes one assembly. The last column records the totals used over the entire shift.

#align(center,table(
  columns:(32mm,16mm,16mm,16mm,22mm),align:center+horizon,
  stroke:0.5pt+white,inset:5pt,
  fill:(x,y)=>if y==0 {rgb("#225B94")} else if x==4 {rgb("#F9E3C5")} else {rgb("#EAF2FA")},
  ..([Resource],[Type X],[Type Y],[Type Z],[Total]).map(t=>text(fill:white,size:9pt,weight:"bold",t)),
  [Frames],[1],[1],[1],[6],
  [Clips],[2],[3],[1],[11],
  [Bolts],[1],[3],[2],[13],
))
Let $x,y,z$ count the assemblies of types X, Y and Z. Assume all recorded parts went into finished assemblies. A solution to the equations is physically useful here only if the counts are nonnegative integers.

#worked(2,"From stock records to equations",[
  Write the system and its augmented matrix. Test the order $(2,1,3)$.
],[
  Each row counts one resource by adding the contributions of the three assembly types.
  $ cases(x+y+z=6,2x+3y+z=11,x+3y+2z=13)
    quad mat(1,1,1,6;2,3,1,11;1,3,2,13,augment:#3). $
  The proposed order uses $2+1+3=6$ frames, $4+3+3=10$ clips and $2+3+6=11$ bolts. It passes the first check but fails the other two.
])
#task(2)[Could all six assemblies have been of the same type? Check each possibility using the clip total alone. Does this prove that a mixed order exists?]

Guessing can be expensive even for modest orders. Instead we will change the equations until the last one tells us a single unknown. There is one condition on every change. It must preserve *exactly* the same set of solutions.

#pagebreak()
#h2[Three reversible moves]
Call the rows $R_1,R_2,dots.c$. The arrow $arrow.l$ means “replace the row on the left by the expression on the right”. Compute the new row from the old entries, including the number after the vertical line.

*Interchange.* We may swap two rows, written $R_1 arrow.l.r R_2$. This merely changes the order in which we ask the questions. Swapping the same two rows again restores the original order.

*Scaling.* We may multiply an entire row by a nonzero number $c$, written $R_i arrow.l c R_i$. The inverse move multiplies the new row by $1/c$. Multiplying by zero would erase the entire equation.

#worked(3,"Preparing a first coefficient",[
  The first equation has no $x$ term. Use a swap and a scaling to obtain a first row starting with 1.
  $ mat(0,2,8;3,6,15,augment:#2) $
],[
  Swap $R_1$ and $R_2$, then divide the new first row by 3.
  $ mat(3,6,15;0,2,8,augment:#2)
    quad arrow.r quad mat(1,2,5;0,2,8,augment:#2). $
  The first equation is now $x+2y=5$. To go back, multiply the first row by 3 and then swap. Undoing the steps in the opposite order matters.
])
#task(3)[Start with $2y=6$ and $-2x+4y=10$. Swap the equations and scale each row to make its first nonzero entry 1. Solve and check in the original equations.]

A swap of *columns* would do something different. It would change which coefficient belongs to which variable unless we also moved the labels. In this section we keep the variables in their original order.

#pagebreak()
*Row replacement.* Add a multiple of one row to a different row.
$ R_i arrow.l R_i + c R_j, quad i != j. $
The source row $R_j$ remains available. Undo the move by subtracting $c R_j$ from the new $R_i$. This is the reason for keeping the source row.

#worked(4,"Eliminating the setup charge",[
  Apply $R_2 arrow.l R_2-R_1$ to the two receipts.
],[
  Subtract corresponding entries, including the prices.
  $ mat(1,10,4.70;1,30,11.70,augment:#2)
    quad arrow.r quad mat(1,10,4.70;0,20,7.00,augment:#2). $
  The second row says $20p=7.00$. Hence $p=0.35$ and $f=4.70-10(0.35)=1.20$. Adding the retained first row to the new second row restores the higher bill.
])
#task(4)[For $x-2y=1$ and $3x+y=10$, eliminate $x$ from the second equation using a single row replacement. Write the reverse operation. Check your answer by solving.]

#pagebreak()
*How to test a proposed shortcut*

Why does reversibility settle the question of solutions? Any input satisfying the old equations also satisfies their sums and scalar multiples. That proves one direction. Since the reverse move is itself permitted, every input satisfying the new equations also satisfies the old ones. We call the two systems *equivalent*.

#worked(5,"A move that loses information",[
  A student replaces both equations $x+y=5$ and $x-y=1$ by two copies of their sum. Exhibit a new solution that was previously impossible.
],[
  The two new equations both say $2x=6$. Now $(3,0)$ works, although $3+0 != 5$. The original equations forced $y=2$. Neither copy of the sum tells us how to recover the missing difference.
])
#task(5)[A student halves $2x+4y=10$ to get $x+2y=10$. Find a pair satisfying the original equation that fails the new one. Give the correct scaled row.]

*Reading a sequence of instructions*

A row label refers to the row as it stands at that step. Consider these instructions, applied from left to right.
$ R_2 arrow.l R_2-R_1, quad R_1 arrow.l R_1+R_2. $
Start with the equations from Example 4.5. After the first move, row 2 says $-2y=-4$. Adding that *new* row to row 1 gives $x-y=1$.
$ mat(1,1,5;1,-1,1,augment:#2)
  quad arrow.r quad mat(1,1,5;0,-2,-4,augment:#2)
  quad arrow.r quad mat(1,-1,1;0,-2,-4,augment:#2). $
The last system still gives $y=2$ and $x=3$. To check the calculation, subtract the final row 2 from row 1. This recovers the middle array. Now add the recovered row 1 to row 2 to return to the starting array. When a step seems doubtful, undo it before going further.

#pagebreak()
#h2[Echelon and reduced forms]
Return to the missing order. Our aim is to remove $x$ from every row below the first. The first nonzero entry of a nonzero row is its *leading entry*. We will use the 1 in the top left as our first *pivot*, the entry used to clear the other entries below it in its column.

#worked(6,"Clearing the first column",[
  Eliminate the two entries beneath the first pivot. Predict the multiples needed before subtracting.
],[
  Start from the resource totals.
  $ mat(1,1,1,6;2,3,1,11;1,3,2,13,augment:#3). $
  For the second row use $R_2 arrow.l R_2-2R_1$. This gives $(2-2,3-2,1-2,11-12)=(0,1,-1,-1)$. For the third use $R_3 arrow.l R_3-R_1$. The first row stays fixed throughout.
  $ mat(1,1,1,6;0,1,-1,-1;0,2,1,7,augment:#3). $
  The lower two equations now involve only $y$ and $z$.
])
#task(6)[Without looking back at the original matrix, recover its third row by reversing the second move. Why can we do the two forward replacements in either order here?]

The next pivot is the 1 in row 2, column 2. Subtract twice row 2 from row 3. Pay particular attention to the two negative signs.
$ 1-2(-1)=3, quad 7-2(-1)=9. $
The resulting array has a staircase of leading entries.
$ mat(1,1,1,6;0,1,-1,-1;0,0,3,9,augment:#3). $
At each step we worked on a smaller group of rows and columns. The zeros already created stay zero because the row we subtract has zeros in those earlier positions.

#pagebreak()
A matrix is in *row echelon form* when all zero rows come last, each leading entry lies strictly to the right of the one above it, and the entries below each leading entry are zero. A pivot need not yet be 1. The 3 in our last row is a valid pivot.

#worked(7,"Back substitution",[
  Read the staircase from the bottom upwards. Solve for the order and check all three original totals.
],[
  The final row gives $3z=9$, so $z=3$. The middle row gives $y-z=-1$, hence $y=2$. From the first row, $x=6-2-3=1$.
  $ mat(1,1,1;2,3,1;1,3,2) vec(1,2,3)
     =vec(1+2+3,2+6+3,1+6+6)=vec(6,11,13). $
  Each step forced exactly one value. The order is unique, and all three counts are nonnegative integers.
])
#task(7)[Suppose the recorded bolt total had been 16 instead of 13. Keep the frame and clip totals unchanged. Reuse the same row operations. Find the real solution and decide whether it describes a possible order.]

This process of clearing entries below successive pivots is *Gaussian elimination*. For a system with a unique solution, back substitution is often the simplest way to finish. Here is a procedure that also handles missing pivots.

+ Start in the first column and the first available row.
+ Look for a nonzero entry in this column at or below that row. If none exists, move one column right without using up a row.
+ Swap a suitable row into place if necessary. With pivot $p$ and an entry $a$ below it, subtract $a/p$ times the pivot row from the row containing $a$.
+ Once everything below the pivot is zero, move one row down and one column right. Repeat while rows and columns remain.

If a leading entry occurs beyond the vertical line, we have found an equation of the form $0=c$ with $c != 0$. We can stop. No input satisfies it.

#pagebreak()
Sometimes it is useful to display the answer right inside the array. In *reduced row echelon form*, every pivot is 1 and is the only nonzero entry in its column. Starting from echelon form, scale the pivot rows and clear upwards. This extension is called *Gauss–Jordan elimination*.

#worked(8,"Clearing above the pivots",[
  Continue the workshop calculation to reduced form.
],[
  Divide the third row by 3. Use the resulting equation $z=3$ to remove $z$ from the two rows above it. The moves are $R_2 arrow.l R_2+R_3$ and $R_1 arrow.l R_1-R_3$.
  $ mat(1,1,1,6;0,1,-1,-1;0,0,1,3,augment:#3)
    quad arrow.r quad mat(1,1,0,3;0,1,0,2;0,0,1,3,augment:#3). $
  Finally replace $R_1$ by $R_1-R_2$.
  $ mat(1,0,0,1;0,1,0,2;0,0,1,3,augment:#3). $
  The three equations now read $x=1$, $y=2$, $z=3$. Compare this with Example 4.7.
])
#task(8)[The array below is in echelon form. Which two requirements for reduced form still fail? Complete the reduction.
$ mat(2,4,8;0,1,3,augment:#2). $]

Different valid choices of pivot rows can lead to different echelon forms. The reduced row echelon form of a given matrix is unique. We use that theorem here. Its proof is a further reading topic. You can test it on a small example by starting Exercise 4.3 with a swap and comparing the two final arrays.

#pagebreak()
#h2[Pivots and parameters]
An augmented array can have more columns than pivot rows. A variable whose coefficient column contains a pivot is a *basic variable*. In a consistent system, each other variable is *free*. We give each free variable a parameter that can take any real value before applying physical restrictions.

#worked(9,"Skipping a column",[
  Find all triples satisfying $x+2y+z=5$ and $2x+4y+3z=12$.
],[
  Subtract twice the first row from the second.
  $ mat(1,2,1,5;2,4,3,12,augment:#3)
      quad arrow.r quad mat(1,2,1,5;0,0,1,2,augment:#3). $
  Column 2 has no candidate below the first row. Move right to column 3. Its pivot gives $z=2$. Remove $z$ from the first row.
  $ mat(1,2,0,3;0,0,1,2,augment:#3). $
  The pivots belong to $x$ and $z$. The nonzero 2 in column 2 is not a leading entry. Set $y=t$ and obtain
  $ (x,y,z)=(3-2t,t,2), quad t in RR. $
  Every solution must have this form. Conversely, substituting gives $3-2t+2t+2=5$ and $6-4t+4t+6=12$ for every $t$. This establishes that we have found them all.
])
#task(9)[Use $t=0$ and $t=2$ to obtain two solutions. Then require all three components to be nonnegative. Which real values of $t$ remain? What if the components must also be integers?]

For a consistent system with $n$ variables and $r$ pivots in the coefficient columns, there are $n-r$ free variables. Each pivot determines one variable once the free values have been chosen. Always check consistency before applying this count.

#pagebreak()
The last example also has a *parametric vector form*. Separate the part that stays fixed from the part multiplied by the parameter.
$ vec(x,y,z)=vec(3,0,2)+t vec(-2,1,0). $
The first column on the right gives one particular solution. The second describes a change that leaves both observations unchanged. Indeed, if $A$ is the coefficient matrix, then
$ A vec(-2,1,0)=vec(-2+2+0,-4+4+0)=vec(0,0). $
The equation $A h=0$ is called the *homogeneous system*. It always admits $h=0$. If $A x_0=b$, then $A(x_0+h)=b$ whenever $A h=0$. Conversely any other solution $x$ gives $A(x-x_0)=b-b=0$. This explains both the origin and the completeness of the description.

#worked(10,"Two independent choices",[
  Describe all solutions of $x-2y+3z=4$. Find two different changes that leave the reading fixed.
],[
  Only column 1 contains a pivot. Let $y=s$ and $z=t$. Then $x=4+2s-3t$, so
  $ vec(x,y,z)=vec(4,0,0)+s vec(2,1,0)+t vec(-3,0,1). $
  Taking the dot product of $(1,-2,3)$ with the two change vectors gives $2-2=0$ and $-3+3=0$. The two parameters can be chosen independently because they are exactly the second and third coordinates.
])
#task(10)[Repeat for $2x+y-z=6$. Write your answer as one particular solution plus two parameter terms. Check both change vectors in the homogeneous equation.]

Choosing all free variables equal to zero is a convenient way to find a single solution. It does not show that the solution is unique. In Example 4.10 that choice would conceal an entire plane of solutions.

#pagebreak()
A zero row and a row with zeros only on the coefficient side have very different meanings. Compare the following two arrays.

#worked(11,"Reading the final column",[
  Classify the systems represented by
  $ mat(1,2,3;0,0,0,augment:#2) quad "and" quad mat(1,2,3;0,0,1,augment:#2). $
],[
  The last row of the first array says $0=0$. The one remaining equation gives $(x,y)=(3-2t,t)$ for every real $t$. The second array requires $0=1$. It has no solutions. The pivot after the vertical line signals a contradiction. It cannot determine a variable because there is no variable attached to that column.
])
#task(11)[Classify the system $x+y=4$, $2x+2y=k$ for every real value of $k$. Is there any choice of $k$ for which the solution is unique?]

#align(center,table(
  columns:(52mm,64mm),inset:7pt,stroke:.5pt+white,
  fill:(x,y)=>if y==0 {rgb("#225B94")} else if calc.odd(y) {rgb("#EAF2FA")} else {rgb("#F5F8FC")},
  text(fill:white,weight:"bold")[Test in echelon form],text(fill:white,weight:"bold")[Conclusion over the reals],
  [Pivot in the final column],[No solution. Stop here.],
  [No contradiction and every variable has a pivot],[One solution. Solve upwards or read the reduced form.],
  [No contradiction and at least one free variable],[Infinitely many solutions. Introduce a parameter for each free variable.],
))

A redundant row may occur even when there is exactly one solution. For instance, $x=1$, $y=2$ and $x+y=3$ determine both variables. Subtracting the first two rows from the third leaves a zero row, while both coefficient columns keep their pivots. Count the pivots where they occur.

#pagebreak()
#h2[Conservation at nodes]
Three junctions route a steady stream of vehicles through a district. At A, 90 vehicles enter per hour. At B, 30 leave the district per hour. The remaining 60 leave at C. The internal flow rates $x,y,z$ are unknown. We assume no vehicles accumulate at a junction.

#align(center,image("network.svg",width:97%))
#align(center,text(size:9pt)[Arrows fix the positive direction of each flow. Rates are in vehicles per hour.])

#worked(12,"One balance per junction",[
  Write an equation at each junction. Predict whether all three equations provide new information.
],[
  At each node, total inflow equals total outflow.
  - A receives 90 and sends $x$ towards B and $y$ towards C. Thus $x+y=90$.
  - B receives $x$ and sends 30 outside and $z$ towards C. Thus $x-z=30$.
  - C receives $y$ and $z$ and sends 60 outside. Thus $y+z=60$.

  Add the last two equations. Their $z$ terms cancel and we recover the first equation. The external counts balance, but they do not identify every internal flow.
])
#task(12)[Suppose the detector at C reports 65 instead of 60 while the other readings remain fixed. Show the contradiction by adding balances. Give one assumption you would investigate before blaming a detector.]

#pagebreak()
#worked(13,"From all real solutions to feasible routes",[
  Reduce the flow system and impose the one-way restrictions.
],[
  Subtract row 1 from row 2. Then add the new row 2 to row 3.
  $ mat(1,1,0,90;1,0,-1,30;0,1,1,60,augment:#3)
    quad arrow.r quad mat(1,1,0,90;0,-1,-1,-60;0,0,0,0,augment:#3). $
  Multiply row 2 by $-1$, then subtract it from row 1.
  $ mat(1,0,-1,30;0,1,1,60;0,0,0,0,augment:#3). $
  Choose $z=t$. Then $x=30+t$ and $y=60-t$. Check all three balances for an arbitrary $t$.
  $ (30+t)+(60-t)&=90, \
    (30+t)-t&=30, \
    (60-t)+t&=60. $
  The arrows require $t >= 0$, $30+t >= 0$ and $60-t >= 0$. Together these give $0 <= t <= 60$. The real solution line has become a feasible segment.
])
#task(13)[The road from A to B carries at most 70 vehicles per hour. The direct road from A to C carries at most 45. Find the revised interval and the flows at both endpoints. Give one additional measurement that would determine the flows uniquely.]

Increasing $t$ by one sends one extra vehicle per hour from A to C via B instead of directly. That is why a change of $(1,-1,1)$ is invisible to the three external detectors. Flow rates here are averages. If we count whole vehicles during a single hour, we additionally restrict the parameter to integers.

#pagebreak()
#h2(numbered:false,outlined:false)[Summary]
- Keep a fixed variable order. Apply every row operation to the entire augmented row.
- Swapping, scaling by a nonzero number and adding a multiple of another row preserve all solutions because they can be undone.
- Gaussian elimination produces echelon form. Finish by back substitution or clear above normalised pivots to obtain reduced form.
- Check for a contradiction first. In a consistent system, each variable without a pivot receives one free parameter.
- Substitute the entire family into the original system. Then enforce restrictions such as capacity, sign or integrality.

#h2(numbered:false)[Exercises]
#prompt("4.1")[Write $3z+x=7$, $2y=x-1$ and $y-z=0$ as an augmented matrix in the order $x,y,z$. Solve and check the result.]
#prompt("4.2")[A student transforms $R_2$ into $3R_2-2R_1$ while retaining $R_1$. Give two elementary moves that implement this change and two moves that undo it. What goes wrong if the factor 3 is replaced by zero?]
#prompt("4.3")[Reduce the following system twice, once as given and once after swapping the two rows. Compare the reduced arrays.
$ mat(1,2,5;2,3,8,augment:#2). $]
#prompt("4.4")[Which arrays are in echelon form? Which are reduced? Identify the first defect in each case that fails a test.
$ mat(1,2,0;0,0,1) quad mat(0,1,2;1,0,3) quad mat(2,1,3;0,1,4) quad mat(1,0,5;0,0,0). $]
#prompt("4.5")[Solve $x+2y-z=3$, $2x+5y+z=12$, $-x-y+3z=2$ by elimination and back substitution. Verify all three equations.]

#pagebreak()
#prompt("4.6")[Find every solution of $x+2y-z=4$ and $2x+4y-2z=8$. Give a parametric vector form. How many solutions remain if $y=1$ is also required?]
#prompt("4.7")[An instrument reports $x-y=2$, $y+z=5$ and $x+z=k$. For which $k$ can the measurements be exact? Describe every solution in that case.]
#prompt("4.8")[A homogeneous system has coefficient matrix
$ mat(1,2,0,1;0,0,1,-2;2,4,1,0). $
Identify the pivot columns and write the full solution as a combination of two vectors. Verify the third row separately.]
#prompt("4.9")[Give an example of a system with three equations and two variables for each of the three possible outcomes over the reals. Show how the final row supports your conclusion in each example.]
#prompt("4.10")[In the workshop from Section 3, the two resource totals are 11 square metres and 13 minutes. The order satisfies
$ 2x+y+3z=11, quad x+4y+2z=13. $
Use elimination to describe every real order. Find all nonnegative integer orders. Explain why the two answers have different sizes.]
#prompt("4.11")[In the network of Example 4.13 a counter on the road from A to B reads 52 vehicles per hour. Calculate the other two flows. A second counter reports 40 on the direct road from A to C. Can both readings hold?]
#prompt("4.12")[A second district has the same internal arrows. Now 120 vehicles per hour enter at A and 20 more enter at B. All 140 leave at C.
  + Set up and reduce the augmented system.
  + Express every flow using $x$ as the parameter. Check all three balances.
  + The capacities of the roads A to B, A to C and B to C are 80, 75 and 90 respectively. Determine the feasible interval and give one feasible flow triple.
]

#h2(numbered:false,outlined:false)[Looking ahead]
A square system need not have a unique solution. In Section 5 we will ask which square matrices have an inverse, and how pivots and determinants help us decide.
