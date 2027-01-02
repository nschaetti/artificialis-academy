#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#h1[Vector and matrix differentiation]

A calibration program takes three measurements and predicts two readings. A technician can correct a measurement or adjust one of the six coefficients in the program. Both actions change the same error score. Should the program return three sensitivities or six?

We will answer both questions using one operation. Give the quantity we intend to vary a small increment and collect the terms that are linear in that increment.

#h2[From a change in length to a gradient]

Let $r$ be a column of differences between predictions and targets. We call it the *residual*. A useful score is the half squared length $q(r)=1/2 r^T r$. If we change the residual by $k$, the score changes by
$ q(r+k)-q(r)=1/2 (r^T k+k^T r+k^T k)=r^T k+1/2 norm(k)^2. $
The two cross terms are equal because each is the same scalar product. This explains the convenient factor of one half. Dividing the last term by $norm(k)$ gives $norm(k)/2$, which tends to zero. Hence
$ D q(r)[k]=r^T k, quad J_q(r)=r^T, quad nabla q(r)=r. $
The first expression is a number for a given step, the second is a row, and the third is a column. Keeping these roles separate will help when our inputs become matrices.

#block(breakable:false)[
#example("5.1",title:"A step across a contour",solution:[
  The predicted change is $2(0.1)-0.2=0$. The original score is 2.5. The new score is $1/2 (2.1^2+0.8^2)=2.525$. The whole increase is accounted for by $1/2 (0.1^2+0.2^2)=0.025$.

  The step is perpendicular to the radius $r$, so it follows the tangent to the circle of constant score. A straight step along that tangent ends outside the circle.
])[Take $r=(2,-1)^T$ and $k=(0.1,0.2)^T$. Predict the change in score and explain the exact result geometrically.]
]

#activity("5.1")[Starting at the same residual, take $k=(-0.1,0.05)^T$. Compute the linear prediction and the exact change. How do the two terms in the change scale when you halve this step?]

#pagebreak(weak:true)
#h2[When a vector occurs twice]

A weighted score may contain products of different coordinates. For a fixed real $n times n$ matrix $A$, the scalar $f(x)=x^T A x$ is called a *quadratic form*. Before differentiating, point to the two places where $x$ appears. Each occurrence contributes a linear term.

$ f(x+h)-f(x)=h^T A x+x^T A h+h^T A h. $
To read off a column gradient we want $h$ at the right in both linear terms. Transpose the first scalar to get $h^T A x=x^T A^T h$. The last term is quadratic in $h$. Indeed, if $norm(A h)<=M norm(h)$, the Cauchy–Schwarz inequality gives $abs(h^T A h)<=M norm(h)^2$. Thus
$ D f(x)[h]=((A+A^T)x)^T h, quad nabla f(x)=(A+A^T)x. $
For symmetric $A$ this becomes $2A x$. Symmetry matters even when all the products in this shorter formula have the right dimensions.

#block(breakable:false)[
#example("5.2",title:"Testing a tempting shortcut",solution:[
  The two contributions to the gradient are
  $ A x=mat(1;2), quad A^T x=mat(-1;0). $
  Adding gives $(0,2)^T$. Doubling the first contribution would give $(2,4)^T$. To decide between them, expand the scalar:
  $ f(x)=2x_1^2+x_1 x_2+3x_1 x_2+x_2^2. $
  Its partial derivatives are $4x_1+4x_2$ and $4x_1+2x_2$. At $(1,-1)$ these are 0 and 2, confirming the sum of the two contributions.
])[Find the gradient for $A=mat(2,1;3,1)$ at $x=(1,-1)^T$. Check by expanding in coordinates.]
]

#activity("5.2")[Let $S=mat(2,1;1,3)$ and $K=mat(0,4;-4,0)$. Expand $x^T K x$. Compare the values and gradients of $x^T S x$ and $x^T (S+K)x$ at $(1,2)^T$.]

*Why this works in general.* For any real square matrix, $x^T A x$ equals its own transpose $x^T A^T x$. Averaging the two shows that only the symmetric part $(A+A^T)/2$ affects the value.

#pagebreak(weak:true)
#h2[Changing the measurements]

Return to the calibration program. With a fixed $m times n$ matrix $W$ and a fixed target $y$ of length $m$, the prediction is $W x$. The residual and the *least-squares loss* are
$ r(x)=W x-y, quad L(x)=1/2 norm(W x-y)^2. $
If the measurements change by $h$, the residual changes by exactly $W h$. Use this in the identity from Section 5.1:
$ L(x+h)-L(x)=r^T W h+1/2 norm(W h)^2. $
The second term is bounded by a constant times $norm(h)^2$. To obtain the gradient, write $r^T W h=(W^T r)^T h$. Thus $nabla_x L=W^T (W x-y)$.

#diagram(image("../../figures/least-squares.svg",width:82%),[The transpose carries two sensitivities back to the three measurements.])

#block(breakable:false)[
#example("5.3",title:"Which measurement should we check first?",solution:[
  The prediction is $(-1,1)^T$, so $r=(2,-1)^T$ and $L=2.5$. Take the dot product of each column with $r$:
  $ nabla_x L=mat(1,0;2,1;-1,2) mat(2;-1)=mat(2;3;-4). $
  The last entry has the greatest magnitude. Increasing the third measurement by 0.01 predicts a decrease of 0.04 in the score.
])[Which single correction of $plus.minus 0.01$ in standardised units most reduces the predicted loss?
$ W=mat(1,2,-1;0,1,2), quad x=mat(2;-1;1), quad y=mat(-3;2). $]
]

#activity("5.3")[For the chosen correction, compute $W h$ and the new residual. Check the exact loss against the prediction. Which term explains their difference?]

#pagebreak(weak:true)
#h2[Changing a matrix]

Now freeze the measurements. The technician changes the calibration coefficients by a matrix $H$ of the same shape as $W$. There is no need to list its entries in a single column. We can keep the rows and columns visible throughout the calculation.

The map $P(W)=W x$ has derivative $D P(W)[H]=H x$ because $(W+H)x-W x=H x$ exactly. This derivative is a linear map from matrices to vectors. A single coefficient change in row $i$, column $j$ changes only output $i$, by the coefficient increment multiplied by $x_j$.

#diagram(image("../../figures/coefficient.svg",width:98%),[Only one coefficient changes. Its column selects the input multiplier and its row selects the affected output.])

*If both factors change.* Expanding the product gives
$ (W+H)(x+h)-W x=W h+H x+H h. $
The first two terms are linear in the pair $(H,h)$. The last term contains two increments. Along the scaled step $(s H,s h)$ it is multiplied by $s^2$. We will bound it for arbitrary steps on the next page.

#block(breakable:false)[
#example("5.4",title:"Separating two adjustments",solution:[
  The change from the measurement alone is $W h=(0.2,0.1)^T$. The coefficient change acts on the original second measurement, so $H x=(-0.2,0)^T$. The prediction is therefore $(0,0.1)^T$.

  The new coefficient also acts on the extra 0.1 in the second measurement. This contributes $H h=(0.02,0)^T$, making the exact change $(0.02,0.1)^T$.
])[Use Example 5.3. Increase $W_(1 2)$ by 0.2 and the second measurement by 0.1. Predict the change in both outputs and find the exact change.]
]

#activity("5.4")[Keep the coefficient change in Example 5.4 but increase the third measurement by 0.1 instead. Find $W h$, $H x$ and $H h$. Explain why this time the linear prediction is exact.]

#pagebreak(weak:true)
#h2[Reading a gradient from a matrix increment]

To measure the size of a matrix step, square all its entries, add and take the square root. This is the *Frobenius norm*. The corresponding inner product pairs entries in matching positions:
$ norm(H)_"F"=sqrt(sum_(i,j) H_(i j)^2), quad ⟨C,H⟩_"F"=sum_(i,j) C_(i j) H_(i j). $
For example, a matrix whose only nonzero entries are 3 and $-4$ has norm 5, wherever those entries lie. Applying Cauchy–Schwarz to each row and summing the squared bounds gives $norm(H h)<=norm(H)_"F" norm(h)$. Consequently
$ norm(H h)<=1/2 (norm(H)_"F"^2+norm(h)^2). $
The right side is half the squared length of the joint step. This proves that the omitted term in Section 5.4 passes the differentiability test.

For a differentiable scalar function $L(W)$, the *matrix gradient* is the matrix of coefficients in $D L(W)[H]=⟨nabla_W L,H⟩_"F"$. To identify one entry, take $H$ with a single 1 in that position and zeros elsewhere.

For our loss, keep $x$ fixed and substitute $k=H x$ in Section 5.1. The remainder $1/2 norm(H x)^2$ is at most $1/2 norm(H)_"F"^2 norm(x)^2$. The linear term is
$ r^T H x=sum_(i,j) r_i x_j H_(i j), quad "so" quad nabla_W L=r x^T. $
This *outer product* multiplies each residual by every input. Its shape is $(m times 1)(1 times n)=m times n$.

#block(breakable:false)[
#example("5.5",title:"Six sensitivities from two columns",solution:[
  Multiply each input by the residual for its own output row:
  $ nabla_W L=mat(2;-1) mat(2,-1,1)=mat(4,-2,2;-2,1,-1). $
  Entry $(1,2)$ is $-2$. Raising that coefficient by 0.2 predicts a change of $-0.4$. The new residual is $(1.8,-1)^T$ and the new loss is 2.12, an actual change of $-0.38$.
])[Return to the original data in Example 5.3. Find the gradient with respect to the coefficients. Change only $W_(1 2)$ by 0.2 and check the prediction.]
]

#activity("5.5")[Increase $W_(1 1)$ by 0.01 and $W_(2 3)$ by 0.04 together. Find the predicted loss change using the matrix gradient. Calculate $H x$ and explain the exact change.]

#pagebreak(weak:true)
#h2[Checking a layer by hand]

A layer in a neural network often starts with an affine operation $z=W x+b$. The offset $b$ is called the bias. Imagine that the rest of the network has already supplied the column $g=nabla_z L$ for a differentiable scalar loss depending on these quantities through $z$.

For increments $h,H,c$ in the input, weights and bias, Section 4 gives $D L[(h,H,c)]=g^T (W h+H x+c)$. Reading off the coefficients gives
$ nabla_x L=W^T g, quad nabla_W L=g x^T, quad nabla_b L=g. $
In Example 5.5, $g$ was the residual. Other losses can give different sensitivities.

#diagram(image("../../figures/layer-gradients.svg",width:82%),[The same incoming gradient is used three times. Each result has the shape of the variable it describes.])

#block(breakable:false)[
#example("5.6",title:"Checking a matrix gradient along one direction",solution:[
  The gradient predicts a rate $(-2)+(-2)+(-1)=-5$. Independently, $H x=(-1,3)^T$, so the perturbed loss is
  $ phi(s)=1/2 ((2-s)^2+(-1+3s)^2)=2.5-5s+5s^2. $
  At $s=0.01$ and $-0.01$ the losses are 2.4505 and 2.5505. The centred difference is
  $ (phi(0.01)-phi(-0.01))/(2 times 0.01)=-5. $
  The quadratic terms cancel. For a general smooth loss the centred difference approximates the derivative.
])[Use the loss in Example 5.5. Check the rate along $H=mat(0,1,0;1,0,1)$ by comparing the gradient prediction with evaluations of $phi(s)=L(W+s H)$.]
]

#activity("5.6")[Why would this test miss an error at $(1,1)$? Isolate this entry and compute the centred difference with step 0.01.]

#pagebreak(weak:true)
#h2(numbered:false)[Summary]
- Write down what varies and what is fixed. Expand the change and keep every term linear in the increments.
- The differential of a scalar function returns a number. Its gradient collects the coefficients in the shape of the variable, using the Euclidean or Frobenius inner product.
- For $x^T A x$ both occurrences of $x$ contribute. The gradient is $(A+A^T)x$.
- For $z=W x+b$ and incoming gradient $g$, the input, weight and bias gradients are $W^T g$, $g x^T$ and $g$. A directional check tests one combination of entries.

#h2(numbered:false)[Exercises]
#prompt("5.1")[For $f(x)=norm(x)^2$ at $x=(1,-2,3)^T$, give the gradient, the Jacobian and the differential applied to $h=(0.1,0,-0.1)^T$. Check the exact change.]
#prompt("5.2")[Take $A=mat(1,4;0,2)$. Find the gradient of $x^T A x$ at $(2,-1)^T$ in two ways. What would $2A x$ give?]
#prompt("5.3")[Use Example 5.3. Find a nonzero step $h$ with $W h=0$. What happens to the loss along the entire line $x+s h$? Explain using both the exact formula and the gradient.]
#prompt("5.4")[For $P(X)=X^2$ with square matrix input, expand $P(X+H)$ to find $D P(X)[H]$. Use $X=mat(1,0;0,2)$ and $H=mat(0,1;0,0)$ to test the shortcut $2X H$.]
#prompt("5.5")[Let $f(W)=u^T W v$ with $u=(1,-2)^T$ and $v=(3,0,1)^T$. Compute the matrix gradient. Which entire column can be changed without affecting the value?]
#prompt("5.6")[In Example 5.3 set $b=(1,-1)^T$ and use $L=1/2 norm(W x+b-y)^2$. Compute all three gradients. What is the predicted change if only $b$ changes by $(-0.02,0.01)^T$?]
#prompt("5.7")[A model adds $lambda/2 norm(W)_"F"^2$ to the loss in Example 5.5, where $lambda>0$. Derive the new weight gradient. For $lambda=0.1$, compute its entry $(1,2)$.]
#prompt("5.8")[Two observations share one matrix. Their inputs are $(1,2)^T$ and $(2,1)^T$, and their residuals are $(1,-1)^T$ and $(-1,2)^T$. Find the weight gradient for the sum of their half squared losses and for the mean. Why would multiplying the two sums of vectors give an incorrect answer?]

*Next section.* We have predicted how outputs respond to inputs. Under what conditions can we work backwards from nearby outputs to recover nearby inputs?
