#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Polynomials]

  Take a piece of card measuring $12$ cm by $8$ cm. Cut a square of side $x$ cm from each corner and fold the four flaps upwards to make an open box. If you have some scrap paper, try this with $x=1$. Before folding, mark the edges that will form the base.

  #let panel-cell(w,h,col,label) = rect(width: w, height: h, inset: 0pt, stroke: 0.6pt + rgb("#315b52"), fill: rgb(col), align(center + horizon, label))
  #let cut = panel-cell(26pt,26pt,"f4d6cc",[$x$])
  #let flap = panel-cell(156pt,26pt,"e0eef6",[])
  #let side = panel-cell(26pt,84pt,"e0eef6",[])
  #diagram(
    grid(columns: (26pt,156pt,26pt), align: center + horizon,
      cut, flap, cut,
      side, panel-cell(156pt,84pt,"d9eee4",[
        *Base* \
        $(12-2x) "cm"$ by $(8-2x) "cm"$
      ]), side,
      cut, flap, cut,
    ),
    [Remove the four corner squares. Each blue flap becomes a wall of height $x$ cm.],
  )

  The volume in cubic centimetres is $V(x)=x(12-2x)(8-2x)$. The symbol $V(x)$ means “the volume when the cut size is $x$”. At $x=1$ the box holds $1 times 10 times 6=60$ cubic centimetres.

  A friend expands the product and writes $V(x)=4x^3-40x^2+96x$. The dimensions have disappeared. Can we recover them? And why does the formula give zero for three different cut sizes when none of them gives us a usable box?

  #h2[Understanding polynomials]

  The expanded volume has three terms. Each is a number multiplied by a whole-number power of $x$. The same pattern occurs in the area $x^2+4x+4$ of the dance floor and in the count $2x+2$ of seats along a row of tables.

  #block(breakable: false)[
    #definition("Polynomial in one variable")[A *polynomial* in $x$ is a finite sum of terms of the form $a x^k$, where the coefficient $a$ is a real number and $k$ is a non-negative integer. The term for $k=0$ is the constant $a$. We include the zero polynomial.]
  ]

  The restriction on powers applies to the variable. A coefficient may be negative, fractional or irrational. In this section we work with one variable at a time.

  #block(breakable: false)[
    #example("5.1", title: "Where is the variable?", solution: [
      The first is $(1/3)x^2+sqrt(2)x$. Its coefficients are real numbers and its powers are two and one. The second contains $3x^(-2)$ and the third contains $x^(1/2)$. Neither exponent is a non-negative integer.
    ])[Compare $x^2/3+sqrt(2)x$, $3/x^2+x$ and $sqrt(x)+2$. Which are polynomials in $x$?]
  ]

  #block(breakable: false)[
    #activity([5.1])[Decide which of $sqrt(5)t^3-t/4$, $t/(t^2+1)$, $7-t^(-1)$ and $-2/3$ are polynomials in $t$. Explain why a fraction bar alone cannot decide the question.]
  ]

  We name short polynomials by the number of non-zero terms left after collecting like terms. A *monomial* has one, a *binomial* has two and a *trinomial* has three. A product may hide the number of terms.

  #block(breakable: false)[
    #example("5.2", title: "Counting after simplification", solution: [
      The square terms cancel in the first, leaving the binomial $-2x+3$. The second expands to the trinomial $x^2+2x+1$. The constant $-7$ is a monomial.
    ])[Classify $5x^2-2x+3-5x^2$, $(x+1)^2$ and $-7$ by their numbers of terms.]
  ]

  #block(breakable: false)[
    #activity([5.2])[Simplify and classify $(t-2)(t+2)$, $3t^2+t-t$ and $2(t+1)+t^2$. For each, list the coefficient of every surviving term.]
  ]

  #block(breakable: false)[
    #definition("Degree")[The *degree* of a non-zero polynomial is the highest exponent with a non-zero coefficient after like terms have been collected. A non-zero constant has degree zero. Degrees one, two and three are called *linear*, *quadratic* and *cubic* respectively.]
  ]

  #block(breakable: false)[
    #example("5.3", title: "Counting terms or counting powers?", solution: [
      The monomial has degree five. The four-term expression has degree three. The volume $4x^3-40x^2+96x$ is also cubic, since the coefficient of $x^3$ is four.
    ])[Which has the higher degree, $8x^5$ or $x^3+2x^2+x+1$? What is the degree of the volume formula?]
  ]

  #block(breakable: false)[
    #activity([5.3])[Find the degrees of $6$, $1-9u^4$, $u^6+3u-u^6$ and $u(u+1)(u-1)$. Give one example of your own with two terms and degree seven.]
  ]

  To describe a polynomial of any degree, we need a way to name many coefficients. A small number below a letter, called a *subscript*, can label the coefficient that belongs to a given power.

  #block(breakable: false)[
    #example("5.4", title: "Reading the subscripts", solution: [
      Reading the powers in descending order gives $a_3=4$, $a_2=-40$, $a_1=96$ and $a_0=0$. It is cubic because $a_3 != 0$. The subscript in $a_3$ labels a number. It does not raise that number to a power.
    ])[In $P(x)=a_3 x^3+a_2 x^2+a_1 x+a_0$, choose the coefficients to reproduce the box volume. What keeps this expression cubic?]
  ]

  #block(breakable: false)[
    #activity([5.4])[Use the same four slots to represent $5-2x^2$. Give $a_3,a_2,a_1,a_0$. Which single coefficient could you change to make the expression cubic?]
  ]

  For degree $n>=2$ we can continue this pattern as far as needed.
  $ P(x)=a_n x^n+a_(n-1)x^(n-1)+dots.h+a_0, quad a_n != 0. $
  Include each power once, down to the constant term. A zero coefficient lets us leave out a power when writing the expression.

  #h2[Representing polynomials]

  Imagine sending a friend the list $4,-40,96$. Would they reconstruct the volume formula, or would they write $4x^2-40x+96$? An agreed order and a place for every missing power remove the ambiguity.

  #block(breakable: false)[
    #definition("Standard form")[Write the polynomial in descending powers after collecting like terms. The *leading coefficient* multiplies the highest surviving power. The *constant term* is the coefficient $a_0$ and equals $P(0)$.]
  ]

  #block(breakable: false)[
    #example("5.5", title: "Restoring missing powers", solution: [
      Collecting $3x-5x$ gives $-2x$. Thus $P(x)=-2x^4+x^2-2x+7$. The list is $(-2,0,1,-2,7)$. The missing cubic term needs a zero in the list. The leading coefficient is $-2$ and the constant term is seven.
    ])[Write $P(x)=7+3x-2x^4+x^2-5x$ in standard form. Record its coefficients from degree four down to zero.]
  ]

  #block(breakable: false)[
    #activity([5.5])[Write $Q(t)=4t-6t^3+2t^4-4t+9$ in standard form. Give its coefficient list and $Q(0)$. Explain the two consecutive zeros.]
  ]

  #let slots(..cells) = grid(
    columns: 5, align: center, inset: (x: 8pt, y: 4pt), stroke: 0.5pt + rgb("#53776d"),
    fill: (i,j) => if j == 0 { rgb("#d9eee4") } else if i == 4 { rgb("#fae4be") },
    ..cells.pos(),
  )
  #diagram(
    slots([Rule], [$x^3$], [$x^2$], [$x$], [Constant],
      [$V(x)$], [$4$], [$-40$], [$96$], [$0$],
      [$B(x)$], [$0$], [$4$], [$-40$], [$96$]),
    [The base area $B(x)=(12-2x)(8-2x)$ and volume $V(x)=x B(x)$ share three coefficients in different columns.],
  )

  #block(breakable: false)[
    #example("5.6", title: "Shifting the coefficients", solution: [
      Each $x^k$ becomes $x^(k+1)$. The constant $96$ becomes $96x$, so the constant column is empty. We also know $V(0)=0$ because the height would be zero.
    ])[Why does multiplying the base area by $x$ move each coefficient one column to the left? Predict the constant term before expanding.]
  ]

  #block(breakable: false)[
    #activity([5.6])[A polynomial has coefficients $(3,0,-2,5)$ from degree three to zero. Write it out and give the coefficient list after multiplication by $x^2$. What is the new degree?]
  ]

  #block(breakable: false)[
    #definition("Zero polynomial")[The *zero polynomial* has every coefficient equal to zero. Its value is zero at every input. There is no highest power with a non-zero coefficient, so we leave its degree undefined in this course.]
  ]

  #block(breakable: false)[
    #example("5.7", title: "Two meanings of zero", solution: [
      Expanding $A$ cancels all its terms. It is the zero polynomial. In contrast $C(0)=-4$, so $C$ is a non-zero quadratic with a zero at two.
    ])[Compare $A(x)=(x+2)^2-x^2-4x-4$ with $C(x)=x^2-4$. Both give zero at two. Is either the zero polynomial?]
  ]

  #block(breakable: false)[
    #activity([5.7])[Classify $R(x)=3(x-1)-3x+3$, $S(x)=3(x-1)-3x$ and $T(x)=3(x-1)$. Give the degree where defined and evaluate all three at one.]
  ]

  The notation $P(-2)$ asks us to replace every occurrence of $x$ in the rule for $P$ by $-2$. Keep the input in parentheses. An even power of a negative input is positive, whereas an odd power is negative.

  #block(breakable: false)[
    #example("5.8", title: "Evaluating in two forms", solution: [
      Direct substitution gives $(-3)^3-4(-3)=-27+12=-15$. In the product we have $(-3)(-5)(-1)=-15$. Three negative factors provide a quick check on the sign.
    ])[Evaluate $P(x)=x^3-4x$ at $-3$ using the expanded form and then the product $x(x-2)(x+2)$.]
  ]

  #block(breakable: false)[
    #activity([5.8])[Evaluate $V(2)$ and $V(3)$ from the box dimensions. Check one value using the cubic. Does cutting larger squares always increase the volume?]
  ]

  #h2[Polynomial arithmetic]

  When you add amounts of money, you line up francs with francs and centimes with centimes. For polynomials, line up equal powers. The columns help you keep track of terms, but there is no carrying from one power to the next.

  #diagram(
    slots([Rule], [$x^3$], [$x^2$], [$x$], [Constant],
      [$P$], [$2$], [$0$], [$-3$], [$5$],
      [$Q$], [$-2$], [$4$], [$1$], [$0$],
      [$P+Q$], [$0$], [$4$], [$-2$], [$5$]),
    [The cubic coefficients cancel. The sum starts in the next column.],
  )

  #block(breakable: false)[
    #example("5.9", title: "Adding by columns", solution: [
      The cubic terms cancel, the square term is $4x^2$ and $-3x+x=-2x$. The sum is $4x^2-2x+5$. Both inputs are cubic but the sum is quadratic.
    ])[Add $P(x)=2x^3-3x+5$ and $Q(x)=-2x^3+4x^2+x$. Can the degree of a sum be smaller than both original degrees?]
  ]

  #block(breakable: false)[
    #activity([5.9])[Add $3t^4-2t^2+7$ and $-3t^4+2t^2+t-9$. Which columns disappear? Give the degree of the sum and check the constant term by substitution.]
  ]

  For subtraction, change the sign of every coefficient in the polynomial being subtracted. It helps to write a new row for its opposite before adding.

  #block(breakable: false)[
    #example("5.10", title: "Subtracting a complete row", solution: [
      The opposite of $Q(x)$ is $2x^3-4x^2-x$. Adding it to $P(x)$ gives $4x^3-4x^2-4x+5$. Since $P(1)=4$ and $Q(1)=3$, we expect one. The difference gives $4-4-4+5=1$.
    ])[Find $P(x)-Q(x)$ for the two polynomials in the table. Check at $x=1$.]
  ]

  #block(breakable: false)[
    #activity([5.10])[Subtract $2x^2-5x+1$ from $x^3-4x+6$. Then reverse the order. How are the answers related?]
  ]

  Multiplication works differently from addition. Each term in the first polynomial multiplies every term in the second. A power $x^i$ multiplied by $x^j$ contributes to the column for $x^(i+j)$.

  #block(breakable: false)[
    #example("5.11", title: "Predicting the extreme terms", solution: [
      The leading product is $2x^3$ and the constant product is $12$. The full calculation gives $ (2x-3)(x^2+x-4) &= 2x^3+2x^2-8x-3x^2-3x+12 \ &= 2x^3-x^2-11x+12. $ Both predictions agree.
    ])[Multiply $(2x-3)(x^2+x-4)$. Predict the highest power and the constant term first.]
  ]

  #block(breakable: false)[
    #activity([5.11])[Multiply $(x^2-2)(3x^2+x+1)$. Predict the degree and constant first. Where do the contributions to the square term come from?]
  ]

  #block(breakable: false)[
    #definition("Degree of a product")[For two non-zero polynomials, the degree of the product is the sum of their degrees. Only the two leading terms can produce the highest power, and their coefficients have a non-zero product.]
  ]

  #block(breakable: false)[
    #example("5.12", title: "Finding a missing degree", solution: [
      The missing degree is $7-2=5$. Adding a quadratic to a degree-five polynomial leaves the fifth power unchanged, so their sum has degree five.
    ])[A polynomial of degree seven is a product of a quadratic and a second non-zero polynomial. What degree must the second factor have? Could the corresponding sum have degree seven?]
  ]

  #block(breakable: false)[
    #activity([5.12])[Two non-zero polynomials have degrees three and four. Predict the degrees of their product and sum. If both had degree three, which prediction would still be exact?]
  ]

  Powers are repeated products. To cube a binomial, square it first and then multiply the result by one more copy of the original binomial. Writing the two rows of products makes the middle coefficients easier to see.

  #block(breakable: false)[
    #example("5.13", title: "Building a cube", solution: [
      First square to obtain $x^2+4x+4$. Multiplication by $x$ gives $x^3+4x^2+4x$, and multiplication by two gives $2x^2+8x+8$. Adding gives $x^3+6x^2+12x+8$. The square terms contribute four and two.
    ])[Expand $(x+2)^3$. Why does the coefficient of $x^2$ equal six?]
  ]

  #block(breakable: false)[
    #activity([5.13])[Expand $(t-1)^3$ in two stages. Test at one and at zero. Explain why $t^3-1$ passes both checks even though it is wrong.]
  ]

  #h2[Polynomial division]

  Suppose a theatre has $53$ tickets to put into packets of eight. Six packets use $48$ tickets, leaving five. The statement $53=8 times 6+5$ records everything, including the unused tickets. A seventh packet is impossible because five is less than eight.

  In algebra we can ask a similar question. How much of a polynomial can we build from multiples of another polynomial? To make this precise we need a stopping rule. The degree will tell us when to stop.

  #block(breakable: false)[
    #definition("Quotient and remainder")[For a dividend $P(x)$ and a non-zero divisor polynomial $D(x)$, polynomial division gives a quotient $Q(x)$ and remainder $R(x)$ such that $ P(x)=D(x)Q(x)+R(x). $ The remainder is zero or has degree strictly less than the degree of $D$. Division is *exact* when the remainder is zero.]
  ]

  #block(breakable: false)[
    #example("5.14", title: "Knowing when to stop", solution: [
      The equality is correct, but the proposed remainder still has degree one, just like $x+2$. Remove three more copies of $x+2$ from it. Since $3x+7=3(x+2)+1$, we obtain $x^2+5x+7=(x+2)(x+3)+1$.
    ])[A student writes $x^2+5x+7=(x+2)x+(3x+7)$. Is $3x+7$ the final remainder?]
  ]

  #block(breakable: false)[
    #activity([5.14])[A learner writes $x^2+4x+9=(x+1)x+(3x+9)$. Complete the division. Explain why the final constant can be larger than the constant in the divisor.]
  ]

  When the divisor has just one term, try dividing each term of the dividend separately. Divide the numerical coefficients and subtract the exponent of the divisor from the exponent in each term it divides.

  #block(breakable: false)[
    #example("5.15", title: "Dividing by a monomial", solution: [
      The terms give $4x^2$, $-2x$ and $3$. Thus $12x^4-6x^3+9x^2=3x^2(4x^2-2x+3)$. The remainder is zero. This product identity holds even at zero. The corresponding numerical fraction requires $x != 0$.
    ])[Divide $12x^4-6x^3+9x^2$ by $3x^2$. Check by multiplication.]
  ]

  #block(breakable: false)[
    #activity([5.15])[Divide $10y^5-15y^3+5y^2$ by $5y^2$. Rebuild the dividend. At which input is the original fraction undefined?]
  ]

  #block(breakable: false)[
    #example("5.16", title: "Leaving lower powers behind", solution: [
      The leading term gives $3x$. Subtracting $2x^2(3x)$ leaves $5x+2$, of degree one. Since one is less than two, the quotient is $3x$ and the remainder is $5x+2$. Further division of the individual terms would introduce negative powers.
    ])[Divide $6x^3+5x+2$ by $2x^2$ as a polynomial division. Why do we stop after the first term?]
  ]

  #block(breakable: false)[
    #activity([5.16])[Divide $8t^4-4t^2+7$ by $4t^2$. Then divide $3t+1$ by $t^2$. Give both quotients and remainders.]
  ]

  With a binomial divisor, each multiplication usually changes more than one column. We can still remove the leading term first. This repeated procedure is called *polynomial long division*.

  #panel([LONG DIVISION])[
    + Arrange both polynomials in descending powers. Leave a place for each missing power.
    + Divide the current leading term by the leading term of the divisor. Write this term in the quotient.
    + Multiply the whole divisor by this new term. Subtract the entire product.
    + Repeat with what remains until it is zero or has lower degree than the divisor.
  ]

  Try dividing $x^2+5x+4$ by $x+1$. The quotient must start with $x$, because only $x times x$ produces the required $x^2$. The next diagram shows where each subtraction goes.

  #diagram(
    grid(columns: 4, align: center, inset: (x: 7pt, y: 4pt), stroke: 0.5pt + rgb("#53776d"),
      fill: (i,j) => if j == 0 or j == 3 or j == 5 { rgb("#d9eee4") },
      [Step], [Square], [Linear], [Constant],
      [Start], [$x^2$], [$+5x$], [$+4$],
      [Subtract $x(x+1)$], [$x^2$], [$+x$], [$0$],
      [Left], [$0$], [$4x$], [$+4$],
      [Subtract $4(x+1)$], [], [$4x$], [$+4$],
      [Left], [], [$0$], [$0$],
    ),
    [Read each subtraction row as a whole product. The two multipliers give the quotient $x+4$.],
  )

  #block(breakable: false)[
    #example("5.17", title: "An exact division", solution: [
      The first subtraction leaves $4x+4$. Dividing $4x$ by $x$ gives four. Subtracting $4(x+1)$ leaves zero. The identity is $x^2+5x+4=(x+1)(x+4)$, with cross products $4x$ and $x$.
    ])[Why does the second step use four? Write the original dividend as a product and verify it.]
  ]

  #block(breakable: false)[
    #activity([5.17])[Divide $x^2-2x-15$ by $x-5$. Write out the expression left after the first subtraction. Check the signs by expanding your answer.]
  ]

  The most common place to lose a sign is the subtraction step. Write the product in brackets, especially if the divisor contains a minus sign. A zero in an empty column can help you keep the powers aligned.

  #block(breakable: false)[
    #example("5.18", title: "A missing power and a remainder", solution: [
      Start with $2x^3+0x^2-5x+4$. The first quotient term is $2x^2$. Subtracting $2x^3-4x^2$ leaves $4x^2-5x+4$. The next term is $4x$. Subtracting $4x^2-8x$ leaves $3x+4$. Finally subtract $3(x-2)=3x-6$ to leave ten. $ 2x^3-5x+4=(x-2)(2x^2+4x+3)+10. $
    ])[Divide $2x^3-5x+4$ by $x-2$. Keep the missing square term visible at the start.]
  ]

  #block(breakable: false)[
    #activity([5.18])[Divide $x^3-4x+1$ by $x+2$. Write a zero for the missing square term. Reconstruct the dividend and check your remainder by evaluating at $-2$.]
  ]

  #h2[Factors and zeros]

  Look again at the identity from the last worked example.
  $ 2x^3-5x+4=(x-2)(2x^2+4x+3)+10. $
  Which input makes the whole quotient contribution disappear? At $x=2$ the product on the right is zero. On the left we get $16-10+4=10$. We have recovered the remainder without performing the division again.

  #block(breakable: false)[
    #definition("Remainder theorem")[When $P(x)$ is divided by $x-a$, the remainder is the constant $P(a)$. To see why, write $P(x)=(x-a)Q(x)+r$. The divisor has degree one, so the remainder is a constant, possibly zero. Substitution gives $P(a)=(a-a)Q(a)+r=r$.]
  ]

  #block(breakable: false)[
    #example("5.19", title: "Choosing the input", solution: [
      Write $x+3=x-(-3)$. The remainder is $P(-3)=-27+18-5=-14$. Using $P(3)$ would give the remainder on division by $x-3$. A negative constant is a valid remainder.
    ])[Find the remainder when $P(x)=x^3+2x^2-5$ is divided by $x+3$. Why would $P(3)$ answer a different question?]
  ]

  #block(breakable: false)[
    #activity([5.19])[For $F(x)=2x^3-x+4$, find the remainders on division by $x-1$ and $x+1$. Explain why you can do this without finding either quotient.]
  ]

  #block(breakable: false)[
    #definition("Zeros and the factor theorem")[A number $a$ is a *zero* of $P$ when $P(a)=0$. Equivalently, $a$ is a *root* of the equation $P(x)=0$. The *factor theorem* says that $x-a$ is a factor of $P(x)$ if and only if $P(a)=0$.]
  ]

  The words “if and only if” give two directions. If $P(x)=(x-a)Q(x)$, then putting $x=a$ gives zero. Going back, if $P(a)=0$, the remainder theorem tells us the division is exact. We can therefore write $P(x)=(x-a)Q(x)$.

  #block(breakable: false)[
    #example("5.20", title: "A number and its factor", solution: [
      We find $P(2)=4+2-6=0$ and $P(-3)=9-3-6=0$. The corresponding factors are $x-2$ and $x+3$. Expanding $(x-2)(x+3)$ gives the original quadratic.
    ])[For $P(x)=x^2+x-6$, test $2$ and $-3$. How do the signs in the factors relate to the zeros?]
  ]

  #block(breakable: false)[
    #activity([5.20])[For $G(x)=x^2-5x+4$, test $1$, $-1$ and $4$. Which of $x-1$, $x+1$ and $x-4$ divide $G(x)$ exactly? Give a reason for each answer.]
  ]

  Sometimes we know one zero of a cubic but cannot yet see the other factors. Dividing out the known factor leaves a quadratic. That brings us back to the methods of Section 4.

  #block(breakable: false)[
    #example("5.21", title: "From one zero to all the others", solution: [
      We have $P(-1)=-1-2+7-4=0$. Divide by $x+1$. The successive leading terms of the quotient are $x^2,-3x,-4$, leaving zero. Thus $ P(x) = (x+1)(x^2-3x-4). $ The quadratic is $(x-4)(x+1)$. Thus the distinct zeros are $-1$ and $4$. Two of the factors vanish at the same input.
    ])[Given that $-1$ is a zero of $P(x)=x^3-2x^2-7x-4$, find all distinct real zeros and check the given one.]
  ]

  #block(breakable: false)[
    #activity([5.21])[Given that $3$ is a zero of $H(x)=x^3-2x^2-5x+6$, divide by $x-3$ and find all the zeros. Verify the final product.]
  ]

  A factor can occur more than once. For example, $(x-2)^2$ contributes two copies of the same factor. Both copies vanish at the same input. The number of copies is called the *multiplicity* of the zero.

  #block(breakable: false)[
    #example("5.22", title: "Counting distinct zeros", solution: [
      The cubic has two distinct zeros. The zero $2$ has multiplicity two and $-5$ has multiplicity one. For every real $x$, $x^2>=0$, so $x^2+1>=1$. The quadratic has no real zero.
    ])[How many distinct real zeros do $(x-2)^2(x+5)$ and $x^2+1$ have?]
  ]

  #block(breakable: false)[
    #activity([5.22])[List the distinct real zeros of $K(x)=x(x+4)^2(x^2+9)$ and give their multiplicities. What is its degree? Explain the difference between the degree and the number of distinct real zeros.]
  ]

  We can now recover the dimensions from the expanded volume. Notice that the physical question imposes a further condition. Every side of a usable box must be strictly positive.

  #block(breakable: false)[
    #example("5.23", title: "Which cuts are possible?", solution: [
      Extract $4x$ to obtain $4x(x^2-10x+24)=4x(x-4)(x-6)$. This equals $x(8-2x)(12-2x)$. At zero the walls have no height. At four the base has zero width. At six the cuts overlap across the eight-centimetre side. A usable box requires $0<x<4$.
    ])[Factorise $V(x)=4x^3-40x^2+96x$. Find its zeros and interpret each on the original card. Which cuts give a usable box?]
  ]

  #block(breakable: false)[
    #activity([5.23])[Repeat the investigation for a card measuring $14$ cm by $10$ cm. Write the volume as a product, expand it and list its zeros. State the interval of usable cuts. Test a cut size of $2$ cm.]
  ]

  #pagebreak(weak: true)
  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    The same box appeared as a product of three lengths, a list of coefficients and a cubic sum. Choose the product to read its dimensions, line up coefficients to combine expressions, and use division to recover a factor from a known zero.
  ]

  - Collect like terms before naming the degree. The zero polynomial has no leading term.
  - Leave a place for missing powers. When subtracting, change every sign in the second row.
  - Only the leading terms produce the highest power in a product of non-zero polynomials. In a sum those leading terms may cancel.
  - Check a division by rebuilding the dividend and checking the degree of the remainder.
  - For division by $x-a$, evaluate at $a$. A zero remainder gives the factor $x-a$.
  - Check each mathematical answer against the original setting. Even a positive zero may describe an impossible cut.

  We can divide $x^2-4$ exactly by $x-2$ to obtain $x+2$. Yet the fraction $(x^2-4)/(x-2)$ has no value at two. Section 6 examines how to simplify algebraic fractions while keeping track of the inputs we have to exclude.

  #pagebreak(weak: true)
  #h2(numbered: false)[Exercises for Section 5]

  #block(breakable: false)[
    #prompt([5.1])[
      Consider $A(t)=(t+1)(t-1)-t^2+6$, $B(t)=t^2/5-sqrt(3)t$ and $C(t)=2/t+t$.
      + Simplify $A$ and give its degree. Why would reading the degree before expanding be risky?
      + Identify the coefficients of $B$ from degree two down to zero. Classify it by its number of terms.
      + Explain why $C$ is not a polynomial. What happens if you multiply by $t$? State any restriction.
    ]
  ]

  #block(breakable: false)[
    #prompt([5.2])[
      A polynomial is transmitted as $(2,0,-3,0,1)$ in descending powers down to zero.
      + Reconstruct $P(x)$ and identify its leading and constant coefficients.
      + Evaluate $P(-2)$ and $P(2)$. Explain why $P(-x)=P(x)$ for every real $x$.
      + A friend omits the two zeros. Reconstruct the new polynomial and find an input at which the mistake would go unnoticed.
    ]
  ]

  #block(breakable: false)[
    #prompt([5.3])[
      Let $U(x)=x^2+2x-1$ and $W(x)=x^2-2x-1$.
      + Find their sum and difference $U(x)-W(x)$. Explain the degrees.
      + Multiply using the common part $x^2-1$ and the difference of squares.
      + Use the results to find $U(x)^2-W(x)^2$ without squaring either expression separately. Check at two.
    ]
  ]

  #block(breakable: false)[
    #prompt([5.4])[
      A division record gives $P(x)=2x^3+x^2-7x+5$ and divisor $2x-1$.
      + Carry out long division. Show the polynomial left after each subtraction.
      + Reconstruct the dividend. Why is the remainder acceptable?
      + Which input checks the remainder directly? Use it and explain your choice.
    ]
  ]

  #block(breakable: false)[
    #prompt([5.5])[
      Let $F(x)=x^3-5x^2+k x+9$. You know that $x+1$ is a factor.
      + Find $k$ using the factor theorem.
      + Divide by the known factor and factorise the quotient completely.
      + Give all distinct real zeros with their multiplicities. Would $(x-3)^3$ divide $F(x)$ exactly? Explain.
    ]
  ]
]
