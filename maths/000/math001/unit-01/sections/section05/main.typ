#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled: true)[
  #h1[Integers and Negative Numbers]

  A weather station records a temperature of $3$ °C at sunset. Overnight the temperature falls by $7$ degrees. You can follow the mercury down to zero, but what should you write in the logbook for the remaining four degrees?

  In Section 2 we had to stop when a subtraction asked us to take away more than we had. Here we shall extend the number line so that we can finish every subtraction. We shall then ask which of our familiar rules still work, and what they tell us about multiplying two negative numbers.

  #h2[The need for negative numbers]

  Extend the line you drew in Section 1. Keep the same unit spacing and mark one step to the left of zero. Label it $-1$, read “minus one”. The next mark to the left is $-2$, then $-3$, and so on. Now the thermometer has somewhere to go.

  On the Celsius scale zero marks a reference temperature. A reading of zero still tells us something about the air. Similarly, a height of zero metres above sea level tells us exactly which level we have reached.

  #definition("Signed reading")[Choose a reference point, a unit and a positive direction. A positive reading lies on the positive side of the reference point, a negative reading on the other side. The reference point itself has reading $0$. We usually write $3$ for $+3$.]

  #diagram(image("../../figures/winter-reading.svg", width: 100%, alt: "Seven steps left from 3 to minus 4 on a Celsius scale."), [Follow the fall from right to left. Three steps reach zero and four more reach $-4$.])

  #block(breakable: false)[
    #example(
      "5.1",
      title: "The overnight reading",
      solution: [
        The first three degrees of cooling bring the reading to $0$ °C. The remaining four take it to $-4$ °C. A rise of four degrees would bring it back to $0$ °C. The fall was seven degrees, even though the final reading is only four degrees below zero.
      ],
    )[
      What goes in the logbook? How much would the temperature have to rise to reach zero again?
    ]
  ]

  #block(breakable: false)[
    #activity([5.1])[
      Draw a scale from $-6$ to $6$. A station reads $2$ °C and then cools by five degrees. Mark the new reading. A second station reads $-5$ °C. Which is colder, and by how much?
    ]
  ]

  A minus sign can also record a debt. If you have CHF 20 and owe CHF 35, the two amounts are both ordinary counts of francs. To describe your position after allowing for the debt, you need a signed balance. For instance, with CHF 8 in hand and CHF 10 owed, you would still owe CHF 2 after handing over all your cash. We record this balance as CHF $-2$.

  #block(breakable: false)[
    #example(
      "5.2",
      title: "Choosing the zero level",
      solution: [
        Relative to the surface the diver is at $-6$ m. Starting at the survey marker, go up ten metres to the surface and back down six. The diver is at $+4$ m relative to the marker. The diver has stayed still while the zero level has changed.
      ],
    )[
      A diver is $6$ m below the lake surface. The lake surface is $10$ m above a survey marker. Give the diver’s height relative to each reference, taking upwards as positive.
    ]
  ]

  #block(breakable: false)[
    #activity([5.2])[
      Give the signed balance for the CHF 20 and CHF 35 above, taking a surplus as positive. Then suppose a friend gives you CHF 15. What is your new balance? Does this mean you have no coins or notes?
    ]
  ]

  #definition("Displacement")[A displacement describes a change of position, with a sign to show direction. On a horizontal line we usually take rightwards as positive.]

  #block(breakable: false)[
    #example(
      "5.3",
      title: "A position and a move",
      solution: [
        The starting position is $-2$ m and the displacement is $+5$ m. Two metres of the move bring the trolley to the door. It finishes at $+3$ m.
      ],
    )[
      A trolley starts two metres left of a doorway and moves five metres right. Give the starting position, displacement and final position relative to the door.
    ]
  ]

  #block(breakable: false)[
    #activity([5.3])[
      A lift starts on floor $4$ and travels down six floors. Ground level is floor $0$ and no numbers are skipped. Record the displacement and the final floor separately.
    ]
  ]

  #h2[The integers]

  The lift visits whole floors. A thermometer, on the other hand, may stop halfway between two marks. Which points have we actually named so far?

  #definition("Integers")[The integers are zero, the positive whole numbers and the negative whole numbers. We use $ZZ$ for the collection
  $ ZZ = {dots, -3, -2, -1, 0, 1, 2, 3, dots}. $
  Zero is neither positive nor negative.]

  #block(breakable: false)[
    #example(
      "5.4",
      title: "Which points have names in the list?",
      solution: [
        The list continues indefinitely in both directions, so it includes $-12$ and $7$, as well as $0$. The halfway point is between consecutive integers. It belongs on the line but is not an integer.
      ],
    )[
      Consider $-12$, $0$, $+7$ and the point halfway between $-2$ and $-1$. Which are integers?
    ]
  ]

  #block(breakable: false)[
    #activity([5.4])[
      List all the integers strictly between $-4$ and $3$. Group them by sign. Is there a smallest integer on the entire line?
    ]
  ]

  The order convention from Section 1 extends across zero. The point further left represents the smaller number. This can feel strange when the digits alone suggest the reverse.

  #block(breakable: false)[
    #example(
      "5.5",
      title: "Two basements",
      solution: [
        From $-5$ you must go up three floors to reach $-2$. Thus $-5 < -2$. The deeper basement has the smaller floor number.
      ],
    )[
      Which floor is higher, $-2$ or $-5$? Write the comparison using $<$.
    ]
  ]

  #block(breakable: false)[
    #activity([5.5])[
      Place $-8, 3, -1, 0, -6$ in increasing order. Insert one more integer between the first two.
    ]
  ]

  #definition("Opposite")[The opposite of an integer $a$, written $-a$, is its reflection in zero. It lies the same number of steps from zero on the other side. Zero is its own opposite.]

  #diagram(image("../../figures/opposite-marks.svg", width: 100%, alt: "Arrows of equal length from zero to minus four and plus four."), [Folding the line at zero would bring $-4$ and $4$ together.])

  #block(breakable: false)[
    #example(
      "5.6",
      title: "Reading two minus signs",
      solution: [
        The inner sign places us at $-4$. The outer sign asks for the opposite of that point. Reflection takes us to $4$, so $-(-4)=4$. Reflecting twice always returns the original point, giving $-(-a)=a$.
      ],
    )[
      What does $-(-4)$ mean?
    ]
  ]

  #block(breakable: false)[
    #activity([5.6])[
      Find the opposites of $9$, $-12$ and $0$. A learner says that $-a$ is always negative. Use one of your answers to test this claim.
    ]
  ]

  #h2[Absolute value and distance]

  Two walkers leave the same signpost. One walks four steps east and the other four west. Their positions have opposite signs, but each is four steps from the signpost. How can we ask for just this size, or *magnitude*, in symbols?

  #definition("Absolute value")[The absolute value $abs(a)$ of an integer $a$ is its distance from zero in unit steps. It is always positive or zero.]

  #block(breakable: false)[
    #example(
      "5.7",
      title: "Reading the bars",
      solution: [
        Both $-7$ and $7$ lie seven steps from zero, so both absolute values are $7$. Zero lies zero steps from itself, giving $abs(0)=0$. In $-abs(-7)$ the outer sign asks for the opposite of the distance. The result is $-7$.
      ],
    )[
      Evaluate $abs(-7)$, $abs(7)$ and $abs(0)$. How does $-abs(-7)$ differ from the first expression?
    ]
  ]

  #block(breakable: false)[
    #activity([5.7])[
      Find every integer whose absolute value is $5$, then every integer whose absolute value is $0$. Can an absolute value equal $-5$?
    ]
  ]

  To measure the gap between two other marks, imagine sliding the scale until one of them reads zero. The gap stays the same. You can also count the steps directly, splitting the journey at zero whenever you cross it.

  #diagram(image("../../figures/distance-across-zero.svg", width: 100%, alt: "Five steps from minus five to zero followed by three steps to three."), [From $-5$ to $3$ the two pieces of the journey meet at zero.])

  #block(breakable: false)[
    #example(
      "5.8",
      title: "Two routes from the same point",
      solution: [
        To reach $3$ we travel $5+3=8$ steps. To reach $-2$ we stop three steps along the first part of that route. Both distances are positive. Reversing either journey changes the direction but leaves its length unchanged.
      ],
    )[
      Starting at $-5$, how far is it to $3$? How far is it to $-2$?
    ]
  ]

  #block(breakable: false)[
    #activity([5.8])[
      Mark the points four units from $-2$. Give the displacement from $-2$ to each point. How far apart are the two points?
    ]
  ]

  #h2[Adding and subtracting integers]

  A weather log has two columns headed “reading at noon” and “change since noon”. If the entries are $-3$ and $+5$, how do we combine them? Read the first as a starting point and the second as an instruction to move.

  #definition("Adding a signed quantity")[To form $a+b$, start at $a$. Move $abs(b)$ steps right if $b$ is positive or left if $b$ is negative. If $b=0$, stay where you are.]

  #diagram(image("../../figures/signed-moves.svg", width: 100%, alt: "From minus three, adding five reaches two and adding minus three reaches minus six."), [Two alternative moves from $-3$. Read each arrow from its own starting point.])

  #block(breakable: false)[
    #example(
      "5.9",
      title: "Two possible afternoons",
      solution: [
        For the rise, three steps cancel the initial shortfall and two remain, giving $-3+5=2$. For the fall, three more steps left give $-3+(-3)=-6$. The parentheses show that the second number being added is negative.
      ],
    )[
      At noon the reading is $-3$ °C. Find the afternoon reading after a change of $+5$ degrees, then after a change of $-3$ degrees from noon instead.
    ]
  ]

  When two moves point in the same direction, their lengths add. When they point in opposite directions, equal parts cancel. The longer move determines the direction of what remains.

  #block(breakable: false)[
    #example(
      "5.10",
      title: "Adding without a diagram",
      solution: [
        In the first sum, $26$ of the $41$ leftward steps cancel the rightward steps. The remaining $15$ point left, so the sum is $-15$. In the second, both moves point left, giving $-(26+41)=-67$.
      ],
    )[
      Work out $26+(-41)$ and $-26+(-41)$.
    ]
  ]

  #block(breakable: false)[
    #activity([5.9])[
      Predict the sign before evaluating each sum. Explain one prediction in terms of movement.
      $ -8+3 quad -8+11 quad 8+(-11) quad -8+(-11) quad -8+0 $
    ]
  ]

  What happens when the two moves in opposite directions are exactly equal? Starting from zero you return to zero. Starting anywhere else you return to your starting point.

  #definition("Additive inverse")[The additive inverse of $a$ is the number that adds to $a$ to make zero. It is the opposite $-a$, so $a+(-a)=0$.]

  #block(breakable: false)[
    #example(
      "5.11",
      title: "Undoing a withdrawal",
      solution: [
        A deposit of CHF $45$ cancels the withdrawal because $-45+45=0$. The total change is zero. The original balance could have been any amount.
      ],
    )[
      A withdrawal changes a balance by CHF $-45$. Which entry reverses it?
    ]
  ]

  #block(breakable: false)[
    #activity([5.10])[
      Find the missing integers in $-18+square=0$ and $square+23=0$. What is the additive inverse of $-(-6)$?
    ]
  ]

  In Section 2, subtraction undid addition. We can keep that meaning even when the quantity being undone is negative. Think of a bank cancelling an entry it made by mistake. Cancelling a credit reduces the balance. Cancelling a debit increases it.

  #block(breakable: false)[
    #example(
      "5.12",
      title: "Removing an incorrect charge",
      solution: [
        The incorrect entry moved the balance eight units left. To undo it, move eight units right from $-3$. The original balance was CHF $5$. In symbols, $-3-(-8)=-3+8=5$. Check by putting the charge back. Indeed, $5+(-8)=-3$.
      ],
    )[
      A statement shows CHF $-3$ after an incorrect entry of CHF $-8$. What was the balance just before the entry?
    ]
  ]

  In general, to find $a-b$ we need a number that gives $a$ when we add $b$ back. Try $a+(-b)$. Grouping the last two moves gives
  $ (a+(-b))+b = a+((-b)+b) = a+0 = a. $
  This is the required check. We have obtained the subtraction rule
  $ a-b=a+(-b). $
  The first minus in $a-(-8)$ indicates a subtraction. The second belongs to the number being subtracted.

  #block(breakable: false)[
    #example(
      "5.13",
      title: "Keeping the first number fixed",
      solution: [
        Subtracting $4$ gives $-6+(-4)=-10$. Subtracting $-4$ gives $-6+4=-2$. In both cases we start at $-6$. Only the move changes.
      ],
    )[
      Compare $-6-4$ and $-6-(-4)$.
    ]
  ]

  #block(breakable: false)[
    #activity([5.11])[
      Rewrite each subtraction as an addition and check each answer by adding the subtracted number back.
      $ 7-12 quad 7-(-12) quad -7-12 quad -7-(-12) $
    ]
  ]

  We can now give a formula for the distance in Subsection 5.3. If a move from $a$ to $b$ is added to $a$, it must give $b$. Hence its signed displacement is $b-a$. Taking the absolute value keeps just the length.

  #definition("Distance between two integers")[The distance between $a$ and $b$ is $abs(b-a)$. Reversing the journey gives the same distance, so $abs(b-a)=abs(a-b)$.]

  #block(breakable: false)[
    #example(
      "5.14",
      title: "Reading a change backwards",
      solution: [
        The change is $-5-3=-8$ degrees. The distance is $abs(-8)=8$ degrees. Going back would give $3-(-5)=8$ degrees of change and the same distance.
      ],
    )[
      The temperature falls from $3$ °C to $-5$ °C. Find the change and the distance between the readings.
    ]
  ]

  #block(breakable: false)[
    #activity([5.12])[
      A probe rises from $-17$ m to $-6$ m and returns. Calculate the displacement on each leg, the total displacement and the total distance travelled.
    ]
  ]

  #h2[Multiplying and dividing integers]

  A cold store cools by two degrees each hour. Three hours of cooling give three equal changes. We already know how to add them, so we have a starting point for multiplication.

  #block(breakable: false)[
    #example(
      "5.15",
      title: "Repeated changes",
      solution: [
        After three hours the change in degrees is $(-2)+(-2)+(-2)=3 times (-2)=-6$. After five hours it is $5 times (-2)=-10$. Each extra hour takes us another two degrees down.
      ],
    )[
      What is the change after three hours? What would it be after five hours?
    ]
  ]

  For a positive whole number $m$, adding $-2$ to itself $m$ times gives the opposite of adding $2$ to itself $m$ times. The same reasoning works for any integer in place of $2$. Keeping the commutative law lets us write $(-2) times 3=3 times (-2)$.

  #block(breakable: false)[
    #activity([5.13])[
      Write $4 times (-7)$ as a sum. Evaluate $(-7) times 4$ and $0 times (-7)$, giving a reason in each case.
    ]
  ]

  What could $(-3) times (-2)$ mean? We cannot count out a negative number of copies. Instead, look at what happens as the first factor decreases by one. Each step removes a change of $-2$, so each product increases by two.

  #block(breakable: false)[
    #example(
      "5.16",
      title: "Continuing through zero",
      solution: [
        Starting at zero, add two at each step. The missing entries are $2,4,6$. The pattern predicts $(-3) times (-2)=6$. In the cold store, three hours before the present the temperature was six degrees higher if cooling was steady throughout.
      ],
    )[
      Continue the pattern in the second row to complete the last three entries.
        $ mat(3, 2, 1, 0, -1, -2, -3; -6, -4, -2, 0, ?, ?, ?) $
    ]
  ]

  #block(breakable: false)[
    #activity([5.14])[
      Make the same two rows for a second factor of $-5$, starting with a first factor of $2$ and ending at $-4$. Explain the step between products.
    ]
  ]

  A pattern suggests a rule. To see why we must follow it if we keep the distributive law from Section 3, start with a sum that we know is zero.

  #block(breakable: false)[
    #example(
      "5.17",
      title: "What distributivity requires",
      solution: [
        Multiply the zero sum by $-2$ and distribute.
        $ 0 &= (-2) times (3+(-3)) \ &= (-2) times 3 + (-2) times (-3) \ &= -6 + (-2) times (-3). $
        Only $6$ added to $-6$ gives zero. The missing product must therefore be $6$.
      ],
    )[
      Use $3+(-3)=0$ to find $(-2) times (-3)$ without assuming the answer.
    ]
  ]

  The argument works for any positive integers $a$ and $b$. Distributing $(-a)$ over $b+(-b)$ gives
  $ 0=-(a times b)+(-a) times (-b). $
  The second term must cancel the first. Therefore $(-a) times (-b)=a times b$.

  #block(breakable: false)[
    #activity([5.15])[
      A learner proposes $(-4) times (-7)=-28$. Expand $(-4) times (7+(-7))$ using this proposal. What goes wrong?
    ]
  ]

  For two non-zero factors, multiply the absolute values. Give the product a positive sign for like signs and a negative sign for unlike signs. A zero factor always gives zero.

  #block(breakable: false)[
    #example(
      "5.18",
      title: "One extra negative factor",
      solution: [
        The first pair gives $12$ in both products. The final multiplication gives $24$ in the first case and $-24$ in the second. Each additional negative factor reverses the sign of a non-zero product.
      ],
    )[
      Compare $(-3) times (-4) times 2$ with $(-3) times (-4) times (-2)$.
    ]
  ]

  #block(breakable: false)[
    #activity([5.16])[
      Predict the signs and then calculate $(-2) times 5 times (-3)$, $(-2) times (-5) times (-3)$ and $(-2) times 0 times (-3)$.
    ]
  ]

  Division still asks for a missing factor. For example, $(-18) div (-3)$ asks which number multiplied by $-3$ gives $-18$. This question lets us recover the signs for division directly from multiplication.

  #block(breakable: false)[
    #example(
      "5.19",
      title: "Finding the missing factor",
      solution: [
        The checks $(-3) times 6=-18$, $(-3) times (-6)=18$ and $3 times (-6)=-18$ give the quotients $6,-6,-6$ respectively. For non-zero numbers the same sign rule works as for products.
      ],
    )[
      Calculate $(-18) div (-3)$, $18 div (-3)$ and $(-18) div 3$.
    ]
  ]

  #block(breakable: false)[
    #activity([5.17])[
      A balance changes by CHF $-72$ in six equal monthly entries. Find one entry. Then divide the total change by the amount of one entry and interpret the quotient.
    ]
  ]

  Every subtraction of integers now has an integer answer. Does division enjoy the same freedom? Try to supply the missing factors below.

  #block(breakable: false)[
    #example(
      "5.20",
      title: "Where integer division stops",
      solution: [
        Only the first does, since $(-4) times 0=0$. No integer doubled gives $-7$, which lies between $-8$ and $-6$. Unit 2 will supply the missing number. No number multiplied by zero gives five. Every number multiplied by zero gives zero, so the last question has no unique answer. Division by zero is undefined in both cases.
      ],
    )[
      Which of $0 div (-4)$, $(-7) div 2$, $5 div 0$ and $0 div 0$ have a unique integer answer?
    ]
  ]

  #block(breakable: false)[
    #activity([5.18])[
      Sort $(-24) div (-6)$, $0 div 9$, $9 div 0$ and $(-9) div 4$ into integer results, results requiring fractions and undefined expressions. Justify each choice.
    ]
  ]

  #h2(numbered: false)[What to take away]

  #panel([KEY IDEAS])[
    On a number line, a position tells you where you are, a displacement tells you how you moved, and a distance tells you how far. Keeping these three questions separate helps you decide when a sign matters.
  ]

  - Integers extend the whole-number scale in both directions. Moving left gives smaller numbers. Zero is neither positive nor negative.
  - Reflection in zero gives the opposite $-a$. Distance from zero gives $abs(a)$.
  - From $a$ to $b$ the displacement is $b-a$ and the distance is $abs(b-a)$.
  - Adding a negative number moves you left. Subtracting any number undoes its addition, so $a-b=a+(-b)$.
  - In multiplication and exact division of non-zero integers, like signs give a positive result and unlike signs a negative one. Distributivity explains why two negative factors give a positive product.
  - Check subtraction by addition and division by multiplication. Some quotients require fractions. Division by zero is undefined.

  #pagebreak(weak: true)

  #h2(numbered: false)[Exercises for Section 5]

  #prompt([5.1])[
    + A harbour gauge reads zero at the usual water level. At dawn the water is $3$ cm below this level. At noon it is $5$ cm above it. Give both readings and the change.
    + A second gauge has its zero $2$ cm below the usual level. Give both readings on this gauge. Which answer from the first part stays the same?
    + A boat needs a reading of at least $+4$ cm on the first gauge. What is the corresponding threshold on the second?
  ]

  #prompt([5.2])[
    + Arrange $-(-3), -9, 0, -2, 6$ in increasing order.
    + Write the opposite of each number in your ordered list. What happens to the order? Explain using the line.
    + Find all integers greater than $-4$ and less than or equal to $2$ whose opposites are also in that range.
  ]

  #prompt([5.3])[
    + A robot starts at $-7$, travels to $4$ and finishes at $-2$ along a straight track. Give each signed displacement.
    + Find the total distance and the overall displacement. Explain why their magnitudes differ.
    + Find both starting points from which a direct journey to $-2$ has length $9$.
  ]

  #prompt([5.4])[
    + Evaluate $-14+9$, $-14-9$, $-14-(-9)$ and $9-(-14)$. Check the last two by addition.
    + A statement shows CHF $-26$. It includes a mistaken debit of CHF 40 and a mistaken credit of CHF 12. Remove both entries.
    + A learner says that subtracting a negative number always gives a positive answer. Decide whether this is true and give a more accurate statement.
  ]

  #prompt([5.5])[
    + Use distributivity to explain why $(-6) times (-8)=48$.
    + A freezer changes by $-3$ degrees each hour. At noon it reads $-4$ °C. Find the readings at 9 am and 5 pm if the rate stays constant.
    + A student writes $(-84) div (-7)=-12$. Check the result by multiplication and correct it.
    + For which integers $k$ does $(-15) div k$ give an integer? Explain how you know your list is complete.
  ]
]
