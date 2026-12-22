#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3
#import "figures.typ": yard, sheet, route

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Mathematical Optimisation]
  #h2[Understanding optimisation problems]

  A school has 60 metres of fencing for a rectangular garden beside a long straight wall. The wall forms one side. The other three sides need fencing. What dimensions give the largest planting area?

  #yard

  #definition("The parts of an optimisation problem")[
    A *decision variable* records a choice we can make. An *objective function* measures what we want to maximise or minimise. The *constraints* restrict the choices. Together they specify the *feasible set*, consisting of all allowed choices.
  ]

  #example("4.1",title:"Two gardens using the same fence",solution:[
    Let $x$ be the depth and $y$ the length along the wall, in metres. The fence used is $2x+y$ metres. At $x=10$ the remaining length is 40, so the area is 400 m². At $x=15$ the remaining length is 30 and the area is 450 m². The second design gains 50 m².
  ])[Use all the fencing. Compare gardens of depths 10 m and 15 m.]

  #activity([4.1])[Find a third design using all 60 m with the same area as the first garden. Does the comparison of these three designs prove that 450 m² is the largest possible area?]

  #pagebreak(weak:true)
  #h3[What does “best” mean?]

  The fencing constraint is initially $2x+y<=60$, with $x>0$ and $y>0$. If some fence remains unused, we can increase $y$ while holding $x$ fixed, provided the wall is long enough. This increases the area. Under these assumptions every optimal design uses all 60 m.

  A *global solution* is at least as good as every feasible alternative. A *local solution* need only be at least as good as the nearby alternatives. In each case the comparison is restricted to feasible choices. The *optimal value* is the objective evaluated at the solution.

  #example("4.2",title:"Competing local maxima",solution:[
    Suppose $P$ is a performance score to maximise. Its derivative $3(x^2-1)$ changes from positive to negative at $-1$ and from negative to positive at 1. The local maximum at $-1$ gives a score of 2. The endpoint scores are $P(-2)=-2$ and $P(3)=18$. Together with $P(1)=-2$, these values show that the global solution is $x=3$, with optimal value 18.
  ])[For $P(x)=x^3-3x$ on $[-2,3]$, is the interior local maximum the best feasible choice?]

  #activity([4.2])[Keep the same score but restrict the choices to $[-2,2]$. Give every global solution and the optimal value. Explain why a single optimal value need not specify a unique choice.]

  #panel([A modelling decision])[
    The garden argument used a straight wall, freely adjustable side lengths and no allowance for a gate, posts or paths. If the school wants the largest usable planting area, any space lost to paths must be reflected in the objective.
  ]

  #pagebreak(weak:true)
  #h2[Constructing objective functions]

  The garden has two dimensions, but after using all the fence we have only one independent choice. Choosing the depth determines the length.
  $ y=60-2x, quad A(x)=x(60-2x). $
  The two lengths have to be positive, so $x>0$ and $60-2x>0$. We obtain the feasible interval $0<x<30$. The polynomial makes sense outside this interval, but a negative length does not describe a garden.

  #example("4.3",title:"From a stationary point to a design",solution:[
    The derivative $A'(x)=60-4x$ is positive for $0<x<15$ and negative for $15<x<30$. The area therefore increases up to 15 and decreases afterwards. This proves a unique global maximum on the whole feasible interval.

    Recover $y=60-2(15)=30$. The garden should extend 15 m from the wall and 30 m along it. The area is $15 dot 30=450$ m². The three fenced lengths total $15+30+15=60$ m.
  ])[Find the optimal garden and check that it meets the original constraints.]

  #activity([4.3])[Choose $y$ as the independent variable instead. Give its feasible interval, form the area function and verify that this choice leads to the same dimensions.]

  #h3[Reading the derivative in context]

  Increasing the depth by a metre requires two extra metres of side fencing. The length along the wall must therefore fall by two metres. In the product rule $A'=y+x y'=y-2x$, the first term measures the gain from extra depth and the second measures the loss from reduced length. At the optimum these effects balance.

  #pagebreak(weak:true)
  #h3[When a constraint becomes active]

  A survey shows that only 24 metres of the wall can be used. There is still room to increase the depth. If some fencing remains, increase the depth while keeping the length fixed. This increases the area, so the best design again uses all the fence.

  #example("4.4",title:"A shorter wall",solution:[
    The new restriction is $y<=24$. Substitution gives
    $ 60-2x<=24 quad ==> quad x>=18. $
    The feasible interval for designs using all the fence is $[18,30)$. The old stationary point 15 lies outside. Since $60-4x<0$ throughout this interval, the maximum occurs at its included left endpoint.

    The new dimensions are 18 m by 24 m and the area is 432 m². The loss relative to the unrestricted wall is 18 m². The derivative at the optimum is $-12$, consistent with an endpoint maximum.
  ])[How does the 24 m limit affect the best design?]

  #activity([4.4])[Suppose the available wall length is 36 m. Find the new feasible interval for designs using all 60 m. Is the wall restriction active at the optimum? How much usable wall remains free?]

  #definition("Active inequality constraint")[
    An inequality constraint is *active* at a feasible choice when equality holds there. For the shorter wall, $y<=24$ is active because $y=24$. The optimum can occur at such a boundary even when the objective has non-zero derivative.
  ]

  When the restrictions change, rebuild the feasible set before reusing a previous answer. A design that fits one site may be impossible on another.

  #pagebreak(weak:true)
  #h2[Geometric optimisation]

  So far we have maximised area for a fixed length of fencing. Now reverse the question. If a project specifies an area, what is the least length of material that can enclose it?

  #example("4.5",title:"A frame of minimum length",solution:[
    Let the sides be $x$ and $y$ centimetres. The area condition $x y=600$ gives $y=600/x$. The length of frame is
    $ L(x)=2x+1200/x, quad x>0. $
    Its derivative $2-1200/x^2$ vanishes at $x=sqrt(600)=10sqrt(6)$. It is negative before this input and positive afterwards. The length tends to infinity as either dimension shrinks towards zero.

    The other dimension is $600/sqrt(600)=sqrt(600)$ cm too. The shortest frame is square and its length is $40sqrt(6) approx 97.98$ cm.
  ])[A rectangular photograph has area 600 cm². Find the shortest frame surrounding all four sides, ignoring joins.]

  #activity([4.5])[The photograph must now be at least 30 cm wide. Using the width as $x$, find the optimal dimensions and the extra length of frame required. Explain why the answer changes.]

  #panel([Why the garden was different])[
    For the frame each dimension contributes twice to the perimeter. In the garden only one side parallel to the wall needs fencing. The square solves the first problem, while the ratio of length to depth in the unrestricted garden is two. The distinction comes from the resource equation.
  ]

  #pagebreak(weak:true)
  #h3[Turning a sheet into a box]

  A workshop cuts a square of side $x$ cm from each corner of a 32 cm by 20 cm sheet. The sides fold up to make an open box. Assume negligible thickness and no overlap at the joins.

  #sheet

  #example("4.6",title:"Rejecting a stationary point",solution:[
    The height is $x$ and both base dimensions must be positive. The shorter side requires $x<10$, so
    $ V(x)=x(32-2x)(20-2x), quad 0<x<10. $
    Differentiating the expanded cubic gives
    $ V'(x)=640-208x+12x^2=4(x-4)(3x-40). $
    Only 4 lies in the feasible interval. The derivative changes from positive to negative there and has no other zero in the interval. The optimal dimensions are $24 times 12 times 4$ cm. The maximum volume is 1152 cm³.
  ])[Find the size of corner cut that maximises volume.]

  #activity([4.6])[A cutting tool offers only 3.5 cm and 4.5 cm cuts. Calculate both volumes. The options are equally far from the continuous optimum. Are their losses equal?]

  #pagebreak(weak:true)
  #h3[Minimising surface area for a fixed volume]

  A closed cylindrical container has radius $r$ and height $h$. The two circular ends use $2pi r^2$ square units of material. Unrolling the side gives a rectangle of width $2pi r$ and height $h$.

  #example("4.7",title:"A closed cylinder",solution:[
    In centimetres, the volume constraint $pi r^2 h=250pi$ gives $h=250/r^2$. The total area becomes
    $ S(r)=2pi r^2+500pi/r, quad r>0. $
    Its derivative can be written
    $ S'(r)=4pi r-500pi/r^2=(4pi/r^2)(r^3-125). $
    It is negative for $r<5$ in the domain and positive for $r>5$. The global minimum occurs at radius 5 cm and height 10 cm. The area is $150pi$ cm². Here the height equals the diameter.
  ])[Find the dimensions of a closed cylinder of volume $250pi$ cm³ that use the least material of uniform thickness.]

  #activity([4.7])[Remove the top but keep the volume and the bottom. Find the new area function and its minimum. Compare the optimal height with the radius. Which part of the original calculation changed?]

  #panel([When area is a useful objective])[
    Minimising area also minimises material cost if each square centimetre costs the same and waste is negligible. If the ends use reinforced stock at a different price, multiply each area by its own cost per unit area before adding. A change in the objective can alter the best proportions.
  ]

  #pagebreak(weak:true)
  #h2[Physical and economic optimisation]

  A technician leaves $A$ on a straight shore to reach a platform $C$ by bicycle and boat. The nearest shore point $B$ is 6 km from $A$ and 4 km from $C$. A boat can be launched anywhere along $A B$. Assume speeds of 15 km/h on land and 9 km/h on water, with no transfer delay.

  #route

  #example("4.8",title:"Choosing the launch point",solution:[
    Set $x=P B$. The travel time in hours is
    $ T(x)=(6-x)/15+sqrt(x^2+16)/9, quad 0<=x<=6. $
    Setting $T'(x)=-1/15+x/(9sqrt(x^2+16))$ equal to zero gives $5x=3sqrt(x^2+16)$. Squaring gives $16x^2=144$. Only $x=3$ satisfies the original equation. Since $T''(x)=16/(9(x^2+16)^(3/2))>0$, the slope increases through zero, giving the global minimum.

    Cycle 3 km and travel 5 km by boat. The time is $3/15+5/9=34/45$ hours, or 45 minutes 20 seconds.
  ])[Where should the technician launch the boat to minimise travel time?]

  #activity([4.8])[Calculate both endpoint times. Which route gives the shortest total distance? Explain why that route takes longer than the optimum in Example 4.8.]

  #pagebreak(weak:true)
  #h3[Changing the objective from time to cost]

  An engineer needs to run a cable from $A$ to $C$ in the same diagram. The land section costs 2 units per kilometre and the underwater section costs 5 units per kilometre. The figures are illustrative. We assume straight sections and ignore the cost of the shore connection.

  #example("4.9",title:"A cable route with two prices",solution:[
    Keep the same variable $x=P B$. The cost and its derivative are
    $ C(x)&=2(6-x)+5sqrt(x^2+16), \
      C'(x)&=-2+(5x)/sqrt(x^2+16). $
    The equation $5x=2sqrt(x^2+16)$ gives $21x^2=64$. The positive solution $x=8/sqrt(21) approx 1.75$ lies in $[0,6]$ and satisfies the unsquared equation. Since $C''(x)=80/(x^2+16)^(3/2)>0$, the sign changes from negative to positive there.

    The land length is about 4.25 km. The underwater length is $20/sqrt(21)$ km. Substitution gives a minimum cost of $12+4sqrt(21) approx 30.33$ units.
  ])[Find the least expensive route and compare its entry point with the fastest journey.]

  #activity([4.9])[Suppose both sections cost 5 units per kilometre. Use the derivative to find the cheapest route. Verify it by a geometric argument.]

  #panel([Interpreting the balance])[
    A small increase in $x$ saves land cable at a rate of 2 cost units per kilometre. It adds underwater cost at a rate of $5x/sqrt(x^2+16)$. At the optimum the two rates balance. A larger relative underwater price favours entering the water closer to $B$.
  ]

  #pagebreak(weak:true)
  #h3[Revenue, cost and profit]

  A workshop expects to sell $q$ kits per week at a unit price of $80-0.5q$ francs. Weekly costs are $300+20q$ francs. The workshop can produce at most 100 kits. Assume the 300 francs are payable even if no kits are sold.

  #example("4.10",title:"Two meanings of a successful week",solution:[
    Weekly revenue is price times quantity. Weekly profit subtracts cost.
    $ R(q)&=80q-0.5q^2, \
      P(q)&=R(q)-(300+20q)=60q-0.5q^2-300. $
    On $[0,100]$ the derivative $R'=80-q$ changes from positive to negative at 80. Revenue peaks at 3200 francs. The profit derivative $P'=60-q$ changes from positive to negative at 60. Profit peaks at 1500 francs, with a unit price of 50 francs.

    At 80 kits the profit is only $3200-1900=1300$ francs. Selling the extra 20 kits raises revenue by 200 francs but adds 400 francs in costs.
  ])[Compare the output levels that maximise revenue and profit.]

  #activity([4.10])[Suppose capacity falls to 50 kits. Find the profit-maximising output and profit. Then raise the weekly fixed cost from 300 to 450 francs. How does each answer change?]

  #panel([Whole units])[
    The derivatives above refer to continuous extensions of the formulas. Both optimal quantities happen to be integers. When a function rises to one peak and falls afterwards, compare the feasible integers immediately below and above the peak. Rounding without comparing can be misleading, as the box example suggests.
  ]

  #pagebreak(weak:true)
  #h2[Verification and sensitivity]

  Before reporting an optimum, ask whether the model guarantees one. Continuity on a closed bounded interval ensures that both extremes are attained. An open or unbounded feasible set calls for further analysis. Sometimes there is no best feasible choice.

  #example("4.11",title:"An attractive design that cannot be built",solution:[
    If the depth must be strictly greater than 18 m, the interval is $(18,30)$. The area $A(x)=60x-2x^2$ decreases throughout it. Its limit as $x -> 18^+$ is 432 m². This value is an upper bound but no allowed depth gives it.

    For any proposed depth $x$, the average $(18+x)/2$ is still feasible and gives a larger area. Thus there is no maximum. If depth must instead be at least 18.1 m, the left endpoint is allowed and the maximum is $18.1 dot 23.8=430.78$ m².
  ])[Return to the 60 m fence and a long wall. Compare the requirements $x>18$ and $x>=18.1$ for the depth in metres.]

  #activity([4.11])[For the same garden, suppose the depth must lie in $[12,19]$. Make a complete list of candidates. Determine the largest and smallest areas and give the dimensions for each.]

  #panel([A verification checklist])[
    - Check units, domain and the assumptions behind the model.
    - Include interior critical numbers, corners and feasible endpoints. Inspect limits at missing boundaries.
    - Use sign changes over the whole feasible range or compare every candidate. A local test alone may miss a better design.
    - Recover the original quantities and substitute them into the constraints. State which value is being optimised.
  ]

  #pagebreak(weak:true)
  #h3[How much does a small change matter?]

  Two different questions arise in the school garden. What if the school buys more fence? What if the builder places a post slightly away from the ideal depth? The first changes a model parameter. The second changes the decision while keeping the resource fixed.

  #example("4.12",title:"Extra fence or greater precision?",solution:[
    With $L>0$ metres of fencing and a sufficiently long wall, the area is $A(x)=L x-2x^2$. Completing the square gives
    $ A(x)=L^2/8-2(x-L/4)^2. $
    Hence the best depth is $L/4$, the length is $L/2$ and the best area is $M(L)=L^2/8$. Differentiating with respect to the available length gives $M'(L)=L/4$. At 60 m the predicted gain is 15 m² per extra metre. The exact gain for one extra metre is $(61^2-60^2)/8=15.125$ m².

    Keeping $L=60$ and changing the depth by $h$ metres while using all the fence loses exactly $2h^2$ m². An error of half a metre costs only 0.5 m².
  ])[Estimate the gain from buying another metre of fence. Compare it with the effect of a half-metre depth error at the original optimum.]

  #activity([4.12])[Return to a wall limited to 24 m. Find the optimal dimensions and area with 60 m and then 61 m of fencing. Why is the gain different from Example 4.12?]

  #panel([Limits of the prediction])[
    The formula $M(L)=L^2/8$ assumes that $L/2$ metres of wall are available and there is room for the optimal depth. Check these conditions before using its derivative to value more fencing.
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 4]

  Specify the objective, variables and constraints. Reduce the problem to one variable and find its feasible domain. Compare all candidates, checking endpoints and limits. Verify the chosen design in the original model and test how sensitive it is to changes in the assumptions.

  #h2(numbered:false)[Exercises for Section 4]

  #prompt([4.1])[Use 80 m of fence for three sides of a rectangular garden against a wall at most 32 m long. Maximise the area.]

  #prompt([4.2])[A 90 m fence encloses a rectangle and divides it into two pens with one interior fence parallel to a short side. Maximise total area.]

  #prompt([4.3])[A rectangular sign has area 800 cm² and width at most 25 cm. Find its least possible perimeter and the dimensions that attain it.]

  #prompt([4.4])[Cut equal squares from a square sheet of side 24 cm and fold up an open box. Maximise the volume and check both limiting shapes.]

  #prompt([4.5])[A closed cylinder has volume $128pi$ cm³. The ends cost twice as much per unit area as the side. Find the least-cost dimensions.]

  #prompt([4.6])[In Example 4.8 change the cycling speed to 12 km/h and the boat speed to 6 km/h. Find the optimal launch point and journey time.]

  #prompt([4.7])[For $0<=q<=80$ the price per kit is $95-q$ francs and total cost is $200+20q$ francs. Find every profit-maximising whole-number output.]

  #prompt([4.8])[A design has cost $C(x)=x+16/x$ for $x>0$. Minimise it first on this domain and then under the restriction $x>5$.]

  #prompt([4.9])[For the 60 m garden with a long wall, find all depths giving at least 98% of the maximum area when all the fencing is used.]

  #prompt([4.10])[Let $W$ be the available wall length for the 60 m garden. Derive the maximum area for $0<W<30$ and $W>=30$. Compare the two rates of change at 30 m.]
]
