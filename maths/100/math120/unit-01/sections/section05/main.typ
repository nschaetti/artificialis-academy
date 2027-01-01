#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let worked(n,title,question,answer) = block(breakable:false)[
  #example("5."+str(n),title:title,solution:answer)[#question]
]
#let task(n,body) = block(breakable:false)[#activity("5."+str(n))[#body]]
#let picture(file,caption) = block(breakable:false)[
  #align(center,image(file,width:98%))
  #align(center,text(size:9pt,caption))
]
#h1[Products, inverses and determinants]
Imagine stretching a picture horizontally and then rotating it through a quarter-turn. Would you get the same result if you rotated it first? Could you recover the original picture if you knew the two operations? What would happen to its area?

We will use these three questions to study the product of two matrices, the inverse of a square matrix and the number called its determinant.

#h2[Product columns]
Start with two stages of a calculation. A matrix $B$ turns an input $x$ into a column $B x$. A second matrix $A$ acts on this column. We want a single matrix that produces $A(B x)$ for every input. We write this matrix as $A B$. The rightmost factor acts first.

Recall how we recovered a hidden matrix in Section 3. Its first column is the output for input $e_1$, its second is the output for $e_2$, and so on. If the columns of $B$ are $b_1,dots.c,b_n$, then
$ (A B)e_j=A(B e_j)=A b_j. $
This gives the construction. Apply $A$ separately to every column of $B$ and keep the results in their original order.

#worked(1,"Two stages, one matrix",[
  Find the product of $A=mat(2,1;0,3)$ and $B=mat(1,-1;2,0)$ in the order $A B$.
],[
  The first column of $B$ is $(1,2)$ and the second is $(-1,0)$. Hence
  $ A vec(1,2)=vec(4,6), quad A vec(-1,0)=vec(-2,0). $
  Putting these columns side by side gives $A B=mat(4,-2;6,0)$.
])
#task(1)[Take $x=(2,1)$. Compute $B x$, then $A(B x)$. Check your result by applying the single matrix $A B$ to $x$.]

#pagebreak()
Why does this construction work beyond the special inputs $e_j$? Write $B x$ as a combination of the columns of $B$. By the addition and scaling rules of Section 3,
$ A(B x) &= A(x_1 b_1+dots.c+x_n b_n) \
  &= x_1 A b_1+dots.c+x_n A b_n. $
This is exactly the column calculation for $(A B)x$. We have shown that the two descriptions agree for every $x$.

An $m times k$ matrix $A$ needs inputs of length $k$. Each column of $B$ must therefore have $k$ entries. If $B$ has $n$ columns, the product has $n$ columns, each of length $m$.
$ (m times k) quad (k times n) quad arrow.r quad (m times n). $
To calculate just one entry, take row $i$ of $A$ and column $j$ of $B$. Their dot product is
$ (A B)_(i,j)=sum_(r=1)^k a_(i,r)b_(r,j). $
The index $r$ runs through the intermediate quantities. Only the output index $i$ and the input index $j$ remain.

#worked(2,"Two orders at once",[
  Use the workshop of Section 3. Each column of $B$ is a different kit order. Find $A B$ and interpret entry $(2,1)$.
  $ A=mat(2,1,3;1,4,2), quad B=mat(3,0;2,1;1,2). $
],[
  The shapes are $2 times 3$ and $3 times 2$, so the result has size $2 times 2$.
  $ A B=mat(6+2+3,0+1+6;3+8+2,0+4+4)=mat(11,7;13,8). $
  Row 2 records cutting minutes. Column 1 represents the first order. Its cutting time is 13 minutes.
])
#task(2)[Append the order $(1,0,3)$ to $B$. Predict the new product size and calculate only its new column. Is the reverse product defined after this change?]

#pagebreak()
*Does the order matter?*

Let $S$ double horizontal coordinates and let $R$ rotate the plane through $90 degree$ anticlockwise about the origin.
$ S=mat(2,0;0,1), quad R=mat(0,-1;1,0). $
The first sends $(x,y)$ to $(2x,y)$ and the second sends it to $(-y,x)$. Before looking at the figure, follow the point $(1,0)$ through the two possible sequences.

#picture("order.svg",[The orange dot follows the same corner of the original square. One grid interval represents one unit.])

#worked(3,"Which side is longer?",[
  Compute both products. Identify the one that stretches the square before turning it.
],[
  Apply each left factor to the columns of the right factor.
  $ R S=mat(0,-1;2,0), quad S R=mat(0,-2;1,0). $
  In $R S$, the first column sends $(1,0)$ to $(0,2)$. The original horizontal stretch now points upwards. In $S R$, the same corner ends at $(0,1)$. The two matrices differ even though both images have area 2.
])
#task(3)[Track $(1,1)$ through both sequences. Find a nonzero vector on which $R S$ and $S R$ agree, or explain why none exists.]

Matrix multiplication need not commute. Parentheses are a different issue. For compatible products, $A(B C)=(A B)C$ because both sides send every input $x$ to $A(B(C x))$. In particular they agree on every standard basis vector, so their columns agree. This is the *associative law*.

#pagebreak()
#h2[Identity and inverse]
What matrix leaves every input unchanged? Its columns must be the original standard basis vectors. The *identity matrix* $I_n$ of size $n times n$ has ones along the main diagonal and zeros elsewhere. For instance,
$ I_3=mat(1,0,0;0,1,0;0,0,1), quad I_3 vec(a,b,c)=vec(a,b,c). $
For an $m times n$ matrix $A$, both $I_m A=A$ and $A I_n=A$. On the left we leave the outputs alone. On the right we leave the inputs alone.

#worked(4,"Undoing a stretch",[
  Find a matrix $T$ that undoes the stretch $S$ from Example 5.3. Check both orders.
],[
  Halve the horizontal coordinate and keep the vertical one.
  $ T=mat(1/2,0;0,1), quad T S=mat(1,0;0,1)=S T. $
  The first entry of either product is $2(1/2)=1$. The other diagonal entry remains 1. Both products leave every point unchanged.
])
#task(4)[Find the inverse movement for the quarter-turn $R$. Write its matrix and multiply in both orders. How many anticlockwise quarter-turns give this reverse movement?]

For a square matrix $A$, a matrix $B$ with $B A=A B=I$ is called its *inverse*. We write $B=A^(-1)$. Such an $A$ is *invertible*. A square matrix without an inverse is *singular*.

The inverse is unique. Suppose $B$ and $C$ both undo $A$. Insert the identity $A C$ to the right of $B$ and regroup.
$ B=B I=B(A C)=(B A)C=I C=C. $
The exponent $-1$ refers to undoing the entire transformation. Taking reciprocals entry by entry would already fail for the zero entries in our stretch matrix.

#pagebreak()
*Undoing a sequence*

To reverse a journey, start by undoing its final leg. If both $A$ and $B$ are invertible square matrices of the same size, the reverse of $A B$ is
$ (A B)^(-1)=B^(-1)A^(-1). $
Indeed, $B^(-1)A^(-1)A B=B^(-1)I B=I$. In the reverse multiplication the middle pair is $B B^(-1)$ and the product is again $I$.

#worked(5,"Recovering a point",[
  A point was stretched by $S$ and then rotated by $R$. Its final coordinates are $(-3,4)$. Find its original position. What would the wrong order give?
],[
  First turn clockwise, sending $(-3,4)$ to $(4,3)$. Then halve the horizontal component to obtain $(2,3)$. Indeed, $R S vec(2,3)=vec(-3,4)$.

  Halving first would give $(-3/2,4)$ and turning clockwise would give $(4,3/2)$. Applying the original transformation to this candidate gives $(-3/2,8)$, which fails the check.
])
#task(5)[Write $S^(-1)R^(-1)$ explicitly. Use it to recover an input whose image under $R S$ is $(5,-6)$. Verify by going forwards.]

#worked(6,"An operation that cannot be undone",[
  Can $P=mat(1,0;0,0)$ have an inverse?
],[
  Both $(2,1)$ and $(2,7)$ map to $(2,0)$. An inverse applied to $(2,0)$ would have to return both original inputs. A matrix produces only one output per input, so this is impossible. The second coordinate has been lost.
])
#task(6)[Find two different vectors that $H=mat(1,2;2,4)$ sends to zero. Give a vector that is impossible to obtain as an output, and explain why.]

#pagebreak()
#h2[Solving with pivots]
If $A$ is invertible, multiply $A x=b$ on the left by $A^(-1)$ to obtain $x=A^(-1)b$. This formula tells us the solution exists and is unique. How much work is needed to find it?

Consider two meters reporting a mixture of two signals. The first reads twice the first signal plus the second. The other reads the first signal plus three times the second. Their measurement matrix is
$ G=mat(2,1;1,3). $

#worked(7,"One pair of readings",[
  The meters report $(7,11)$. Recover both signals by elimination.
],[
  Put the coefficient 1 at the top by swapping rows. Subtract twice the new first row from the second.
  $ mat(2,1,7;1,3,11,augment:#2)
    quad arrow.r quad mat(1,3,11;2,1,7,augment:#2)
    quad arrow.r quad mat(1,3,11;0,-5,-15,augment:#2). $
  The second signal is 3 and the first is $11-3(3)=2$. Check $2(2)+3=7$ and $2+3(3)=11$. We used two pivots and never needed the entries of the inverse.
])
#task(7)[Use the same row operations on the readings $(4,7)$. Which parts of the calculation change? Check both recovered signals.]

To find the whole inverse, ask a larger question. Which input produces $e_1$, and which produces $e_2$? If the answers are $u$ and $v$, a matrix $X$ with these columns satisfies
$ G X=mat(1,0;0,1). $
We can solve the two systems together by appending both right-hand sides to $G$. Each row operation acts on both at once. The vertical line will now separate two *blocks* of columns.

#pagebreak()
#worked(8,"Two right-hand sides at once",[
  Reduce $[G mid I_2]$ to find $G^(-1)$. Check both columns of the result.
],[
  Swap the rows and subtract twice the new first row from the second.
  $ mat(2,1,1,0;1,3,0,1,augment:#2)
    quad arrow.r quad mat(1,3,0,1;0,-5,1,-2,augment:#2). $
  Divide row 2 by $-5$. Subtract three times this new row from row 1.
  $ mat(1,3,0,1;0,1,-1/5,2/5,augment:#2)
    quad arrow.r quad mat(1,0,3/5,-1/5;0,1,-1/5,2/5,augment:#2). $
  The result on the right is $G^(-1)=1/5 mat(3,-1;-1,2)$. To check, apply $G$ to its two columns.
  $ G vec(3/5,-1/5)=vec(1,0), quad G vec(-1/5,2/5)=vec(0,1). $
  These are the columns of $I_2$. Multiplication in the opposite order also gives $I_2$, since the two rows of the proposed inverse produce $(1,0)$ and $(0,1)$ against the columns of $G$.
])
#task(8)[Use the inverse to check Example 5.7. Then find the input change that makes the first meter reading rise by one while the second stays fixed. Which column supplies the answer?]

Why does this method work for a general square matrix? Suppose row operations turn $A$ into $I$. For an arbitrary right-hand side $b$ the same operations then give a uniquely determined $x$. Applying the procedure separately to the columns of $I$ gives a matrix $X$ satisfying $A X=I$. For any input $v$, the equation $A x=A v$ has the unique solution $v$. Since $X A v$ also solves it, $X A v=v$ for every $v$. Thus $X A=I$ too.

For one right-hand side, reduce $[A mid b]$ directly. Forming the full inverse solves a whole set of additional systems. When several readings are available, the same elimination steps can be applied to all their columns.

#pagebreak()
#h2[Signed area and volume]
Look again at $G$. Its columns are $u=(2,1)$ and $v=(1,3)$. The unit square has corners $0,e_1,e_2,e_1+e_2$. Under $G$ these become $0,u,v,u+v$. The result is a parallelogram.

#picture("area.svg",[The image lies in a three-by-four rectangle. The blue and orange edges are the images of the two coordinate directions.])

#worked(9,"Counting the area left inside",[
  Find the area of the image by subtracting the four triangles and the two shaded corner squares.
],[
  The rectangle has area $3 times 4=12$. Two shallow triangles each have area $1/2(2)(1)=1$. The two steep triangles each have area $1/2(1)(3)=3/2$. The two shaded unit squares also lie outside the parallelogram. The remaining area is
  $ 12-2(1)-2(3/2)-2(1)=5. $
  The unit square has become a region with five times its original area.
])
#task(9)[Check the four image corners by multiplying by $G$. If we exchange the two columns, which corners change their positions in the ordered list? Does the enclosed region change?]

Ordinary area does not record the order of the two edges. Look along the first edge from the origin. Does the second edge point to its left or to its right? A sign will capture this orientation.

#pagebreak()
Write the columns of a general plane matrix as $u=(a,c)$ and $v=(b,d)$. Rotate $u$ anticlockwise by a quarter-turn to get $n=(-c,a)$. For $u != 0$, the vector $n/norm(u)$ has length one and points to the left of $u$. Taking its dot product with $v$ gives the signed height of the parallelogram. This follows from the cosine formula in Section 2.

Multiply the base length by that signed height. The length cancels, leaving
$ norm(u) ((n dot v)/norm(u))=n dot v=-c b+a d. $
This expression is the *determinant* in two dimensions.
$ det mat(a,b;c,d) = a d-b c. $
For $u=0$, the same formula gives zero, agreeing with the collapsed figure. The absolute value is the area. A positive determinant preserves orientation and a negative one reverses it.

#picture("sign.svg",[From left to right, a positive orientation, the opposite order of the same edges, and collapse onto a line.])

#worked(10,"Same area, different signs",[
  Compare $G$, the matrix formed by swapping its columns, and $H$ from Activity 5.6.
],[
  $ det G=2(3)-1(1)=5, quad det mat(1,2;3,1)=1-6=-5. $
  The two areas agree. The order of the edges is reversed. For $H$ we get $1(4)-2(2)=0$. Its second column is twice the first, so the image has no width across the line.
])
#task(10)[Find the determinants of the stretch $S$, rotation $R$ and reflection $J=mat(-1,0;0,1)$. Which preserve area? Which reverse orientation?]

#pagebreak()
*The same idea in three dimensions*

A $3 times 3$ matrix sends the unit cube to a parallelepiped. Its three columns give the edges starting at the origin. The absolute determinant is the volume. Its sign records whether the ordered directions keep or reverse the original handedness.

#picture("volume.svg",[The third edge leans to the right. The perpendicular height is 4, regardless of that sideways shift.])

#worked(11,"A leaning box",[
  Find the volume of the image under $U=mat(2,0,1;0,3,0;0,0,4)$. Predict the effect of reversing the third edge.
],[
  The first two columns form a rectangular base of area $2(3)=6$. The third column $(1,0,4)$ rises four units above that base. Volume is base area times perpendicular height, hence $6(4)=24$. Sliding the top sideways by one unit leaves the height unchanged. The determinant is $+24$. Negating the third edge gives the same volume with determinant $-24$.
])
#task(11)[Replace the third column by $(7,-2,-5)$. Find the volume and determinant. Then change the last coordinate to zero. Explain what the three columns now have in common.]

In higher dimensions we can still calculate a determinant without drawing a picture. The next subsection gives two methods. One reduces the dimension, while the other uses the row operations you already know.

#pagebreak()
#h2[Expansion and row rules]
Begin with a $3 times 3$ matrix. Delete row $i$ and column $j$. The determinant of what remains is the *minor* $M_(i,j)$. Attach a sign to obtain the *cofactor* $C_(i,j)=(-1)^(i+j) M_(i,j)$. The signs alternate as on a chessboard, starting with a plus at the top left.
$ mat(+,-,+;-,+,-;+,-,+) $
To expand along a row, multiply each entry in the row by its cofactor and add. The same rule works down any column. For a one-by-one matrix the determinant is its only entry. Repeated expansion therefore reduces any square determinant to arithmetic.

#worked(12,"Choosing a sparse row",[
  Find $det K$ for $K=mat(0,2,1;1,1,0;2,0,3)$ by expanding along row 1.
],[
  The first term vanishes. At position $(1,2)$ delete the top row and middle column. This leaves $mat(1,0;2,3)$, with determinant 3. The cofactor sign is negative. At $(1,3)$ we keep $mat(1,1;2,0)$, with determinant $-2$ and a positive cofactor sign. Thus
  $ det K=0-2(3)+1(-2)=-8. $
  The negative sign tells us that the image reverses orientation. A unit cube has image volume 8.
])
#task(12)[Expand the same determinant down column 3. Write each nonzero term with its sign and minor. Why is the answer independent of how many zero terms you skipped?]

A *triangular matrix* has zeros everywhere below the diagonal or everywhere above it. For an upper triangular matrix, expansion down the first column leaves only the top entry times a smaller triangular determinant. Repeating gives the product of all diagonal entries. The lower triangular case follows by expanding along the top row. This also checks the volume calculation for $U$ in Example 5.11.

#pagebreak()
*Keeping track of row operations*

In Section 4 we used row operations to preserve solutions. Their effects on a determinant differ. Keep a record of every swap and scaling.

#align(center,table(columns:(62mm,54mm),inset:6pt,stroke:.5pt+white,
 fill:(x,y)=>if y==0 {rgb("#225B94")} else if calc.odd(y) {rgb("#EAF2FA")} else {rgb("#F5F8FC")},
 text(fill:white,weight:"bold")[Change to the matrix],text(fill:white,weight:"bold")[New determinant],
 [Interchange two different rows.],[$-det A$],
 [Multiply one row by $k$.],[$k det A$],
 [Add a multiple of another row.],[$det A$],
))

Here is a way to understand the last rule. Cofactor expansion along a row is linear in that row because the deleted row cannot enter its own minors. Replacing $R_i$ by $R_i+k R_j$ therefore gives the old determinant plus $k$ times a determinant with two identical rows. Swapping those identical rows leaves the array unchanged but reverses the sign. That determinant must be zero.

#worked(13,"A second route to the same determinant",[
  Use elimination on $K$. Keep the first pivot nonzero and avoid row scaling.
],[
  Swap rows 1 and 2, then subtract twice the new first row from row 3.
  $ mat(1,1,0;0,2,1;0,-2,3)
    quad arrow.r quad mat(1,1,0;0,2,1;0,0,4). $
  The last move added row 2 to row 3. The triangular determinant is $1(2)(4)=8$. Only the initial swap changed the determinant. Hence $-det K=8$ and $det K=-8$, agreeing with the expansion.
])
#task(13)[A student starts with $D$, swaps two rows and divides a row by 3. Row replacements then produce an upper triangular matrix with diagonal entries $1,2,5$. Recover $det D$.]

#pagebreak()
*Combining area and volume factors*

For square matrices of the same size the product rule is
$ det(A B)=det(A)det(B). $
Think of transforming a region first by $B$, then by $A$. The two scale factors multiply. Two reversals restore orientation. There is also an algebraic explanation using the row rules.

Each row operation on $A$ produces exactly the same row operation on $A B$ when $B$ stays fixed. This follows from the row formula for matrix multiplication. Reduce $A$ by reversible row operations. If $A$ reaches the identity, then $A B$ reaches $B$. Both determinants have been multiplied by the same nonzero factor $q$. Thus $q det A=1$ and $q det(A B)=det B$. Eliminating $q$ gives the rule. If a zero row appears in the reduced $A$, the same row is zero in the transformed $A B$. Both original determinants must then vanish, so the rule still holds.

#worked(14,"Checking a composite transformation",[
  Apply the meter matrix $G$ and then reflect horizontally using $J$ from Activity 5.10. Predict the signed area factor. Check using the matrix itself.
],[
  $ det(J G)=(-1)(5)=-5. $
  Left multiplication by $J$ changes the sign of the first row.
  $ J G=mat(-2,-1;1,3), quad det(J G)=-6+1=-5. $
  The reflection changes orientation and preserves the area of the image under $G$.
])
#task(14)[Predict $det(G^(-1))$ using $G G^(-1)=I_2$. Verify with the matrix from Example 5.8. Why would multiplying each entry of a two-by-two matrix by 2 multiply its determinant by 4?]

#pagebreak()
#h2[Invertibility tests]
For a real $n times n$ matrix $A$, the following statements are equivalent. Each is a different way to recognise the same situation.

+ $A$ has a pivot in every column.
+ The reduced row echelon form of $A$ is $I_n$.
+ For every $b in RR^n$, the system $A x=b$ has exactly one solution.
+ $A$ has an inverse.
+ The only solution of $A x=0$ is $x=0$.
+ $det A != 0$.

To see the connections, start with $n$ pivots. In a square array this fills all rows as well as all columns. Reduction gives $I_n$ and solves every right-hand side uniquely. Example 5.8 shows how the same reduction constructs an inverse. An inverse forces $x=A^(-1)b$ and in particular gives only the zero solution when $b=0$.

With a missing pivot, a homogeneous system has a free variable. Choosing that variable equal to 1 gives a nonzero solution, so no inverse exists. Echelon form then has a zero row. The determinant is zero because reversible row operations multiply it only by nonzero factors. With all pivots present, reduction gives the identity, whose determinant is 1. This completes the link.

#worked(15,"Recognising the exceptional case",[
  For which real values of $t$ is $A_t=mat(1,2;t,6)$ invertible? What happens at the exceptional value?
],[
  We have $det A_t=6-2t$. This vanishes only at $t=3$. At that value the second row is three times the first. The input $(-2,1)$ gives zero. Every attainable output has its second component equal to three times its first.
])
#task(15)[For $t=3$, solve $A_t x=(4,12)$ and $A_t x=(4,11)$. Explain why a zero determinant alone cannot tell these cases apart.]

#pagebreak()
*An explicit formula for two unknowns*

For a two-by-two matrix we can see exactly where the determinant enters the inverse. Multiply the following matrices and notice how the off-diagonal entries cancel.
$ mat(a,b;c,d) mat(d,-b;-c,a)
 =mat(a d-b c,-a b+b a;c d-d c,a d-b c). $
The product is $(a d-b c)I_2$. Reversing the order gives the same result. If $a d-b c != 0$, divide by that number to obtain
$ mat(a,b;c,d)^(-1)=1/(a d-b c) mat(d,-b;-c,a). $

#worked(16,"Two receipts revisited",[
  For $P=mat(1,10;1,30)$ find the inverse. What feature of the two orders makes it possible to recover the prices?
],[
  The determinant is $30-10=20$. Hence
  $ P^(-1)=1/20 mat(30,-10;-1,1). $
  The second row subtracts the bills and divides by the difference in page counts. Applied to $(4.70,11.70)$ it gives $7/20=0.35$. The first row gives $(141-117)/20=1.20$. Equal page counts would give determinant zero.
])
#task(16)[For two jobs of $m$ and $n$ pages with prices $u$ and $v$, derive both charges from the inverse. State exactly when this is possible.]

*Further study.* For $A x=b$ with $det A != 0$, Cramer's rule gives $x_j=det(A_j)/det(A)$, where $A_j$ replaces column $j$ of $A$ by $b$. For the page rate, replacing the second column gives determinant $11.70-4.70=7$, hence $7/20$. Activity 5.16 gives the same quotient by direct multiplication. Exercise 5.12 lets you compare this shortcut with elimination.

#pagebreak()
#h2(numbered:false,outlined:false)[Summary]
- Column $j$ of $A B$ is $A b_j$. The rightmost factor acts first. A product may change if the order is reversed.
- An inverse undoes a square matrix. Reverse the order of the factors when undoing a sequence.
- Solve $A x=b$ directly by elimination. To construct an inverse, reduce $[A mid I]$ and check that the left block reaches $I$.
- A determinant measures signed scaling. Its absolute value gives the area or volume of the image of the unit square or cube.
- A swap reverses the sign, scaling one row scales the determinant, and adding a multiple of another row leaves it unchanged.
- For a square matrix, a nonzero determinant, a pivot in every column and unique solvability for every right-hand side are equivalent.

#h2(numbered:false)[Exercises]
#prompt("5.1")[Let $A=mat(1,2,-1;0,3,1)$ and $B=mat(2,1;1,0;0,-1)$. Predict the sizes of both products. Compute $A B$ and the second column of $B A$.]
#prompt("5.2")[Use $S$ and $R$ from Example 5.3. Compute $R^2$, $R^4$ and $R^(-1)S R$. What does the last product do to the axes?]
#prompt("5.3")[Let $T=mat(1,2;0,1)$. Describe its action on $(x,y)$. Undo the action in coordinates, write the inverse matrix and verify both products.]
#prompt("5.4")[Solve $3x+y=8$ and $x+2y=6$ by elimination. Find the inverse of the coefficient matrix separately and check the result.]
#prompt("5.5")[Use row operations on $[A mid I]$ for $A=mat(1,2;2,5)$. Check the candidate inverse by multiplication. What fails if the bottom right entry is changed to 4?]

#pagebreak()
#prompt("5.6")[The edges of a parallelogram are $(3,1)$ and $(-1,2)$. Compute its signed area, then the area of the triangle with vertices at the origin and the two tips. Predict the effect of exchanging the edges.]
#prompt("5.7")[For $V=mat(2,1,0;0,-3,4;0,0,5)$, find the determinant and image volume of the unit cube. Predict the effect of interchanging two rows, then multiplying one row by $-2$.]
#prompt("5.8")[Find the determinant of the assembly matrix from Section 4 by expansion along the first row and by row replacement. Why does this establish uniqueness before the stock totals are known?
$ W=mat(1,1,1;2,3,1;1,3,2). $]
#prompt("5.9")[Suppose $A$ and $B$ are real three-by-three matrices with $det A=-2$ and $det B=5$. Calculate $det(A B)$, $det(B A)$, $det(2A)$ and $det(A^(-1)B)$. Does equality of the first two numbers prove that the products agree?]
#prompt("5.10")[Determine all $t$ for which $D_t=mat(1,t,0;0,2,1;0,4,t)$ is singular. At each such value exhibit a nonzero input mapped to zero.]
#prompt("5.11")[A two-by-three matrix has a pivot in each row. Is every two-component output attainable? Can an attainable output have a unique input? Explain why the square-matrix tests require care here.]
#prompt("5.12")[Return to $K=mat(0,2,1;1,1,0;2,0,3)$ and take $b=(7,3,11)$.
  + Swap the first two equations. Predict the sign of the new determinant. Calculate it by elimination.
  + Apply the same row moves to the right-hand side and solve $K x=b$ without forming the inverse. Check all three readings.
  + As an optional check, use Cramer's rule on the original system to recover just the third component.
]

#h2(numbered:false,outlined:false)[Looking ahead]
The changes hidden by a singular matrix have a useful property. If $A u=0$ and $A v=0$, then $A(s u+t v)=0$ for every pair of scalars. In Section 6 this observation will lead us to subspaces and span.
