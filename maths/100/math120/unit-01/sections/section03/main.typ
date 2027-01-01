#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let worked(n,title,question,answer) = block(breakable:false)[
  #example("3."+str(n),title:title,solution:answer)[#question]
]
#let task(n,body) = block(breakable:false)[#activity("3."+str(n))[#body]]
#let blue = rgb("#225B94")
#let gold = rgb("#99451C")
#let gridview(rows,cols,values,hirow:none,hicol:none) = table(
  columns: (29mm,) + (22mm,) * cols.len(),
  inset: 5pt, align:center+horizon, stroke: .45pt+white,
  fill:(x,y)=> if x==0 or y==0 {blue} else if x==hicol and y==hirow {rgb("#F6CF99")} else if x==hicol or y==hirow {rgb("#C9E2F6")} else {rgb("#EEF4F9")},
  ..([ ],..cols).map(t=>text(size:9pt,fill:white,weight:"bold",t)),
  ..rows.enumerate().map(pair=>{
    let (i,name)=pair
    (text(size:9pt,fill:white,weight:"bold",name),..values.at(i).map(v=>text(weight:"bold",str(v))))
  }).flatten()
)
#let resources = ([Sheet (m²)],[Time (min)])
#let products = ([Kit A],[Kit B],[Kit C])
#let data = ((2,1,3),(1,4,2))
#h1[Matrices acting on vectors]
The printer charges CHF 1.20 per job and CHF 0.35 per page. In Exercise 2.10 we used a different dot product for each receipt. Suppose we want prices for 10, 30 and 50 pages. Which numbers change from one calculation to the next? Which stay fixed?

#h2[Rows and columns]
Write the three calculations one below the other. Each line uses the same two prices, in the same order.
$ 1(1.20)+10(0.35) &= 4.70 \
  1(1.20)+30(0.35) &= 11.70 \
  1(1.20)+50(0.35) &= 18.70. $
Keep the multipliers on the left in a rectangular array. This array is a *matrix*. The numbers in it are its *entries*.
$ P=mat(1,10;1,30;1,50). $
The horizontal lists are *rows* and the vertical lists are *columns*. A row tells us what one customer ordered. The first column counts jobs and the second counts pages. We say that $P$ has size $3 times 2$, read “three by two”. Always count rows first.

#worked(1,"Finding one entry",[
  What do $p_(2,1)$ and $p_(2,2)$ mean? Does $p_(2,3)$ exist?
],[
  For a matrix $P$ we write $p_(i,j)$ for the entry in row $i$, column $j$. We start counting at 1. In the second row we find $p_(2,1)=1$ job and $p_(2,2)=30$ pages. There is no column 3, so $p_(2,3)$ is undefined. By contrast $p_(3,2)=50$.
])
#task(1)[Add an order for a single 16-page job. Write the enlarged matrix and state its size. Which entry records the new page count?]

#pagebreak()
A workshop produces three kits. Each kit consumes sheet material and cutting time. The table gives the requirements for *one* kit of each type.

#align(center,gridview(resources,products,data,hirow:2,hicol:2))
#align(center,text(size:9pt)[The highlighted row and column intersect at the time required for one kit B.])

#worked(2,"Reading the same table in two directions",[
  What question does the second row answer? What question does the second column answer?
],[
  The second row $(1,4,2)$ lists cutting times in minutes for kits A, B and C. Reading down the second column gives $vec(1,4)$. One kit B takes one square metre and four minutes. Both readings give the same entry, 4 minutes, at the intersection.
])
#task(2)[Write the first row and the last column with their meanings. Explain why adding all the entries in the last column would be misleading.]

Removing the labels gives
$ A=mat(2,1,3;1,4,2). $
We use the capital letter $A$ for the whole array. The product name “kit A” refers to the first column only. In a general $m times n$ matrix there are $m$ rows, $n$ columns and $m n$ entries. We write $A in RR^(m times n)$ when the entries are real numbers.

A single column of height $n$ forms an $n times 1$ matrix. This is how we will display vectors in products. A horizontal list of the same entries forms a $1 times n$ matrix. Keeping this distinction explicit will help us decide which calculations make sense.

#pagebreak()
#h2[Compatible shapes]
Suppose the workshop receives an order for three kits A, two kits B and one kit C. The input is the column
$ x=vec(3,2,1). $
One count is needed for each *column* of $A$. Each *row* then gives one total. We write the resulting column as $A x$, pronounced “A times x”. The order of the symbols matters.

#align(center,block(inset:10pt,fill:rgb("#EEF5FB"),radius:3pt)[
  $ underbrace(mat(2,1,3;1,4,2),#text(fill:blue)[2 rows, 3 columns]) quad
    underbrace(vec(3,2,1),#text(fill:blue)[3 inputs]) =
    underbrace(vec(square,square),#text(fill:gold)[2 outputs]) $
])
Before doing any arithmetic, we know that $A x$ belongs to $RR^2$. The two empty boxes stand for total sheet area and total cutting time. In general,
$ A in RR^(m times n), quad x in RR^n quad arrow.r.double quad A x in RR^m. $
The column count $n$ fixes the length of the input. The row count $m$ fixes the length of the output.

#worked(3,"Testing a proposed input",[
  Could we apply the workshop matrix to $vec(3,2)$? What if the customer wants no kit C?
],[
  The third column still needs a multiplier. A missing count could be unknown. If we know it is zero, write $vec(3,2,0)$. Every column now has a partner, and the result still has two entries.
])
#task(3)[A camera produces four scores from six sensor channels. State the matrix size, input length and output length. If a fifth score uses those same six channels, do you add a row or a column?]

#pagebreak()
Matching dimensions are necessary. The names and order of the variables still matter. If one department lists kits in a different order, a product can be defined and yet describe the wrong customer.

#worked(4,"Catching a silent error",[
  The order file stores counts in the order C, A, B. Its entries are $(1,3,2)$. How would you use this file with the original matrix? Could you instead change the matrix?
],[
  The matrix expects A, B, C. Move the first entry of the file to the end, giving $(3,2,1)$. Alternatively, move the last column of $A$ to the front and leave the file alone.
  $ mat(2,1,3;1,4,2) vec(3,2,1)
    =mat(3,2,1;2,1,4) vec(1,3,2). $
  Each kit count is paired with its own requirements in both expressions. For the sheet area, the contributions are $6+2+3$ on the left and $3+6+2$ on the right.
])
#task(4)[A file uses B, C, A and contains $(4,0,2)$. Rewrite the counts for the original matrix. Then reorder the columns instead. Check that both arrangements use the same sheet area.]

#h2[Row scores]
We can now define the calculation precisely. Match the entries in the first row with the entries of $x$, multiply corresponding entries and add the products. Repeat for the second row. These are exactly the dot products of Section 2.

#worked(5,"Costing an order in resources",[
  Find the resources for the original order $x=(3,2,1)$.
],[
  $ A x=vec(2(3)+1(2)+3(1),1(3)+4(2)+2(1))
    =vec(6+2+3,3+8+2)=vec(11,13). $
  The order requires 11 square metres of sheet material and 13 minutes of cutting. Each product in the first sum has units of square metres per kit times kits. Each product in the second sum is in minutes.
])
#task(5)[A customer orders two of each kit. Calculate both totals. Could the workshop fill the order with 13 square metres and 13 minutes available? Identify the limiting resource.]

For a matrix with many rows, it is useful to give a rule for a single output. Write $y=A x$. Component $i$ is
$ y_i=a_(i,1)x_1+a_(i,2)x_2+dots.c+a_(i,n)x_n
     =sum_(j=1)^n a_(i,j)x_j. $
Hold $i$ fixed while $j$ runs across the row. Then move to the next value of $i$. The index $j$ disappears after the addition. The remaining index $i$ tells us where to write the answer.

#worked(6,"Two readings from one image patch",[
  Use the filters of Section 2 on a row of three brightnesses. What does each output tell us?
  $ F=mat(1/4,1/2,1/4;-1,0,1), quad x=vec(20,50,80). $
],[
  For $i=1$ we get $y_1=20/4+50/2+80/4=50$. For $i=2$ we get $y_2=-20+0+80=60$. Thus
  $ F x=vec(50,60). $
  The first entry is a weighted local average. The second is the right brightness minus the left. The zero in the middle of row 2 tells us that the centre reading cannot affect this difference.
])
#task(6)[Predict the output for $(80,50,20)$ before calculating. Then find the output for a constant patch $(q,q,q)$. Explain the two answers using the rows of $F$.]

#worked(7,"One row of a large matrix",[
  A machine stores 500 scores for each 20-component input. Row 17 has just two nonzero entries, $a_(17,3)=2$ and $a_(17,8)=-1$. Find $y_17$ if $x_3=6$ and $x_8=9$.
],[
  All other terms contain zero. The requested component is $2x_3-x_8=12-9=3$. No other input values are needed for this row.
])
#task(7)[Design a row of length five that returns the mean of the second and fifth entries. Test it on $(4,8,2,0,12)$.]

#h2[Column combinations]
The workshop manager now wants to know how much of *each* resource is committed to kit B. The row calculation buried that information in two separate sums. We can put it back together by grouping contributions from the same kit.

#align(center,gridview(resources,products,data,hicol:2))
#align(center,text(size:9pt)[One kit B contributes the whole second column. Two kits contribute twice that column.])

Call the columns $c_1,c_2,c_3$. Each column is itself a vector in $RR^2$. For the original order we obtain
$ 3 underbrace(vec(2,1),"kit A") +
  2 underbrace(vec(1,4),"kit B") +
  1 underbrace(vec(3,2),"kit C")
  =vec(6,3)+vec(2,8)+vec(3,2)=vec(11,13). $
This second reading of $A x$ is a *linear combination of the columns*. Entry $x_j$ tells us how many copies of column $j$ to add.

#worked(8,"Changing just one quantity",[
  The customer adds two kits B to the order. Update both totals without recalculating the entire product.
],[
  Each extra kit B requires $c_2=(1,4)$. Two more require $(2,8)$. Add this change to the previous total.
  $ vec(11,13)+2 vec(1,4)=vec(13,21). $
  As a check, the revised order $(3,4,1)$ gives $6+4+3=13$ square metres and $3+16+2=21$ minutes.
])
#task(8)[Return to the original order. Replace one kit A with one kit C. Which two columns enter the change? Predict the totals and verify by rows.]

Why do the two procedures always agree? Let a general $m times n$ matrix have columns $c_1,dots.c,c_n$. Take the linear combination
$ x_1 c_1 + x_2 c_2 + dots.c + x_n c_n. $
Look at position $i$ of this column. Entry $i$ of $c_j$ is precisely $a_(i,j)$. The entry at position $i$ of the sum is therefore
$ x_1 a_(i,1) + x_2 a_(i,2) + dots.c + x_n a_(i,n). $
Since real numbers commute under multiplication, this equals the dot product of row $i$ with $x$. Every entry agrees, so the two columns are equal.

#worked(9,"Selecting a column",[
  Imagine the only order is one kit C. Predict $A vec(0,0,1)$ from the columns. Then calculate by rows.
],[
  The combination $0c_1+0c_2+1c_3$ keeps only $c_3$. Multiplying by rows gives $(0+0+3,0+0+2)=(3,2)$, as expected.
])
#task(9)[For the image matrix $F$, choose a vector that selects the middle column. What does the result predict about raising the middle brightness by 10?]

A column with 1 in position $j$ and zeros elsewhere is called the *standard basis vector* with index $j$, written $e_j$. Its length as a list is determined by the input space. For every compatible matrix, $A e_j=c_j$. We will meet bases again in Section 7.

#worked(10,"Recovering a hidden matrix",[
  An unknown $2 times 2$ matrix $M$ satisfies $M e_1=(1,-2)$ and $M e_2=(3,4)$. Recover $M$ and predict $M vec(2,-1)$.
],[
  The two outputs give the columns in order.
  $ M=mat(1,3;-2,4), quad M vec(2,-1)=2 vec(1,-2)-vec(3,4)=vec(-1,-8). $
])
#task(10)[A matrix has three input components. Its outputs on $e_1,e_2,e_3$ are $(1,0)$, $(2,1)$ and $(-1,3)$. Reconstruct the matrix and find its output for $(1,1,1)$.]

*Why a change can be calculated separately*

The workshop shortcut in Example 3.8 works for any order $x$ and any change $h$ of the same size. In row $i$, distribute each coefficient over the corresponding sum.
$ (A(x+h))_i &= sum_(j=1)^n a_(i,j)(x_j+h_j) \
  &= (A x)_i+(A h)_i. $
Every row agrees, so $A(x+h)=A x+A h$. Pulling a common factor $k$ out of each row likewise gives $A(k x)=k(A x)$. In particular, doubling the number of every kit doubles both resource totals. A fixed setup time would change that prediction. We will study this distinction in Unit 2.

#pagebreak()
#h2[Transposing a table]
The workshop keeps its resource table with one kit per column. The purchasing department wants one kit per row. Keep every measurement attached to its labels and exchange the roles of rows and columns.

#align(center,gridview(resources,products,data,hirow:1,hicol:3))
#align(center,text(size:9pt)[Original table. Kit C uses three square metres of sheet material.])
#align(center,gridview(products,resources,((2,1),(1,4),(3,2)),hirow:3,hicol:1))
#align(center,text(size:9pt)[Transposed table. The same entry has moved from position (1, 3) to (3, 1).])

The *transpose* of $A$ is written $A^top$. Its entry in position $(j,i)$ is the old entry in position $(i,j)$. Thus
$ A=mat(2,1,3;1,4,2), quad A^top=mat(2,1;1,4;3,2). $
The shape changes from $m times n$ to $n times m$. Exchanging the positions twice restores every entry, so $(A^top)^top=A$.

#worked(11,"Transposing a column",[
  Let $x=vec(3,2,1)$. What is $x^top$? Can we use $x$ as input to $A^top$?
],[
  The column becomes a single row $mat(3,2,1)$ of size $1 times 3$. The matrix $A^top$ has two columns, so it expects two input entries. The product $A^top x$ is undefined for the three-entry order.
])
#task(11)[Transpose the printer matrix $P$. Give the size of its transpose, locate the entry 30 and state how many components an input to $P^top$ must have.]

#pagebreak()
What useful question can we answer with the transposed workshop matrix? Its two input slots now correspond to resources. Let sheet material cost CHF 5 per square metre and cutting time cost CHF 2 per minute. The column $p=(5,2)$ lists the two rates.

#worked(12,"From resource prices to kit prices",[
  Calculate $A^top p$. Check the cost of the original order by two independent routes.
],[
  Each row of $A^top$ is now the resource list for a single kit.
  $ A^top p=mat(2,1;1,4;3,2) vec(5,2)
    =vec(2(5)+1(2),1(5)+4(2),3(5)+2(2))=vec(12,13,19). $
  These are CHF per kit of types A, B and C. The order $(3,2,1)$ costs $3(12)+2(13)+1(19)=81$ CHF.

  Alternatively, the order uses 11 square metres and 13 minutes. The total is $11(5)+13(2)=81$ CHF. Both calculations charge each contribution exactly once.
])
#task(12)[Cutting time rises to CHF 3 per minute. Predict the increase in each kit price using a single row of $A$. Calculate the new total for the original order by both routes.]

The two calculations illustrate a general identity. With $x$ the order and $p$ the resource prices,
$ p dot (A x) = (A^top p) dot x. $
The left side prices the resources consumed. The right side prices the individual kits first. In Unit 2 we will prove the identity for arbitrary real matrices.

The transpose does *not* generally recover an input from an output. For example, $A^top vec(11,13)$ starts with $2(11)+13=35$, whereas the original order starts with 3. The attempted calculation also combines an area and a time without cost rates. Checking the units exposes the mistake even before we see the numbers.

#pagebreak()
#h2(numbered:false,outlined:false)[Summary]
- An $m times n$ matrix acts on an input with $n$ components and returns $m$ components. Keep track of labels as well as sizes.
- Read across row $i$ to compute output $i$. Read down column $j$ to see the effect of increasing input $j$ by one.
- The row and column calculations agree in every component. In particular, $A e_j$ selects column $j$.
- Transposition exchanges rows and columns. A transposed resource table takes resource prices to unit costs.

#h2(numbered:false)[Exercises]
#prompt("3.1")[Let $B=mat(3,-1,0;2,4,5)$. State its size. Give $b_(2,1)$, row 1 and column 2. Which of $b_(3,1)$ and $b_(1,3)$ is zero?]
#prompt("3.2")[For $B$ above, decide which of the following products are defined. Give the output size of each valid product before computing it.
$ B vec(2,1,-1), quad B vec(2,1), quad B^top vec(2,1), quad B^top vec(2,1,-1). $]
#prompt("3.3")[The printer receives orders for 8, 20 and 40 pages. Build a matrix with one row per order. Use $(1.20,0.35)$ to find the three bills. How much does each bill change if the setup charge falls by CHF 0.20 and the page rate rises by CHF 0.01?]
#prompt("3.4")[A colour sensor reports the average of red and green, followed by blue minus green. Build its matrix for inputs in red, green, blue order. Test it on $(40,60,90)$. Rewrite the matrix for blue, green, red order.]
#prompt("3.5")[For $C=mat(1,2,-1;0,3,4;2,-1,1)$ and $x=(2,-1,3)$, calculate $C x$ by rows and by columns. Use just one column to predict the new output if $x_2$ increases by 2.]

#pagebreak()
#prompt("3.6")[A device multiplies its input by a fixed matrix. Three tests return $M e_1=(2,1)$, $M e_2=(0,-1)$ and $M e_3=(4,3)$. Write $M$. Find two different inputs with output $(4,3)$.]
#prompt("3.7")[A data table $T=mat(11,14,9;12,13,8)$ has one row per station and one column per observation time. Write $T^top$. Find a vector $w$ such that $T^top w$ gives the mean across stations at each time. Compute the result.]
#prompt("3.8")[For the image filter $F$ in Example 3.6, compute $F vec(1,-1,1)$. Use this result to explain why $(20,50,80)$ and $(30,40,90)$ give identical scores. Check by direct multiplication.]
#prompt("3.9")[A student says that $D^top$ reverses the action of every square matrix $D$. Test the claim on $D=mat(2,0;0,1)$ and $x=(3,4)$. Find a different nonzero input for which $D^top (D x)=x$ does hold. Does this establish the general claim?]
#prompt("3.10")[A workshop makes stools, benches and shelves. One stool uses 2 metres of timber and 6 screws. A bench uses 5 metres and 12 screws. A shelf uses 3 metres and 4 screws.

  + Build a resource matrix with timber in row 1. Label both dimensions.
  + For an order of four stools, two benches and three shelves, calculate the totals by rows and by columns. State the units.
  + Timber costs CHF 4 per metre and screws CHF 0.25 each. Use the transpose to compute product costs. Verify the order cost by two routes.
  + A customer replaces one bench by two stools. Use the columns to predict how the totals and cost change.
]

#h2(numbered:false,outlined:false)[Looking ahead]
We can now calculate $A x$ when we know $x$. If we observe only $b$, which inputs satisfy $A x=b$? Exercise 3.6 already shows that an answer need not be unique. In Section 4 we will use Gaussian elimination to find all the answers or explain why there are none.
