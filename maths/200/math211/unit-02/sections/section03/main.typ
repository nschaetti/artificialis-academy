#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#h1[Jacobian matrices]

The workshop now has a spreadsheet. Each order occupies a row, with separate columns for width, height, area and perimeter. A technician wants to know how a small error in either dimension affects both readings. Which four numbers should the spreadsheet store for the current plate?

In Section 2 we found the total derivative as a linear map. From MATH120 we know how to store a linear map. Choose a basis for each space and record the images of the input basis vectors as columns.

#h2[One column for each input]

Use the same plate and the same order of measurements as before. The first input is width, the second is height. The first output is area, the second is perimeter. At $a=(6,4)$ we found
$ D F(a)[(u,v)]=(4u+6v,2u+2v). $
For matrix calculations we write vectors as columns. The two standard basis vectors are $e_1=(1,0)^T$ and $e_2=(0,1)^T$. Applying the derivative to each one gives
$ D F(a)[e_1]=mat(4;2), quad D F(a)[e_2]=mat(6;2). $

#diagram(image("../../figures/columns.svg",width:96%),[Each column contains the response of both readings to one input coordinate. The row order stays the same in both columns.])

#block(breakable:false)[
#example("3.1",title:"Reassembling a change from two columns",solution:[
  The first column contributes $0.3(4,2)^T=(1.2,0.6)^T$. The second contributes $-0.2(6,2)^T=(-1.2,-0.4)^T$. Adding them gives
  $ mat(4,6;2,2) mat(0.3;-0.2)=mat(0;0.2). $
  To first order the area stays fixed while the perimeter increases by 0.2 cm. The exact area change in Activity 2.1 was $-0.06$ square centimetres.
])[Use the two columns to predict the effect of increasing the width by 0.3 cm and reducing the height by 0.2 cm.]
]

#activity("3.1")[Find the two columns for an 8 cm by 3 cm plate. Predict the changes in area and perimeter for a displacement of $(0.1,-0.1)^T$ cm. Which column changes when only the base width changes?]

#h2[Reading rows and columns]

Let $F:RR^n -> RR^m$ be differentiable at $a$. We use the standard bases in both spaces. The *Jacobian matrix* $J_F(a)$ represents the total derivative in these bases. The entry in row $i$ and column $j$ is
$ (J_F(a))_(i j)=(partial F_i)/(partial x_j)(a). $
Read the two indices in order. First choose the output you want to observe. Then choose the input you want to vary. For two outputs and three inputs the pattern is
$ J_F(a)=mat(
  (partial F_1)/(partial x_1)(a), (partial F_1)/(partial x_2)(a), (partial F_1)/(partial x_3)(a);
  (partial F_2)/(partial x_1)(a), (partial F_2)/(partial x_2)(a), (partial F_2)/(partial x_3)(a)
). $

Why do these partial derivatives appear? Section 2 showed how to recover the action of the derivative along a ray. On the $j$th coordinate line,
$ D F(a)[e_j]=lim_(s -> 0) (F(a+s e_j)-F(a))/s. $
The $i$th component of this quotient is exactly the one used to define the partial derivative of $F_i$ with respect to $x_j$. This explains every entry of column $j$.

#block(breakable:false)[
#example("3.2",title:"Reading a rectangular array",solution:[
  The three columns tell us that there are three inputs. The two rows tell us that there are two outputs. The entry in position $(2,3)$ is $-4$, so a small positive change in the third input reduces the second output at a rate of four output units per input unit.

  The entire third column is $(1,-4)^T$. For a step of 0.02 in the third input alone, the predicted output change is $(0.02,-0.08)^T$.
])[A calibration report gives $J_F(a)=mat(2,0,1;-1,3,-4)$. Interpret entry $(2,3)$ and predict both changes when only the third input increases by 0.02.]
]

#activity("3.2")[Using the same matrix, find a nonzero step involving only the first two inputs that leaves the second output unchanged to first order. What happens to the first output?]

A list of existing partial derivatives can always be arranged in a rectangle. To use it for joint prediction we still need differentiability. The diagonal counterexample in Section 2 shows what can go wrong.

#h2[Building a sensor Jacobian]

An instrument monitors a resistor during a test. The current $I$ in amperes and the resistance $R$ in ohms are held constant during each run. The duration $t$ is measured in seconds. The instrument reports the voltage $V$ in volts and the energy $E$ dissipated during the run in joules. Our idealised model is
$ F(I,R,t)=mat(V;E)=mat(I R;I^2 R t). $
Choose the operating point $a=(2,3,5)^T$. The initial readings are 6 V and 60 J. Before differentiating, notice that changing the duration alone cannot affect the voltage.

#block(breakable:false)[
#example("3.3",title:"Six sensitivities from two formulas",solution:[
  In the first row differentiate $I R$ while varying one input at a time. For the second row, the current appears squared, so differentiating with respect to $I$ brings down a factor of 2.
  $ J_F(I,R,t)=mat(R,I,0;2I R t,I^2 t,I^2 R), quad
    J_F(a)=mat(3,2,0;60,20,12). $
  All components are polynomials, so the continuous partial derivative test justifies using this matrix for prediction. The zero in the top right confirms our earlier observation.
])[Build the Jacobian with inputs ordered as current, resistance and duration. Evaluate it at the operating point.]
]

#diagram(image("../../figures/sensor.svg",width:99%),[Each sensitivity has the unit of its row divided by the unit of its column. Multiplying by an input change restores the output unit.])

The entry 60 in the lower left means 60 joules per ampere at this operating point. It is tempting to compare it directly with 12 in the same row. The latter is measured in joules per second. To compare two proposed adjustments, multiply by the corresponding input steps first.

#activity("3.3")[Compare increasing current by 0.02 A with increasing duration by 0.1 s, one at a time. Predict the energy and voltage changes. Which reading distinguishes the two adjustments?]

#h2[From a predicted change to a new reading]

With column vectors the two operations are
$ D F(a)[d]=J_F(a)d, quad F(a+d) approx F(a)+J_F(a)d. $
The first equality is exact. It states how the matrix acts. The approximation enters when we use this linear response to predict a finite change in the original function.

#block(breakable:false)[
#example("3.4",title:"Changing all three controls",solution:[
  The step is $d=(0.1,-0.2,0.25)^T$. The three contributions to the energy change are $6$, $-4$ and $3$ joules. Multiplying both rows gives
  $ mat(3,2,0;60,20,12) mat(0.1;-0.2;0.25)
    =mat(0.3-0.4;6-4+3)=mat(-0.1;5). $
  Add these changes to $(6,60)^T$. The prediction is 5.9 V and 65 J.

  The new controls are $(2.1,2.8,5.25)^T$. The exact voltage is $2.1 times 2.8=5.88$ V and the exact energy is $2.1^2 times 2.8 times 5.25=64.827$ J. The residuals are $-0.02$ V and $-0.173$ J.
])[Using the sensor from Example 3.3, increase the current by 0.1 A, decrease the resistance by 0.2 ohms and extend the run by 0.25 s. Compare prediction with direct evaluation.]
]

Check the dimensions before doing arithmetic. A $2 times 3$ matrix multiplies a $3 times 1$ step to produce a $2 times 1$ change. Transposing the matrix would reverse the roles of the two dimensions. The resulting matrix cannot accept this three-component step.

Even with the right dimensions, a calculation can be wrong if the coordinates are in the wrong order. If the input file lists duration first, then current and resistance, the matrix columns must be reordered in exactly the same way.

#activity("3.4")[Rewrite the numerical Jacobian and step from Example 3.4 in the order $(t,I,R)$. Verify the product. If a timer reports milliseconds instead of seconds, what should happen to the duration column?]

#h2[The differential and the gradient]

For a real-valued function $f:RR^n -> RR$, the Jacobian has one row. The differential $D f(a)$ is a linear rule that turns a displacement into a scalar. In the Euclidean convention used here, the gradient is a column vector. Their coordinates are related by
$ J_f(a)=(nabla f(a))^T, quad D f(a)[d]=(nabla f(a))^T d=nabla f(a) dot d. $
A row times a column gives one number. Each row of a vector-valued Jacobian is therefore the transpose of the gradient of the corresponding scalar component.

#block(breakable:false)[
#example("3.5",title:"A scalar loss with two parameters",solution:[
  Put $r=3a+b-8$. Differentiating with respect to each parameter gives $J_L(a,b)=mat(6r,2r)$. At $(2,1)$ the residual is $-1$, so
  $ J_L(2,1)=mat(-6,-2), quad nabla L(2,1)=mat(-6;-2). $
  For the step $d=(0.01,-0.02)^T$, the differential gives
  $ D L(2,1)[d]=-6(0.01)-2(-0.02)=-0.02. $
  The predicted loss is $1-0.02=0.98$. Direct substitution gives $(-0.99)^2=0.9801$.
])[For the loss $L(a,b)=(3a+b-8)^2$ from Unit 1, write the Jacobian and gradient at $(2,1)$. Predict the loss after increasing $a$ by 0.01 and decreasing $b$ by 0.02.]
]

The scalar output also explains a useful shape check. A function of one variable with three outputs has a $3 times 1$ Jacobian. A function of three variables with one output has a $1 times 3$ Jacobian. Both store three numbers, but they accept different inputs.

#activity("3.5")[For $f(x,y,z)=x y+z^2$ at $(1,-2,3)$, write the row Jacobian and the column gradient. Find the predicted change for $d=(0.1,0,-0.05)^T$. Check against the actual change.]

#h2[Changes that the sensor cannot see to first order]

The sensor has three controls but only two readings. Can we change the controls together so that both predicted changes vanish? From MATH120, we are looking for the *kernel* of the Jacobian. A matrix with three columns and only two rows must have a nonzero vector in its kernel.

#block(breakable:false)[
#example("3.6",title:"A coordinated adjustment",solution:[
  Write the step as $(u,v,w)^T$. The equations are
  $ 3u+2v=0, quad 60u+20v+12w=0. $
  The first gives $v=-3u/2$. Substituting in the second gives $30u+12w=0$, so $w=-5u/2$. Taking $u=2s$ gives all solutions $d=s(2,-3,-5)^T$.

  At $s=0.1$ the adjusted controls are $(2.2,2.7,4.5)^T$. Direct evaluation gives 5.94 V and 58.806 J. The derivative predicts zero change, but the actual readings have both fallen.
])[Find all steps that satisfy $J_F(a)d=0$ at the original operating point. Test one small nonzero step in the full sensor model.]
]

#diagram(image("../../figures/null-step.svg",width:96%),[Readings divided by their starting values along the coordinated adjustment. Both curves have a horizontal tangent at zero.])

The new controls are $2(1+s)$, $3(1-s)$ and $5(1-s)$. Their products give
$ V(s)=6(1-s^2), quad E(s)=60(1-s^2)^2. $
The absence of a term proportional to $s$ explains the zero first-order prediction. The terms involving $s^2$ explain the visible errors for finite steps.

#activity("3.6")[Halve $s$ from 0.1 to 0.05. Calculate both readings. By what factor has the voltage error fallen? Does the energy error fall by exactly the same factor?]

#pagebreak(weak:true)
#h2(numbered:false)[Summary]
- A differentiable map with $n$ inputs and $m$ outputs has an $m times n$ Jacobian. Column $j$ is the response to input basis vector $e_j$. Row $i$ describes all the sensitivities of output $i$.
- Multiply the Jacobian at the base point by a displacement to predict a change. Add the base output to predict a value.
- For a scalar output, the Jacobian is the transpose of the Euclidean gradient. A step in the kernel cancels the first-order change only.

#h2(numbered:false)[Exercises]
#prompt("3.1")[A camera model maps three position coordinates to two image coordinates. Give the shape of its Jacobian. What does entry $(2,3)$ measure if position is in metres and image coordinates in pixels?]
#prompt("3.2")[Find the Jacobian of $F(x,y)=(x+y,x y,x^2-y^2)^T$ at $(2,1)$. Use its columns to predict the output change for $d=(-0.1,0.2)^T$.]
#prompt("3.3")[For $F(x,y,z)=(x y+z,x^2-y z)^T$ at $(1,2,-1)$, calculate $J_F$ and multiply it by $(u,v,w)^T$. Compare with Exercise 2.5.]
#prompt("3.4")[A device has $J=mat(1,2,-1;0,3,4)$. Write the matrix when the two outputs are exchanged. Starting again from $J$, exchange the first and third inputs. Explain the difference.]
#prompt("3.5")[Find the row Jacobian of $f(x,y)=ln(x^2+y^2)$ at $(3,4)$ and its column gradient. Predict the change for a step $(0.04,-0.03)^T$. Is the exact change zero?]
#prompt("3.6")[The sensor in Example 3.3 now runs at $(1,4,2)^T$. Find its Jacobian. Does the old kernel direction $(2,-3,-5)^T$ still produce zero predicted change?]
#prompt("3.7")[For $G(x,y)=(x^2-y^2,2x y)^T$, compute $J_G(0,0)$. Show that $norm(G(x,y))=x^2+y^2$ and use this identity to verify differentiability at zero.]
#prompt("3.8")[A calibration routine reports that a small displacement $d$ changes two readings by $J d$, with $J=mat(1,0,2;0,1,-1)$. Find all steps giving predicted change $(3,1)^T$. Why can the two readings alone fail to identify the three changes?]

*Next section.* Suppose the sensor outputs feed a second calculation. Its input displacement is the first calculation’s output displacement. In Section 4 we will use this observation to derive the multivariable chain rule.
