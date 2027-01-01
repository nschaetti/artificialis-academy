#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let worked(n,title,question,answer) = block(breakable:false)[
  #example("2."+str(n),title:title,solution:answer)[#question]
]
#let task(n,body) = block(breakable:false)[#activity("2."+str(n))[#body]]
#let picture(file,caption) = block(breakable:false)[
  #align(center,image(file,width:95%))
  #align(center,text(size:9pt,caption))
]
#h1[Vectors, coordinates and measurements]
On the graph in Section 1 a point represented a tariff. An arrow from one point to another would mean a *change* in the tariff. Both a point and an arrow can be recorded with two numbers. How can we tell what operations those numbers support?

#h2[Points and displacements]
Imagine surveying a lakeside path. Use metres, with east to the right and north upwards. From a fixed origin, the marker $A=(1,2)$ lies one metre east and two metres north. A second marker is at $B=(5,4)$. To get there from $A$, we need the change in each coordinate.

#picture("routes.svg",[The same displacement starts at two different places. Each grid interval represents one metre.])

#worked(1,"From a pair of positions to an arrow",[
  Calculate the displacement from $A$ to $B$. Where would the same move take you from $C=(2,0)$?
],[
  Subtract the starting coordinates from the finishing coordinates.
  $ arrow(A B)=B-A=(5-1,4-2)=(4,2). $
  This says “four east, two north”. Starting at $C$ gives $D=(2+4,0+2)=(6,2)$. Check that $D-C=B-A$.
])
#task(1)[From $P=(5,1)$ walk to $Q=(2,5)$. Find the displacement and its reverse. Apply the original displacement at $R=(4,0)$.]

#pagebreak()
A *displacement vector* records the move. You may slide its arrow without changing its length or direction. A position depends on the origin. To see the difference, imagine resetting the origin at the first marker while keeping the axes and units unchanged.

#worked(2,"Moving the origin",[
  Express $A$ and $B$ relative to the new origin $A$. Recalculate the displacement. Does adding the two position pairs behave in the same way?
],[
  Subtract $(1,2)$ from both positions. We get $A'=(0,0)$ and $B'=(4,2)$. Their difference remains $(4,2)$. In general, shifting the origin by $s$ gives
  $ (B-s)-(A-s)=B-A. $
  In contrast, the old sum was $(6,6)$. That point would have new coordinates $(5,4)$, whereas adding the new pairs gives $(4,2)$. The sum depends on how we chose the origin.
])
#task(2)[Place the origin at $(2,1)$ in the original map. Write the new coordinates of $A$ and $B$. Check their difference. Find the midpoint by averaging coordinates in both frames and explain why the answers describe the same place.]

#h2[Ordered measurements]
On paper we usually write the components of a vector in a column. For compactness we also use an ordered tuple within a sentence. For instance, the displacement $(4,2)$ has column form
$ u=vec(4,2), quad u_1=4, quad u_2=2. $
Read $u_1$ as “the first component of $u$”. The subscript selects a position. It is not a multiplier. A column of $n$ real numbers is an element of $RR^n$, read “R to the power n”. Thus $u in RR^2$. Two columns are equal precisely when they have the same number of entries and agree at every position.

#worked(3,"Reading a channel list",[
  A station stores three readings in the order east, north, up. Interpret $s=vec(2,-1,0)$ in millimetres. Is it equal to $t=vec(-1,2,0)$?
],[
  The movement is 2 mm east, 1 mm south and zero vertically. With the same channel order, $t$ starts with a westward movement. Already $s_1 != t_1$, so the columns differ.
])
#task(3)[A second station exports the same $s$ in the order up, east, north. Write its column. Which position now contains the northern component?]

A list of measurements can have many more than three entries. A sound recorder sampling at four instants gives a vector in $RR^4$. A camera with a thousand pixels can provide a thousand brightness values. In either case, agree on an order before performing any arithmetic.

#worked(4,"A change of units",[
  Two walks are recorded as (distance in metres, time in seconds). The records are $a=(100,60)$ and $b=(160,90)$. Which number is larger in the change from $a$ to $b$? Try again with kilometres.
],[
  In the original units $b-a=(60,30)$. The distance entry looks larger. In kilometres the change is $(0.06,30)$ and the time entry looks larger. Nothing about the walks changed. Adding 60 metres to 30 seconds would have no agreed physical meaning.

  A useful alternative is to compare changes with stated reference scales. Relative to 100 m and 60 s the changes are $60/100=0.6$ and $30/60=0.5$. Both ratios are dimensionless. The first stays $0.6$ if we divide $0.06$ km by $0.1$ km.
])
#task(4)[A room sensor reports a temperature increase of 2 °C and a humidity increase of 6 percentage points. Divide by reference changes of 4 °C and 10 percentage points. Which relative change is larger? Repeat with 2 °C as the temperature reference. What did the choice of reference change?]

#h2[Scaling and addition]
Return to the path. You walk $u=(3,1)$ and then $v=(-1,2)$, each measured in metres. The second walk cancels one metre of the eastward movement. Both northward contributions accumulate.

#picture("sum.svg",[Two orders of travel. Both paths finish at the tip of the same dark arrow.])

The *sum* of two vectors in $RR^n$ has one entry for each pair of corresponding components. For every index $i$ from 1 to $n$ we set
$ (u+v)_i=u_i+v_i. $
The order of two walks can be reversed because each pair of real numbers satisfies $u_i+v_i=v_i+u_i$. This explains the parallelogram above.

#worked(5,"Closing a path",[
  Find the net displacement after the two walks and the move required to return to the starting point.
],[
  $ vec(3,1)+vec(-1,2)=vec(3+(-1),1+2)=vec(2,3). $
  The return move is $(-2,-3)$. Adding it gives the *zero vector* $(0,0)$. This says the final position equals the start. The total distance walked was positive.
])
#task(5)[Walk $(2,-1)$, then $(-3,4)$, then $(1,-3)$. Calculate the net displacement. Could all three arrows have pointed in the same direction? Explain.]

#pagebreak()
A *scalar* here is a real number. Multiplying a vector by a scalar $c$ multiplies every component by $c$. A negative multiplier reverses direction for a nonzero vector. A factor of zero produces the zero vector. Subtracting $v$ amounts to adding $(-1)v$.

#worked(6,"Building a linear combination",[
  A small rover has two commands $u=(3,1)$ and $v=(-1,2)$. What is $2u-v$? What move would half that command produce?
],[
  Twice the first command produces $(6,2)$. Reversing the second contributes $(1,-2)$. The combined move is $(7,0)$, due east. Half of it gives $(3.5,0)$. Check this by computing $u-1/2 v$ directly.
])
#task(6)[With the same rover compute $u+3v$. Find a command for moving 14 m north and another for moving 3.5 m west. Assume fractional and negative commands are allowed.]

An expression $a u+b v$ is a *linear combination*. Its coefficients $a$ and $b$ say how much of each vector to use. This language lets us ask the question from Section 1 in a new way. Can a desired displacement be assembled from available moves?

#worked(7,"Solving for the commands",[
  Use $u=(3,1)$ and $v=(-1,2)$ to reach $(5,4)$ from the origin. Find $a$ and $b$.
],[
  Equality of vectors means equality in every component.
  $ a vec(3,1)+b vec(-1,2)=vec(5,4)
    quad arrow.r.double quad cases(3a-b=5,a+2b=4). $
  Twice the first equation plus the second gives $7a=14$. Thus $a=2$ and $b=1$. Check $2(3,1)+(-1,2)=(5,4)$.
])
#task(7)[Can the rover reach $(1,5)$ with whole numbers of commands? Solve first with real coefficients, then impose the whole-number restriction. Check both coordinates.]

#pagebreak()
#h2[Dot products and scores]
For a different task, the shop prices two kinds of printing. It charges CHF 0.20 per monochrome page and CHF 0.80 per colour page. A job contains 30 monochrome and 5 colour pages. The total page charge is one number, obtained by pairing each price with its own count.

#worked(8,"Matching prices to counts",[
  Calculate the charge. What goes wrong if the printer exports the counts in reverse order?
],[
  $ 0.20 times 30+0.80 times 5=6+4=10. $
  Each product is in CHF. Reversing just the counts gives $0.20 times 5+0.80 times 30=25$ CHF. The arithmetic is valid for a different order. Reversing both lists restores CHF 10.
])
#task(8)[An order contains 12 monochrome and 8 colour pages. Calculate the page charge and then add CHF 1.20 for setup. How would you include setup as a third price paired with a third count?]

For $w,x in RR^n$ their *dot product* is the scalar
$ w dot x = w_1 x_1 + w_2 x_2 + dots.c + w_n x_n
  = sum_(i=1)^n w_i x_i. $
The symbol $sum$ tells us to add the terms obtained by letting $i$ run through $1,2,dots.c,n$. A product of corresponding entries still has $n$ numbers before the sum. The final addition is essential. If one list is shorter, some entries have no partners and the dot product is undefined.

#pagebreak()
#worked(9,"Reading a weighted score",[
  A simple image filter takes three neighbouring brightnesses $x=(20,50,80)$. Compare scores using $w=(1/4,1/2,1/4)$ and $d=(-1,0,1)$. Add 10 to every brightness and repeat.
],[
  The first score is $5+25+20=50$, a weighted local average. The second is $-20+0+80=60$, the change from left to right. The new scores are $7.5+30+22.5=60$ and $-30+90=60$. The second filter ignores any common offset because its coefficients sum to zero.
])
#task(9)[Apply both filters to $(80,50,20)$. Which output records the direction of change? Find a nonconstant triple whose second score vanishes.]

*Predicting the effect of a change*

The filter example also explains how a score responds to a small input change $h$. Distribute each coefficient over the corresponding sum, then collect terms.
$ w dot (x+h) &= sum_(i=1)^n w_i (x_i+h_i) \
 &= sum_(i=1)^n w_i x_i + sum_(i=1)^n w_i h_i \
 &= w dot x + w dot h. $
We can predict a score change without recomputing the entire score. For instance, increasing only the central brightness by 8 gives $h=(0,8,0)$. The average rises by $w dot h=4$ and the contrast changes by $d dot h=0$.

#task(10)[The left brightness increases by 4 and the right decreases by 4. Predict both score changes using only $h$. Verify by applying the filters to the updated $(20,50,80)$.]

#pagebreak()
*When two readings tell the same story*

Suppose a camera keeps only the average and contrast scores. Can we recover all three original brightnesses? One way to show that recovery fails is to find a change that both filters miss. Let the change be $h=(a,b,c)$. We need
$ 1/4 a + 1/2 b + 1/4 c = 0, quad -a+c=0. $
The second equation gives $c=a$. Substitution into the first gives $a/2+b/2=0$, so $b=-a$. We may choose any $a$ that keeps the readings in range. With $a=10$, the triple $(20,50,80)$ becomes $(30,40,90)$. Check the average, $7.5+20+22.5=50$, and the contrast, $90-30=60$.

This is the same problem as an underdetermined system of equations. Knowing two scores still leaves a choice. Exercise 2.9 asks you to construct changes that a different detector cannot see.

*Choosing an extra measurement*

Would a third filter always settle the ambiguity? Suppose we also record the sum of the left and right brightnesses. The change in that sum is $a+c=2a$. If all three scores must stay fixed, $2a=0$ forces $a=0$ and hence $b=c=0$. No other triple can produce the same three readings.

In contrast, a third filter with weights $(1,2,1)$ would simply report four times the weighted average. Every change missed by the first two filters would still be missed. This is the repeated receipt from Section 1 in a different setting.

#task(11)[Suppose that instead of the sum of the outer brightnesses we record the middle brightness alone. Does that resolve the ambiguity? What if we record only the sum of the first two brightnesses? Test both proposals on $(a,-a,a)$.]

#pagebreak()
#h2[Lengths and angles]
How far apart are two positions? A displacement $(3,4)$ forms the hypotenuse of a right triangle whose legs have lengths 3 and 4. Pythagoras gives $sqrt(3^2+4^2)=5$. The expression under the root is precisely the dot product of the displacement with itself.

#picture("length.svg",[Left, a displacement and its components. Right, two perpendicular displacements of equal length.])

For $u in RR^n$ its *Euclidean norm* is
$ norm(u)=sqrt(u dot u)=sqrt(u_1^2+dots.c+u_n^2). $
Each square is nonnegative. Their sum vanishes only if every component is zero. The distance between two points in the same Euclidean frame is $norm(B-A)$. Reversing the subtraction leaves every square unchanged.

#worked(10,"Distance and direction",[
  A drone flies from $(1,2,1)$ to $(4,6,13)$ in metres. Find its straight-line distance and a vector of length one pointing in its direction.
],[
  The difference is $u=(3,4,12)$. Its length is $sqrt(9+16+144)=13$ m. Dividing every entry by 13 gives $(3/13,4/13,12/13)$. The sum of its squared entries is $169/169=1$. This *unit vector* records direction independently of the distance.
])
#task(12)[Find the distance from $(2,1)$ to $(-4,9)$ and the corresponding unit direction. Why is there no unique direction if both points coincide?]

#pagebreak()
To connect the dot product to an angle, place two nonzero arrows $u$ and $v$ tail to tail. The side joining their tips has length $norm(u-v)$. We can compute its square in two ways. First expand component by component, using $(u_i-v_i)^2=u_i^2-2u_i v_i+v_i^2$.
$ norm(u-v)^2 = norm(u)^2 + norm(v)^2 - 2u dot v. $
The cosine rule from MATH002 uses the angle $theta$ between the arrows.
$ norm(u-v)^2 = norm(u)^2 + norm(v)^2 - 2 norm(u) norm(v) cos theta. $
Cancel the two shared squares and divide by $-2$. Since both lengths are positive, we can also divide by their product.
$ cos theta = (u dot v)/(norm(u) norm(v)). $
Take the angle between $0 degree$ and $180 degree$. For nonzero vectors the dot product is positive below $90 degree$, zero at $90 degree$ and negative above it. Vectors with zero dot product are called *orthogonal*. The zero vector is orthogonal to every vector by this definition, although it makes no defined angle with any of them.

#worked(11,"Finding and constructing a right angle",[
  Check whether $(3,4)$ and $(-4,3)$ are perpendicular. Can you reproduce the construction for any nonzero $(a,b)$?
],[
  Their dot product is $3(-4)+4(3)=0$. In general, swap the entries and negate the first of the new pair. Then $(a,b) dot (-b,a)=-a b+b a=0$. Both arrows have squared length $a^2+b^2$.
])
#worked(12,"Using the cosine",[
  What angle does $(1,1)$ make with $(-1,0)$?
],[
  The dot product is $-1$ and the lengths are $sqrt(2)$ and $1$. Hence $cos theta=-1/sqrt(2)$ and $theta=135 degree$. The negative sign confirms an obtuse angle.
])
#task(13)[Construct a vector perpendicular to $(5,-2)$ with the same length. Find the angle between $(1,0)$ and $(1,sqrt(3))$. Would doubling the second vector alter this angle?]

#pagebreak()
#h2(numbered:false,outlined:false)[Summary]
- A position refers to an origin. A displacement is a difference of positions and survives a change of origin.
- The entries of a vector have an agreed order. Align channels and check units before calculating.
- A linear combination scales and adds vectors. A vector equality gives one scalar equation for each component.
- A dot product multiplies corresponding entries and sums the products. It returns a scalar.
- Length comes from the dot product with the same vector. Normalisation requires nonzero length. Orthogonality can be tested without computing an angle.

#h2(numbered:false)[Exercises]
#prompt("2.1")[A boat goes from $A=(-2,1)$ to $B=(3,3)$ and then to $C=(1,6)$. Find both legs and the direct displacement. Compare the travelled distance along the two straight legs with the direct distance.]
#prompt("2.2")[A file stores channel values as (blue, red, green). The column is $(10,80,40)$. Rewrite it in (red, green, blue) order. Compute a score with weights $(0.5,0.4,0.1)$ in that order. What weights would work on the original file?]
#prompt("2.3")[For $u=(1,-2,3)$ and $v=(2,1,-1)$ calculate $2u-3v$, $u dot v$ and $norm(u-v)$. State which answers are vectors.]
#prompt("2.4")[A rover moves by $(2,1)$ or $(1,2)$. Find coefficients to reach $(7,8)$. Could the same target be reached if the second command were $(4,2)$ instead? Justify.]
#prompt("2.5")[A filter with weights $(1,-2,1)$ reads three successive samples. Compute the score for $(3,7,11)$ and $(3,8,11)$. Explain why any triple $(a,a+d,a+2d)$ gives zero.]

#pagebreak()
#prompt("2.6")[Two route changes save (120 metres, 10 seconds) and (40 metres, 30 seconds). Compare the scores obtained by adding the two raw numbers, first in metres and seconds and then in kilometres and seconds. Design a score that values one second saved as much as five metres saved. Check that conversion of units preserves the ranking when the weights are converted too.]
#prompt("2.7")[Find a unit vector pointing in the direction $(-2,1,2)$. Construct a nonzero perpendicular vector with third entry zero. Check both claims.]
#prompt("2.8")[For $u=(1,2)$ classify the angle with each of $(2,-1)$, $(-1,-2)$, $(2,0)$ and $(0,0)$. Explain why the last case requires special care.]
#prompt("2.9")[A detector returns $w dot x$ with $w=(2,-1,3)$. Starting at $x=(1,2,1)$ increase the first component by one and leave the third unchanged. How must the second component change to keep the score fixed? Find another invisible change affecting the third component.]
#prompt("2.10")[The printer from Section 1 has a tariff vector $t=(1.20,0.35)$. Construct two vectors whose dot products with $t$ give the 10-page and 30-page bills. Find a nonzero tariff change that leaves the first bill unchanged and raises the second by CHF 1. Check the new prices.]

#h2(numbered:false,outlined:false)[Looking ahead]
Each receipt asks for a different weighted sum of the same two unknowns. In Section 3 we will arrange these weights in a rectangular table and calculate several dot products in a single operation.
