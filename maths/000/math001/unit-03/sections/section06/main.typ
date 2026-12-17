#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[Algebraic Fractions and Radicals]

  At the end of Section 5 we divided $x^2-4$ by $x-2$ and obtained $x+2$ with no remainder. Try the same calculation with numbers. Choose $x=3$, then $x=2$. Why does the second calculation stop even though the polynomial division worked perfectly?

  #let chart(n, ..cells) = grid(
    columns: n, align: center + horizon, inset: (x: 8pt, y: 5pt), stroke: 0.5pt + rgb("#53776d"),
    fill: (i,j) => if j == 0 { rgb("#d9eee4") },
    ..cells.pos(),
  )
  #diagram(
    chart(6, [Input $x$], [$0$], [$1$], [$2$], [$3$], [$4$],
      [$(x^2-4)/(x-2)$], [$2$], [$3$], grid.cell(fill: rgb("#fae4be"))[undefined], [$5$], [$6$],
      [$x+2$], [$2$], [$3$], [$4$], [$5$], [$6$]),
    [At two, the second rule still gives a number. The first asks us to divide zero by zero.],
  )

  The product identity $x^2-4=(x-2)(x+2)$ holds for every real number. To turn it into a statement about a fraction we must divide by $x-2$. That step needs a condition. In this final section we shall keep two questions together. What value does the expression give, and for which inputs does it give one?

  #h2[Understanding algebraic fractions]

  A walking club hires a guide for CHF 120 and buys a map costing CHF 4 for each walker. If $n$ walkers share the whole bill equally, each pays $(120+4n)/n$ francs. The fraction bar groups the entire bill before division.

  #block(breakable: false)[
    #definition("Algebraic fraction")[An *algebraic fraction* is a quotient of algebraic expressions. The expression above the bar is the *numerator* and the one below is the *denominator*. A *rational expression* is a quotient of polynomials with a denominator that is not the zero polynomial.]
  ]

  #block(breakable: false)[
    #example("6.1", title: "Reading the bill", solution: [
      The first gives $(120+24)/6=24$ francs per walker. In the second only the maps are shared, giving $120+24/6=124$. That calculation charges each walker the full guide fee.
    ])[Compare $(120+4n)/n$ with $120+4n/n$ for six walkers. Which cost is shared in each calculation?]
  ]

  #block(breakable: false)[
    #activity([6.1])[A group pays CHF 45 for a room and CHF 3 per person for refreshments. Write the cost per person for $m$ people. Identify the numerator and denominator and evaluate for nine people.]
  ]

  #block(breakable: false)[
    #definition("Domain of a rational expression")[For real inputs, the *domain* of $P(x)/Q(x)$ consists of all real numbers for which $Q(x) != 0$. A practical problem may impose further restrictions.]
  ]

  #block(breakable: false)[
    #example("6.2", title: "A restriction from the situation", solution: [
      Both denominators are non-zero. The formula gives $-36$ and $52$ respectively. In the club problem $n$ must be a positive whole number. At zero even the numerical division fails.
    ])[Would $(120+4n)/n$ give a number at $n=-3$ or $n=2.5$? Could either be a group size?]
  ]

  #block(breakable: false)[
    #activity([6.2])[A $30$ cm strip is cut into $k$ equal pieces, each of length $30/k$ cm. State the algebraic domain and the possible values of $k$ for actual cuts, allowing an uncut strip. Interpret $k=1$.]
  ]

  A zero in the numerator has a different effect. Dividing zero by a non-zero number gives zero. Dividing by zero never gives a defined quotient, even when the numerator also vanishes.

  #block(breakable: false)[
    #example("6.3", title: "Zeros above and below", solution: [
      The denominator vanishes at $-1$ and $2$. Exclude both. The numerator vanishes at five, where the denominator is $6 times 3=18$. The only zero is five.
    ])[Find the domain and the zeros of $(x-5)/((x+1)(x-2))$.]
  ]

  #block(breakable: false)[
    #activity([6.3])[For $(t+4)/(t^2-16)$, test $t=-4$, $t=4$ and $t=0$. Does the fraction ever equal zero? Explain.]
  ]

  A denominator can hide its zeros. Use the factorisation methods of Section 4 before deciding which inputs to exclude. A sum of squares deserves a different argument.

  #block(breakable: false)[
    #example("6.4", title: "Two similar denominators", solution: [
      The first denominator is $(x-3)^2$, so only three is excluded. For every real $x$, $x^2+9>=9$. The second fraction therefore accepts every real input.
    ])[Compare the domains of $1/(x^2-6x+9)$ and $1/(x^2+9)$.]
  ]

  #block(breakable: false)[
    #activity([6.4])[Find the domains of $2/(x^2+x-6)$ and $2/((x-1)^2+6)$. Why does knowing the degree alone fail to settle the question?]
  ]

  #h2[Simplifying algebraic fractions]

  In arithmetic, reducing $18/24$ to $3/4$ amounts to dividing both numbers by six. With letters, the proposed common divisor might be zero. Write down the original restrictions before cancelling anything.

  #block(breakable: false)[
    #definition("Cancellation")[If $B != 0$ and $C != 0$, then $(A C)/(B C)=A/B$. The common factor contributes $C/C=1$. This argument requires a factor of the whole numerator and the whole denominator.]
  ]

  #block(breakable: false)[
    #example("6.5", title: "A monomial in common", solution: [
      We need $x != 0$ and $y != 0$. Separate the common factor $6x y$ to obtain $ (6x y times 2x^2)/(6x y times 3y)=(2x^2)/(3y). $ The shorter expression alone would allow $x=0$. The original fraction still excludes it.
    ])[Simplify $(12x^3 y)/(18x y^2)$ and give the restrictions.]
  ]

  #block(breakable: false)[
    #activity([6.5])[Reduce $(15a^2 b^3)/(25a^3 b)$. Which restriction would be easy to lose? Test the shorter formula at $a=1,b=0$.]
  ]

  When a sum occurs above or below the bar, look for a product representation. This is where the quadratic factor pairs and the difference of squares become useful again.

  #block(breakable: false)[
    #example("6.6", title: "Two hidden products", solution: [
      The denominator excludes $3$ and $-3$. Factorising gives $ ((x+3)(x-2))/((x+3)(x-3))=(x-2)/(x-3), quad x != -3,3. $ At $-3$ the reduced formula alone gives $5/6$. We leave that input excluded.
    ])[Simplify $(x^2+x-6)/(x^2-9)$. State the domain before and after the calculation.]
  ]

  #block(breakable: false)[
    #activity([6.6])[Simplify $(u^2-4u+4)/(u^2-u-2)$ and state the original restrictions. Can the result be zero on its domain?]
  ]

  #block(breakable: false)[
    #example("6.7", title: "A tempting cancellation", solution: [
      At $x=2$ the original gives $10/4$, which is not four. The $x$ is an addend. Write $x+8=(x+2)+6$ to obtain $1+6/(x+2)$ for $x != -2$. Now the first term in the numerator contains the entire divisor.
    ])[A student crosses out the $x$ in $(x+8)/(x+2)$ and writes $8/2=4$. How can you diagnose the mistake and rewrite the fraction correctly?]
  ]

  #block(breakable: false)[
    #activity([6.7])[Compare $(3x+6)/(3x)$ and $(3x+6)/3$. Simplify both and explain exactly what cancels. Check at $x=2$.]
  ]

  Sometimes the two factors you want to cancel appear in the opposite order of subtraction. Swap the terms only after accounting for the resulting minus sign.

  #block(breakable: false)[
    #example("6.8", title: "Opposite factors", solution: [
      Since $3-t=-(t-3)$, the numerator is $-(t-3)(3+t)$. The result is $-(3+t)$ for $t != 3$. At zero the original gives $9/(-3)=-3$, confirming the sign.
    ])[Simplify $(9-t^2)/(t-3)$. Why does the answer have a negative sign?]
  ]

  #block(breakable: false)[
    #activity([6.8])[Simplify $(p^2-25)/(5-p)$ and $(5-p)/(p-5)$. State both domains. Check each at $p=6$.]
  ]

  #h2[Arithmetic with algebraic fractions]

  The arithmetic of Unit 2 still applies. For addition and subtraction the denominators describe the size of the parts being counted. A common denominator lets us count parts of the same size. For multiplication we can multiply the numerators and the denominators directly.

  #block(breakable: false)[
    #example("6.9", title: "One denominator, one subtraction", solution: [
      Keep the second numerator together. For $x != -2$ we have $ ((5x+1)-(2x-3))/(x+2)=(3x+4)/(x+2). $ Subtracting $-3$ adds three. At zero the difference is $1/2-(-3/2)=2$.
    ])[Simplify $(5x+1)/(x+2)-(2x-3)/(x+2)$. Where do we need brackets?]
  ]

  #block(breakable: false)[
    #activity([6.9])[Combine $(4y-5)/(y-1)-(y+2)/(y-1)$. Check at $y=2$. Why does the denominator stay unchanged?]
  ]

  To change the denominator, multiply by one in a useful form. For instance, to put $1/x$ over $x(x+1)$, multiply it by $(x+1)/(x+1)$. This requires $x+1 != 0$. If the second fraction already has denominator $x+1$, that exclusion is already part of the problem.

  #block(breakable: false)[
    #example("6.10", title: "Finding a common denominator", solution: [
      Exclude zero and $-1$. The first fraction needs the factor $x+1$ and the second needs $x$. Thus $ (2(x+1)+3x)/(x(x+1))=(5x+2)/(x(x+1)). $ At two the sum is $1+1=2$, matching $12/6$.
    ])[Combine $2/x+3/(x+1)$ into one fraction. Check at $x=2$.]
  ]

  #block(breakable: false)[
    #activity([6.10])[Two pumps fill a tank separately in $t$ and $t+2$ hours. Add their hourly rates $1/t+1/(t+2)$. For $t=2$, what fraction of the tank do they fill together in one hour? Assume constant rates.]
  ]

  Multiplying all the denominators gives a common denominator, but can introduce unnecessary copies of a factor. Factorise first and retain enough copies of each factor to cover every denominator.

  #diagram(
    chart(4, [Denominator], [Copies of $x$], [Copies of $x-1$], [Missing factor],
      [$x^2$], [$2$], [$0$], [$x-1$],
      [$x(x-1)$], [$1$], [$1$], [$x$],
      [$x^2(x-1)$], [$2$], [$1$], [$1$]),
    [The common denominator uses the larger count in each column.],
  )

  #block(breakable: false)[
    #example("6.11", title: "Avoiding a repeated factor", solution: [
      For $x != 0,1$ the common denominator is $x^2(x-1)$. The numerator becomes $(x-1)-x=-1$. The result is $-1/(x^2(x-1))$. At $x=2$ we get $1/4-1/2=-1/4$.
    ])[Simplify $1/x^2-1/(x(x-1))$ using the table.]
  ]

  #block(breakable: false)[
    #activity([6.11])[Combine $2/(x-3)+6/(x^2-9)$ using the smallest common polynomial denominator with leading coefficient one. State the restrictions and check at zero.]
  ]

  For multiplication, write each numerator and denominator as a product. Then look across the whole fraction for factors to cancel. You can often avoid an expansion followed immediately by a factorisation.

  #block(breakable: false)[
    #example("6.12", title: "Multiplying in product form", solution: [
      The original denominators exclude zero and $-1$. In $ ((x-1)(x+1) times 6x)/(3x(x+1)) $ the factors $x$ and $x+1$ cancel and $6/3=2$. We obtain $2(x-1)$, still with $x != 0,-1$.
    ])[Simplify $(x^2-1)/(3x) times (6x)/(x+1)$.]
  ]

  #block(breakable: false)[
    #activity([6.12])[Multiply $(a^2-4)/(a+5)$ by $(a+5)/(a-2)$. Which inputs remain excluded? Check the result at $a=-2$.]
  ]

  Division brings one extra question. Could the fraction we are dividing by be zero? Check that it is defined and non-zero before turning it upside down.

  #block(breakable: false)[
    #definition("Dividing fractions")[For $B != 0$, $D != 0$ and $C != 0$, $ A/B div C/D=A/B times D/C. $ The first two conditions make the fractions meaningful. The third permits division by the second fraction.]
  ]

  #block(breakable: false)[
    #example("6.13", title: "The exclusion that disappears on inversion", solution: [
      First exclude one and three from the denominators. Also exclude $-2$, where the divisor is zero. Multiplying by the reciprocal gives $ (x(x-3))/((x-1)(x+2)), quad x != 1,3,-2. $ The new numerator vanishes at three, but the original divisor was undefined there.
    ])[Simplify $x/(x-1) div (x+2)/(x-3)$. What is special about $x=3$?]
  ]

  #block(breakable: false)[
    #activity([6.13])[Simplify $(y^2-4)/(y+1) div (y-2)/(y+1)$. Distinguish a zero denominator from a zero divisor. Can the final value be zero?]
  ]

  #h2[Algebraic powers and radicals]

  We now have two ways to read $x^5/x^2$. Cancelling common factors leaves $x^3$ when $x != 0$. Subtracting the exponents gives the same result. Reverse the fraction and the subtraction gives $2-5=-3$. What should a negative power mean?

  #block(breakable: false)[
    #definition("Integer powers")[For non-zero $a$ and integers $m,n$, $ a^m a^n=a^(m+n), quad a^m/a^n=a^(m-n), quad (a^m)^n=a^(m n). $ In particular $a^0=1$ and $a^(-n)=1/a^n$ for positive integers $n$. A negative exponent takes a reciprocal.]
  ]

  #block(breakable: false)[
    #example("6.14", title: "Tracking the powers", solution: [
      The square applies to both factors. We get $4x^6/x^8=4x^(-2)=4/x^2$ for $x != 0$. The negative exponent puts a factor below the fraction bar. It does not change the sign of four.
    ])[Simplify $(2x^3)^2/x^8$ using positive exponents in the answer.]
  ]

  #block(breakable: false)[
    #activity([6.14])[Write $(3a^2 b^(-1))^2/(9a^3)$ with positive exponents. Give the original restrictions and check at $a=-2,b=2$.]
  ]

  #block(breakable: false)[
    #definition("Roots and fractional powers")[The expression under a root sign is the *radicand*. For a positive integer $n$, $root(n,a)$ denotes the real $n$th root, taking the non-negative root when $n$ is even. For a reduced fraction $m/n$ with $n>0$ we use $a^(m/n)=(root(n,a))^m$ wherever this real expression is defined.]
  ]

  For an even root, the radicand must be non-negative. An odd root accepts every real number. A negative exponent also excludes zero, because we take a reciprocal. We leave $0^0$ undefined. For a positive base the usual exponent laws extend to rational exponents. With negative bases, check the roots explicitly before applying a power law.

  #block(breakable: false)[
    #example("6.15", title: "Root first or reciprocal first?", solution: [
      The fourth root of sixteen is two, giving $2^(-3)=1/8$. The cube root of $-8$ is $-2$, giving $(-2)^2=4$. The last expression would require a real square root of $-8$, which does not exist.
    ])[Evaluate $16^(-3/4)$ and $(-8)^(2/3)$. Would $(-8)^(3/2)$ give a real number?]
  ]

  #block(breakable: false)[
    #activity([6.15])[Evaluate $27^(-2/3)$, $(-32)^(3/5)$ and $0^(1/3)$. Explain why $0^(-1/3)$ is different.]
  ]

  A square root in a denominator imposes two conditions at once. First the root must be real. Then it must be non-zero. It helps to test the boundary value separately.

  #block(breakable: false)[
    #example("6.16", title: "Is the endpoint included?", solution: [
      Both require $x-4>=0$. At four the root is zero. The first expression therefore allows $x>=4$, whereas the reciprocal requires $x>4$.
    ])[Compare the real domains of $sqrt(x-4)$ and $1/sqrt(x-4)$.]
  ]

  #block(breakable: false)[
    #activity([6.16])[State the real domains of $(5-t)^(1/2)$, $(5-t)^(-1/2)$ and $(5-t)^(-1/3)$. Test $t=5$ and $t=6$ to justify your boundaries.]
  ]

  For non-negative $a$ and $b$, $sqrt(a b)=sqrt(a)sqrt(b)$. The right side is non-negative and its square is $a b$, so it is precisely the principal square root. We can use this fact to remove square factors.

  #block(breakable: false)[
    #example("6.17", title: "Extracting square factors", solution: [
      Since $72=36 times 2$ and $8=4 times 2$, the sum becomes $6sqrt(2)+2sqrt(2)=8sqrt(2)$. Both terms contain the same factor $sqrt(2)$.
    ])[Simplify $sqrt(72)+sqrt(8)$. Why can the final terms be collected?]
  ]

  #block(breakable: false)[
    #activity([6.17])[Simplify $sqrt(75)-sqrt(12)+sqrt(2)$. A friend suggests replacing the first difference by $sqrt(63)$. Test the suggestion by squaring both quantities.]
  ]

  What changes if the square factor contains a variable? Take $t=-3$. Squaring gives nine. Applying the square root gives positive three. The original sign was lost when we squared.

  #block(breakable: false)[
    #definition("Absolute value and the square root")[The *absolute value* $abs(t)$ is the distance from $t$ to zero on the number line. It equals $t$ for $t>=0$ and $-t$ for $t<0$. For every real $t$, $ sqrt(t^2)=abs(t). $]
  ]

  #diagram(
    chart(4, [$x$], [$x-3$], [$(x-3)^2$], [$sqrt((x-3)^2)$],
      [$1$], [$-2$], [$4$], [$2$],
      [$3$], [$0$], [$0$], [$0$],
      [$5$], [$2$], [$4$], [$2$]),
    [Inputs one and five lie the same distance from three. The last column records this distance.],
  )

  #block(breakable: false)[
    #example("6.18", title: "A distance from three", solution: [
      The result is $abs(x-3)$. Below three, $x-3$ is negative, so the distance is $-(x-3)=3-x$. At $x=1$ this gives two, agreeing with the table.
    ])[Simplify $sqrt((x-3)^2)$ for all real $x$, then for $x<3$.]
  ]

  #block(breakable: false)[
    #activity([6.18])[Simplify $sqrt(9(2-t)^2)$ for all real $t$. Give formulas without absolute value signs on either side of two. Check at $t=0,2,5$.]
  ]

  #block(breakable: false)[
    #example("6.19", title: "Checking the domain before splitting a root", solution: [
      At zero the original radicand is zero, but $sqrt(-1)$ on the right is not real. For $x != 0$, the factor $x^2$ is positive, so the radicand requires $x>=1$. The split form works for $x>=1$. Record the separate value zero at $x=0$.
    ])[Can we write $sqrt(x^2(x-1))=abs(x)sqrt(x-1)$ for every input allowed on the left?]
  ]

  #block(breakable: false)[
    #activity([6.19])[Find the full domain of $sqrt((t-2)^2(1-t))$. Simplify wherever the product rule applies and investigate $t=2$ separately.]
  ]

  #h2[Rationalising denominators]

  A square has area two square metres, so its side is $sqrt(2)$ metres. Someone marks the midpoint of a side and labels the half-length $sqrt(2)/2$. Another person writes $1/sqrt(2)$ metres. Can both labels be exact?

  #block(breakable: false)[
    #definition("Rationalising a denominator")[To *rationalise* a denominator, rewrite a fraction so that the denominator contains no radicals. Multiply the numerator and denominator by the same non-zero expression. This changes the form while preserving the value on the allowed inputs.]
  ]

  #block(breakable: false)[
    #example("6.20", title: "Two labels for one length", solution: [
      Multiply by $sqrt(2)/sqrt(2)$. The denominator is now $sqrt(2)sqrt(2)=2$, so the result is $sqrt(2)/2$. Doubling either label gives the original side length $sqrt(2)$.
    ])[Show that $1/sqrt(2)$ and $sqrt(2)/2$ agree. Check without using a decimal approximation.]
  ]

  #block(breakable: false)[
    #activity([6.20])[Rationalise $6/sqrt(12)$. Simplify the radical first. Verify by multiplying your final answer by $sqrt(12)$.]
  ]

  #block(breakable: false)[
    #example("6.21", title: "A variable under the root", solution: [
      The root is real and non-zero for $t>0$. On this domain $sqrt(t)/sqrt(t)=1$. Multiplying gives $(5sqrt(t))/(2t)$. The condition $t>0$ stays with the result.
    ])[Rationalise $5/(2sqrt(t))$ and state the domain. Why is the multiplier safe?]
  ]

  #block(breakable: false)[
    #activity([6.21])[Rationalise $3/sqrt(x+4)$ and check at $x=5$. What prevents us from using $x=-4$?]
  ]

  With a two-term denominator, multiplying by the same denominator again may leave a radical in the middle term. For example, $(3+sqrt(2))^2=11+6sqrt(2)$. Which product from Section 3 removes both cross terms?

  #block(breakable: false)[
    #definition("Conjugate expressions")[The expressions $A+B$ and $A-B$ are *conjugates* in this setting. Their product is $A^2-B^2$. When the two squares are rational numbers, the product is rational.]
  ]

  #diagram(
    chart(3, [$times$], [$3$], [$-sqrt(2)$],
      [$3$], [$9$], grid.cell(fill: rgb("#fae4be"))[$-3sqrt(2)$],
      [$sqrt(2)$], grid.cell(fill: rgb("#fae4be"))[$3sqrt(2)$], [$-2$]),
    [The highlighted products sum to zero. The denominator becomes $9-2=7$.],
  )

  #block(breakable: false)[
    #example("6.22", title: "Choosing the conjugate", solution: [
      Use $3-sqrt(2)$, which is positive. Then $ (7(3-sqrt(2)))/((3+sqrt(2))(3-sqrt(2)))=(7(3-sqrt(2)))/7=3-sqrt(2). $ The check is $(3-sqrt(2))(3+sqrt(2))=7$.
    ])[Rationalise $7/(3+sqrt(2))$. How could you check the result in one multiplication?]
  ]

  #block(breakable: false)[
    #activity([6.22])[Rationalise $2/(sqrt(7)+sqrt(5))$. Explain why the final result is positive and multiply back to check.]
  ]

  #pagebreak(weak: true)
  *When an equivalent form needs an exception*

  The conjugate can introduce a new difficulty when it contains a variable. Before using it as both numerator and denominator, ask whether it can vanish at an allowed input.

  #block(breakable: false)[
    #example("6.23", title: "When the conjugate is zero", solution: [
      The original allows every $x>=0$. For $x != 4$ in this domain we can multiply by $(sqrt(x)-2)/(sqrt(x)-2)$ to get $(sqrt(x)-2)/(x-4)$. At four this multiplier is undefined. Return to the original fraction to obtain $1/4$. Both parts are needed to describe the original rule.
    ])[Rationalise $1/(sqrt(x)+2)$ while retaining the entire real domain.]
  ]

  #block(breakable: false)[
    #activity([6.23])[Compare $1/(sqrt(t)-3)$ and $1/(sqrt(t)+3)$. Rationalise each. Which rule needs a separate value at $t=9$? Explain the difference.]
  ]

  #diagram(
    chart(3, [Input], [$1/(sqrt(x)+2)$], [$(sqrt(x)-2)/(x-4)$],
      [$0$], [$1/2$], [$(-2)/(-4)=1/2$],
      [$4$], [$1/4$], grid.cell(fill: rgb("#fae4be"))[undefined],
      [$9$], [$1/5$], [$1/5$]),
    [At four the conjugate vanishes. The original denominator is still four.],
  )

  Compare this table with the one that opened the section. At the start, cancelling a factor filled a gap in the original rule. Here, multiplying by a conjugate has created a gap in the new rule. Which column should you trust at the disputed input? Always go back to the formula that defined the problem.

  #pagebreak(weak: true)
  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    A formula and its allowed inputs belong together. Cancelling a factor may hide an excluded input. Introducing a conjugate may temporarily exclude a valid input. In either case, return to the original expression to decide what belongs in the answer.
  ]

  - Factor each denominator to find its real zeros. Check the divisor itself when dividing by a fraction.
  - Cancel common factors of whole products. For a sum or difference, first put the fractions over a common denominator.
  - Negative powers require a non-zero base. With fractional powers, reduce the exponent and check the root and any reciprocal separately.
  - A principal square root is non-negative. Write $sqrt(A^2)=abs(A)$ until you know the sign of $A$.
  - To remove a radical from a denominator, use a non-zero multiplier. A conjugate turns a product into a difference of squares.

  #h2(numbered: false)[Looking back over Unit 3]

  Take a fresh sheet of paper and start with the question that opened this section. For which real $x$ does the following equality hold?
  $ (x^2-4)/(x-2)=4 $

  You can now use almost every section of this unit in one short argument. The letter is an unknown. The equals sign asks when two values agree. Expanding $(x-2)(x+2)$ gives $x^2-4$, so factorisation and polynomial division both suggest the expression $x+2$.

  The original denominator excludes two. On the remaining inputs the question reduces to $x+2=4$. Its only candidate is two, precisely the excluded input. The original equation has no solution.

  Change the right-hand side to five. This time the candidate is three. Checking the original fraction gives $(9-4)/(3-2)=5$. One small change has turned an impossible equation into one with a solution.

  In Unit 4, *Equations and Inequalities*, we shall ask which operations preserve the solutions of a problem and how to recognise when a calculation has introduced or lost a possible answer.

  #pagebreak(weak: true)
  #h2(numbered: false)[Exercises for Section 6]

  #block(breakable: false)[
    #prompt([6.1])[
      The walking club pays CHF 180 for transport and CHF 6 per walker for lunch. Two guests pay nothing. The other walkers share the full bill equally. Let $n$ include everyone.
      + Write the payment per paying walker. State the mathematical domain and the possible group sizes.
      + Rewrite the payment as $6$ plus a fraction. Explain the numerator of that fraction.
      + Calculate the payment for ten people and check that the payments cover the bill.
    ]
  ]

  #block(breakable: false)[
    #prompt([6.2])[
      Consider $F(x)=(x^2-2x-8)/(x^2-16)$.
      + Factorise and simplify. State every excluded input.
      + Find the zeros of $F$. Explain why one zero of the numerator does not qualify.
      + Someone writes $F(4)=3/4$. Explain how they obtained this value and why the claim fails.
    ]
  ]

  #block(breakable: false)[
    #prompt([6.3])[
      Let $H(t)=(1/t+1/(t+2)) div ((t+1)/(t+2))$.
      + List the restrictions before simplifying. Give a reason for each.
      + Combine the sum and simplify the quotient.
      + Check at $t=2$. Which inputs would be admitted by the shorter expression alone that the original forbids?
    ]
  ]

  #block(breakable: false)[
    #prompt([6.4])[
      A square has area $8(s-2)^2$ square metres.
      + Express the side length using a simplified radical. Explain the sign choice.
      + Compare the side lengths at $s=-1$ and $s=5$. What happens at $s=2$?
      + For which real $s$ is $(8(s-2)^2)^(-1/2)$ defined? Interpret it geometrically.
    ]
  ]

  #block(breakable: false)[
    #prompt([6.5])[
      Consider $G(x)=(sqrt(x+1)-1)/x$.
      + State the real domain. Explain why substituting zero into the numerator alone is insufficient.
      + Multiply both parts by the conjugate of the numerator and simplify. Why can this conjugate never vanish?
      + Compare both forms at $x=3$ and $x=-1$. Does the shorter rule give a value at an additional input?
    ]
  ]
]
