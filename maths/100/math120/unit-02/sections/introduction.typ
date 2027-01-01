#import "../../../../../template/headings.typ": h1
#h1(numbered:false)[Introduction]
Imagine that a camera measures a point slightly too far to the right. A program rotates the image, shifts it into a larger frame and finally converts the point into a single score. How much does the original error change that score?

One answer follows the error forward through the program. Another starts with the score and works backwards to find out which input changes matter. To understand why these calculations agree, we first need to know which parts of an operation preserve linear combinations.

*The route through this unit*

- Sections 1–3 distinguish linear and affine maps, build a matrix from the images of basis vectors and combine several operations in the right order.
- Sections 4–5 investigate the information a map loses and the effect of describing one map in different coordinates.
- Sections 6–7 introduce linear functionals, dual bases and the reverse order that appears when a score is carried back through a sequence of maps.

*Before starting*

You should be able to multiply a matrix by a column, use a basis to describe a vector and solve a small system by elimination. Review Unit 1, Sections 3, 4 and 7 if needed. We work over the real numbers. No differentiation or programming is required.

*Try this first*

For $A=mat(1,2;0,-1)$, compute $A vec(2,1)$ and $A vec(3,1)$. Subtract the first answer from the second. What happens to the difference if you add $(8,5)$ to both outputs?

You should obtain $(4,-1)$ and $(5,-1)$. Their difference is $(1,0)$ with or without the shift. Keep this small calculation in mind. Section 1 will show exactly when a fixed change of input has a predictable effect on the output.
