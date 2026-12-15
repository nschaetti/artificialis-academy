
#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2, h3


#with-margin-notes(enabled: false)[

  #h1(numbered: false)[Introduction]

   Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur varius sodales ligula feugiat auctor. Vestibulum vitae tristique est. Mauris a metus eget mauris molestie varius sit amet at urna. Cras mauris ligula, varius a suscipit nec, sollicitudin tristique turpis. Maecenas non vestibulum sapien. Donec condimentum, sem vitae malesuada elementum, metus ipsum laoreet ante, in tincidunt turpis elit quis nisi. Mauris a velit vehicula, gravida orci at, semper orci. Aliquam venenatis lectus non augue aliquam, ac pellentesque orci tempor. Duis vitae enim congue, condimentum lectus et, lacinia ante. Curabitur quam felis, mattis ut quam at, tincidunt molestie enim.

Nulla non mollis velit. Integer consequat sem et ex viverra posuere. Mauris mattis maximus lacus, eu vehicula sem molestie et. Vivamus iaculis lacus eu magna scelerisque, ut egestas nulla lacinia. Praesent turpis risus, consequat in porttitor in, dapibus vel metus. Nullam dictum metus ac tellus vestibulum interdum sollicitudin non sapien. Mauris sit amet purus rhoncus, euismod nisl a, finibus ligula. Maecenas dignissim arcu non dui bibendum sagittis. Phasellus at sem magna. Sed lacus nibh, rutrum mollis leo nec, porttitor molestie lorem. Pellentesque pellentesque dignissim lacus et porttitor. Sed quis dui sit amet enim auctor vulputate ut vulputate metus. Vestibulum vestibulum fringilla neque, ut sollicitudin ex. Etiam porttitor libero id arcu semper, sed hendrerit arcu auctor. Vestibulum dignissim tellus et mi dictum, quis placerat felis faucibus.

Integer vestibulum, felis et vulputate commodo, odio erat auctor mi, ac accumsan turpis ligula et metus. Curabitur dignissim porttitor ante, sed placerat nunc ultricies quis. Aenean ante dolor, maximus et hendrerit ac, hendrerit eget dui. Nunc lacus augue, dapibus at scelerisque id, egestas sed augue. Donec gravida vitae lorem non rutrum. Suspendisse ultrices felis eros, ac dictum urna commodo a. Donec ultricies ac lectus ut pretium. Integer tempor est interdum lobortis viverra. Aliquam metus lacus, tempus eget fermentum convallis, elementum non mauris. Praesent a diam eget felis commodo convallis et vitae orci. Aenean viverra velit ante, in mollis neque interdum ac. Maecenas ac enim tempus, accumsan libero vel, pulvinar libero. Mauris fermentum metus a enim scelerisque, eu porttitor nulla fringilla. Donec augue tortor, bibendum id ipsum vel, malesuada blandit nisl. Ut nec justo fermentum mauris venenatis porta sit amet in leo. Aliquam maximus, diam ut sodales tincidunt, ante dui eleifend velit, quis venenatis eros orci et arcu. 

  #h2(numbered: false)[What you should already know]
  
  In this unit, we will explore several methods for
  solving differential equations.

  You will use differentiation and integration throughout. Try these warm-up tasks on paper before starting. If one stalls you, review that specific skill and try again.

  + Differentiate $t e^(-2t)$ and $cos(3t)$.
  + Integrate $2t e^(t^2)$ and $1/(t+2)$ on $t > -2$.
  + Solve $e^(-k t)=1/4$ for $t$ when $k>0$.
  + For $y(t)=1+A e^(-t)$, choose $A$ so that $y(0)=4$. What is $y'(0)$?
  + Solve $r^2+2r+5=0$, allowing complex roots. If you have never used complex numbers, you can return to this after Section 6.

  #panel([CHECK YOUR WORK])[
    1. $(1-2t)e^(-2t)$ and $-3 sin(3t)$.

    2. $e^(t^2)+C$ and $ln(t+2)+C$.

    3. Take logarithms to get $-k t=-ln 4$, hence $t=(ln 4)/k$.

    4. $A=3$. Then $y'=-3e^(-t)$ and $y'(0)=-3$.

    5. Complete the square to get $(r+1)^2=-4$. Writing $i^2=-1$ gives $r=-1 plus.minus 2i$.
  ]

  Throughout the unit, primes mean derivatives with respect to the independent variable in the equation, usually time $t$. When the independent variable is $x$, a prime means differentiation with respect to $x$. An arbitrary integration constant is usually named $C$.

]
