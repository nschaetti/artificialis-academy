#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let green=rgb("#18654e")
#let orange=rgb("#bb5026")

// Positions on the upper scale are factors, those below are their logarithms.
#let scale()=align(center,block(width:124mm,height:36mm,breakable:false,{
  let X(t)=(23+18*t)*1mm
  let label(x,y,body)=place(top+left,dx:x,dy:y,text(size:10pt,body))
  let seg(p,q,c)=place(top+left,line(start:p,end:q,stroke:1pt+c))
  label(0mm,7mm,[$x$])
  label(0mm,25mm,[$log_2 x$])
  for (y,c) in ((14mm,green),(23mm,orange)) {seg((X(0),y),(X(5),y),c)}
  for n in range(6) {
    let x=X(n)
    seg((x,12mm),(x,25mm),rgb("#aac3b9"))
    label(x - 6mm,6mm,block(width:12mm,align(center,str(calc.pow(2,n)))))
    label(x - 6mm,26mm,block(width:12mm,align(center,str(n))))
  }
}))

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Laws of Exponents and Logarithms]

  The harbour archive starts at 100 GB. How long does it take to reach 300 GB if the size grows by a factor of 1.2 each month? In Section 3 we found $log_(1.2) 3$ months. Suppose we time the journey in two stages, first to 200 GB and then to 300 GB. How can we check that the two times add up to the same answer?

  #h2[Reviewing exponent laws]

  Start with a simpler clock. A culture doubles every hour. During three hours the factor is $2^3$. During the next two hours it is $2^2$. The total factor is $2^3 times 2^2=2^5$. Dividing by the factor for the first three hours recovers the factor for the remaining two.

  #panel([Three ways to count steps])[
    For $a>0$ and real $u,v$, the laws of exponents give
    $ a^u a^v=a^(u+v), quad a^u/a^v=a^(u-v), quad (a^u)^v=a^(u v). $
    In the last rule, think of $v$ blocks of $u$ steps when both numbers are positive integers. The same identity extends to real exponents for a positive base.
  ]

  #block(breakable: false)[
    #example("4.1", title: "Counting blocks", solution: [
      Two blocks of three doublings give $2^6=64$. Three doublings followed by two give $2^5=32$. Dividing out two doublings leaves $2^1=2$. The operation on the powers tells us what to do with their exponents.
    ])[Compare $(2^3)^2$, $2^3 times 2^2$ and $2^3/2^2$. Why do their exponents differ?]
  ]

  #block(breakable: false)[
    #activity([4.1])[Simplify $(5^(2t+1) times 5^(t-2))/((5^t)^2)$ to a single power. Check the result at $t=1$.]
  ]

  #pagebreak(weak:true)
  #h3[Fractions, negative signs and bases]

  Splitting one step into $n$ equal parts requires a multiplier whose $n$th power is $a$. Reversing a step requires its reciprocal. For $a>0$, integer $m$ and positive integer $n$,
  $ a^(m/n)=(root(n,a))^m, quad a^(-m/n)=1/a^(m/n). $

  Taking the root first often keeps the arithmetic small. For positive $a,b$ we may also distribute a common real exponent over a product or quotient.
  $ (a b)^r=a^r b^r, quad (a/b)^r=a^r/b^r. $

  #block(breakable: false)[
    #example("4.2", title: "Choosing the order of calculation", solution: [
      Take the cube root to get $2/3$, invert to get $3/2$ and square to get $9/4$. With exponent $2/3$ the value is $4/9$. Their product is 1, as required by the sum of the exponents.
    ])[Evaluate $(8/27)^(-2/3)$ exactly. Check your answer by reversing the exponent.]
  ]

  #block(breakable: false)[
    #activity([4.2])[Evaluate $16^(-3/4) times 8^(2/3)$ and express it as a power of 2. Would distributing a square root over the factors in $sqrt((-4)(-9))$ work in real arithmetic?]
  ]

  A positive base lets us use all the laws together without inspecting each exponent. With other bases, inspect the original expression first. For example, $0^(-1)$ would require division by zero. Also, $((-3)^2)^(1/2)=3$, whereas $(-3)^(2 times 1/2)=-3$. The principal square root always returns the nonnegative root.

  #pagebreak(weak:true)
  #h2[The logarithm of a product]

  Suppose we know the times needed to grow by factors $x$ and $y$ at the same rate. Put $u=log_a x$ and $v=log_a y$. Converting to exponential form gives $x=a^u$ and $y=a^v$. Multiply the two equations.
  $ x y=a^u a^v=a^(u+v). $
  The exponent that produces $x y$ is therefore $u+v$. This proves the first logarithm law.

  #panel([Product law])[
    For $a>0$, $a!=1$, $x>0$ and $y>0$,
    $ log_a (x y)=log_a x+log_a y. $
    Throughout this section all logarithms are real and their bases satisfy these two conditions.
  ]

  #block(breakable: false)[
    #example("4.3", title: "Timing the archive in stages", solution: [
      The first factor is $200/100=2$. The second is $300/200=1.5$. Under the continuous model the times in months add to $log_(1.2) 2+log_(1.2) 1.5=log_(1.2) (2 times 1.5)=log_(1.2) 3$. The second 100 GB takes less time because the archive is growing from a larger starting size.
    ])[Find the growth factor for each stage from 100 to 200 GB and from 200 to 300 GB. Combine the two times exactly.]
  ]

  #block(breakable: false)[
    #activity([4.3])[Instead, split the journey at 150 GB. Write both times and combine them. Why would adding the factors give a misleading result?]
  ]

  #pagebreak(weak:true)
  #h3[Measuring multiplication on a logarithmic scale]

  The top row shows successive powers of 2. The lower row records their exponents. Read the two rows together as a single ruler.

  #scale()

  A move from 2 to 8 has the same length as a move from 8 to 32. The increases are 6 and 24, but each move multiplies the value by 4. On the lower row each move adds $log_2 4=2$.

  #block(breakable: false)[
    #example("4.4", title: "Finding a position between marks", solution: [
      The position of 3 is about 1.585. Each doubling adds $log_2 2=1$, so 6 is at about 2.585 and 12 at about 3.585. The positions differ by one unit even though the gaps between the numbers double.
    ])[Suppose $log_2 3 approx 1.585$. Place 3, 6 and 12 on the ruler. Why are their positions equally spaced?]
  ]

  #block(breakable: false)[
    #activity([4.4])[Use the same ruler to estimate $log_2 24$. Then expand $log_2 (8 x y)$ for $x,y>0$. Which part of the expression represents a fixed shift of three units?]
  ]

  #panel([Check the factors before expanding])[
    Although $log_2 ((-2)(-4))=log_2 8=3$, neither $log_2 (-2)$ nor $log_2 (-4)$ exists as a real number. A positive product alone does not justify splitting it into separate logarithms.
  ]

  #pagebreak(weak:true)
  #h2[The logarithm of a quotient]

  Return to $u=log_a x$ and $v=log_a y$ with $x,y>0$. Dividing the two powers instead of multiplying them gives
  $ x/y=a^u/a^v=a^(u-v). $
  Reading off the exponent gives a way to measure the separation between two positions on a logarithmic scale.

  #panel([Quotient law])[
    For positive $x$ and $y$,
    $ log_a (x/y)=log_a x-log_a y. $
    Setting $x=1$ gives $log_a (1/y)=-log_a y$, since $log_a 1=0$.
  ]

  #block(breakable: false)[
    #example("4.5", title: "A difference without a calculator", solution: [
      The ratio is $45/5=9$, so the difference is $log_3 9=2$. Reversing the order gives $log_3 (1/9)=-2$. Neither of the original logarithms needs to be evaluated separately.
    ])[Find $log_3 45-log_3 5$ exactly. What happens if the order is reversed?]
  ]

  #block(breakable: false)[
    #activity([4.5])[Two files have sizes 18 MB and 144 MB. How many doubling steps separate them? Repeat the calculation with the sizes expressed in bytes, using 1 MB equal to one million bytes. Why does the answer stay the same?]
  ]

  Think of subtraction as a directed measurement. Swapping the endpoints reverses the sign. For a base below 1 the scale runs in the other direction, so $log_(1/2) 8=-3$ even though 8 exceeds 1.

  #pagebreak(weak:true)
  #h2[The logarithm of a power]

  Let $x>0$ and put $u=log_a x$. For any real exponent $r$,
  $ x^r=(a^u)^r=a^(u r). $
  Hence $log_a (x^r)=u r$. This reasoning also covers negative and fractional powers, where counting repeated factors would be awkward.

  #panel([Power law])[
    For $x>0$ and $r in RR$,
    $ log_a (x^r)=r log_a x. $
    In particular, $log_a sqrt(x)=1/2 log_a x$. More generally, taking an $n$th root divides the logarithm by $n$ for any positive integer $n$.
  ]

  #block(breakable: false)[
    #example("4.6", title: "A root and a reciprocal", solution: [
      The argument is $16^(-1/3)$, giving $-1/3 log_2 16=-4/3$. Alternatively, $16=2^4$, so the argument is $2^(-4/3)$. Reading the exponent gives the same result.
    ])[Evaluate $log_2 (1/root(3,16))$ in two ways.]
  ]

  #block(breakable: false)[
    #activity([4.6])[For $x,y>0$, expand $log_5 ((x^3 sqrt(y))/25)$. Check at $x=5$ and $y=25$ using the original expression.]
  ]

  Parentheses matter. In $log_2 (8^2)$ we square the argument, giving $2 log_2 8=6$. In $(log_2 8)^2$ we square the answer, giving $3^2=9$.

  #pagebreak(weak:true)
  #h3[When the argument is a square]

  The expression $log_a (x^2)$ is defined for every nonzero real $x$. If we write $2 log_a x$ instead, we can no longer substitute $x=-3$, even though its square is 9. Which step lost the negative inputs?

  The power law starts with a positive quantity. For $x!=0$ we can use $abs(x)$, since $abs(x)>0$ and $abs(x)^2=x^2$. This gives
  $ log_a (x^2)=log_a (abs(x)^2)=2 log_a abs(x). $

  #block(breakable: false)[
    #example("4.7", title: "Keeping both sides of the graph", solution: [
      The square vanishes only at 3, so the domain is all real numbers except 3. Write $F(x)=2 log_2 abs(x-3)$. Both inputs are two units from 3, so both heights are $2 log_2 2=2$. Writing $2 log_2 (x-3)$ would lose the entire part to the left of 3.
    ])[Find the domain of $F(x)=log_2 ((x-3)^2)$. Expand it and compare the heights at 1 and 5.]
  ]

  #block(breakable: false)[
    #activity([4.7])[Expand $log_3 (9t^4)$ on its full real domain. Check the formula at $t=-3$. Would $log_3 (9t^3)$ have the same domain?]
  ]

  #panel([What the absolute value preserves])[
    Squaring loses the sign of a number. Taking the logarithm of that square cannot restore the sign. The absolute value records exactly the information that remains, namely the distance from zero.
  ]

  #pagebreak(weak:true)
  #h2[Changing logarithmic bases]

  We can now calculate the archive filling time even if the calculator has no key for base 1.2. The key marked “log” on a standard scientific calculator usually gives the *common logarithm*, with base 10. Check by entering 100. A base-10 key returns 2.

  Suppose we want $y=log_a x$ but have a key for base $b$. Write $a^y=x$ and take logarithms to base $b$ on both sides. The power law gives
  $ log_b (a^y)=log_b x, quad y log_b a=log_b x. $
  Since $a!=1$, $log_b a$ is nonzero and we can divide by it.

  #panel([Change of base])[
    For $x>0$ and bases $a,b>0$ with neither equal to 1,
    $ log_a x=(log_b x)/(log_b a). $
    Use the same base in both parts of the fraction. The original base goes in the denominator.
  ]

  #block(breakable: false)[
    #example("4.8", title: "The archive clock", solution: [
      Enter $log_10 3$ divided by $log_10 1.2$. This gives about 6.025685 months. The first stage takes $(log_10 2)/(log_10 1.2) approx 3.801784$ months and the second takes $(log_10 1.5)/(log_10 1.2) approx 2.223901$ months. Their sum agrees to six decimal places.
    ])[Calculate the time to triple the archive with a base-10 key. Check the two stages from Section 4.2.]
  ]

  #block(breakable: false)[
    #activity([4.8])[A signal retains 80% of its strength per minute. Find the time to reach one tenth of the initial strength under continuous exponential decay. Predict the sign of each logarithm before calculating. Which whole minute first gives a reading below one tenth?]
  ]

  #pagebreak(weak:true)
  #h3[Changing the vertical scale]

  In the change-of-base formula the denominator stays fixed as $x$ varies. All the heights on the graph of $y=log_b x$ are multiplied by the same number, $1/(log_b a)$, to obtain $y=log_a x$.

  #align(center,table(columns:6,inset:5pt,stroke:0.45pt+green,
    [$x$],[$1/4$],[$1/2$],[1],[2],[4],
    [$log_2 x$],[$-2$],[$-1$],[0],[1],[2],
    [$log_4 x$],[$-1$],[$-1/2$],[0],[$1/2$],[1],
    [$log_(1/2) x$],[2],[1],[0],[$-1$],[$-2$]))

  The second row of logarithms is half the first because $log_2 4=2$. The last reverses all the signs because $log_2 (1/2)=-1$. This explains the reflections we saw in Section 3.

  #block(breakable: false)[
    #example("4.9", title: "Reading the scale factor", solution: [
      We need $1/(log_2 a)=-1/3$, so $log_2 a=-3$ and $a=2^(-3)=1/8$. As a check, the new height at $x=1/8$ is 1, as it must be for a logarithm at its own base.
    ])[A graph is obtained by multiplying every height of $y=log_2 x$ by $-1/3$. Which base gives the new graph?]
  ]

  #block(breakable: false)[
    #activity([4.9])[Show that $log_a b$ and $log_b a$ are reciprocals for allowed bases. Use $log_2 5 approx 2.321928$ to estimate $log_5 2$. Why should your estimate lie between 0 and 1?]
  ]

  #pagebreak(weak:true)
  #h2[Mathematical manipulation and common mistakes]

  Expanding a logarithm can expose a term that cancels. Combining several logarithms can reveal a single number we recognise. When choosing a direction, first look for the outermost operation on the argument.

  #block(breakable: false)[
    #example("4.10", title: "Working from the outside in", solution: [
      Start with the quotient. This gives $log_2 (8x^2)-log_2 (sqrt(y)(x+1))$. Expanding each product and keeping the minus sign on both terms of the denominator gives $3+2 log_2 x-1/2 log_2 y-log_2 (x+1)$. The sum $x+1$ stays together.
    ])[For $x>0$ and $y>0$, expand $log_2 ((8 x^2)/(sqrt(y) (x+1)))$.]
  ]

  #block(breakable: false)[
    #activity([4.10])[Expand $log_3 ((27 sqrt(x))/(y^2 (x+4)))$ for positive $x,y$. Use $x=1$ and $y=3$ to check the sign of the last term.]
  ]

  #panel([Working in reverse])[
    To combine terms, first check they have the same base. Convert a plain constant $c$ to $log_a (a^c)$ if needed. Move coefficients into exponents, then combine additions as products and subtractions as quotients.
  ]

  #block(breakable: false)[
    #example("4.11", title: "Turning a sum into one number", solution: [
      Replace 1 by $log_5 5$. The expression becomes $log_5 100-log_5 4-log_5 5=log_5 (100/(4 times 5))=log_5 5=1$.
    ])[Evaluate $2 log_5 10-log_5 4-1$ exactly.]
  ]

  #block(breakable: false)[
    #activity([4.11])[Combine $1+log_2 x-2 log_2 y$ into one logarithm. State the restrictions that must accompany your answer.]
  ]

  #pagebreak(weak:true)
  #h3[Testing an identity]

  A proposed identity must work at every input in its stated domain. Try a few small powers of the base. A single failure disproves the identity. A string of successes can suggest a rule, but a proof must explain why it always works.

  #block(breakable: false)[
    #example("4.12", title: "A misleading success", solution: [
      For two twos, the sum and product both equal 4. At $x=y=1$, the left side is $log_2 2=1$ while the right side is $0+0=0$. The right side always gives $log_2 (x y)$ for positive inputs, so the two sides agree only when $x+y=x y$.
    ])[A student tests $log_2 (x+y)=log_2 x+log_2 y$ at $x=y=2$. Why does the test succeed? Find a counterexample.]
  ]

  #block(breakable: false)[
    #activity([4.12])[Test the claim $log_3 (x-y)=log_3 x-log_3 y$ at $x=9$, $y=3$. Find a correct expansion of $log_3 (x-y)$ by factoring out $x$ when $x>y>0$.]
  ]

  #panel([Check the base as well as the argument])[
    The expression $log_2 8+log_4 4$ equals $3+1=4$. Combining the arguments immediately as $log_2 32$ would give 5. First use $log_4 4=1/2 log_2 4=log_2 2$. The correct product is then $8 times 2=16$ in base 2.
  ]

  #block(breakable: false)[
    #activity([4.13])[Rewrite $log_2 x+log_8 x$ as a multiple of $log_2 x$ for $x>0$. Check your answer at 8.]
  ]

  #pagebreak(weak:true)
  #h3[Keeping the original domain]

  A simplified formula can make an excluded input look harmless. Before doing any algebra, list the inequalities that make the original logarithms meaningful. Keep them beside the answer and check whether any cancellation has hidden a restriction.

  #block(breakable: false)[
    #example("4.13", title: "A missing part of a curve", solution: [
      We require $x^2-1>0$ and $x-1>0$. Together these give $x>1$. On this domain the quotient $(x^2-1)/(x-1)$ simplifies to $x+1$. Thus $F(x)=log_2 (x+1)$ for $x>1$. The graph of $G$ also contains the arc for $-1<x<=1$, including $(1,1)$. None of this arc belongs to $F$.
    ])[Simplify $F(x)=log_2 (x^2-1)-log_2 (x-1)$ and compare its graph with that of $G(x)=log_2 (x+1)$.]
  ]

  #block(breakable: false)[
    #activity([4.14])[Simplify $log_3 (x^2-4)-log_3 (x+2)$ on its original domain. Does the resulting formula admit extra inputs this time?]
  ]

  #panel([A final check])[
    Test one input where the original expression is defined and another near a boundary. For the example above, $x=3$ gives $log_2 8-log_2 2=2$. At $x=1$, the simplified formula gives 1 while both original arguments vanish. Keeping the condition $x>1$ prevents that error.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 4]

  A logarithm records an exponent. Each logarithm law follows from the corresponding way of combining powers. For $a>0$, $a!=1$, $x,y>0$ and real $u,v,r$ we have the following pairs.

  #align(center,table(columns:2,inset:6pt,stroke:0.45pt+green,
    [*Powers*],[*Logarithms*],
    [$a^u a^v=a^(u+v)$],[$log_a (x y)=log_a x+log_a y$],
    [$a^u/a^v=a^(u-v)$],[$log_a (x/y)=log_a x-log_a y$],
    [$(a^u)^r=a^(u r)$],[$log_a (x^r)=r log_a x$]))

  *Changing bases.* To calculate a logarithm using a key for an allowed base $b$, divide the logarithm of the argument by the logarithm of the original base.
  $ log_a x=(log_b x)/(log_b a). $

  *Checking the domain.* List each original argument and require it to be positive. Keep the restrictions after combining or cancelling. In particular, $log_a (x^2)=2 log_a abs(x)$ for every $x!=0$.

  *Checking the operation.* A sum inside a logarithm has no general splitting rule. When a sum has a common factor, extract it first. For example, $log_2 (2x+2)=1+log_2 (x+1)$ for $x> -1$.

  #panel([A question for Section 5])[
    Suppose a balance earns 10% over a year. A second account credits 5% twice a year. The annual factors are 1.10 and $1.05^2=1.1025$. What happens if the same annual rate is divided among more and more payments? The expressions you have learnt to simplify will help us investigate.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Exercises for Section 4]

  #block(breakable: false)[
    #prompt([4.1])[Simplify $(a^(3/2) a^(-2))/a^(-1/2)$ for $a>0$. Evaluate $(27/8)^(-2/3)$ without a calculator.]
  ]

  #block(breakable: false)[
    #prompt([4.2])[A student writes $(x^2)^(1/2)=x$. Give a counterexample and a formula valid for every real $x$.]
  ]

  #block(breakable: false)[
    #prompt([4.3])[Given $log_a x=2$ and $log_a y=-3$, evaluate $log_a (x y)$, $log_a (x/y)$ and $log_a (x^2 y^3)$.]
  ]

  #block(breakable: false)[
    #prompt([4.4])[Evaluate $log_2 48-log_2 3$ and $log_3 6+log_3 (9/2)$ exactly.]
  ]

  #block(breakable: false)[
    #prompt([4.5])[Use $log_10 2 approx 0.30103$ and $log_10 3 approx 0.47712$ to estimate $log_10 72$ and $log_10 0.12$.]
  ]

  #block(breakable: false)[
    #prompt([4.6])[Expand $log_2 ((16 x^3)/(sqrt(y) z^2))$ for $x,y,z>0$.]
  ]

  #block(breakable: false)[
    #prompt([4.7])[Write $2 log_3 x+1/2 log_3 y-2$ as a single logarithm, keeping the original restrictions.]
  ]

  #block(breakable: false)[
    #prompt([4.8])[Find the domain of $log_5 ((2x-1)^2)$ and expand it without losing any inputs.]
  ]

  #block(breakable: false)[
    #prompt([4.9])[Estimate $log_3 10$ to three decimal places using base 10. Check it lies between consecutive integers using powers of 3.]
  ]

  #block(breakable: false)[
    #prompt([4.10])[Simplify $log_2 3 times log_3 5 times log_5 8$ without decimal approximations.]
  ]

  #block(breakable: false)[
    #prompt([4.11])[Does $log_2 (x+4)=log_2 x+2$ hold for all $x>0$? Find every positive input for which it holds.]
  ]

  #block(breakable: false)[
    #prompt([4.12])[Combine $log_2 (x-2)+log_2 (x+2)$ and compare the original domain with that of the combined formula alone.]
  ]

  #block(breakable: false)[
    #prompt([4.13])[An archive grows by 20% per month from 100 GB. Find the additional time from 300 GB to 500 GB by subtracting the two arrival times. Give one logarithm and an estimate to two decimal places.]
  ]

  #block(breakable: false)[
    #prompt([4.14])[A ruler places $x>0$ at $log_2 x$. Which value lies halfway between 8 and 32 on the ruler? Generalise to any two positive values $p,q$.]
  ]

]
