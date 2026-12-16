#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled: true)[

  #h1(new-page: false)[Powers, Roots and Scientific Notation]

  At the end of Section 5 we multiplied CHF 500 by $1.04$ three times. Imagine doing the same calculation for thirty years. A single missing factor would change the answer, yet it would be hard to spot among all the others. How could you record both the factor and the number of times it occurs?

  We shall start by counting factors. Then we shall turn the question round. If you know the result of multiplying a number by itself, how much can you recover about the original number?

  #h2[Understanding powers]

  Think of a branching path. At each junction you can turn left or right. After one choice there are two possible histories. After two choices there are four, since either first turn can be followed by either second turn. Every additional choice doubles the count.

  #block(breakable: false)[
    #definition("Power with a positive integer exponent")[In $a^n$, the *base* $a$ is the repeated factor and the *exponent* $n$ tells us how many copies of it appear in the product. Thus $a^1=a$ and $a^3=a times a times a$.]
  ]

  #block(breakable: false)[
    #example("6.1", title: "Counting choices", solution: [
      Each of the five choices contributes a factor of two. The count is $2^5=2 times 2 times 2 times 2 times 2=32$. By contrast $2 times 5=10$ counts five groups of two. In the power there are five factors and four multiplication signs.
    ])[
      How many different sequences of turns are possible at five junctions? Compare $2^5$ with $2 times 5$.
    ]
  ]

  #block(breakable: false)[
    #activity([6.1])[
      A code uses four positions. Each position can contain any of three symbols and repetition is allowed. How many codes are possible? What if you add one position?
    ]
  ]

  The expression $500 times 1.04^3$ now records the calculation from Section 5. The exponent belongs to the growth factor. Only the initial payment occurs once.

  #block(breakable: false)[
    #example("6.2", title: "What is repeated?", solution: [
      The parentheses make the entire product the base. Expanding gives three factors of $500$ as well as three of $1.04$. For the balance we need just $500 times 1.04^3=562.432$ francs before rounding.
    ])[
      Why does $(500 times 1.04)^3$ describe a different calculation?
    ]
  ]

  #block(breakable: false)[
    #activity([6.2])[
      A machine starts with $800$ sheets and uses half of the remaining sheets on each of three runs. Write a power expression and evaluate it.
    ]
  ]

  The names *square* and *cube* come from geometry. Lay out three rows of three tiles. Then imagine replacing each tile with a unit cube and building three such layers.

  #diagram(image("../../figures/cube-layers.svg", width: 100%, alt: "The green square contains nine tiles. The three orange layers together form a cube of twenty-seven unit cubes."), [The green square contains nine tiles. The three orange layers together form a cube of twenty-seven unit cubes.])

  #block(breakable: false)[
    #example("6.3", title: "Measuring in two and three directions", solution: [
      The square covers $3 times 3=9$ square centimetres. One layer of the cube contains nine unit cubes. Three layers give $3 times 3 times 3=27$ cubic centimetres. Each dimension contributes one length factor.
    ])[
      A square and a cube each have side length $3$ cm. What do $3^2$ and $3^3$ measure here?
    ]
  ]

  #block(breakable: false)[
    #activity([6.3])[
      Double the side length. By what factors do the area and volume change? Check by counting tiles and layers.
    ]
  ]

  The choice of base matters especially when a minus sign is present. In the usual order of operations, evaluate powers before applying a minus sign outside the power, then perform multiplication and division before addition and subtraction.

  #block(breakable: false)[
    #example("6.4", title: "Which sign is inside?", solution: [
      The first is $(-3) times (-3)=9$. The second takes the opposite of the square, giving $-(3^2)=-9$. In the third, two negative factors give a positive product and the remaining negative factor gives $-27$.
    ])[
      Compare $(-3)^2$, $-3^2$ and $(-3)^3$.
    ]
  ]

  #block(breakable: false)[
    #activity([6.4])[
      Evaluate $2+3 times (-2)^4$ and $2-3 times 2^4$. Why is the fourth power of a negative number positive?
    ]
  ]

  #h2[Laws of exponents]

  Write $2^3$ beside $2^4$. When you multiply the two products you can count the factors without working out either product. For now, all exponents are positive integers.

  #block(breakable: false)[
    #example("6.5", title: "Joining two products", solution: [
      The product has three twos followed by four more, giving $2^(3+4)=2^7=128$. The sum is $8+16=24$. Addition does not join the lists of factors.
    ])[
      Simplify $2^3 times 2^4$. Would the same rule work for $2^3+2^4$?
    ]
  ]

  #block(breakable: false)[
    #activity([6.5])[
      Write $7^2 times 7^3 times 7$ as one power. A learner writes $2^3 times 5^2=10^5$. Test the claim.
    ]
  ]

  #block(breakable: false)[
    #definition("Product and quotient with a common base")[Counting factors gives $a^m times a^n=a^(m+n)$. If $a != 0$ and $m>n$, cancelling $n$ factors gives $a^m div a^n=a^(m-n)$.]
  ]

  #block(breakable: false)[
    #example("6.6", title: "Removing matched factors", solution: [
      The numerator contains eight fives. Each of the five factors below cancels one above because $5/5=1$. Three remain, giving $5^3=125$.
    ])[
      Simplify $(5^6 times 5^2)/5^5$ without evaluating the individual powers.
    ]
  ]

  #block(breakable: false)[
    #activity([6.6])[
      Simplify $12^8 div (12^3 times 12^4)$. Explain why replacing every base by zero would make the calculation invalid.
    ]
  ]

  Now put one power inside another. The outer exponent counts groups and the inner exponent counts the factors in each group.

  #block(breakable: false)[
    #example("6.7", title: "Counting in groups", solution: [
      Four copies of $3^2$ contain eight threes, giving $3^8$. The second expression contains six threes, giving $3^6$. In general $(a^m)^n=a^(m n)$ because there are $n$ groups of $m$ factors.
    ])[
      Compare $(3^2)^4$ and $3^2 times 3^4$.
    ]
  ]

  #block(breakable: false)[
    #activity([6.7])[
      Write $(2^3)^5$ and $(2^5)^3$ as powers of two. Is $2^(3^2)$ equal to $(2^3)^2$?
    ]
  ]

  A different regrouping helps when the base is a product or quotient. Expand $(a b)^3$ into three copies of $a b$. Rearranging the factors collects three copies of each letter. Multiplying fractions likewise collects all the numerators and all the denominators.

  #block(breakable: false)[
    #definition("Powers of products and quotients")[For a positive integer $n$, $(a b)^n=a^n b^n$. For $b != 0$, $(a/b)^n=a^n/b^n$.]
  ]

  #block(breakable: false)[
    #example("6.8", title: "Making a convenient base", solution: [
      Regrouping gives $(4 times 25)^3=100^3=1 000 000$. The quotient gives $8/125$. For the sum, $7^3=343$ whereas $8+125=133$. Expanding the three brackets also produces products containing both twos and fives.
    ])[
      Find $4^3 times 25^3$ and $(2/5)^3$. Why is $(2+5)^3$ different from $2^3+5^3$?
    ]
  ]

  #block(breakable: false)[
    #activity([6.8])[
      Use a single base to calculate $18^4 div 6^4$. Then use a numerical example to disprove $(a-b)^2=a^2-b^2$.
    ]
  ]

  #h2[Zero and negative exponents]

  Imagine following the doubling process backwards. Moving one step forwards multiplies by two, so moving backwards divides by two. Which value must lie immediately before $2^1$?

  #diagram(image("../../figures/power-steps.svg", width: 100%, alt: "Moving one place to the right lowers the exponent by one and divides the value by two."), [Moving one place to the right lowers the exponent by one and divides the value by two.])

  #block(breakable: false)[
    #example("6.9", title: "The step to zero", solution: [
      The step from $2^1$ gives $2 div 2=1$. Also $7^3 div 7^3=1$. Subtracting the exponents gives $7^(3-3)=7^0$, so consistency requires $7^0=1$.
    ])[
      Use the pattern to find $2^0$. Then explain why $7^0$ must give the same value if we keep the quotient law.
    ]
  ]

  #block(breakable: false)[
    #activity([6.9])[
      Find $(-8)^0$ and $-(8^0)$. Which step prevents us from using this argument to assign a value to $0^0$?
    ]
  ]

  #block(breakable: false)[
    #definition("Zero and negative exponents")[For $a != 0$ and a positive integer $n$, define $a^0=1$ and $a^(-n)=1/a^n$. The second identity makes $a^n times a^(-n)=1$, as the product law requires.]
  ]

  #block(breakable: false)[
    #example("6.10", title: "Reading a negative exponent", solution: [
      Take reciprocals of the corresponding positive powers. They are $1/9$, $1/9$ and $-1/27$. The negative exponent requests a reciprocal. The sign of the result depends on the base and the parity of the exponent.
    ])[
      Evaluate $3^(-2)$, $(-3)^(-2)$ and $(-3)^(-3)$.
    ]
  ]

  #block(breakable: false)[
    #activity([6.10])[
      Evaluate $(2/3)^(-3)$ and $-(2^(-3))$. Could $0^(-3)$ represent a real number?
    ]
  ]

  For non-zero bases the exponent laws now work with all integer exponents. You can check a calculation by replacing each negative power with a fraction and using Section 2.

  #block(breakable: false)[
    #example("6.11", title: "Subtracting a negative exponent", solution: [
      Subtracting exponents gives $5^(-2-(-4))=5^2=25$. Using reciprocals gives $(1/25) div (1/625)=625/25=25$.
    ])[
      Simplify $5^(-2) div 5^(-4)$ in two ways.
    ]
  ]

  #block(breakable: false)[
    #activity([6.11])[
      Simplify $(4^(-2) times 4^5) div 4^4$. Check the result without using a negative exponent.
    ]
  ]

  #h2[Roots and radicals]

  A square garden covers $49$ square metres. Finding its side reverses the calculation that found its area. There is a small difficulty. Both $7$ and $-7$ have square $49$. Geometry gives us a reason to choose the non-negative answer.

  #block(breakable: false)[
    #definition("Principal square root")[For $a>=0$, $sqrt(a)$ is the unique non-negative number whose square is $a$. The root sign is called a radical sign. For every real $x$, $sqrt(x^2)=abs(x)$.]
  ]

  #block(breakable: false)[
    #example("6.12", title: "A root and an equation", solution: [
      The radical denotes one number, nine. Both $9$ and $-9$ satisfy the equation. In particular $sqrt((-9)^2)=9$. Taking the principal root cannot recover a sign lost by squaring.
    ])[
      Compare $sqrt(81)$ with the possible values of $x$ satisfying $x^2=81$.
    ]
  ]

  #block(breakable: false)[
    #activity([6.12])[
      Evaluate $sqrt(0)$ and $sqrt((-12)^2)$. Which real numbers have square $-12$?
    ]
  ]

  A cube of volume $64$ cubic centimetres has edge length $4$ cm. Cubing also preserves the sign of a negative input. This gives a different inverse from the one for squares.

  #block(breakable: false)[
    #definition("Higher roots")[For an integer $n>=2$, $root(n,a)$ denotes the real number whose $n$th power is $a$, choosing the non-negative root when $n$ is even. Even roots require $a>=0$ in the real numbers. Odd roots allow every real input.]
  ]

  #block(breakable: false)[
    #example("6.13", title: "Odd and even indices", solution: [
      Since $(-5)^3=-125$, the cube root is $-5$. Since $3^4=81$, the principal fourth root is three. Every fourth power is a square of a square, so it cannot be negative.
    ])[
      Evaluate $root(3,-125)$ and $root(4,81)$. Can we take the real fourth root of $-81$?
    ]
  ]

  #block(breakable: false)[
    #activity([6.13])[
      Evaluate $root(5,-32)$, $root(4,16)$ and $root(3,1/8)$. Verify each by raising it to the indicated power.
    ]
  ]

  A root can name an exact length even when a decimal display gives only a nearby value. To judge the accuracy of an estimate, raise candidate lengths to the required power.

  #diagram(image("../../figures/root-interval.svg", width: 100%, alt: "The highlighted interval contains the square root of twenty-one. The labels above compare the squares of its endpoints with twenty-one."), [The highlighted interval contains the square root of twenty-one. The labels above compare the squares of its endpoints with twenty-one.])

  #block(breakable: false)[
    #example("6.14", title: "Narrowing an interval", solution: [
      The squares of $4.5$ and $4.6$ are $20.25$ and $21.16$. To choose the nearer tenth, test their midpoint. Since $4.55^2=20.7025<21$, the root lies above the midpoint. Thus $sqrt(21) approx 4.6$.
    ])[
      Find $sqrt(21)$ to one decimal place without using a square-root key.
    ]
  ]

  #block(breakable: false)[
    #activity([6.14])[
      Use the squares of $5.2$, $5.25$ and $5.3$ to round $sqrt(28)$ to one decimal place. Why is the answer approximate?
    ]
  ]

  For non-negative $a$ and $b$, the product $sqrt(a) sqrt(b)$ is non-negative and its square is $a b$. It must therefore be $sqrt(a b)$. This reasoning lets us remove square factors while keeping the answer exact.

  #block(breakable: false)[
    #example("6.15", title: "Extracting a square", solution: [
      Use $108=36 times 3$, giving $sqrt(108)=6 sqrt(3)$. There is no general sum rule. For example $sqrt(9+16)=5$ whereas $sqrt(9)+sqrt(16)=7$.
    ])[
      Simplify $sqrt(108)$. Would splitting $108$ into a sum of squares give a similar rule?
    ]
  ]

  #block(breakable: false)[
    #activity([6.15])[
      Simplify $sqrt(200)$ and $sqrt(50)$, then add them. Check the result by factoring out the common radical.
    ]
  ]

  What could an exponent of one half mean? If we keep the power-of-a-power law, squaring $a^(1/2)$ should give $a^1$. For positive $a$ we choose the positive root, just as we did for square roots. A numerator other than one tells us what power to take after finding the root.

  #block(breakable: false)[
    #definition("Fractional exponents")[Write $m/n$ in lowest terms with $n>0$. When $n=1$, use the integer exponent rules. For $n>=2$ and $a>0$, $a^(m/n)=(root(n,a))^m$. For base zero the value is zero if $m>0$ and undefined otherwise. A negative real base allows a fractional exponent only when the reduced denominator is odd.]
  ]

  #block(breakable: false)[
    #example("6.16", title: "Taking the root first", solution: [
      Take the fourth root of sixteen and cube it to obtain $2^3=8$. The cube root of twenty-seven is three, so the second value is $3^(-2)=1/9$. The real cube root of $-8$ is $-2$, whose square is four.
    ])[
      Evaluate $16^(3/4)$, $27^(-2/3)$ and $(-8)^(2/3)$.
    ]
  ]

  #block(breakable: false)[
    #activity([6.16])[
      Which have real values under this convention, $(-16)^(1/2)$, $(-8)^(2/6)$, $0^(3/5)$ and $0^(-1/2)$? Explain each decision.
    ]
  ]

  Be careful when applying power laws beyond integer exponents. For example, $((-3)^2)^(1/2)=3$ whereas $(-3)^(2 times 1/2)=-3$. Use positive bases when freely combining fractional powers.

  #h2[Scientific notation]

  A camera records $12 000 000$ pixels. A detector records a delay of $0.000 012$ seconds. These numbers share the digits one and two. Their strings of zeros tell us where those digits belong.

  #block(breakable: false)[
    #definition("Scientific notation")[Write a non-zero number as $c times 10^n$, where $1<=abs(c)<10$ and $n$ is an integer. The coefficient $c$ carries the sign and significant digits. The power of ten sets the scale. Write zero simply as $0$.]
  ]

  #block(breakable: false)[
    #example("6.17", title: "Counting places", solution: [
      The camera count is $1.2 times 10^7$. The delay is $1.2 times 10^(-5)$ seconds. Dividing $1.2$ by $100 000$ gives the small positive delay. The negative sign belongs to the exponent.
    ])[
      Express both readings in scientific notation. Why does the delay have a negative exponent?
    ]
  ]

  #block(breakable: false)[
    #activity([6.17])[
      Write $-0.000 407$ and $830 000$ in scientific notation. Rewrite $45 times 10^3$ in standard form.
    ]
  ]

  For multiplication and division, group the coefficients and deal with the powers of ten separately. Check the coefficient again at the end.

  #block(breakable: false)[
    #example("6.18", title: "Data per second", solution: [
      The product is $12 times 10^7=1.2 times 10^8$ bytes per second. Dividing the target by the rate gives $(6/1.2) times 10^(8-8)=5$ seconds.
    ])[
      A camera produces $2.4 times 10^6$ bytes per frame at $5 times 10^1$ frames per second. Find the number of bytes per second and the time to produce $6 times 10^8$ bytes.
    ]
  ]

  #block(breakable: false)[
    #activity([6.18])[
      A sensor records $4 times 10^3$ samples per second for $3 times 10^2$ seconds. Each sample needs two bytes. How many bytes are needed? Check by dividing back.
    ]
  ]

  For a sum or difference, choose a shared power of ten. This is the same idea as counting fractions in a shared unit.

  #block(breakable: false)[
    #example("6.19", title: "Matching scales", solution: [
      Express both in hundred-thousands. The second term is $0.7 times 10^5$. Distribute in reverse to obtain $(3.2+0.7) times 10^5=3.9 times 10^5$.
    ])[
      Combine $3.2 times 10^5$ and $7 times 10^4$ by addition.
    ]
  ]

  #block(breakable: false)[
    #activity([6.19])[
      Subtract $8 times 10^(-4)$ from $1.1 times 10^(-3)$. Check in ordinary decimal notation.
    ]
  ]

  An exact difference of one order of magnitude means a factor of ten. For two positive quantities in scientific notation, divide the coefficients as well as subtracting the exponents to find the exact factor. To judge how close a factor is to a power of ten, divide the larger by the smaller. A quotient closer to one means the two factors are closer on a multiplicative scale.

  #block(breakable: false)[
    #example("6.20", title: "How many times larger?", solution: [
      The first ratio is $10^3=1000$, exactly three orders of magnitude. The second is $(1.1/9.9) times 10=10/9$, only slightly above one. Crossing a power of ten can change the exponent even for nearby numbers.
    ])[
      Compare $3 times 10^6$ with $3 times 10^3$, then compare $1.1 times 10^4$ with $9.9 times 10^3$.
    ]
  ]

  #block(breakable: false)[
    #activity([6.20])[
      A file grows from $8 times 10^4$ to $4 times 10^7$ bytes. Find the growth factor. Is the growth factor multiplicatively closer to $100$ or to $1000$? Calculate both quotients.
    ]
  ]

  #block(breakable: false)[
    #h2(numbered: false)[What to take away]

    #panel([KEY IDEAS])[Count factors before choosing an exponent law. When a calculation runs backwards, ask whether the original sign can be recovered and whether any step divides by zero.]

    - Equal bases let you add exponents in a product and subtract them in a quotient. A power of a power groups repeated factors.

    - A non-zero base raised to zero gives one. Negative exponents give reciprocals.

    - An even root in the real numbers requires a non-negative input. The principal square root of $x^2$ is $abs(x)$.

    - A fractional exponent combines a root and an integer power. Reduce the exponent before checking whether the root exists.

    - Scientific notation separates the coefficient from the scale. Match scales before adding and check the coefficient after multiplying. Compare quantities by their full ratio.

    A measurement written as $3.0 times 10^4$ m has the same numerical value as $30 000$ m. In Section 7 we shall see how its notation can also communicate precision.
  ]

  #h2(numbered: false)[Exercises for Section 6]

  #block(breakable: false)[
    #prompt([6.1])[
      + Compare $3^4$, $4^3$ and $3 times 4$.
      + Find $(-2)^4-2^3$ and $-2^4+2^3$.
      + A cube has side $5$ cm. How many unit cubes does it contain? What if its side doubles?
    ]
  ]

  #block(breakable: false)[
    #prompt([6.2])[
      + Simplify $(7^3)^2 times 7^2 div 7^5$.
      + Calculate $8^4 times (1/4)^4$ by regrouping.
      + Explain the error in $(3+4)^2=3^2+4^2$.
    ]
  ]

  #block(breakable: false)[
    #prompt([6.3])[
      + Find $(3/5)^0$ and $(3/5)^(-2)$.
      + Simplify $2^(-4) div 2^(-6)$.
      + Why is $0^3$ allowed while $0^(-3)$ is undefined?
    ]
  ]

  #block(breakable: false)[
    #prompt([6.4])[
      + Simplify $sqrt(147)$ and $root(3,-216)$.
      + Evaluate $81^(-3/4)$ and decide whether $(-81)^(3/4)$ has a real value.
      + Round $sqrt(45)$ to one decimal place using squared bounds.
    ]
  ]

  #block(breakable: false)[
    #prompt([6.5])[
      + Write $0.000 032$ in scientific notation.
      + A pulse lasts that many seconds. How many consecutive pulses fit into $1.6$ seconds with no gaps?
      + Compare the duration with a second pulse lasting $8 times 10^(-6)$ seconds.
    ]
  ]

  #block(breakable: false)[
    #prompt([6.6])[
      Two cubes have edges of $2 times 10^(-2)$ m and $1 times 10^(-1)$ m.

      + By what factor is the second edge longer?
      + Write both volumes in scientific notation in cubic metres. Check their ratio using the edge-length factor.
      + A learner subtracts the exponents in the two volume expressions and concludes that the second volume is exactly three orders of magnitude larger. Explain the mistake. Is the actual factor multiplicatively closer to $100$ or $1000$?
    ]
  ]
]
