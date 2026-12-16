#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled: true)[

  #h1(new-page: false)[Measurement, Units and Numerical Precision]

  A shelf must fit into a recess. You measure the opening and write down $80$ cm. A friend measures the shelf and also writes down $80$ cm. Would you buy it on that evidence alone?

  If the opening is actually $79.8$ cm wide and the shelf is $80.2$ cm long, both readings make sense to the nearest centimetre. Yet the shelf will not fit. In this last section we shall learn how to turn a measurement into a statement precise enough to support a decision.

  #h2[Numbers and measured quantities]

  Imagine receiving a message that simply says “12”. You might be expecting a count of boxes, the length of a shelf, the mass of a parcel or the temperature of a room. In each case the same number answers a different question.

  #block(breakable: false)[
    #definition("Quantity and unit")[A physical quantity is a property such as length, mass, time or temperature. A measurement reports its value using a number and a unit. A standard unit provides a shared reference that allows different people to compare results.]
  ]

  #block(breakable: false)[
    #example("7.1", title: "Changing the description", solution: [
      A metre measures length, a kilogram measures mass and a second measures time. Adding these readings would give no single quantity. Since a metre contains a hundred centimetres, $12$ m and $1200$ cm describe the same length.
    ])[
      Three labels read $12$ m, $12$ kg and $12$ s. Can we add their values? Which reading is equivalent to $1200$ cm?
    ]
  ]

  #block(breakable: false)[
    #activity([7.1])[
      A box contains exactly twelve pencils. The pencils together have a recorded mass of $180$ g. What does $180 div 12$ tell us? What further information would you need if the recorded mass included the box?
    ]
  ]

  A count can be exact. A reading from a scale usually has limited resolution. Even the same printed number can carry either meaning. A drawing may specify a target width of exactly $30$ cm, while a measurement of the finished piece gives $30$ cm only to the nearest centimetre.

  #block(breakable: false)[
    #definition("Resolution")[The resolution of a measuring instrument describes the smallest change in the quantity that it can distinguish under the conditions of use. The last digit on a display tells you its display step. Other sources of error may be larger.]
  ]

  #block(breakable: false)[
    #example("7.2", title: "Reading a stopwatch", solution: [
      The lap count is exact. The recorded time is given to hundredths of a second. The display alone tells us nothing about how promptly the operator pressed the buttons. The average recorded time is $12.48/3=4.16$ s per lap.
    ])[
      A stopwatch displays $12.48$ s in steps of $0.01$ s. A runner completes exactly three laps in the displayed time. Which information is exact?
    ]
  ]

  #block(breakable: false)[
    #activity([7.2])[
      An electronic scale displays $0.000$ kg when empty and $0.375$ kg with a parcel. Its last digit advances in steps of one. Express the display step in grams. Would the display alone establish accuracy to one gram?
    ]
  ]

  A temperature reading needs both a unit and a reference for zero. The Celsius and kelvin scales have equally sized steps but different zero points. Add exactly $273.15$ to convert a Celsius value to kelvins. The conversion shifts every possible value by the same amount, so uncertainty in a reading carries over to the converted value.

  #block(breakable: false)[
    #example("7.3", title: "A reading and a change", solution: [
      The converted readings are $291.15$ K and $295.15$ K. If the original readings were rounded to whole degrees, the converted values still describe temperatures to about the nearest kelvin. Subtracting cancels the common offset, giving a recorded rise of $4$ K.
    ])[
      A room warms from $18$ °C to $22$ °C. Give the readings and the rise in kelvins.
    ]
  ]

  #block(breakable: false)[
    #activity([7.3])[
      Convert $-5$ °C and $5$ °C to kelvins. A learner claims that $20$ °C is twice as hot as $10$ °C. Test the claimed ratio using kelvins.
    ]
  ]

  #h2[Unit conversion]

  A fabric seller quotes lengths in metres. Your drawing uses millimetres. Before calculating with both, choose one unit and write a conversion as an equality. For instance, $1$ m and $1000$ mm have exactly the same length.

  #block(breakable: false)[
    #definition("Conversion factor")[A ratio of two equal quantities in different units has value one. Multiplying by this ratio changes the numerical description while preserving the quantity. Choose the direction that cancels the unwanted unit.]
  ]

  #data-table(columns: (1fr, 1fr, 1fr, 1.4fr), table.header([Prefix], [Symbol], [Factor], [Example]), [kilo], [k], [$10^3$], [$1$ km = $1000$ m], [centi], [c], [$10^(-2)$], [$1$ cm = $0.01$ m], [milli], [m], [$10^(-3)$], [$1$ mm = $0.001$ m], [micro], [µ], [$10^(-6)$], [$1$ µm = $0.001$ mm])

  #block(breakable: false)[
    #example("7.4", title: "Following a unit through a calculation", solution: [
      Choose millimetres on top so that metres cancel. $ 0.036 thin "m" times frac(1000 thin "mm",1 thin "m")=36 thin "mm". $ Each millimetre contains a thousand micrometres, giving $36 000$ µm. Smaller units require a larger count.
    ])[
      Express $0.036$ m in millimetres, then in micrometres.
    ]
  ]

  #block(breakable: false)[
    #activity([7.4])[
      Express $850$ µm in millimetres and metres. Convert $2.04$ kg to grams and then to milligrams.
    ]
  ]

  A rate contains units both above and below a fraction bar. In Section 4 we converted speeds by calculating the distance in one hour. We can now keep both conversions in one line.

  #block(breakable: false)[
    #example("7.5", title: "Converting a flow", solution: [
      First multiply by $1000$ mL per litre. A minute contains $60$ seconds, so use minutes on top of the next factor. $ frac(1.8 thin "L","min") times frac(1000 thin "mL","L") times frac(1 thin "min",60 thin "s") = 30 thin "mL/s". $ In one minute this gives $1800$ mL as expected.
    ])[
      A tap delivers $1.8$ litres per minute. Express this in millilitres per second.
    ]
  ]

  #block(breakable: false)[
    #activity([7.5])[
      A conveyor travels at $45$ cm/s. Express the speed in metres per minute and kilometres per hour. Check using the distance travelled in ten minutes.
    ]
  ]

  A square centimetre is a square with each edge one centimetre long. Changing the edge unit affects two directions. Draw ten subdivisions on each of two adjoining edges and complete the grid.

  #diagram(image("../../figures/area-units.svg", width: 100%, alt: "The square on the left contains nine square centimetres. The enlarged cell on the right contains one hundred square millimetres."), [The square on the left contains nine square centimetres. The enlarged cell on the right contains one hundred square millimetres.])

  #block(breakable: false)[
    #example("7.6", title: "Counting in two directions", solution: [
      Convert the edges first to get $30 times 30=900$ square millimetres. Alternatively the original area is $9$ square centimetres and each contains $10^2=100$ square millimetres. Both routes give $900$ square millimetres.
    ])[
      A square label measures $3$ cm on each side. Express its area in square millimetres in two ways.
    ]
  ]

  #block(breakable: false)[
    #activity([7.6])[
      A tabletop has area $0.72$ square metres. Convert it to square centimetres. Confirm the result for a rectangular top measuring $1.2$ m by $0.6$ m.
    ]
  ]

  #block(breakable: false)[
    #example("7.7", title: "Counting in three directions", solution: [
      The volume is $3000$ cubic centimetres. One litre contains $10^3=1000$ cubic centimetres, so the capacity is three litres. One cubic metre contains $100^3=1 000 000$ cubic centimetres, giving $0.003$ cubic metres.
    ])[
      A box has internal dimensions $20$ cm by $15$ cm by $10$ cm. Find its capacity in litres and cubic metres. Use the fact that one litre is one cubic decimetre, with $1$ dm equal to $10$ cm.
    ]
  ]

  #block(breakable: false)[
    #activity([7.7])[
      How many millilitres are in one cubic centimetre? A tank measures $0.5$ m by $0.4$ m by $0.3$ m internally. Give its capacity in litres.
    ]
  ]

  #block(breakable: false)[
    #definition("Dimensional consistency")[A dimension describes the kind of quantity, such as length or time. Quantities added or subtracted must have the same dimension. Both sides of a physical equality must also have matching dimensions.]
  ]

  #block(breakable: false)[
    #example("7.8", title: "A formula that cannot work", solution: [
      The first expression has the dimension of length, so it cannot be an area. The second has the right dimension but gives twice the area. Checking units can expose an error without proving a formula correct.
    ])[
      A rectangular mat has length $l$ and width $w$. Could $2l+w$ give its area? Could $2l w$?
    ]
  ]

  #block(breakable: false)[
    #activity([7.8])[
      Which of $v t$, $v/t$ and $v+t$ could describe distance if $v$ is a speed in m/s and $t$ a time in seconds? Explain each decision.
    ]
  ]

  #h2[Approximation and rounding]

  Three friends split a two-metre cord equally. The expression $2/3$ m describes the intended share exactly. A cut at $0.67$ m uses a convenient approximation. Three such cuts would require $2.01$ m, more cord than they have.

  #block(breakable: false)[
    #definition("Decimal places")[To round to a given number of decimal places, choose the nearest multiple of the last place retained. In this course an exact tie is rounded away from zero. Use $approx$ to mark an approximation.]
  ]

  #block(breakable: false)[
    #example("7.9", title: "Where is the midpoint?", solution: [
      The adjacent hundredths for the positive values are $3.14$ and $3.15$. Their midpoint is $3.145$. The first value is above it and the second is a tie, so both round to $3.15$. The negative tie rounds to $-3.15$.
    ])[
      Round $3.146$, $3.145$ and $-3.145$ to two decimal places.
    ]
  ]

  #block(breakable: false)[
    #activity([7.9])[
      Round $9.995$ and $-0.0049$ to two decimal places. Keep the requested number of places visible.
    ]
  ]

  Suppose a microscope and a map both need labels. A fixed number of decimal places may erase the microscopic length completely while keeping unnecessary digits on the map. A different convention counts digits starting with the first non-zero one.

  #block(breakable: false)[
    #definition("Significant figures")[For a non-zero number, count from the first non-zero digit. Zeros between significant digits count. Final zeros after the decimal point can communicate the chosen precision. Scientific notation makes the number of significant figures explicit.]
  ]

  #block(breakable: false)[
    #example("7.10", title: "Which zeros count?", solution: [
      The first three significant digits are four, zero and eight. The next digit is six, so round to $0.00409$. Three decimal places instead give $0.004$. The initial zeros locate the decimal point but do not use up significant figures.
    ])[
      Round $0.004086$ to three significant figures and to three decimal places.
    ]
  ]

  #block(breakable: false)[
    #activity([7.10])[
      Write $58 960$ to two and three significant figures in scientific notation. How many significant figures does $0.0500$ display?
    ]
  ]

  Rounding a value before using it can change a later decision. Keep the exact expression or extra digits until you know what the final answer must communicate.

  #block(breakable: false)[
    #example("7.11", title: "Rounding once", solution: [
      The original value lies below $2.45$, so it rounds directly to $2.4$. Rounding to hundredths first gives $2.45$, which then rounds to $2.5$. The intermediate rounding created a tie.
    ])[
      Round $2.449$ directly to one decimal place. Compare with rounding to hundredths first.
    ]
  ]

  #block(breakable: false)[
    #activity([7.11])[
      Three equal panels must cover exactly $10$ m. If each is reported as $3.33$ m, what total do the labels suggest? What would you put on a drawing to preserve the exact specification?
    ]
  ]

  #block(breakable: false)[
    #example("7.12", title: "Choosing a direction", solution: [
      The quotient is $12.25$. Twelve taxis have only $48$ seats, leaving one person behind. The smallest sufficient whole number is thirteen. The purpose of the calculation determines how to round.
    ])[
      A group of $49$ people needs taxis with four passenger seats each. Is rounding $49/4$ to the nearest integer appropriate?
    ]
  ]

  #block(breakable: false)[
    #activity([7.12])[
      A roll of length $49$ m is cut into complete $4$ m strips. How many can you supply? How does this differ from the taxi decision?
    ]
  ]

  #h2[Measurement errors]

  A scale overreads by two grams. Would you attach the same importance to this discrepancy when weighing a letter and when weighing a full suitcase? To answer we need both the size of the discrepancy and an appropriate reference.

  #block(breakable: false)[
    #definition("Absolute error")[For a reading $M$ and a known reference value $R$, the signed error is $M-R$. Its magnitude $abs(M-R)$ is the absolute error. It has the same unit as the reading.]
  ]

  #block(breakable: false)[
    #example("7.13", title: "Which way is the error?", solution: [
      The signed errors are $-2$ g and $+3$ g. Their absolute errors are two and three grams. The first reading is closer even though its error has a negative sign.
    ])[
      Two scales display $198$ g and $203$ g for a reference mass of $200$ g. Which is closer?
    ]
  ]

  #block(breakable: false)[
    #activity([7.13])[
      A thermometer displays $-3.4$ °C in a bath at $-3.0$ °C. State the signed and absolute errors. Is the reading high or low?
    ]
  ]

  #block(breakable: false)[
    #definition("Relative and percentage error")[For a non-zero reference on a scale with a meaningful zero, divide the absolute error by $abs(R)$ to find the relative error. Express this ratio as a percentage to obtain the percentage error.]
  ]

  #block(breakable: false)[
    #example("7.14", title: "The same error at two scales", solution: [
      For the letter the ratio is $2/50=0.04=4%$. For the suitcase use $20 000$ g. The ratio is $2/20 000=0.0001=0.01%$. The error is four hundred times as large relative to the smaller mass.
    ])[
      Find the percentage errors for an absolute error of $2$ g when the reference masses are $50$ g and $20$ kg.
    ]
  ]

  #block(breakable: false)[
    #activity([7.14])[
      A ruler gives $99.5$ cm for a one-metre reference. Find the percentage error. Why would a percentage error be undefined for a zero reference?
    ]
  ]

  Usually we do not know the exact value. We can still ask which numbers would give the recorded result under a stated rounding rule. For now suppose rounding is the only source of uncertainty.

  #block(breakable: false)[
    #definition("Rounding bounds")[The midpoints are half a rounding step below and above the recorded value. Every value strictly between them rounds to the recorded value. With ties rounded away from zero, the midpoint closer to zero is included for a non-zero reading. For a reading of zero, both midpoints round away from zero and are excluded.]
  ]

  #diagram(image("../../figures/rounding-window.svg", width: 100%, alt: "The filled endpoint is included. The open endpoint rounds to 2.36 instead."), [The filled endpoint is included. The open endpoint rounds to 2.36 instead.])

  #block(breakable: false)[
    #example("7.15", title: "Reading between the marks", solution: [
      The step is $0.01$ m. Half of it is $0.005$ m. Thus $2.345 <= L < 2.355$. The greatest possible absolute rounding error is $0.005$ m, or five millimetres.
    ])[
      A length is recorded as $2.35$ m to the nearest centimetre. Give the interval for the unrounded length $L$ in metres.
    ]
  ]

  #block(breakable: false)[
    #activity([7.15])[
      A temperature reads $-2.3$ °C to the nearest tenth. Test both midpoints using the tie rule and write the interval. Repeat for a reading of $0.0$ °C.
    ]
  ]

  An instrument can repeat a reading closely while consistently missing the reference value. To distinguish these effects, measure a known reference several times.

  #block(breakable: false)[
    #definition("Precision and accuracy")[Precision describes the agreement among repeated readings under the same conditions. Accuracy describes closeness to the reference value. A systematic offset can shift a whole group of readings in the same direction.]
  ]

  #block(breakable: false)[
    #example("7.16", title: "A tightly grouped set", solution: [
      The first set spans only $0.1$ mm, yet all readings are at least one millimetre high. The second spans $0.8$ mm, but every reading is within $0.4$ mm of the reference. The first set is more tightly grouped. Its offset merits investigation.
    ])[
      A reference rod measures $100.0$ mm. A gauge gives $101.1$, $101.0$ and $101.1$ mm. Another gives $99.6$, $100.0$ and $100.4$ mm. Compare the evidence.
    ]
  ]

  #block(breakable: false)[
    #activity([7.16])[
      A timer displays times to hundredths of a second. Repeated trials against a ten-second reference give $10.21$, $10.20$ and $10.22$ s. Would reporting an uncertainty of only $0.005$ s account for the observations?
    ]
  ]

  #h2[Estimation and mathematical judgement]

  A librarian wants to know whether the books on a shelf will fit into one box. Measuring every book may take longer than packing them. A useful estimate starts by choosing a quantity that is easy to measure and explaining how it represents the whole.

  #block(breakable: false)[
    #example("7.17", title: "Estimating from a sample", solution: [
      The shelf holds four lengths of $24$ cm, suggesting about forty books. If the sample contains mainly slim books while the remaining books are thicker, the estimate is too high. Sampling from several parts of the collection would help.
    ])[
      Ten books occupy $24$ cm. Estimate how many similar books fit on a shelf $96$ cm long. What could make the estimate too high?
    ]
  ]

  #block(breakable: false)[
    #activity([7.17])[
      A stack of $80$ sheets measures about $8$ mm. Estimate the thickness of a $500$-sheet pack. Give one reason why a direct measurement might differ.
    ]
  ]

  An estimate suggests what is likely. Bounds can sometimes settle a question for every value consistent with the data. Return to the shelf and the recess from the beginning of this section. Assume straight edges, ignore installation clearance and consider only the width.

  For a difference such as clearance, the smallest possible gap pairs the smallest opening with the largest shelf. The largest gap pairs the largest opening with the smallest shelf. Check whether the limiting measurements themselves can occur before deciding which bounds to include.

  #block(breakable: false)[
    #example("7.18", title: "Will the shelf fit?", solution: [
      Each original length lies from $79.5$ cm up to but excluding $80.5$ cm. A shelf of $79.8$ cm fits an opening of $80.2$ cm. Swapping them prevents a fit. With a reading of $81$ cm the opening is at least $80.5$ cm, strictly longer than any shelf rounding to $80$ cm. The clearance can approach zero, since the shelf can be arbitrarily close to $80.5$ cm. It can also approach $81.5-79.5=2$ cm, since the opening can be arbitrarily close to $81.5$ cm. Both limits are excluded.
    ])[
      Both lengths are reported as $80$ cm to the nearest centimetre. Give one pair of possible lengths for which the shelf fits and one for which it does not. What if the opening reads $81$ cm instead?
    ]
  ]

  #block(breakable: false)[
    #activity([7.18])[
      A shelf reads $78$ cm and a recess $80$ cm, both to the nearest centimetre. Find both limits for the clearance and decide whether either can occur. Is at least one centimetre guaranteed? What about two centimetres?
    ]
  ]

  For positive lengths, making either side of a rectangle longer increases its area. We can therefore find lower and upper area bounds by pairing the two smallest and the two largest limiting lengths.

  #block(breakable: false)[
    #example("7.19", title: "Bounding an area", solution: [
      The lower area bound is $39.5 times 24.5=967.75$ square centimetres. The upper limit is $40.5 times 25.5=1032.75$. The lower bound is attainable and below $980$, so the nominal product of $1000$ cannot guarantee the requested area.
    ])[
      A board measures $40$ cm by $25$ cm to the nearest centimetre. Can we be certain its area exceeds $980$ square centimetres?
    ]
  ]

  #block(breakable: false)[
    #activity([7.19])[
      A rectangle measures $12$ cm by $8$ cm to the nearest centimetre. Give bounds for the area and decide whether $110$ square centimetres is possible.
    ]
  ]

  A quick check on scale can reveal a misplaced decimal point. A separate question is how many of the digits from a calculation are useful. A calculator knows the numbers you entered. It has no information about how you measured them.

  #block(breakable: false)[
    #example("7.20", title: "A surprising speed", solution: [
      Five kilometres in about an hour suggests roughly $5$ km/h. Dividing $5100$ metres by $62$ minutes gives about $82.26$ metres per minute. The app has attached the wrong unit. The speed in km/h is $5.1 times 60/62 approx 4.9$. The estimated distance does not justify many more digits.
    ])[
      A walker estimates a journey at $5.1$ km in $62$ minutes. An app reports $82.2580645$ km/h. Diagnose the error and suggest a useful result.
    ]
  ]

  #block(breakable: false)[
    #activity([7.20])[
      A cyclist estimates $19$ km in $48$ minutes. A display reports $23.750000$ km/h. Check the arithmetic and choose a reasonable way to report the speed.
    ]
  ]

  #block(breakable: false)[
    #h2(numbered: false)[What to take away]

    #panel([KEY IDEAS])[Write the unit beside the number. Then ask what range of values the evidence allows and whether that range changes the decision. Sometimes one extra measurement is more useful than a longer calculation.]

    - A count or a defined conversion can be exact. An instrument reading carries uncertainty. Resolution alone does not establish accuracy.

    - Convert every dimension. A factor of ten in length becomes a factor of one hundred in area and one thousand in volume.

    - Round once at the end. Choose decimal places for a fixed step and significant figures for precision relative to the scale of the value.

    - Absolute error has the original unit. Relative error compares the discrepancy with a non-zero reference in matching units.

    - Use bounds to test guarantees. State which sources of uncertainty your bounds cover.

    At the start of this unit, sharing seven loaves between two families gave the exact number $7/2$. Now imagine weighing the bread. Even if the scale displays $3.5$ kg, the mass need not be exactly $7/2$ kg. The same number can describe an exact share or a rounded measurement. The question tells us which interpretation to use.

    In Unit 3 we shall make rules such as $A=l w$ the centre of our work. Instead of choosing particular dimensions at the outset, we shall ask what the expression tells us about every rectangle.
  ]

  #h2(numbered: false)[Exercises for Section 7]

  #block(breakable: false)[
    #prompt([7.1])[
      + A laboratory records $24$ empty bottles and a total mass of $1.20$ kg to the nearest $0.01$ kg. Identify the exact count and the rounding step in grams.
      + Find the mean recorded mass per bottle. Does every bottle have this mass?
      + A room cools from $23$ °C to $17$ °C. Give its final temperature in kelvins and the size of the fall.
    ]
  ]

  #block(breakable: false)[
    #prompt([7.2])[
      + Convert $72$ km/h to m/s.
      + Express $0.045$ square metres in square centimetres and $0.045$ cubic metres in litres.
      + A student writes distance as speed divided by time. Check the units and correct the rule for a constant speed.
    ]
  ]

  #block(breakable: false)[
    #prompt([7.3])[
      + Round $0.009964$ to three significant figures and independently to three decimal places.
      + Record $307 500$ to three significant figures in scientific notation using the course tie convention.
      + A bus holds $42$ passengers. How many buses are needed for $169$ people? Explain the rounding.
    ]
  ]

  #block(breakable: false)[
    #prompt([7.4])[
      + A sensor reports $48.6$ g for a reference mass of $50$ g. Calculate signed, absolute and percentage errors.
      + For a separate reading of $48.6$ g rounded to the nearest tenth, give the possible unrounded readings.
      + Could rounding alone explain the first discrepancy?
    ]
  ]

  #block(breakable: false)[
    #prompt([7.5])[
      + A rectangular noticeboard measures $1.2$ m by $0.8$ m, each to the nearest tenth of a metre. Estimate its area and give lower and upper bounds.
      + Is one square metre of paint coverage guaranteed to be enough? Ignore waste.
      + A supplier reports the area as $0.960000$ square metres. Suggest a more informative statement.
    ]
  ]

  #block(breakable: false)[
    #prompt([7.6])[
      A panel is $79.2$ cm wide to the nearest millimetre. The opening is $80$ cm wide to the nearest centimetre. Only rounding affects the measurements.

      + Give the interval for each width in millimetres.
      + Find the lower and upper limits for the clearance. Can either limit occur?
      + The fitting instructions require at least $3$ mm of clearance. Do the readings guarantee this? Give a pair of widths that supports your answer.
    ]
  ]
]
