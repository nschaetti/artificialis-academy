#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1

#with-margin-notes(enabled:false)[
  #h1(numbered:false,new-page:false)[Introduction]

  Take a metre of ribbon. Colour half of it. At each new step colour half of what is still blank. Can you keep adding a positive length forever without colouring more than one metre?

  #image("section01/figures/ribbon.svg",width:100%)

  The orange part is new. Blue shows what you coloured earlier. The fraction on the right gives the total coloured length. Cover the fourth row and predict both the orange length and the total in that row.

  After $n$ steps the uncoloured length is $2^(-n)$ metres. We can describe the same picture by a finite sum
  $ S_n=1/2+1/4+...+1/2^n=1-1/2^n. $
  Every finite total falls short of 1. Yet the gap can be made smaller than any positive tolerance. When we write that the infinite series sums to 1, we mean that its *partial sums* $S_n$ have limit 1. There is no last piece of ribbon to add.

  #panel([Two questions to keep separate])[
    How large is the next contribution? How large is the accumulated total? In this example the answers approach different numbers. Section 1 develops the language needed to describe both.
  ]

  In Unit 2 you improved a numerical integral by increasing the number of strips. Each grid gave one number in a sequence of estimates. In MATH110 you used Taylor polynomials of increasing degree to approximate functions such as $e^x$. Later in this unit we shall ask when those polynomials actually approach the function, and when we can integrate a series term by term.
]
