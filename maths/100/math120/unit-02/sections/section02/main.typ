#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2
#let worked(n,title,question,answer) = block(breakable:false)[
  #example("2."+str(n),title:title,solution:answer)[#question]
]
#let task(n,body) = block(breakable:false)[#activity("2."+str(n))[#body]]
#let picture(file,caption) = block(breakable:false)[
  #align(center,image(file,width:98%))
  #align(center,text(size:9pt,caption))
]
#h1[Images of basis vectors]
An image editor has distorted a square grid. The origin stayed fixed. A step to the right still goes one unit to the right, but a step upwards now goes one unit right as well as one unit up. Can we predict where the point $(3,2)$ moved?

The answer depends on what we know about the editor. Throughout this section we will keep two questions separate. What follows if a map is known to be linear? What can observations alone establish?

#h2[Standard directions]
In the plane, $e_1=(1,0)$ and $e_2=(0,1)$ are the standard basis vectors. Their names indicate which input component has been set to 1. Every point can be reached by scaling and adding these two steps.
$ (3,2)=3e_1+2e_2. $

#picture("steps.svg",[The same instructions in two grids. Follow three blue steps and two orange steps from the origin.])

#worked(1,"Predicting the new point",[
  Assume the editor applies a linear map $T$ with $T(e_1)=(1,0)$ and $T(e_2)=(1,1)$. Find $T(3,2)$.
],[
  Linear maps preserve combinations. Keep the coefficients 3 and 2, and replace each step with its image.
  $ T(3,2)=3T(e_1)+2T(e_2)=3(1,0)+2(1,1)=(5,2). $
  Both upward steps now also contribute to the horizontal coordinate.
])
#task(1)[Using only the two given images and linearity, predict the images of $(-2,3)$ and $(2,-1)$. What does a negative coefficient mean in the transformed grid?]

#pagebreak()
The word *image* has two related uses. The image $T(v)$ of one vector is one output. The image of the entire map is the set of all outputs. Here we start from a small number of individual images.

In $RR^n$, the vector $e_j$ is zero except for a 1 at position $j$. To measure its image, activate only input $j$ and read every output. This procedure is especially useful when the inputs and outputs have different lengths.

#worked(2,"Testing an image filter one channel at a time",[
  For the three-sample filter from Section 1,
  $ F(x_1,x_2,x_3)=((x_1+2x_2+x_3)/4,x_3-x_1), $
  find the images of the three standard inputs. Which input has no effect on the contrast?
],[
  Substitute each input into both output expressions.
  $ F(1,0,0)&=(1/4,-1), \
    F(0,1,0)&=(1/2,0), \
    F(0,0,1)&=(1/4,1). $
  Only the second image has zero contrast component. Increasing the middle brightness by one raises the average by one half and leaves the contrast unchanged.
])
#task(2)[A device maps $(x,y)$ to $(x+y,2x,y-x)$. Find the two standard images. How many entries does each have? Use them to predict the output for $(3,-1)$.]

When a device has an offset, a unit input includes the response already present at zero. To measure the effect of one extra unit, subtract the baseline. If $G(x)=L(x)+b$ with $L$ linear, then
$ G(e_j)-G(0)=L(e_j). $
We will use this correction when we examine a displaced grid.

#pagebreak()
#h2[Reconstructing by linearity]
For the moment let $T:RR^n arrow.r RR^m$ be linear. There are $n$ standard inputs. Each produces $m$ output entries. Put those outputs into columns in the order in which the inputs are numbered.
$ A=mat(delim:"[", T(e_1),T(e_2),dots.c,T(e_n)). $
Each item inside the brackets stands for a whole column. Thus $A$ has size $m times n$. It is called the *standard matrix* of $T$.

Why does this give the right answer for any input? Write the input as a sum of standard steps and apply the two linearity laws.
$ T(x)&=T(x_1 e_1+dots.c+x_n e_n) \
       &=x_1 T(e_1)+dots.c+x_n T(e_n) \
       &=A x. $
The last equality is the column interpretation of multiplication from Unit 1. This proves that every linear map between real coordinate spaces has a matrix representation.

#worked(3,"Assembling the filter matrix",[
  Build the standard matrix of $F$ from Example 2.2. Use it to predict the readings for $(8,12,20)$.
],[
  Put the two entries of each response in a single column.
  $ A=mat(1/4,1/2,1/4;-1,0,1). $
  The new input is $8e_1+12e_2+20e_3$. Consequently
  $ F(8,12,20)=8 vec(1/4,-1)+12 vec(1/2,0)+20 vec(1/4,1)
    =vec(13,12). $
  The direct calculation gives $(8+24+20)/4=13$ and $20-8=12$.
])
#task(3)[Build the matrix of the device in Activity 2.2. A colleague has written the two responses as rows. What input length would that array expect? Check the correct product for $(3,-1)$.]

#pagebreak()
*From a rule to a matrix and back again*

Read a column to track one input across all outputs. Read a row to see how one output is calculated.

#worked(4,"Reading a colour transformation",[
  A simplified colour operation takes red, green and blue inputs to the triple
  $ C(r,g,b)=(r+g,g-b,2r+b). $
  Find the standard matrix. Which output ignores red? What changes if the blue input increases by 3?
],[
  Each output is a weighted sum, so the map is linear. Substituting the standard inputs gives $(1,0,2)$, $(1,1,0)$ and $(0,-1,1)$. Thus
  $ A=mat(1,1,0;0,1,-1;2,0,1). $
  The zero at position $(2,1)$ tells us that output 2 ignores red. The third column multiplied by 3 gives the change $(0,-3,3)$. The signs matter because these outputs are intermediate scores.
])
#task(4)[For the same operation, the red input rises by 2 and the green input falls by 1. Use two columns to predict the output change. Verify using starting input $(4,3,2)$.]

#worked(5,"A scalar output",[
  Find the standard matrix of $s(x,y,z)=2x-y+3z$. Why does it have only one row?
],[
  The standard inputs give 2, $-1$ and 3. Each output has one entry, so the matrix is $mat(2,-1,3)$. Transposing it would give a map from one input to three outputs.
])
#task(5)[Write the matrix of the averaging map $m:RR^4 arrow.r RR$ that returns the arithmetic mean of the four entries. Find a nonzero input with output zero.]

#pagebreak()
*When the input is a polynomial*

In Unit 1 we learned to describe a vector using a chosen ordered basis. The same reasoning applies here. If $cal(B)=(b_1,dots.c,b_n)$ is a basis of a real vector space $V$ and $T:V arrow.r RR^m$ is linear, write $v=c_1 b_1+dots.c+c_n b_n$. Then
$ T(v)=c_1 T(b_1)+dots.c+c_n T(b_n). $
The matrix with columns $T(b_j)$ acts on the coordinate column $[v]_cal(B)$. It is essential to use the order specified by the basis.

#worked(6,"Two measurements of a curve",[
  Let $E:cal(P)_2 arrow.r RR^2$ return the values of a polynomial at $-1$ and 1, in that order. Find a matrix using $cal(B)=(1,t,t^2)$. Test it on $p(t)=2-3t+4t^2$.
],[
  Evaluation is linear by Section 1, so the two evaluations together form a linear map. Measure each basis polynomial at the two points.
  $ E(1)=(1,1), quad E(t)=(-1,1), quad E(t^2)=(1,1). $
  The input coordinate column is $(2,-3,4)$. Hence
  $ mat(1,-1,1;1,1,1) vec(2,-3,4)=vec(9,3). $
  Direct evaluation gives $p(-1)=2+3+4=9$ and $p(1)=2-3+4=3$. The equal first and third columns show why these two measurements cannot distinguish $1$ from $t^2$.
])
#task(6)[Use the input basis $(t^2,t,1)$ instead. Write the coordinate column of $p$. Does the numerical matrix happen to change? Repeat with $(t,1,t^2)$ and explain why the output stays fixed.]

The images of a basis need not themselves form a basis. In Example 2.6 two different inputs have the same image. The input basis still determines the entire rule. Recovering an input from its output is a different question.

#pagebreak()
#h2[Shears and grids]
Return to the image editor. The first step remains $(1,0)$ and the second becomes $(1,1)$. These two columns give
$ S=mat(1,1;0,1), quad S vec(x,y)=vec(x+y,y). $
Each horizontal row of pixels moves sideways by its height. This is a *horizontal shear*. A general shear factor $k$ gives
$ S_k=mat(1,k;0,1), quad S_k vec(x,y)=vec(x+k y,y). $

#picture("shears.svg",[The same grid under three shear factors. The orange dot begins at $(1,1)$. Follow its horizontal motion.])

#worked(7,"Reading a grid without guessing the angle",[
  A horizontal shear sends $(0,2)$ to $(3,2)$. Find $k$, predict the image of $(-2,4)$ and identify the fixed points.
],[
  The horizontal change is $k y$. At height 2 it equals 3, so $k=3/2$. Then
  $ S_(3/2) vec(-2,4)=vec(-2+6,4)=vec(4,4). $
  A point stays fixed when $(3/2)y=0$, so the entire horizontal axis is fixed. Measuring only points on this axis would reveal nothing about $k$.
])
#task(7)[A horizontal shear sends $(2,-3)$ to $(8,-3)$. Find its matrix and predict the image of $(1,2)$. Could this same shear send $(5,0)$ to $(7,0)$?]

#pagebreak()
*What does a shear preserve?*

Shearing can turn a square into a sloping parallelogram. Some geometric properties survive this change while others do not. Use the two transformed unit steps to find out which.

#worked(8,"Area, lengths and angles",[
  Take $k=2$. Compare the area of the unit square with that of its image. Do its unit edges stay perpendicular and of length one?
],[
  The image edges are $u=(1,0)$ and $v=(2,1)$. Their lengths are 1 and $sqrt(5)$. Their dot product is 2, so they are no longer perpendicular. The signed area factor is
  $ det mat(1,2;0,1)=1. $
  The parallelogram has base 1 and perpendicular height 1. Its area agrees with the original square even though its angles and some lengths have changed.
])
#task(8)[For arbitrary $k$, calculate the determinant of $S_k$, the length of its second column and the dot product of its two columns. For which $k$ is the original right angle preserved?]

The vertical coordinate is unchanged. To undo the horizontal shift, subtract the same multiple of that coordinate. Thus $S_k^(-1)=S_(-k)$.

#worked(9,"Recovering a point before distortion",[
  A grid point appears at $(7,3)$ after a shear with $k=2$. Find its original position.
],[
  The original height was 3, so the shear added 6 to the horizontal coordinate. Subtracting gives $(1,3)$. Check $S_2 vec(1,3)=vec(7,3)$.
])
#task(9)[A point appears at $(-2,4)$ after a shear with $k=-1/2$. Recover its original coordinates. Verify by forward substitution.]

#pagebreak()
*When the grid origin also moves*

A graphics program may use an affine rule $G(x)=A x+b$. Applying the column recipe to the raw point positions would include the offset in every column. Mark the origin and the tips of the unit steps before transforming the image.

#picture("offset.svg",[Use the new origin as the tail of both arrows. The differences between marked points give the matrix columns.])

#worked(10,"Calibrating an affine grid",[
  A program sends the origin to $(3,1)$, the first unit point to $(4,1)$ and the second to $(5,2)$. Recover the rule and predict the image of $(2,3)$.
],[
  The offset is $b=(3,1)$. Subtract it from the two measured tips.
  $ A e_1&=(4,1)-(3,1)=(1,0), \
    A e_2&=(5,2)-(3,1)=(2,1). $
  The linear part is a shear with $k=2$. Therefore
  $ G(x,y)=(x+2y+3,y+1), quad G(2,3)=(11,4). $
  Check by walking from the displaced origin. We get $(3,1)+2(1,0)+3(2,1)=(11,4)$.
])
#task(10)[Use the two measured tips directly as matrix columns and apply this incorrect matrix to $(2,3)$. Find the error relative to the correct image. How many times has the offset been counted?]

For a linear map the image of the origin is known in advance. For an affine map we need the extra observation at zero, or enough equivalent information to determine the offset.

#pagebreak()
#h2[Uniqueness]
Could two different matrices give the same output for every input? Suppose $A x=B x$ for every $x in RR^n$. Choose $x=e_j$. Then
$ A e_j=B e_j. $
These are exactly the respective columns numbered $j$. Repeat for every $j$ and all columns agree. Hence $A=B$.

More generally, if two linear maps agree on a basis, they agree on every vector. Indeed, write $x=sum_(j=1)^n c_j b_j$. For linear maps $T$ and $U$ agreeing on the $b_j$,
$ T(x)=sum_(j=1)^n c_j T(b_j)=sum_(j=1)^n c_j U(b_j)=U(x). $
The same proof works on any spanning list. A basis also ensures that the coefficients of each input are unique.

#worked(11,"Reconstruction from diagonal directions",[
  A linear map satisfies $T(1,1)=(3,1)$ and $T(1,-1)=(1,3)$. Recover its standard matrix and predict $T(3,2)$.
],[
  Let $u=(1,1)$ and $v=(1,-1)$. These form a basis because the matrix with these columns has determinant $-2$. Their sum and difference give the standard directions.
  $ e_1=(u+v)/2, quad e_2=(u-v)/2. $
  Thus $T(e_1)=(2,2)$ and $T(e_2)=(1,-1)$. It follows that
  $ A=mat(2,1;2,-1), quad T(3,2)=(8,4). $
  Check the first observation by adding the columns and the second by subtracting them.
])
#task(11)[Use $u,v$ above to express $(3,2)$ in their basis. Predict the output directly from the two measured images. What would go wrong if you used the measured images as the columns of the standard matrix?]

#pagebreak()
*When the probes lie on one line*

Suppose the only observations are $T(1,0)=(2,1)$ and $T(2,0)=(4,2)$. The inputs cover the same direction twice. Linearity forces the second reading once the first is known. Neither reading tells us where $e_2$ goes.

#picture("ambiguity.svg",[Both maps agree on the blue horizontal input direction. They send the orange vertical step to different places.])

#worked(12,"Two models consistent with the observations",[
  Exhibit two different linear maps fitting both readings. Find an input that distinguishes them.
],[
  Keep the first column fixed and choose two different second columns.
  $ A=mat(2,0;1,1), quad B=mat(2,-1;1,1). $
  Both send $(s,0)$ to $(2s,s)$ for every real $s$. But $A e_2=(0,1)$ and $B e_2=(-1,1)$. A test at $e_2$ distinguishes them. In fact the second column could be any vector of $RR^2$.
])
#task(12)[Replace the second reading by $T(2,0)=(4,3)$. How many linear maps agree with both readings now? What identity has failed?]

The assumption of linearity is essential even when the input directions are independent. In Section 1, $x+y$ and $x+y+x y$ agreed on both coordinate axes. Observing agreement on a basis identifies the unique *linear candidate*. It cannot by itself rule out nonlinear behaviour elsewhere.

#pagebreak()
#h2(numbered:false,outlined:false)[Summary]
- For a linear map $T:RR^n arrow.r RR^m$, column $j$ of the standard matrix is $T(e_j)$. The shape is $m times n$.
- For another ordered input basis, multiply the corresponding image columns by the coordinate column in that same basis.
- A horizontal shear leaves heights unchanged. It preserves area, but it can change lengths and angles.
- For an affine map, measure the origin and subtract it from each measured unit point before forming columns.
- Agreement on a basis determines a linear map uniquely. Repeated directions can check consistency while leaving other directions undetermined.

#h2(numbered:false)[Exercises]
#prompt("2.1")[The linear map $T:RR^3 arrow.r RR^2$ has images $T(e_1)=(1,-2)$, $T(e_2)=(3,0)$ and $T(e_3)=(-1,4)$. Write its standard matrix. Find $T(2,-1,3)$ using both column combinations and row scores.]
#prompt("2.2")[A tracking system maps $(x,y)$ to $(x-y,2x+y,3y)$. Find its two standard images, build the matrix and recover the output for $(-1,4)$.]
#prompt("2.3")[For a linear map $T:RR^2 arrow.r RR^2$ you know $T(1,0)=(2,-1)$ and $T(1,1)=(5,3)$. Recover the missing standard image. Predict $T(-2,3)$ and verify it using the two given input directions.]
#prompt("2.4")[Consider $E(p)=(p(0),p(2))$ on $cal(P)_2$. Find its matrix for the ordered input basis $(1,t,t^2)$. Give a nonzero polynomial that maps to zero. Explain why the matrix is still unique in this basis.]
#prompt("2.5")[A horizontal shear sends $(-1,4)$ to $(5,4)$. Recover the factor. Find the images of the four corners of the unit square, then verify the area by a determinant.]

#pagebreak()
#prompt("2.6")[A vertical shear fixes the horizontal coordinate and adds $k x$ to the vertical coordinate. Derive its matrix from the standard images. For $k=-2$, find the image of $(3,5)$ and recover the original point using the inverse.]
#prompt("2.7")[A student claims that preserving area forces a linear map to preserve lengths. Produce a counterexample. Then give a different matrix that preserves ordinary area but reverses orientation.]
#prompt("2.8")[A drawing program sends $(0,0)$ to $(-1,3)$, $(1,0)$ to $(1,4)$ and $(0,1)$ to $(-2,5)$. Assume the program is affine. Find the matrix and offset, then predict the image of $(2,-1)$. A later test reports $(4,4)$ for that point. Is the model consistent?]
#prompt("2.9")[Two probes of a linear device give $T(1,2)=(3,1)$ and $T(2,4)=(6,2)$. Write a family of standard matrices that agree with both readings. Choose an additional input that would identify the matrix uniquely.]
#prompt("2.10")[Prove that a prescribed list $w_1,dots.c,w_n$ in $RR^m$ always determines exactly one linear map from $RR^n$ with $T(e_j)=w_j$. What if every $w_j$ is zero?]
#prompt("2.11")[Find two different maps from $RR^2$ to $RR^2$ which agree at the origin and both standard unit points but disagree at $(1,1)$. Make one linear and the other nonlinear. Verify the failed identity.]
#prompt("2.12")[A calibration sheet gives two readings for a device believed to be linear.
  $ T(2,1)=(5,1), quad T(1,1)=(3,2). $
  + Prove that these inputs determine a unique linear candidate.
  + Recover both standard images and the matrix.
  + Predict $T(3,-1)$. A measured reading is $(5,-6)$. What can you conclude?
  + Explain why testing twice the first input instead of the second would leave an ambiguity.
]

#h2(numbered:false,outlined:false)[Looking ahead]
If one program transforms a point and another transforms its image, the second program acts on the columns produced by the first. In Section 3 we will use this observation to compose transformations, including the offsets of affine maps.
