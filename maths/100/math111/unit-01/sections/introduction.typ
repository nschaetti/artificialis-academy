#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1

#with-margin-notes(enabled:false)[
  #h1(numbered:false,new-page:false)[Introduction]

  A pump feeds a tank. The gauge on the tank is broken, but a second instrument still works. It reports the flow into the tank in litres per minute. When you switch the pump on, the display reads zero. Four minutes later it reads 16. How much water has entered the tank?

  Try sketching two possible histories of the flow. In one, the pump reaches full speed almost immediately. In the other, the flow stays low until the last minute. Both sketches agree with the display at the two times you checked it. Which tank would you expect to contain more water?

  In MATH110 you learnt how to find a rate of change from a function. Here you face the reverse problem. If $V(t)$ is the volume of water in the tank and no water leaves, the instrument measures $V'(t)$. You want to recover the change $V(4)-V(0)$. To recover $V(4)$ itself you will also need the initial volume.

  #panel([Three versions of the same question])[
    - A cyclist records her speed throughout a ride. How far has she travelled?
    - A surveyor measures the width of an irregular field at intervals along a baseline. What is the area of the field?
    - A sensor records the rate at which a nutrient enters a culture. How much nutrient has been supplied by noon?
  ]

  In each case, imagine a short stretch over which the reading changes very little. A speed multiplied by a short time gives an estimate of distance. A width multiplied by a short length gives an estimate of area. Adding many such contributions gives an estimate of the whole.

  Two questions will guide this unit. Can we make the error as small as we wish? And when we can, is there a shorter way of finding the exact answer? The first question leads to the definite integral. The second brings us back to differentiation through the Fundamental Theorem of Calculus.

  *As you work through Section 1*, keep a pencil handy. Draw the intervals before you add their contributions. Write the units beside each product, and mark any step at which you replace a changing quantity by a constant. That is where an approximation may enter your calculation.
]
