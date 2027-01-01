#import "../../../../../template/headings.typ": h1
#h1(numbered:false)[Introduction]

In Unit 1 you stood on a hillside and chose a direction. Once you had chosen it, you could study a single height profile. Now imagine that you have to write a navigation program. You know your present position, but the next step will come from the user. Can you prepare one calculation that predicts the change in height whatever step the user chooses?

The key is a change of viewpoint. At a fixed location we want a rule whose input is a *displacement* and whose output is a *predicted change*. That rule can be much simpler than the original function. Its accuracy, however, needs a test that works even when several coordinates change together.

*The route through Unit 2*

+ Build a local prediction and measure the part it misses.
+ Define the total derivative as a linear map and represent it by a Jacobian matrix.
+ Track changes through a sequence of functions using the chain rule.
+ Differentiate expressions with vector and matrix inputs.
+ Investigate when a relation can be solved locally and how errors propagate through a calculation.

*Before you start*

You will use norms, level curves and partial derivatives from Unit 1. Recall from MATH120 that a linear map respects addition and scalar multiplication. Adding a fixed offset to a linear map gives an affine map.

Keep a pencil and squared paper nearby. Some exercises ask you to predict the sign and size of an error before doing the exact calculation.

*First prediction.* A metal plate measures 6 cm by 4 cm. An engineer proposes increasing each dimension by 10%. Will the area increase by 10%, 20% or 21%? Draw the original plate and mark the extra material. Keep the drawing for Section 1.
