#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let worked(n,title,question,answer) = block(breakable:false)[
  #example("7."+str(n),title:title,solution:answer)[#question]
]
#let task(n,body) = block(breakable:false)[#activity("7."+str(n))[#body]]
#let picture(file,caption) = block(breakable:false)[
  #align(center,image(file,width:98%))
  #align(center,text(size:9pt,caption))
]
#let sp = math.op("span")
#let col = math.op("Col")
#let row = math.op("Row")
#let nul = math.op("Null")
#let rk = math.op("rank")
#h1[Independence, bases and dimension]
A monitoring station stores four channels. The engineer suspects that two could be reconstructed exactly from the others. How could we choose which channels to keep? What evidence would justify discarding a channel on future readings?

In this section we will distinguish the number of entries we record from the number of independent choices those entries represent. We begin with the mixer from Section 6.

#h2[Dependence relations]
The two stored signals were $u=(1,0,1)$ and $v=(0,1,1)$. A third recording $w=(1,1,2)$ is now available. It differs from both originals. But setting both original gains to 1 already produces $w$.

#picture("signals.svg",[At each instant the height of the third signal equals the sum of the other two heights.])

#worked(1,"Two recipes for one signal",[
  Produce the target $(3,4,7)$ twice, first using only $u$ and $v$, then using one copy of $w$.
],[
  The first two components suggest $3u+4v$. Its last component is $3+4=7$. Since $w=u+v$, remove one copy of each original signal and replace them by $w$.
  $ 3u+4v=2u+3v+w. $
  Subtracting the second recipe from the first gives $u+v-w=0$. We have produced the zero signal using gains that are not all zero.
])
#task(1)[Use two copies of $w$ to make the same target. Now use $t$ copies, where $t$ may be any real number. Write the other two gains in terms of $t$.]

#pagebreak()
A *linear relation* among $v_1,dots.c,v_k$ is an equation
$ a_1 v_1+dots.c+a_k v_k=0. $
Choosing every coefficient zero always works. This is the *trivial relation*. A list is *linearly independent* if this is the only relation. It is *linearly dependent* if there is a relation with at least one nonzero coefficient. The zero on the right is the zero vector of the space.

#worked(2,"Proving independence",[
  Show that the two original signals $u,v$ are independent.
],[
  Suppose $a u+b v=0$. Comparing entries gives
  $ (a,b,a+b)=(0,0,0). $
  The first entry forces $a=0$ and the second forces $b=0$. The last entry then holds automatically. We have ruled out every nontrivial relation.
])
#task(2)[Prove that $u,w$ are also independent. Does this change your conclusion about the list $u,v,w$?]

Repeated vectors give a relation by subtraction. A zero vector alone gives a relation with coefficient 1.

#worked(3,"No pair points along the same line",[
  Test $(1,0)$, $(0,1)$ and $(2,-3)$ for independence. Can a comparison of pairs settle the question?
],[
  No pair consists of multiples. Yet $2(1,0)-3(0,1)-(2,-3)=(0,0)$. The three vectors are dependent.
])
#task(3)[The polynomials $1+t$, $1-t$ and $1$ are pairwise independent. Find a relation involving all three. Which polynomial could you remove while keeping the same span?]

#pagebreak()
*Using elimination to test a list*

When the vectors are columns of $A$, the coefficient list becomes an unknown column $c$. The relation is just $A c=0$. A pivot in every coefficient column forces $c=0$. A free variable gives a nonzero solution by setting one free value to 1 and the others to zero.

#worked(4,"Reading a relation from the pivots",[
  Test the three columns of
  $ A=mat(1,2,0;1,3,1;2,5,1). $
  Give an explicit relation if one exists.
],[
  Subtract row 1 from row 2 and twice row 1 from row 3. The two lower rows now agree. Subtract row 2 from row 3, then clear the 2 above the second pivot.
  $ mat(1,2,0;0,1,1;0,1,1) quad arrow.r quad mat(1,0,-2;0,1,1;0,0,0). $
  We have omitted the right-hand column of zeros because every operation preserves it. Set $c_3=t$. Then $c_1=2t$ and $c_2=-t$. Taking $t=1$ gives
  $ 2 vec(1,1,2)-vec(2,3,5)+vec(0,1,1)=vec(0,0,0). $
  Equivalently, column 3 is column 2 minus twice column 1.
])
#task(4)[Change the bottom right entry of $A$ from 1 to 2. Repeat the elimination. Is the old relation still valid? Could another nontrivial relation work?]

There is a useful shortcut for any $m times n$ matrix with $n>m$. There can be at most $m$ pivots, so at least one coefficient is free. More than $m$ vectors in $RR^m$ must be dependent. Fewer vectors can also be dependent. Their number alone does not decide that case.

#pagebreak()
#h2[Spanning bases]
Suppose we want enough signals to produce every member of a space $V$, with no ambiguity about the gains. We need two properties.

- *Spanning* means that every vector in $V$ has at least one representation.
- *Independence* ensures that each vector has at most one representation.

A list in $V$ with both properties is a *basis* of $V$. To see why independence gives uniqueness, suppose two coefficient lists produce the same vector. Subtract their expressions.
$ sum_(i=1)^k a_i v_i=sum_(i=1)^k b_i v_i
  quad arrow.r.double quad sum_(i=1)^k (a_i-b_i)v_i=0. $
Independence forces $a_i-b_i=0$ for every $i$. Conversely, any nontrivial relation supplies a second representation of zero. Thus a basis gives exactly one representation of every vector.

#worked(5,"A basis for which space?",[
  Consider $u=(1,0,1)$ and $v=(0,1,1)$. Are they a basis of $RR^3$? Are they a basis of the plane $W$ defined by $z=x+y$?
],[
  Example 7.2 proves independence. Every vector in $W$ has the form $(x,y,x+y)=x u+y v$. This proves spanning of $W$, so the pair is a basis of $W$.

  But $(0,0,1)$ fails the plane equation. No combination of the pair can produce it. They do not span $RR^3$.
])
#task(5)[Does the pair $u,w$ from Activity 7.2 also form a basis of $W$? Express $(x,y,x+y)$ using just $u$ and $w$.]

The standard basis of $RR^n$ is the list $e_1,dots.c,e_n$ from Section 3. Its combination with coefficients $x_1,dots.c,x_n$ gives exactly $(x_1,dots.c,x_n)$. Existence and uniqueness follow by reading each entry.

#pagebreak()
*Removing a vector or adding one*

A nontrivial relation tells us which vectors can be discarded. Choose a term with a nonzero coefficient. Move the other terms to the opposite side and divide by that coefficient. This expresses the chosen vector using the others, so any occurrence of it can be replaced. Never divide by a coefficient that might be zero.

#worked(6,"What can safely be deleted?",[
  Let $a=(1,0,0)$, $b=(2,0,0)$ and $c=(0,1,0)$. Which individual vectors can we remove without changing the span?
],[
  The relation $2a-b+0c=0$ gives $b=2a$ or $a=b/2$. Either $a$ or $b$ can be removed. But every mixture of $a,b$ has zero second component, so neither can replace $c$. Removing both $a$ and $b$ at once would also lose a direction.
])
#task(6)[From the polynomials $1,t,1+t,t^2$, keep a basis for $cal(P)_2$ that includes $1+t$ but excludes $t$. Justify spanning and independence.]

We can also extend an independent list by adjoining a vector outside its span. In a relation involving that new vector, a nonzero coefficient on it would express it using the old list. This contradicts our choice. Its coefficient must therefore vanish. Independence of the old list forces all remaining coefficients to vanish too.

#worked(7,"Adding one missing direction",[
  Extend the basis of $W$ in Example 7.5 to a basis of $RR^3$.
],[
  Take $e_3=(0,0,1)$, which lies outside $W$. The extended list is independent by the preceding argument. For every triple,
  $ (x,y,z)=x u+y v+(z-x-y)e_3. $
  Thus the extended list spans the entire space.
])
#task(7)[Could you use $e_1$ instead of $e_3$? Test membership in $W$, then find coefficients for a general triple in the order $u,v,e_1$.]

#pagebreak()
#h2[Coordinates]
An ordered basis acts like a set of labelled controls. If $cal(B)=(b_1,dots.c,b_k)$ and $x=c_1 b_1+dots.c+c_k b_k$, the *coordinate vector* of $x$ relative to $cal(B)$ is
$ [x]_cal(B)=vec(c_1,dots.c,c_k). $
The brackets ask for the coefficients in the indicated order. Changing the order changes the meaning of each position.

#picture("coordinates.svg",[Both paths end at the same point. The left path uses the standard directions. The right path uses diagonal steps.])

#worked(8,"One point, two descriptions",[
  Take $b_1=(1,1)$, $b_2=(-1,1)$ and $x=(2,4)$. Find the coordinates of $x$ in $cal(B)=(b_1,b_2)$.
],[
  The columns have determinant $1(1)-(-1)(1)=2$, so they form a basis of the plane. Solve
  $ c_1-c_2=2, quad c_1+c_2=4. $
  Adding gives $2c_1=6$, so $c_1=3$ and $c_2=1$. Hence $[x]_cal(B)=vec(3,1)$. Reconstructing gives $3(1,1)+(-1,1)=(2,4)$. The arrow itself has stayed fixed.
])
#task(8)[Find the coordinates of $(4,2)$ in the same basis. Interpret the sign of the second coefficient geometrically. Then reverse the basis order and write the new coordinates.]

#pagebreak()
Put the basis vectors in the columns of $B$. To reconstruct $x$, compute $B [x]_cal(B)$. To find its coordinates, solve $B c=x$. A rectangular matrix works too, provided $x$ belongs to the span.

#worked(9,"Two coordinates for a three-entry signal",[
  Use $cal(C)=(u,v)$ from Example 7.5. Find coordinates for $(5,-2,3)$ and decide whether $(5,-2,4)$ also has coordinates in $cal(C)$.
],[
  The combination $a u+b v=(a,b,a+b)$ forces $a=5$ and $b=-2$. The final row checks $5-2=3$. The coordinate pair is $(5,-2)$, although the signal has three entries.

  With final reading 4 the first two equations give the same coefficients, but the last would say $3=4$. That signal has no representation in this plane.
])
#task(9)[In the ordered basis $(u,w)$ of $W$, find the coordinates of $(5,-2,3)$. Compare them with Example 7.9 and reconstruct the signal.]

#worked(10,"A polynomial in a shifted basis",[
  Use the ordered list $cal(D)=(1,t-1,(t-1)^2)$ to represent $p(t)=t^2+2t+3$.
],[
  Put $s=t-1$. Then $t=s+1$ and
  $ p(t)=(s+1)^2+2(s+1)+3=6+4s+s^2. $
  The coordinate vector is $(6,4,1)$ in the indicated order. The same substitution turns any polynomial of degree at most two into a unique polynomial of degree at most two in $s$. Substituting back recovers the original. This proves the basis claim.
])
#task(10)[Find the coordinates of $t^2-1$ in $cal(D)$. Why must the first coordinate equal the value of the polynomial at 1?]

#pagebreak()
#h2[Dimension]
The plane $W$ has several bases. Can one basis of a space be longer than another? Our answer will allow us to count independent directions without choosing a preferred basis.

*Comparison principle.* If $m$ vectors span a real vector space $V$, every independent list in $V$ has at most $m$ members.

To prove this, let $s_1,dots.c,s_m$ span $V$. Suppose we have $n>m$ vectors $v_1,dots.c,v_n$ in $V$. For each $v_j$ choose one representation in terms of the spanning list. Put its coefficients in column $j$ of a matrix $C$. We now have $m$ rows and $n$ columns.

Since $n>m$, elimination gives a nonzero solution $a$ of $C a=0$. In the combination $a_1 v_1+dots.c+a_n v_n$, the coefficient of each $s_i$ after substitution is precisely entry $i$ of $C a$. All these entries vanish. Thus we have a nontrivial relation between the $v_j$, proving the claim.

#worked(11,"Seeing the proof in a polynomial space",[
  Use the spanning list $1,t$ to find a dependence among $p=1+t$, $q=1-t$ and $r=2+3t$.
],[
  The coefficient matrix is $C=mat(1,1,2;1,-1,3)$. To solve $C a=0$, take $a_3=2$. The remaining equations are $a_1+a_2=-4$ and $a_1-a_2=-6$. Hence $a_1=-5$, $a_2=1$. Check
  $ -5(1+t)+(1-t)+2(2+3t)=0. $
  Three polynomials of degree at most one cannot be independent, even if their graphs are three distinct lines.
])
#task(11)[Suppose $p_1,p_2,p_3,p_4$ all belong to $cal(P)_2$. What size coefficient matrix would the proof produce using $1,t,t^2$? Why must the homogeneous system have a free variable?]

#pagebreak()
Now compare two finite bases of the same space. If their lengths are $m$ and $n$, the first spans while the second is independent, so $n <= m$. Interchange the roles of the lists to obtain $m <= n$. Therefore $m=n$.

The *dimension* of a finite-dimensional vector space $V$, written $dim V$, is the number of members of any basis. The zero space has the empty list as its basis and dimension zero. The list containing just the zero vector is dependent.

#worked(12,"Counting independent choices",[
  Find the dimensions of $cal(P)_2$, the symmetric two-by-two matrices, and the plane $W$ from Example 7.5.
],[
  A polynomial $a+b t+c t^2$ has three uniquely determined coefficients. The basis $1,t,t^2$ gives dimension 3.

  A symmetric matrix has four entries but the off-diagonal ones agree. In
  $ mat(a,b;b,c)=a mat(1,0;0,0)+b mat(0,1;1,0)+c mat(0,0;0,1) $
  each coefficient can be read from the matrix. This gives a basis of three matrices. Finally, $W$ has basis $u,v$ and dimension 2, despite having three components per vector.
])
#task(12)[Find the dimensions of $RR^(2 times 3)$ and the subspace of matrices in it whose two rows agree. Explain how to construct a basis in each case.]

Two shortcuts follow in a space of dimension $n$.

- An independent list with $n$ members already spans. Otherwise we could add a vector outside its span, contradicting the comparison principle.
- A spanning list with $n$ members is independent. Otherwise we could delete a redundant member, leaving fewer than $n$ spanning vectors, again impossible.

The count matters only after one of the two properties has been established. Having exactly $n$ vectors by itself is insufficient.

#pagebreak()
#h2[Row and column spaces]
Return to the monitoring station. The matrix below stores three successive sample times as rows and four sensor channels as columns. Assume the displayed numbers are exact.

#picture("sensors.svg",[Each trace is a column of the data matrix. The three dots correspond to the same three times in every panel.])

$ A=mat(1,2,0,1;0,0,1,1;1,2,1,2). $

The *column space* $col(A)$ is the span of the four channel histories in $RR^3$. The *row space* $row(A)$ is the span of the three simultaneous readings in $RR^4$, treating each row as a four-entry vector. These spaces answer different questions. The column space concerns possible combinations of channels over time. The row space concerns patterns across channels.

#worked(13,"Which readings are repeated information?",[
  Denote the columns by $c_1,dots.c,c_4$. Find two channels from which the complete data table can be reconstructed.
],[
  The second trace is twice the first. The fourth is the sum of the first and third.
  $ c_2=2c_1, quad c_4=c_1+c_3. $
  Keep $c_1=(1,0,1)$ and $c_3=(0,1,1)$. They are the independent signals $u,v$ used throughout this section. Their span contains every column, so they form a basis of $col(A)$.
])
#task(13)[Could we keep channels 2 and 4 instead? Express the other two using these channels. Which pair would definitely be insufficient?]

#pagebreak()
*What elimination preserves*

For a large table we need a method that works without spotting patterns. Subtract row 1 and then row 2 from row 3. The first two rows are already in reduced form.

#picture("pivots.svg",[Locate the pivots on the right. Read the selected channel histories from columns 1 and 3 on the left.])

Every new row is a combination of old rows. Since each row operation can be reversed, each old row is also a combination of new rows. The row space is unchanged. Nonzero rows of a reduced matrix are independent because their pivot columns isolate the coefficients of any relation. Hence these rows form a basis of the row space.

#worked(14,"Where should we take the basis vectors?",[
  Give bases of the row and column spaces. Show why copying the reduced pivot columns would give the wrong column space here.
],[
  The two nonzero reduced rows are $(1,2,0,1)$ and $(0,0,1,1)$. They form a basis of $row(A)$. The pivot positions identify columns 1 and 3. The corresponding *original* columns are $(1,0,1)$ and $(0,1,1)$.

  The reduced first column is $(1,0,0)$. Every original column satisfies $z=x+y$, and every combination does too. The reduced column fails this test, so it lies outside $col(A)$.
])
#task(14)[Which equation describes the plane spanned by the reduced columns? Give one vector that lies in both the original and reduced column spaces and is nonzero.]

Why do the column indices survive elimination? For every coefficient vector $c$, the systems $A c=0$ and $R c=0$ have exactly the same solutions when $R$ is obtained by reversible row operations. Thus every relation between columns survives in both directions, even though the columns themselves can change.

#pagebreak()
*Rank and free variables*

In reduced form each pivot column has a single 1 in its pivot row and zeros elsewhere. Such columns are independent. They span all the reduced columns because every column vanishes in the zero rows and can be rebuilt from its pivot-row entries. The preceding argument carries both facts back to the original pivot columns.

If there are $r$ pivots, we have now found a basis with $r$ vectors for each of the two spaces. Their common dimension is the *rank* of $A$.
$ dim row(A)=dim col(A)=rk(A)=r. $
For an $m times n$ matrix, the rank cannot exceed either $m$ or $n$. In the homogeneous equation $A h=0$ there are $n-r$ free variables. Choosing each free variable in turn to be 1 and the others 0 gives a basis of the null space. These solutions are independent because their free entries distinguish them. They span because those entries determine every basic variable.

#worked(15,"Two different counts in one table",[
  Find a basis for the null space of the four-channel matrix and interpret its dimension.
],[
  The reduced equations are $h_1+2h_2+h_4=0$ and $h_3+h_4=0$. Set $h_2=s$ and $h_4=t$. This gives
  $ h=s(-2,1,0,0)+t(-1,0,-1,1). $
  The two vectors record exactly the relations $c_2-2c_1=0$ and $c_4-c_1-c_3=0$. They form a basis by the free-entry argument. The rank is 2 and the null space has dimension $4-2=2$.
])
#task(15)[Suppose a fourth time sample gives row $(1,2,1,3)$. Which old column relation survives? Use the old rows to eliminate the first and third entries of the new row. What are the new rank and null-space dimension?]

The old relations certify exact reconstruction for the observed data. Predicting that they will hold tomorrow requires further evidence, such as a known wiring rule. Even one additional sample can change the answer.

#pagebreak()
#h2(numbered:false,outlined:false)[Summary]
- A nontrivial relation is a certificate of dependence. Solving a homogeneous system tests whether one exists.
- A basis spans and is independent. Each vector in its space has one coordinate column for the chosen order.
- All finite bases of a given space have the same length. This number is the dimension.
- Nonzero reduced rows form a basis of the row space. Take column indices from the pivots and column vectors from the original matrix.
- The rank counts independent columns and independent rows. For $n$ columns there are $n-r$ free choices in the homogeneous system of rank $r$.

#h2(numbered:false)[Exercises]
#prompt("7.1")[Find a nontrivial relation among $a=(1,2)$, $b=(3,-1)$ and $c=(5,3)$. Express $c$ in terms of $a,b$. Show that $a,b$ form a basis of $RR^2$.]
#prompt("7.2")[For which real $k$ are $(1,0,1)$, $(0,1,1)$ and $(1,2,k)$ independent? Give a nontrivial relation at every exceptional value.]
#prompt("7.3")[A list contains $1+t$, $t+t^2$, $1-t^2$ and $1$. Remove a redundant polynomial to obtain a basis of $cal(P)_2$. Justify both required properties.]
#prompt("7.4")[In the plane $x+y+z=0$, prove that $(1,-1,0)$ and $(0,1,-1)$ form a basis. Find the coordinates of $(2,3,-5)$ and reconstruct it.]
#prompt("7.5")[Find the coordinates of $p(t)=2t^2-3t+4$ in the ordered basis $(1,t-1,(t-1)^2)$. Check by expanding. How do the coordinates change if the first and last basis elements exchange places?]

#pagebreak()
#prompt("7.6")[The space $V$ has dimension four. Decide whether each claim must hold. Justify your answer or give a counterexample.
  + Every list of five vectors in $V$ is dependent.
  + Any four nonzero vectors in $V$ form a basis.
  + Every spanning list of four vectors in $V$ is a basis.
]
#prompt("7.7")[Find a basis and the dimension of the subspace of $cal(P)_3$ defined by $p(1)=0$. Show how the free coefficients determine the constant term.]
#prompt("7.8")[Let $U$ contain the even polynomials in $cal(P)_4$ and $W$ the odd ones. Give a basis of each. Explain why joining the lists gives a basis of $cal(P)_4$. Where does the direct-sum condition enter?]
#prompt("7.9")[For the matrix
$ D=mat(1,2,1,3;2,4,0,4;3,6,1,7), $
reduce to echelon form and then to reduced form. Give bases for its row and column spaces. Write every nonpivot column in terms of the original pivot columns.]
#prompt("7.10")[Use the same $D$. Give a basis of its null space. For the target $(4,6,10)$ find one input and then every input. How many free parameters remain?]
#prompt("7.11")[A five-by-eight matrix has four pivots. State the dimensions of its row, column and null spaces. Is every target in $RR^5$ reachable? Could a reachable target have a unique input?]
#prompt("7.12")[Three functions $1,t,t^2$ are sampled at times $-1,0,1$. Put the three sampled columns in a matrix. Are they independent? Replace the last time by 0 and repeat. Explain why the conclusion about the sampled columns can change even though the polynomials themselves are unchanged.]

#pagebreak()
#h2(numbered:false)[Unit 1 exit task]
*What does a third receipt tell us?*

A printing shop charges a fixed setup fee $f$ per job and a constant rate $p$ per page. The shop gives you three receipts, each for one job. The last came from another customer on the same day.

#align(center,table(columns:(32mm,32mm,44mm),align:center,inset:6pt,stroke:.5pt+white,
 fill:(x,y)=>if y==0 {rgb("#225B94")} else if calc.odd(y) {rgb("#EAF2FA")} else {rgb("#F5F8FC")},
 ..([Receipt],[Pages],[Bill (CHF)]).map(t=>text(fill:white,weight:"bold",t)),
 [A],[10],[4.70],[B],[30],[11.70],[C],[10],[4.70],
))

Write a short report for someone who wants to know how much evidence supports this pricing rule. Include the following calculations and a sentence interpreting each result. Work in whole centimes until the final price check.

+ Before calculating, predict the shapes of the coefficient matrix, the price column, the bill column and the augmented matrix. Which spaces contain the rows and columns? Predict the largest possible rank.
+ Write and reduce the augmented system. Recover the two charges and verify all three receipts. Predict the cost of a 50-page job.
+ Give bases and dimensions for the row space, column space and null space of the coefficient matrix. Describe the column space by an equation on the three bills.
+ What happens to the rank and the tariff if C is removed? What changes if B is removed instead? Give every real tariff in the latter case.
+ Return to all three receipts but change C to CHF 4.80. Compare the ranks of the coefficient and augmented matrices. Can one exact tariff explain the records?
+ Recommend a page count for the next observation. Explain what a repeated bill tests, what a new page count tests and what neither can establish on its own.

#h2(numbered:false,outlined:false)[From systems to maps]
A matrix sends an input to an output, and a basis lets us describe a vector by coordinates. In Unit 2 we will separate the underlying transformation from the matrix that represents it. We will ask what changes when the same transformation is described in another basis.
