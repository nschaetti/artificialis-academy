#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1

#with-margin-notes(enabled:false)[
  #h1(numbered:false,new-page:false)[Introduction]

  The harbour camera from Unit 3 now sends its images to an archive. At the start of a trial the archive occupies 100 gigabytes (GB). One month later it occupies 120 GB. The technician has a 300 GB drive. How many more months can she expect it to last?

  Two colleagues offer forecasts. One expects an extra 20 GB every month. The other expects the archive to grow by 20% of its current size each month. Both forecasts fit the measurements exactly. Before turning the page, write down what each colleague expects at the end of the second month.

  The difference between the forecasts raises a practical question. Does the camera send a fixed amount of data, or is the recording system itself expanding? A second camera, a change in image resolution or a new compression setting could alter the pattern again. Choosing a mathematical model starts with asking how the measurements came about.

  This unit develops the mathematics of repeated multiplication. You will see how a sequence of monthly estimates leads to an exponential function and how the same idea describes a quantity that loses a fixed fraction at each step. You will also meet compound interest and a special base, $e$, that arises naturally when we model continuous change.

  Predicting the size after a given time is only half the problem. A technician may know the capacity and need to find the time. In the equation $100 times 1.2^t=300$, the unknown appears in the exponent. Logarithms will let us recover it. They will also help us display quantities ranging from a few bytes to billions of bytes on a single scale.

  #panel([Before you begin])[
    Have a scientific calculator, a pencil and squared paper to hand. Locate the power key and practise entering $1.2^3$. You should obtain 1.728. Keep the full calculator value for later steps, especially when a rounded estimate looks close to a capacity limit.
  ]
]
