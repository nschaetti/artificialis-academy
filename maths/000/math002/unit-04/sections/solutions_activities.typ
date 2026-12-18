#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Activities]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([1.1])[The rules are $u_0=85$, $u_(n+1)=u_n-6$ and $u_n=85-6n$ while full withdrawals are possible. At minute 12 there are 13 litres. The fourteenth withdrawal leaves 1 litre. A fifteenth full withdrawal is impossible.]
    ]

    #block(breakable: false)[
      #solution([1.2])[The slope is $(290-410)/(7-3)=-30$ litres per hour. Initially there were $410+90=500$ litres. The model gives 200 litres at hour 10. Once the reservoir is empty, a constant outflow cannot continue without a new supply.]
    ]

    #block(breakable: false)[
      #solution([1.3])[With $v_0=12$, the rules are $v_(n+1)=3v_n$ and $v_n=12 times 3^n$. Stage 4 has 972 squares. The sequence jumps from 12 to 36 and keeps increasing, so 30 is never a term.]
    ]

    #block(breakable: false)[
      #solution([1.4])[Reducing to 72% gives $250 times 0.72^2=129.6$ MB. Reducing by 72% leaves 28%, giving $250 times 0.28^2=19.6$ MB. The difference is 110 MB.]
    ]

    #block(breakable: false)[
      #solution([1.5])[The additive forecast goes from 200 to 220 GB, a gain of 20 GB or 10%. The multiplicative gain is $0.20 times 248.832=49.7664$ GB or 20%. Neither 200 nor 248.832 equals 230. Both models would need investigation.]
    ]

    #block(breakable: false)[
      #solution([1.6])[Three sheets transmit $0.8^3=0.512$, or 51.2%. Four transmit $0.8^4=0.4096$, or 40.96%. Since every sheet reduces transmission, the fourth is the first to bring it below half.]
    ]

    #block(breakable: false)[
      #solution([1.7])[For steps 1 to 5 the additive values are 12, 22, 32, 42, 52. Doubling gives 4, 8, 16, 32, 64. From step 5 each gain under doubling is at least 64, greater than 10, so the lead grows.]
    ]

    #block(breakable: false)[
      #solution([1.8])[The results are $12 times 4=48$, $12 times 1=12$ and $12/8=1.5$ units. Moving backwards undoes a halving by doubling. A negative exponent takes the reciprocal of a power, so the result is still positive.]
    ]

    #block(breakable: false)[
      #solution([1.9])[The fourth root of 16 is 2, so cubing gives 8. Also $(2^4)^(3/4)=2^3=8$. Dividing subtracts the exponents, giving $16^(1/4)=2$. This is the multiplier for one quarter of a step.]
    ]

    #block(breakable: false)[
      #solution([1.10])[The curve gives $50 times 2^(3/2)=100 sqrt(2) approx 141.42$. The segment gives 150. Both agree at every whole hour. A measurement at 90 minutes with uncertainty small compared with the gap of 8.58 units could distinguish them.]
    ]

    #block(breakable: false)[
      #solution([1.11])[The continuous model gives $30 times 2^(6/4) approx 84.85$. Only one copying event has occurred. There are exactly 60 files for $4<=t<8$, then 120 at hour 8. Rounding 84.85 would still give the wrong count.]
    ]

    #block(breakable: false)[
      #solution([1.12])[Taking reciprocals of positive numbers reverses their order. Thus $1/2^1.415 < (1/2)^sqrt(2) < 1/2^1.414$. The later time gives the smaller value because the model decays. The bounds are approximately 0.37501 and 0.37527.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 2]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([2.1])[The exponential $(1/3)^x$ has range $(0,infinity)$. The power function $root(3,x)$ takes all real values, including negative ones. Both have domain $RR$. The rule $(-3)^x$ fails at $1/2$. The constant $1^x$ has domain $RR$ and range $\{1\}$.]
    ]

    #block(breakable: false)[
      #solution([2.2])[Positivity and growth give $0<f(-0.3)<1<f(0.2)$. The input step is $0.5$, so the factor is $sqrt(5)$. With base $1/5$ the order becomes $0<f(0.2)<1<f(-0.3)$.]
    ]

    #block(breakable: false)[
      #solution([2.3])[At zero the claim gives $1=2$. In fact $f(2x)=f(x)^2$. Dividing $f(x)^2=2f(x)$ by the positive value $f(x)$ gives $f(x)=2$. Since $2^1=2$ and the function is strictly increasing, only $x=1$ works.]
    ]

    #block(breakable: false)[
      #solution([2.4])[Every two time units the factor is $60/40=1.5$. Thus $P(4)=90$ and $P(6)=135$. Multiplying 60 by 60 would count the initial value twice.]
    ]

    #block(breakable: false)[
      #solution([2.5])[Reflection gives $(-2,9)$. Both approach $y=0$, the growth curve to the left and the decay curve to the right.]
    ]

    #block(breakable: false)[
      #solution([2.6])[Both go through $(0,1)$. At 3 the heights are 0.512 and 0.125, so the first is higher. At $-3$ they are $1/0.512$ and 8, so the second is higher. The ratio $1.6^x$ increases through 1 at zero.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([2.7])[In table order the images are $(2,12)$, $(2/3,4)$, $(2,-4)$ and $(-2,4)$. For the combined rule solve $-x/2=2$ to get $x=-4$, then negate the height to obtain $(-4,-4)$. Only $-f(x)$ and $-2^(-x/2)$ have negative outputs.]
    ]

    #block(breakable: false)[
      #solution([2.8])[The rule is $y=2^(x+2)+3$. The asymptote is $y=3$ and $(0,1)$ moves to $(-2,4)$. The curve meets the vertical axis at $(0,7)$ and stays above the horizontal axis.]
    ]

    #block(breakable: false)[
      #solution([2.9])[At $t=2$ the initial gap is $44-20=24$ degrees. Thus $T(t)=20+24 times 2^(-(t-2)/2)$ for $t>=2$. At 6 pm two halvings have reduced the gap to 6 degrees, giving 26 degrees.]
    ]

    #block(breakable: false)[
      #solution([2.10])[The cubes are 512, 729 and 1000. The powers of 2 are 256, 512 and 1024. The lead changes between 9 and 10. The factor $(1+1/x)^3$ decreases towards 1, so it stays below 2 from 10 onwards.]
    ]

    #block(breakable: false)[
      #solution([2.11])[The ratios start at 4 and $90/40=2.25$, so no fixed multiplier fits. The readings equal $10x^2$ at the five inputs. This rule predicts 360 at 6. Other rules could fit a finite table.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 3]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([3.1])[The factors are approximately 4.925, 4.993 and 5.028. The required time lies between 2.32 and 2.33 hours. At 2.5 hours the factor is $2^2.5=4 sqrt(2) approx 5.657$, already too large.]
    ]

    #block(breakable: false)[
      #solution([3.2])[We get $log_5 (1/25)=-2$ and $(1/3)^(-2)=9$. No power of 1 gives 9. No real power of 3 gives zero. Although $(-2)^2=4$, the base $-2$ fails to define a real exponential for every real exponent.]
    ]

    #block(breakable: false)[
      #solution([3.3])[We need $x^2>0$, which excludes only zero. Remove $(0,0)$. In the other order the argument $2^(x^2)$ is positive for every real $x$, so the complete parabola is correct.]
    ]

    #block(breakable: false)[
      #solution([3.4])[The answers are 0, 1, 3, $1/2$ and $-3/2$. Indeed, $9^0=1$, $9^1=9$, $9^3=729$, $sqrt(9)=3$ and $9^(-3/2)=1/3^3=1/27$.]
    ]

    #block(breakable: false)[
      #solution([3.5])[As the exponent goes from $-3$ to $-2$, the output falls from 8 to 4. Thus $-3<log_(1/2) 6<-2$. It falls from $1/4$ to $1/8$ between 2 and 3, so $2<log_(1/2) (1/6)<3$. The arguments lie on opposite sides of 1.]
    ]

    #block(breakable: false)[
      #solution([3.6])[Plot $(1/9,-2)$, $(1,0)$ and $(3,1)$. Draw an increasing curve approaching $x=0$ on the right. At height $-4$ the input is $3^(-4)=1/81$.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([3.7])[Plot $(1/4,-1)$, $(1,0)$ and $(4,1)$. If $x=2^t$, then $4^(t/2)=(2^2)^(t/2)=2^t=x$. Thus the exponent of 4 is half the exponent of 2.]
    ]

    #block(breakable: false)[
      #solution([3.8])[Shift left one and up two. The domain is $x> -1$ and the asymptote is $x=-1$. At zero the height is 2. For height zero, $x+1=2^(-2)=1/4$, so the intercept is $(-3/4,0)$. Negative inputs are allowed for $-1<x<0$.]
    ]

    #block(breakable: false)[
      #solution([3.9])[The new inputs are three times the old ones and heights multiply by $-2$. The points become $(12,-4)$ and $(3,0)$. The domain is $x>0$. The negative outside multiplier makes the graph decrease.]
    ]

    #block(breakable: false)[
      #solution([3.10])[We need $s>4$. The boundary 4 is excluded. Arguments 1 and 2 give $s=7$ and $s=10$. The difference $s-4$ must double. Indeed, if the old argument is $2^t$, twice that argument is $2^(t+1)$, so the display rises by 2.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 4]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([4.1])[The exponent is $(2t+1)+(t-2)-2t=t-1$. The result is $5^(t-1)$. At $t=1$ the original expression is $(125 times 1/5)/25=1$, which agrees with $5^0$.]
    ]

    #block(breakable: false)[
      #solution([4.2])[The product is $2^(-3) times 2^2=2^(-1)=1/2$. The square root of the product is $sqrt(36)=6$, but the individual square roots of $-4$ and $-9$ are not real.]
    ]

    #block(breakable: false)[
      #solution([4.3])[The times are $log_(1.2) 1.5$ and $log_(1.2) 2$ months. Their sum is $log_(1.2) 3$. Adding the factors would give 3.5. The second multiplier acts on the intermediate amount, so the factors multiply.]
    ]

    #block(breakable: false)[
      #solution([4.4])[Doubling 12 adds one more unit, giving about 4.585. The expansion is $3+log_2 x+log_2 y$. The factor 8 contributes the fixed shift $log_2 8=3$.]
    ]

    #block(breakable: false)[
      #solution([4.5])[The difference is $log_2 144-log_2 18=log_2 8=3$. In bytes the ratio is $144000000/18000000=8$. The common conversion factor cancels, so the same three steps separate the sizes.]
    ]

    #block(breakable: false)[
      #solution([4.6])[The result is $3 log_5 x+1/2 log_5 y-2$. Substitution gives $3+1-2=2$. The original argument is $(125 times 5)/25=25$, whose base-5 logarithm is 2.]
    ]

    #block(breakable: false)[
      #solution([4.7])[For $t!=0$ the expansion is $2+4 log_3 abs(t)$. At $-3$ it gives 6, matching $log_3 729$. For the odd power the argument is negative when $t<0$ and zero at 0, so the domain is $t>0$.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([4.8])[Both base-10 logarithms are negative. The time is $(log_10 0.1)/(log_10 0.8) approx 10.319$ minutes. The fractions at 10 and 11 minutes are about 0.1074 and 0.0859, so minute 11 is the first below one tenth.]
    ]

    #block(breakable: false)[
      #solution([4.9])[Change $log_a b$ to base $b$ to get $(log_b b)/(log_b a)=1/(log_b a)$. Thus $log_5 2 approx 1/2.321928 approx 0.430677$. Since $5^0<2<5^1$, the answer lies between 0 and 1.]
    ]

    #block(breakable: false)[
      #solution([4.10])[The expansion is $3+1/2 log_3 x-2 log_3 y-log_3 (x+4)$. The check gives $1-log_3 5=log_3 (3/5)$, matching the original argument $27/(9 times 5)=3/5$.]
    ]

    #block(breakable: false)[
      #solution([4.11])[Use $1=log_2 2$ to obtain $log_2 ((2x)/y^2)$ with $x>0$ and $y>0$. The original $log_2 y$ rules out negative $y$ even though the combined expression would accept it.]
    ]

    #block(breakable: false)[
      #solution([4.12])[The left side is $log_3 6$ and the right side is 1. Since $x-y=x(1-y/x)$, we can write $log_3 x+log_3 (1-y/x)$. Both factors are positive under the given conditions.]
    ]

    #block(breakable: false)[
      #solution([4.13])[Change the second term to $(log_2 x)/(log_2 8)=1/3 log_2 x$. The sum is $4/3 log_2 x$. At 8 this gives 4, in agreement with $3+1$.]
    ]

    #block(breakable: false)[
      #solution([4.14])[The first term requires $x<-2$ or $x>2$. The second requires $x> -2$. Their intersection is $x>2$. Factoring and cancelling gives $log_3 (x-2)$, which already requires $x>2$. No extra inputs appear.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 5]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([5.1])[The model gives $800 times 1.05^3=926.1$, about 926 plants. The overall increase is $1.05^3-1=0.157625$, or $15.7625%$. The second and third increases apply to populations larger than 800.]
    ]

    #block(breakable: false)[
      #solution([5.2])[The quarterly plan gives $1000(1.02)^4 approx 1082.43$ francs. The annual plan gives 1082 francs. The quarterly plan earns about 0.43 francs more, with an effective annual rate of about 8.2432%.]
    ]

    #block(breakable: false)[
      #solution([5.3])[The values are about 2.653298 and 2.704814. Their gaps from $e$ are about 0.064984 and 0.013468. The second is closer. Each uses a finite number of periods and gives an approximation to $e$.]
    ]

    #block(breakable: false)[
      #solution([5.4])[The value at 10 000 is about 2.718146. An increasing sequence can keep closing part of the remaining gap. For instance, $3-1/n$ increases towards 3 while staying strictly below it.]
    ]

    #block(breakable: false)[
      #solution([5.5])[Since $1<e<4$, its positive square root lies between 1 and 2. We get $exp(0.5)=sqrt(e) approx 1.648721$ and $exp(-0.5) approx 0.606531$.]
    ]

    #block(breakable: false)[
      #solution([5.6])[The combined exponent is $2s+1+3-s-(s+4)=0$, giving 1. At $s=0$ the claim gives $1=2$. The correct rule is $exp(2s)=(exp(s))^2$.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([5.7])[The first two arguments are $e^(1/2)$ and $e^(-1)$, giving $1/2$ and $-1$. Since $1<2<e$ and the logarithm increases, $0<ln 2<1$.]
    ]

    #block(breakable: false)[
      #solution([5.8])[We have $S(t)=80 exp(t ln 0.85)$ with $ln 0.85 approx -0.162519$. The factor lies below 1, so its logarithm is negative. At day 2 the value is $80 times 0.85^2=57.8$.]
    ]

    #block(breakable: false)[
      #solution([5.9])[Expansion gives $2+3 ln x-1/2 ln y$. At the stated inputs this gives $2+3-2=3$. The original argument reduces to $e^3$.]
    ]

    #block(breakable: false)[
      #solution([5.10])[Since $0.05=1/20$, the factor is $(E_(20n))^(1/20)$. The continuous multiplier is $e^0.05 approx 1.051271$, giving about 5.1271% growth.]
    ]

    #block(breakable: false)[
      #solution([5.11])[The values are about 0.995017 and 1.005017. They lie on opposite sides of 1. At zero both numerator and denominator vanish, so the quotient is undefined. We study nearby steps instead.]
    ]

    #block(breakable: false)[
      #solution([5.12])[For 0.1 hour the estimate is $50 times 0.02=1$ g and the gain is $50(e^0.02-1) approx 1.0101$ g. For one hour the estimate is 10 g and the gain is about 11.0701 g. The shorter step gives a smaller error, both absolutely and relative to the gain.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 6]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[

    #block(breakable: false)[
      #solution([6.1])[Base 3 gives $4x-2=-x-2$, hence $x=0$. Both sides are $1/9$. With base 1 every real $x$ works, so matching exponents would lose all solutions except 4.]
    ]

    #block(breakable: false)[
      #solution([6.2])[Subtract 4 and divide by 30. Then $e^(-0.2t)=1/5$, giving $t=(ln 5)/0.2 approx 8.047$ time units. A reading of 4 requires a zero exponential, which is impossible. A reading of 40 requires a factor of 1.2 and hence a negative time. For $t>=0$ the largest reading is 34.]
    ]

    #block(breakable: false)[
      #solution([6.3])[We obtain $(x+1) ln 5=2x ln 2$, giving $x=(ln 5)/(ln 4-ln 5)$. Equivalently, $(4/5)^x=5$. The base is below 1 and the target exceeds 1, so $x$ must be negative. The denominator $ln(4/5)$ confirms this.]
    ]

    #block(breakable: false)[
      #solution([6.4])[The first domain is $x>1/2$. Equating arguments gives $x=5$, with both arguments equal to 9. The second domain is $x>4$. Equality of the arguments would require $x=-3$, where both arguments are $-7$. Neither logarithm exists there.]
    ]

    #block(breakable: false)[
      #solution([6.5])[For $x>0$ the ratio $(x+2)/x$ must equal 3, giving $x=1$. A ratio of $1/2$ instead gives $x=-4$, outside the domain. The numerator is larger than the positive denominator, so their ratio always exceeds 1.]
    ]

    #block(breakable: false)[
      #solution([6.6])[The sum requires $x>2$. The product condition is $x^2-4=5$, with candidates $3$ and $-3$. Only 3 survives. The single logarithm requires $x<-2$ or $x>2$, so both candidates survive. Each makes its argument 5.]
    ]

    #colbreak()

    #block(breakable: false)[
      #solution([6.7])[Set $u=2^x>0$. Then $u^2+u-6=(u+3)(u-2)=0$. Reject $-3$ because no real power of 2 is negative. The value $u=2$ gives $x=1$, and $4+2-6=0$.]
    ]

    #block(breakable: false)[
      #solution([6.8])[We need $x>1$. Set $u=log_2 (x-1)$, giving $u=2$ or $u=-2$. Then $x-1=4$ or $x-1=1/4$. Both 5 and $5/4$ work. The argument $1/4$ is positive even though its logarithm is negative.]
    ]

    #block(breakable: false)[
      #solution([6.9])[Natural logarithms increase, so $t ln 0.85<ln 0.4$. Division by the negative number $ln 0.85$ reverses the sign. We get $t>(ln 0.4)/(ln 0.85) approx 5.638$. The first integer is 6. The factors at 5 and 6 are about 0.444 and 0.377.]
    ]

    #block(breakable: false)[
      #solution([6.10])[At hour 13 the reading is about 11.38. At hour 14 it is about 9.80. The first reading below 10 occurs at hour 14. Allowing equality makes no difference because $T$ is not an integer.]
    ]

    #block(breakable: false)[
      #solution([6.11])[Both arguments must be positive, so $-1/2<x<7$. Since $ln$ increases, $2x+1<7-x$, or $x<2$. Thus $-1/2<x<2$. At zero, $ln 1<ln 7$. The lower endpoint gives a zero argument and the upper gives equality.]
    ]
  ]
  #pagebreak()
  #h1(numbered:false,new-page:false)[Solutions to Activities — Section 7]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #block(breakable: false)[
      #solution([7.1])[The counts are 420 and 441. Continuous growth would give $400 sqrt(1.05) approx 409.88$. With no other changes, the actual count stays at 400 until the first update. The schedule determines which model applies.]
    ]

    #block(breakable: false)[
      #solution([7.2])[The daily factor is $sqrt(72/50)=1.2$, so the gain is 20% and $k=ln 1.2 approx 0.18232$ per day. Halving 44% gives 22%. This would predict $50(1.22)^2=74.42$ units, too high.]
    ]

    #block(breakable: false)[
      #solution([7.3])[The two-year factor is $900/1600=9/16$. Taking the positive square root gives $3/4$, so 25% is lost each year. The next valuation is $900 times 0.75=675$ francs.]
    ]

    #block(breakable: false)[
      #solution([7.4])[The fraction is $e^(-0.4) approx 0.6703$, a loss of about 32.97%. Losing 40% would leave 0.6 each hour and require $k=ln(0.6) approx -0.5108$ per hour.]
    ]

    #block(breakable: false)[
      #solution([7.5])[After three four-hour intervals the expected rate is $20+160/8=40$ counts per minute. The coefficient is $ln(1/2)/4 approx -0.1733$ per hour. Observed counts fluctuate. The asymptote describes an expected rate, so a single count below 20 is possible.]
    ]
    #colbreak()
    #block(breakable: false)[
      #solution([7.6])[The half-life is $(ln 2)/0.15 approx 4.621$ hours. The sequence 80, 40, 20, 10 takes three halvings. The time is $3(ln 2)/0.15=(ln 8)/0.15 approx 13.863$ hours, as in Section 6.]
    ]

    #block(breakable: false)[
      #solution([7.7])[Six hours contain four 90-minute periods and three two-hour periods. The sizes are $12 times 16=192$ MB and $12 times 8=96$ MB. A 45-minute interval is half a doubling period, giving a factor $2^(1/2)=sqrt(2)$ under continuous growth.]
    ]

    #block(breakable: false)[
      #solution([7.8])[The coordinates are $log_10 250 approx 2.398$ and $log_10 25 approx 1.398$. Every coordinate falls by 1, so distances remain unchanged. In general $L_2-L_1=log_10 (Q_2/Q_1)$ because the reference cancels.]
    ]

    #block(breakable: false)[
      #solution([7.9])[The ratio is $10^5$, giving 50 dB. Doubling adds $10 log_10 2 approx 3.0103$ dB, independent of the starting intensity.]
    ]

    #block(breakable: false)[
      #solution([7.10])[Division by $10^3$ reduces the base-ten logarithm by 3. The minus sign makes the pH rise by 3, giving 6.5.]
    ]
  ]
  #pagebreak()
  #text(weight:"bold")[Section 7 activities continued]
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #block(breakable: false)[
      #solution([7.11])[Exponentiating gives $Q=50e^(-0.2t)$. The factor over five units is $e^(-1) approx 0.368$. Zero has no logarithm, so it cannot be plotted on that axis.]
    ]

    #block(breakable: false)[
      #solution([7.12])[The first follows $3x^2$, so use log-log axes. The second doubles at each unit step, so use a linear input axis and logarithmic output axis. Four points suggest models but cannot establish a universal law.]
    ]

    #block(breakable: false)[
      #solution([7.13])[A possible model is $H(t)=5+2 sin(pi t/6)$ metres. It has midline 5, amplitude 2 and period 12 hours. Check additional cycles, including times between readings, for changes in amplitude, phase or average level. A short record cannot establish a permanent period.]
    ]
    #colbreak()
    #block(breakable: false)[
      #solution([7.14])[The estimates are $100(1.2)^2.5 approx 157.74$ GB and $100(1.2)^8 approx 429.98$ GB. Month 2.5 is inside the measured interval, so this is interpolation. Month 8 is extrapolation. The latter predicts storage demand. A 300 GB drive cannot actually hold that much without a change of equipment.]
    ]

    #block(breakable: false)[
      #solution([7.15])[At 0, 6, 12, 18 and 24 seconds the positions alternate between $(7,5)$ and $(1,5)$, starting and ending at $(7,5)$. Brightness is $B_0 2^(-n/4)$. Clockwise motion at the same speed would give the same sampled positions. The images miss the top and bottom of the track.]
    ]

    #block(breakable: false)[
      #solution([7.16])[For $0<B<=B_0$, the inverse gives $t=24 log_2 (B_0/B)$. At $B=B_0/4$ this gives 48 seconds or four turns. The light is back at $(7,5)$. Its average velocity is the zero vector, although it has travelled $24pi$ metres.]
    ]
  ]
]
