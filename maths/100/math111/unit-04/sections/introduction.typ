#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1

#with-margin-notes(enabled:false)[
#h1(numbered:false,new-page:false)[Introduction]

A glazier has to cut a pane for a window four metres wide and four metres high. The top follows a parabola. A rectangular sheet measuring four metres by four metres will cover the opening, but how much glass will remain in the frame?

#image("section01/figures/window.svg",width:100%)

The orange curve is the frame. Imagine replacing the glass with narrow rectangular panes. Some corners stick out and some gaps remain. The two drawings suggest a way to measure the window without learning a separate area formula for every possible arch.

#panel([From one piece to the whole window])[
+ *Divide.* Put the origin at the midpoint of the sill. Divide $[-2,2]$ into $n$ equal intervals of width $Delta x=4/n$.
+ *Approximate.* At the midpoint $x_i^*$ of interval $i$, the height in metres is $4-(x_i^*)^2$. Use that height for the whole strip.
+ *Add.* The estimated area in square metres is
  $ A_n=sum_(i=1)^n (4-(x_i^*)^2) Delta x. $
+ *Take the limit.* The height varies continuously. As the widths tend to zero these sums converge to $integral_(-2)^2 (4-x^2) dif x$.
+ *Interpret.* This gives the area of glass in the frame. The area of offcuts from the original sheet is $16-A$ in square metres, ignoring the width of the cut.
]

Before reading on, decide whether the four rectangles together cover more or less area than the window. In Section 1 you will be able to check your prediction.

Later we shall replace the height by a cross-sectional area to find a volume, or by mass per unit length to find a mass. Each time, ask what one small piece contributes and what units the sum should have.
]
