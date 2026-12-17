#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled: true)[
  #h1(new-page: false)[From Arithmetic to Algebra]

  You are setting up a supper in a village hall. Each square table seats one person along each edge. You push the tables together in a straight row. Nobody can sit where two edges meet.

  The organiser phones to ask how many chairs you need. You count eight places around three tables. Then a van arrives with more tables. What could you tell the organiser now, before you know how many tables will fit in the hall?

  #h2[Generalising arithmetic]

  #let row(n) = {
    let chair = circle(radius: 3.5pt, fill: rgb("#176654"))
    let end = circle(radius: 3.5pt, fill: rgb("#ad501a"))
    grid(
      columns: (13pt,) + (21pt,) * n + (13pt,),
      rows: (13pt, 21pt, 13pt),
      align: center + horizon,
      [], ..(chair,) * n, [],
      end, ..(rect(width: 21pt, height: 21pt, fill: rgb("#e2f1ed"), stroke: 0.6pt + rgb("#315b52")),) * n, end,
      [], ..(chair,) * n, [],
    )
  }
  #diagram(
    grid(columns: 3, column-gutter: 14pt, align: center, row(1), row(2), row(3)),
    [Each dot marks a chair. Follow the two end chairs as the row grows.],
  )

  Try counting the chairs in pairs, one above and one below each table. Which chairs have you missed? For one, two and three tables the calculations are
  $ 2 times 1 + 2 = 4, quad 2 times 2 + 2 = 6, quad 2 times 3 + 2 = 8. $
  Only one number in the calculation needs to change. We can leave a place for it by writing a letter.

  #block(breakable: false)[
  #definition("Generalising")[To *generalise* is to describe a relationship that holds for every case in a stated collection. A letter can stand for any one of the allowed numbers.]
  ]

  #block(breakable: false)[
  #example("1.1", title: "A message for the organiser", solution: [
      Let $n$ be the number of tables in the row. Each table supplies two side places. The whole row has two ends, so the number of chairs is
      $ 2 times n + 2. $
      For $17$ tables we need $34+2=36$ chairs. The count works for every positive whole number $n$ because every chair belongs to exactly one of the two groups.
    ])[Give a rule that the organiser can use for any non-empty row. Check it for seventeen tables.]
  ]

  #block(breakable: false)[
  #activity([1.1])[
      Leave the place at one end empty for a speaker. Draw the arrangement for four tables. Give a rule for the number of seated guests and use it for twelve tables.
    ]
  ]

  It is tempting to read a rule straight from a list. If you had only seen the numbers $4,6,8$, you might have predicted $10$. What information in the picture makes you confident about that prediction?

  #block(breakable: false)[
  #example("1.2", title: "When a pattern breaks", solution: [
      The first three counts are still $4,6,8$. With four tables we must start another row. A row of three and a row of one seat $8+4=12$. The extra row supplies two more ends than a single row would have.
    ])[A smaller room holds at most three tables per row. Fill each row before starting another. What is the first chair count that changes?]
  ]

  #block(breakable: false)[
  #activity([1.2])[
      In the smaller room, count the chairs for five and six tables. Explain why the next table adds four places. What assumption was hidden in the prediction “add two each time”?
    ]
  ]

  A picture can also explain a general statement about arithmetic. Imagine a rectangular array of chairs with no tables. Count the chairs by rows, then walk round the array and count them by columns.

  #block(breakable: false)[
  #example("1.3", title: "One array, two counts", solution: [
      Four rows of seven give $4 times 7$. Seven columns of four give $7 times 4$. Each count visits every chair once. With $a$ rows of $b$ chairs, the same argument gives
      $ a times b = b times a. $
      Here $a$ and $b$ may be any positive whole numbers. The array explains why changing the order leaves the product unchanged.
    ])[Explain why $4 times 7=7 times 4$ without calculating either product. Which parts of your explanation depend on the numbers four and seven?]
  ]

  #block(breakable: false)[
  #activity([1.3])[
      A tray has $r$ rows. Each row holds three red cups followed by five blue cups. Count by rows and then by colour. Write one equality that works for every positive whole number $r$.
    ]
  ]

  #h2[Unknown quantities and variables]

  The organiser calls back. “I have thirty chairs. How many tables did you put out?” The letter $n$ can still stand for the number of tables. What has changed is the question we are asking about it.

  #block(breakable: false)[
  #definition("Unknown and variable")[An *unknown* is a quantity whose value we want to determine. A *variable* is a symbol that can take different values from a specified set. We can use a variable to represent an unknown.]
  ]

  #block(breakable: false)[
  #example("1.4", title: "Working backwards", solution: [
      In a single row, two chairs occupy the ends. The remaining $30-2=28$ chairs form $14$ pairs, so there are $14$ tables. Check that $2 times 14+2=30$.
    ])[All thirty chairs are in use and every place is occupied. How many tables are in the row?]
  ]

  #block(breakable: false)[
  #activity([1.4])[
      Could a single row have exactly $25$ places under the original rule? Explain your answer by pairing chairs. What goes wrong if you allow half a table?
    ]
  ]

  A letter can also name an *arbitrary* object. When we say “take any rectangle”, we choose one rectangle and keep it fixed while reasoning about it. We know nothing special about its dimensions. That is precisely why the reasoning can apply to all rectangles.

  #block(breakable: false)[
  #example("1.5", title: "Three uses of a letter", solution: [
      For a growing square, $s$ varies as we drag a corner. For a square of perimeter $20$ cm, $s$ is an unknown length in centimetres, with value $5$. For an arbitrary square, each of its four sides has length $s$, so its perimeter is $4 times s$. This argument uses no particular value of $s$.
    ])[Let $s$ denote a square’s side length in centimetres. How do we use $s$ when drawing a growing square, finding a missing length, and giving a perimeter rule?]
  ]

  #block(breakable: false)[
  #activity([1.5])[
      Describe the role of $d$ in each sentence. “The distance $d$ changes as the train travels.” “The train covered $d$ kilometres in two hours at a constant $60$ km/h.” “For any distance $d$ in kilometres, the distance in metres is $1000 times d$.” Find the missing value where possible.
    ]
  ]

  #block(breakable: false)[
  #definition("Constant and parameter")[A *constant* has a fixed value in the question under consideration. A *parameter* is held fixed while we use a rule, but can be set differently to describe another situation.]
  ]

  #block(breakable: false)[
  #example("1.6", title: "Changing the furniture", solution: [
      Let $p$ be the number of places along each long side of one table. The count is $2 times p times n + 2$. In a room of identical tables, $p$ is a parameter and $n$ varies. The final $2$ counts the end places. For five tables, $p=1$ gives $12$ places and $p=2$ gives $22$.
    ])[Longer tables seat more people along each side. Each end of the row still seats one. How can a single rule describe both types of table?]
  ]

  #block(breakable: false)[
  #activity([1.6])[
      A printer packs $p$ cards in every box and supplies three loose samples per order. Write a rule for the number of cards in an order of $b$ boxes. Identify the parameter, the variable input and the fixed extra quantity. Compare four boxes of ten with four boxes of twelve.
    ]
  ]

  #h2[Algebraic notation]

  Our seating rule is getting crowded with multiplication signs. In algebra we usually write $2n$ for $2 times n$ and $2p n$ for $2 times p times n$. Writing the number first helps us recognise it at a glance. Take care with two numerals side by side. The number $23$ means twenty-three, so we must write $2 times 3$ if we mean six.

  #block(breakable: false)[
  #example("1.7", title: "Restoring missing signs", solution: [
      $ 5a b = 5 times a times b, quad 3(x+1)=3 times (x+1). $
      In the second product, the entire sum is multiplied by three. At $x=4$ we obtain $3 times 5=15$. Without the brackets, $3x+1$ gives $13$.
    ])[Read $5a b$ and $3(x+1)$ aloud, making each multiplication explicit. What work are the brackets doing?]
  ]

  #block(breakable: false)[
  #activity([1.7])[
      Write $4 times m times n$ and $(t+2) times 7$ in conventional form. Insert multiplication signs in $2a(b+3)$. Why would writing $42$ for $4 times 2$ be misleading?
    ]
  ]

  #block(breakable: false)[
  #definition("Terms, factors and coefficients")[Read a difference as addition of a negative quantity. The parts added at the outermost level are the *terms*. Quantities multiplied together are *factors*. The numerical factor of a term written as a number times letters or their powers is its *numerical coefficient*.]
  ]

  #block(breakable: false)[
  #example("1.8", title: "Keeping the sign", solution: [
      Write $6x y-x+4$ as $6x y+(-x)+4$. Its terms are $6x y$, $-x$ and $4$. The first has factors $6$, $x$ and $y$. Since $-x=(-1)x$, the two variable terms have coefficients $6$ and $-1$. The constant term is $4$.
    ])[Identify the terms in $6x y-x+4$. Which number multiplies the lone $x$?]
  ]

  #block(breakable: false)[
  #activity([1.8])[
      List the terms of $a-5a b-9$. Give the numerical coefficients of the variable terms and the constant term. How many terms does $4(a+b)$ have at the outermost level? Name its factors.
    ]
  ]

  To decide what a power means, first locate its base. In $3x^2$ the exponent belongs to $x$. In $(3x)^2$ it belongs to everything inside the brackets.

  #block(breakable: false)[
  #example("1.9", title: "Three squares or one large square?", solution: [
      Three small squares have total area $3 times x times x=3x^2$. One large square has area $(3x)(3x)=(3x)^2$. At $x=2$ cm the areas are $12$ and $36$ square centimetres respectively.
    ])[Compare the area of three squares of side $x$ with the area of one square of side $3x$.]
  ]

  #block(breakable: false)[
  #activity([1.9])[
      Write $2y^3$ and $(2y)^3$ as repeated products. Evaluate both for $y=2$. A student says that $y^3$ means $3y$. Give a numerical counterexample.
    ]
  ]

  #h2[Algebraic expressions]

  Imagine handing a friend a set of calculation instructions. “Start with the number of guests. Add the two cooks. Allow three rolls per person.” Your friend needs to know which operation comes first. Brackets let you record that decision.

  #block(breakable: false)[
  #definition("Algebraic expression")[An *algebraic expression* combines numbers or letters using operations to describe a quantity. A single letter or number can also be an expression.]
  ]

  #block(breakable: false)[
  #example("1.10", title: "Who gets the rolls?", solution: [
      Let $g$ count the guests. There are $g+2$ people to feed, so we need $3(g+2)$ rolls. The expression $3g+2$ would allow only two extra rolls between the cooks. With no guests, the first plan gives six rolls and the second gives two.
    ])[Write an expression for the number of rolls. How could you check that the cooks get the same allowance as everyone else?]
  ]

  #block(breakable: false)[
  #activity([1.10])[
      A photographer prints four copies of every selected picture and keeps one copy of each for the archive. For $k$ pictures, write expressions for the total printed and the number available to distribute. How would the second expression change if just one print in total were kept?
    ]
  ]

  Some phrases name the second quantity first. When you hear “subtract a fee from a payment”, imagine the money you have before the subtraction. This is especially useful for subtraction and division, where order matters.

  #block(breakable: false)[
  #example("1.11", title: "Reading a fraction bar", solution: [
      Start with $m$ francs and subtract six. Divide the remainder into four shares. Each person receives $(m-6)/4$ francs. The expression $m/4-6$ describes deducting six francs from each share. For $m=40$ the two results are CHF 8.50 and CHF 4.
    ])[Four people share a payment of $m$ francs after paying one fee of CHF 6. Explain the difference between $(m-6)/4$ and $m/4-6$.]
  ]

  #block(breakable: false)[
  #activity([1.11])[
      Write “seven less than half of $x$” and “half of the difference between $x$ and seven” in symbols. Evaluate each at $x=20$. Then describe $7-x/2$ in words.
    ]
  ]

  We can also work in the opposite direction. Start with the expression and try to reconstruct the decisions that produced it. More than one story may fit, so always state what each letter measures.

  #block(breakable: false)[
  #example("1.12", title: "Reconstructing a bill", solution: [
      In $5+2a+3b$, the terms $2a$ and $3b$ might pay for $a$ teas at CHF 2 each and $b$ coffees at CHF 3 each. The five could pay for delivery. Buying one more coffee adds CHF 3, regardless of the number of teas.
    ])[Invent a situation in which $5+2a+3b$ is a cost in francs. What changes if $b$ increases by one?]
  ]

  #block(breakable: false)[
  #activity([1.12])[
      Give a practical interpretation of $60-4n$. State the units and the meaning of $n$. If the quantity remaining cannot be negative and $n$ counts whole items, which values of $n$ make sense?
    ]
  ]

  #block(breakable: false)[
  #definition("Equation")[An *equation* states that two expressions have equal values. To check it for a particular choice of the letters, evaluate both sides and compare them.]
  ]

  #block(breakable: false)[
  #example("1.13", title: "A count and a claim", solution: [
      $2n+2$ describes a count. The equation $2n+2=30$ claims that the count is thirty. At $n=12$ the left side gives $26$, so the claim is false for this choice. At $n=14$ both sides give $30$.
    ])[Compare $2n+2$ with $2n+2=30$. Which can be true or false for a given number of tables?]
  ]

  #block(breakable: false)[
  #activity([1.13])[
      A tank contains $9$ litres and gains $2$ litres per minute. Write an expression for the volume after $t$ minutes, then an equation saying that the volume is $25$ litres. Test $t=7$ and $t=8$.
    ]
  ]

  #h2[Evaluating expressions]

  To *substitute* a value for a letter, replace every occurrence of that letter by the same value. To *evaluate* the expression, carry out the resulting arithmetic. Putting the replacement in brackets keeps its sign and any fraction bar together.

  #block(breakable: false)[
  #example("1.14", title: "One rule, several inputs", solution: [
      Each side has length $x$ metres. The four sides require $4x$ metres and the spare length adds one metre.
      $ 4(2)+1=9, quad 4(5/2)+1=11, quad 4(3)+1=13. $
      An extra half metre on each of four sides adds two metres altogether.
    ])[A gardener buys $4x+1$ metres of edging for a square bed, including a spare metre. Evaluate the expression for $x=2$, $5/2$ and $3$. Explain the changes.]
  ]

  #block(breakable: false)[
  #activity([1.14])[
      For a rectangle with sides $a$ and $b$, evaluate $2(a+b)$ and $a b$ for $a=3$ and $b=3/2$, then for $a=4$ and $b=3/2$. If the lengths are in metres, give the units of both answers.
    ]
  ]

  #block(breakable: false)[
  #example("1.15", title: "Where does the minus sign belong?", solution: [
      Replacing both occurrences of $x$ gives
      $ (-3)^2-2(-3)=9-(-6)=15. $
      In $-3^2$ the power acts on three before the minus is applied, giving $-9$. Writing the brackets preserves the whole value we substituted.
    ])[Evaluate $x^2-2x$ at $x=-3$. Why would the first term be wrong if you wrote $-3^2$?]
  ]

  #block(breakable: false)[
  #activity([1.15])[
      Evaluate $2x^2+x-1$ at $x=-2$ and $x=2$. Which term accounts for the difference? Compare $-x^2$ and $(-x)^2$ at $x=-2$.
    ]
  ]

  When several operations are present, work through the groups first. Within each group take powers, then multiplication and division from left to right, then addition and subtraction from left to right. A fraction bar groups everything above it and everything below it separately.

  #block(breakable: false)[
  #example("1.16", title: "A fractional input", solution: [
      The numerator is $2(1/2)^2+1=2 times 1/4+1=3/2$. The denominator is $3-1/2=5/2$. Dividing gives
      $ frac(3/2,5/2)=3/2 times 2/5=3/5. $
      The result is below one, as expected from the two positive quantities.
    ])[Evaluate $(2x^2+1)/(3-x)$ for $x=1/2$. Check the size of your answer.]
  ]

  #block(breakable: false)[
  #activity([1.16])[
      Evaluate $(a^2+b)/(2-b)$ when $a=-1/2$ and $b=-1$. Predict the sign by looking at the numerator and denominator before you divide.
    ]
  ]

  #block(breakable: false)[
  #definition("Allowed values")[The *domain* of an expression is the set of inputs for which it is defined in the number system under discussion. A denominator must be non-zero. For real numbers, the quantity under a square root must be non-negative.]
  ]

  #block(breakable: false)[
  #example("1.17", title: "A zero in two places", solution: [
      At $x=2$ the result is $0/(-3)=0$. At $x=5$ we would need $3/0$. No number multiplied by zero gives three, so there is no value. The expression is defined for all real $x$ except five.
    ])[Evaluate $(x-2)/(x-5)$ at $x=2$ and $x=5$ where possible. State the restriction.]
  ]

  #block(breakable: false)[
  #activity([1.17])[
      For $(t+1)/(t+1)$ try $t=0$, $t=2$ and $t=-1$. A friend says the answer is always one. Give a precise correction. Why does $0/0$ fail to specify a unique number?
    ]
  ]

  #block(breakable: false)[
  #example("1.18", title: "What counts as a possible input?", solution: [
      A square of area $A$ has side $sqrt(A)$. For real lengths we need $A>=0$, and a square with positive side requires $A>0$. The expression $2n+2$ can be evaluated at $n=1/2$, giving three. Our seating plan requires a positive whole number of tables, so the result has no place in the plan.
    ])[Compare the restrictions on $sqrt(A)$ for the side of a square and $2n+2$ for the number of chairs. Where does each restriction come from?]
  ]

  #block(breakable: false)[
  #activity([1.18])[
      A square courtyard has area $A$ square metres. A gardener divides $24$ metres of cord into lengths of $sqrt(A)$ metres. The ratio $24/sqrt(A)$ compares the available cord with one side. Test $A=-4,0,9,25$. Which inputs are allowed? How many complete lengths can be cut in each valid case?
    ]
  ]

  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    Imagine explaining $2n+2$ to the next person setting up the hall. Point to the two sides, the $n$ tables and the two ends. If you can give each part of a formula a meaning, you can usually tell when the formula needs to change.
  ]

  - State what each letter represents, its units and its allowed values.
  - Decide which quantities vary, which are fixed and which you want to find.
  - Read an expression from the outside in. Identify the last operation, then inspect each part. Keep signs with terms and check the base of every power.
  - Use brackets when substituting. Check denominators and square roots before calculating.
  - An expression gives a quantity. An equation makes a claim about two quantities.

  One volunteer counts four chairs around the first table and adds two for each further table. Another counts the two long sides and the ends. They write $4+2(n-1)$ and $2n+2$. How can we show that their counts agree for every possible row? Section 2 takes up this question.

  #pagebreak(weak: true)
  #h2(numbered: false)[Exercises for Section 1]

  #block(breakable: false)[
  #prompt([1.1])[
      A fence consists of panels in one straight line. Each panel needs two posts, and neighbouring panels share one post.
      + Sketch one, two and three panels. Write a rule for the posts needed for $n$ panels.
      + Find the number of posts for $24$ panels.
      + Split the same panels into three separate non-empty lines. Explain how the total changes.
    ]
  ]

  #block(breakable: false)[
  #prompt([1.2])[
      A theatre has $r$ rows of $s$ seats and six separate seats in a box.
      + Give the total capacity. Which letter is a parameter if the row width is fixed while rows are added?
      + With $s=12$ and a capacity of $102$, what is the unknown? Find it and check.
      + A visitor claims that doubling the number of rows doubles the capacity. Test the claim and explain.
    ]
  ]

  #block(breakable: false)[
  #prompt([1.3])[
      + List the terms of $8-3x^2 y+y$. Give the numerical coefficients of the variable terms.
      + Write the product in the middle term with every multiplication sign visible and no powers.
      + Evaluate the whole expression at $x=-2$ and $y=-1$. Would replacing $x$ by $2$ change the answer?
    ]
  ]

  #block(breakable: false)[
  #prompt([1.4])[
      A group buys $n$ tickets at CHF 12 each. A single voucher reduces the bill by CHF 8. Four friends share the bill equally.
      + Write an expression for each friend’s share.
      + Explain the mistake in $12n/4-8$. How much too little would the group pay altogether?
      + Write an equation stating that each friend pays CHF 16. Test $n=6$.
    ]
  ]

  #block(breakable: false)[
  #prompt([1.5])[
      Consider $sqrt(x+4)/(x-1)$ over the real numbers.
      + State both restrictions and combine them into a description of the allowed inputs.
      + Try $x=-5,-4,0,1,5$. Explain any missing values.
      + A student says that a square root in the numerator guarantees a non-negative answer. Use your results to assess this claim.
    ]
  ]
]
