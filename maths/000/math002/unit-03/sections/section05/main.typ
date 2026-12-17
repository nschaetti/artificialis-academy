#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2, h3

#let ink = rgb("#18654e")
#let rust = rgb("#be562c")
#let pale = rgb("#e3f3eb")
#let seg(a,b,hidden:false,c:ink) = place(top+left,line(start:a,end:b,stroke:if hidden { (paint:c,thickness:0.85pt,dash:"dashed") } else {1.15pt+c}))
#let tag(x,y,t) = place(top+left,dx:x,dy:y,text(size:10pt,t))

#let edge(x,y,u,v,col:ink,dash:false) = seg((x*1mm,y*1mm),(u*1mm,v*1mm),c:col,hidden:dash)
#let mark(x,y,t) = tag(x*1mm,y*1mm,t)

// Mathematical coordinates on a circle of radius 26 mm.
#let frame(draw) = align(center,block(breakable:false,width:94mm,height:68mm,{
  let X(x)=47+26*x
  let Y(y)=34 - 26*y
  let lineat(x,y,u,v,col:ink,dash:false)=edge(X(x),Y(y),X(u),Y(v),col:col,dash:dash)
  let lab(x,y,t)=mark(X(x),Y(y),t)
  let dot(x,y)=place(top+left,dx:X(x)*1mm - 1mm,dy:Y(y)*1mm - 1mm,circle(radius:1mm,fill:rust))
  place(top+left,dx:21mm,dy:8mm,circle(radius:26mm,stroke:0.95pt+ink))
  lineat(-1.32,0,1.32,0,col:rgb("#78928a"))
  lineat(0,-1.16,0,1.16,col:rgb("#78928a"))
  lab(1.35,0.05,[$x$])
  lab(0.06,1.22,[$y$])
  draw(lineat,lab,dot)
}))
#import "../section04/graphs.typ" as curves

#with-margin-notes(enabled:true)[
  #h1(new-page:false)[Trigonometric Identities]

  A technician has two ways to predict the northward position of the harbour light's spot. With time $t$ in seconds, the two predictions in metres are
  $ N(t)=30 sin(pi t/6), quad M(t)=30 cos(pi/6 (t-3)). $
  At 0, 3 and 6 seconds the readings agree. Does that settle the question? What could you say to someone who wants a guarantee for every instant between the readings?

  #h2[Understanding trigonometric identities]

  #definition("Identity")[
    An *identity* is an equality that holds for every allowed value of its variables. We specify the domain on which both expressions are defined. Solving an equation means finding which allowed values make the equality true.
  ]

  For instance, $sin x=0$ holds at $x=k pi$ for integers $k$. In contrast, $sin(x+2 pi)=sin x$ holds for every real $x$. One extra revolution always restores the same vertical coordinate.

  #block(breakable: false)[
    #example("5.1", title: "Three matches and a disagreement", solution: [
      The phases of $Q$ at the three times are $0$, $5 pi/2$ and $5 pi$. The readings are 0, 30 and 0 metres, as for $N$. At 2 seconds, however, $N(2)=15 sqrt(3)$ while $Q(2)=-15 sqrt(3)$. One counterexample settles the matter.
    ])[A third instrument predicts $Q(t)=30 sin(5 pi t/6)$. Check its readings against $N$ at 0, 3 and 6 seconds. Test one more time of your choice.]
  ]

  #curves.plot(0,6,-36,36,((0,[0]),(1,[1]),(2,[2]),(3,[3]),(4,[4]),(5,[5]),(6,[6])),(-30,0,30),((0,6,t=>30*curves.sn(curves.halfturn*t/6),ink),(0,6,t=>30*curves.sn(5*curves.halfturn*t/6),rust)),dots:((0,0),(3,30),(6,0)),axis:[$t$])

  The green graph is $N$ and the orange graph is $Q$. Even exact agreement at the three marked points leaves room for very different behaviour between them.

  #block(breakable: false)[
    #activity([5.1])[At $x=0$, $pi/2$ and $pi$, the equation $sin(2x)=sin x cos x$ is true. Test $x=pi/4$. What does this establish? What could you conclude if a fourth test had also succeeded?]
  ]

  #h3[What makes a proof?]

  A calculation at a chosen angle is useful for finding mistakes. A proof must account for an arbitrary angle in the stated domain. Sometimes a geometric observation from an earlier section already does this.

  #block(breakable: false)[
    #example("5.2", title: "Settling the technician's question", solution: [
      Let $u=pi t/6$. The phase of $M$ is $u-pi/2$. A clockwise quarter-turn takes a point $(a,b)$ to $(b,-a)$. Its new horizontal coordinate equals its old vertical coordinate. Thus $cos(u-pi/2)=sin u$, and multiplying both sides by 30 gives the required equality for every $t$.
    ])[Prove that $M(t)=N(t)$ for every real $t$.]
  ]

  #block(breakable: false)[
    #activity([5.2])[A student writes $tan x cos x=sin x$ for all real $x$. Give a proof where the equality makes sense and identify every excluded input. Is the right side also undefined there?]
  ]

  #panel([A useful distinction])[
    If two expressions agree everywhere on their common domain, one of them may still be defined at more inputs. When simplifying a formula, write down its original restrictions before cancelling anything.
  ]

  #pagebreak(weak:true)
  #h2[Fundamental Pythagorean identities]

  Take a point $P$ on the unit circle at angle $x$. The coordinates are $(cos x,sin x)$. The diagram deliberately places P to the left of the vertical axis. The horizontal coordinate is negative, but the horizontal length is positive.

  #frame((l,t,p)=>{
    l(0,0,-0.8,0.6)
    l(-0.8,0,-0.8,0.6,col:rust)
    l(-0.8,0.09,-0.71,0.09)
    l(-0.71,0.09,-0.71,0)
    p(-0.8,0.6)
    t(-1.02,0.81,[P])
    t(-0.62,-0.08,[$abs(cos x)$])
    t(-1.46,0.36,[$sin x$])
    t(-0.38,0.46,[1])
    t(0.06,-0.06,[O])
  })

  #definition("The sine–cosine identity")[
    Substitute the coordinates of P into the circle equation to obtain
    $ sin^2 x+cos^2 x=1. $
    Here $sin^2 x$ means $(sin x)^2$. The equation holds even on the axes, where the triangle collapses to a segment.
  ]

  #block(breakable: false)[
    #example("5.3", title: "Recovering a missing sign", solution: [
      We have $cos^2 x=1-25/169=144/169$. The square determines the magnitude. Quadrant II supplies the minus sign, so $cos x=-12/13$ and $tan x=-5/12$.
    ])[Suppose $sin x=5/13$ and $pi/2<x<pi$. Find $cos x$ and $tan x$.]
  ]

  #block(breakable: false)[
    #activity([5.3])[Given $cos x=-7/25$, find every possible value of $sin x$. Which is correct if the tangent is positive? Explain why $sqrt(sin^2 x)$ alone cannot settle the sign.]
  ]

  #pagebreak(weak:true)
  #h3[Dividing by a squared coordinate]

  Divide the circle identity by $cos^2 x$ at points where $cos x!=0$. Watch what happens to each term,
  $ (sin^2 x)/(cos^2 x)+(cos^2 x)/(cos^2 x)=1/(cos^2 x)
    quad => quad tan^2 x+1=sec^2 x. $
  Dividing instead by $sin^2 x$, where $sin x!=0$, gives
  $ 1+cot^2 x=csc^2 x. $
  These two restrictions differ. At $x=0$ only the first division is possible. At $x=pi/2$ only the second is possible.

  #block(breakable: false)[
    #example("5.4", title: "From slope to coordinates", solution: [
      The first identity gives $sec^2 x=1+9/16=25/16$. Secant is negative in quadrant III, so $sec x=-5/4$. Taking the reciprocal gives $cos x=-4/5$. Multiplying by tangent gives $sin x=(3/4)(-4/5)=-3/5$.
    ])[A ray in quadrant III has $tan x=3/4$. Find secant, cosine and sine without finding $x$.]
  ]

  #block(breakable: false)[
    #activity([5.4])[A point in quadrant IV has $cot x=-5/12$. Find $csc x$, $sin x$ and $cos x$. Check that the two coordinates lie on the unit circle.]
  ]

  #pagebreak(weak:true)
  #h2[Symmetry and complementary-angle identities]

  Start with an angle $x$ and label its point $(a,b)$. Reflection in the horizontal axis produces the point for $-x$. A half-turn gives the point for $x+pi$. A full turn restores the original point. Read each row of the table as an operation on the same pair of coordinates.

  #align(center,table(columns:3,inset:5pt,stroke:0.45pt+ink,
    table.header([*Operation*],[*Angle*],[*Point*]),
    [Horizontal-axis reflection],[$-x$],[$(a,-b)$],
    [Vertical-axis reflection],[$pi-x$],[$(-a,b)$],
    [Half-turn],[$x+pi$],[$(-a,-b)$],
    [Whole turns],[$x+2k pi$],[$(a,b)$]))

  Here $k$ is any integer. Since $a=cos x$ and $b=sin x$, the first row gives $cos(-x)=cos x$ and $sin(-x)=-sin x$. Taking the quotient gives $tan(-x)=-tan x$ when defined. The half-turn changes both signs, so $tan(x+k pi)=tan x$ whenever $cos x!=0$.

  #block(breakable: false)[
    #example("5.5", title: "Simplifying a reflected reading", solution: [
      Reflection in the vertical axis preserves height, so the first sum is $sin x-sin x=0$. The second sum is $-cos x+cos x=0$. Together these say that the two terminal points are opposite ends of a diameter.
    ])[Simplify $sin(pi-x)+sin(-x)$ and $cos(pi-x)+cos(-x)$.]
  ]

  #block(breakable: false)[
    #activity([5.5])[Simplify $cos(4 pi-x)$, $sin(x-3 pi)$ and $tan(pi-x)$. Which simplification needs a restriction?]
  ]

  #pagebreak(weak:true)
  #h3[Exchanging the coordinates]

  In a right triangle the two acute angles exchange the opposite and adjacent legs. To extend that observation beyond acute angles, reflect the circle in the line $y=x$. This reflection swaps the coordinates. Its axis has angle $pi/4$, so a ray at angle $x$ is sent to angle $2(pi/4)-x=pi/2-x$.

  #frame((l,t,p)=>{
    l(-0.87,-0.87,0.87,0.87,dash:true)
    l(0,0,0.96,0.28)
    l(0,0,0.28,0.96)
    l(0.96,0.28,0.28,0.96,col:rust,dash:true)
    p(0.96,0.28)
    p(0.28,0.96)
    t(1.02,0.4,[$(a,b)$])
    t(0.27,1.17,[$(b,a)$])
    t(-1.29,-0.74,[$y=x$])
  })

  Comparing the new horizontal and vertical coordinates gives, for all real $x$,
  $ cos(pi/2-x)=sin x, quad sin(pi/2-x)=cos x. $

  #block(breakable: false)[
    #example("5.6", title: "When the complement is negative", solution: [
      Since $pi/2-2 pi/3=-pi/6$, the new vertical coordinate is the original horizontal one. Hence $sin(-pi/6)=cos(2 pi/3)=-1/2$.
    ])[Use the reflection to find $sin(-pi/6)$ by starting at $x=2 pi/3$.]
  ]

  #block(breakable: false)[
    #activity([5.6])[Prove $tan(pi/2-x)=cot x$ using coordinates. Give the domain. Does the equality make sense when $x=pi/2$?]
  ]

  #pagebreak(weak:true)
  #h2[Angle addition and subtraction formulas]

  Suppose the beam has already turned through $b$ and now turns through a further angle $a$. The total rotation is $a+b$. Can we simply add the two sines? Try $a=b=pi/2$. The proposed sum is 2, yet the final height on the unit circle is zero. We need a way to combine the coordinates that respects rotation.

  #h3[One chord in two positions]

  Put $P=(cos a,sin a)$ and $Q=(cos b,sin b)$. Join them by a chord. Rotate the entire picture through $-b$ about O. Now Q is at $E=(1,0)$ and P is at $R=(cos(a-b),sin(a-b))$. The two orange segments must have equal lengths.

  #align(center,block(breakable:false,width:120mm,height:57mm,{
    for (x,a,b) in ((29,120deg,30deg),(89,90deg,0deg)) {
      let X(u)=x+21*calc.cos(u)
      let Y(u)=27 - 21*calc.sin(u)
      place(top+left,dx:(x - 21)*1mm,dy:6mm,circle(radius:21mm,stroke:0.85pt+ink))
      edge(x - 24,27,x+24,27,dash:true,col:rgb("#91ac9f"))
      for u in (a,b) {edge(x,27,X(u),Y(u))}
      edge(X(a),Y(a),X(b),Y(b),col:rust)
      mark(x - 2,29,[O])
    }
    mark(14,4,[P])
    mark(49,12,[Q])
    mark(88,0,[R])
    mark(111,28,[E])
    mark(18,50,[Before rotation])
    mark(76,50,[$-b$ rotation])
  }))

  The diagram shows one convenient choice of angles. The length argument uses only the fact that rotation preserves distance, so it works for any real $a$ and $b$. Square the distances to avoid square roots. Expanding and grouping the squares belonging to each point gives
  $ P Q^2 &=(cos a-cos b)^2+(sin a-sin b)^2 \
    &=2-2(cos a cos b+sin a sin b), \
    R E^2 &=(cos(a-b)-1)^2+sin^2(a-b) \
    &=2-2 cos(a-b). $
  Each pair of squared coordinates contributed 1. Equate the last expressions for the two squared distances, subtract 2 and divide by $-2$.

  #definition("Cosine of a difference")[
    $ cos(a-b)=cos a cos b+sin a sin b. $
  ]

  #block(breakable: false)[
    #example("5.7", title: "Building a new exact value", solution: [
      Substitute the known values to get
      $ cos 15 degree=sqrt(2)/2 dot sqrt(3)/2+sqrt(2)/2 dot 1/2
      =(sqrt(6)+sqrt(2))/4. $
      This is close to 1, as expected for a small angle.
    ])[Find $cos 15 degree$ from $45 degree-30 degree$.]
  ]

  #block(breakable: false)[
    #activity([5.7])[Find $cos(60 degree-30 degree)$ from the new formula. Explain why setting $a=b$ in that formula recovers a familiar identity.]
  ]

  #h3[Changing the direction of a turn]

  To add $b$, subtract $-b$. Cosine is even and sine is odd, so
  $ cos(a+b)&=cos a cos(-b)+sin a sin(-b) \
    &=cos a cos b-sin a sin b. $
  To obtain sine, use the complementary-angle identity before expanding,
  $ sin(a+b)&=cos((pi/2-a)-b) \
    &=cos(pi/2-a) cos b+sin(pi/2-a) sin b \
    &=sin a cos b+cos a sin b. $
  Replacing $b$ by $-b$ now gives the sine of a difference. Notice which formula keeps the sign between the angles and which reverses it.

  #panel([Combining two rotations])[
    $ cos(a+b)&=cos a cos b-sin a sin b, \
      cos(a-b)&=cos a cos b+sin a sin b, \
      sin(a+b)&=sin a cos b+cos a sin b, \
      sin(a-b)&=sin a cos b-cos a sin b. $
    All four equalities hold for every pair of real angles.
  ]

  #block(breakable: false)[
    #example("5.8", title: "Rotating a known point", solution: [
      Let $a$ be the original angle. Use $cos a=3/5$ and $sin a=4/5$ without calculating $a$. The new horizontal coordinate is $(3 sqrt(3)-4)/10$ and the new vertical coordinate is $(4 sqrt(3)+3)/10$. Both are positive, but the point is now close to the top of the circle.
    ])[A point on the unit circle has coordinates $(3/5,4/5)$. Rotate it anticlockwise through $pi/6$. Find its new coordinates.]
  ]

  #block(breakable: false)[
    #activity([5.8])[Find $sin 75 degree$ and $sin 15 degree$ using $45 degree$ and $30 degree$. Use a complementary angle to check one answer against Example 5.7.]
  ]

  The same calculation describes a rotation of any point $(u,v)$ about O. Write the point as $(r cos a,r sin a)$ for $r>0$, then multiply each addition formula by $r$. The image after an anticlockwise rotation through $b$ is
  $ (u cos b-v sin b, u sin b+v cos b). $
  The origin stays fixed, which the formula also gives when $u=v=0$.

  #panel([Check against Unit 2])[
    A quarter-turn has $cos b=0$ and $sin b=1$. Substitution gives $(-v,u)$, exactly the coordinate rule for a positive quarter-turn. Applying the rule twice gives $(-u,-v)$, a half-turn.
  ]

  #pagebreak(weak:true)
  #h3[Adding and subtracting tangents]

  Tangent is a quotient. Write the sine and cosine of a sum in full and divide the numerator and denominator by $cos a cos b$,
  $ tan(a+b)&=(sin a cos b+cos a sin b)/(cos a cos b-sin a sin b) \
    &=(tan a+tan b)/(1-tan a tan b). $
  Reverse the second rotation to obtain
  $ tan(a-b)=(tan a-tan b)/(1+tan a tan b). $

  #panel([Check before dividing])[
    Both $tan a$ and $tan b$ must exist. For the sum, $1-tan a tan b$ must be non-zero. For the difference, $1+tan a tan b$ must be non-zero. These last conditions ensure the final ray is not vertical.
  ]

  #block(breakable: false)[
    #example("5.9", title: "A steep slope", solution: [
      Use $75 degree=45 degree+30 degree$. Then
      $ tan 75 degree=(1+1/sqrt(3))/(1-1/sqrt(3))
      =(sqrt(3)+1)/(sqrt(3)-1)=2+sqrt(3). $
      The final equality follows by multiplying top and bottom by $sqrt(3)+1$. The ray is only $15 degree$ from vertical, so a small horizontal run accompanies a relatively large rise.
    ])[Evaluate $tan 75 degree$. Why is the answer so much larger than $tan 45 degree$?]
  ]

  #block(breakable: false)[
    #activity([5.9])[Examine the formula for $tan(a+b)$ first with $a=b=45 degree$, then with $a=90 degree$ and $b=45 degree$. Explain the different reasons why the fraction fails. Can you still find the tangent of the sum in either case?]
  ]

  #pagebreak(weak:true)
  #h2[Double-angle and half-angle formulas]

  The harbour motor is replaced by one that turns twice as fast. When the old beam would have reached angle $x$, the new one reaches $2x$. Can we predict the new coordinates from the old ones?

  Set $a=b=x$ in the addition formulas. The two terms in the sine formula coincide, while the two products in the cosine formula become squares,
  $ sin(2x)=2 sin x cos x, quad cos(2x)=cos^2 x-sin^2 x. $
  If you know only one coordinate, eliminate the other square using the circle equation,
  $ cos(2x)&=2 cos^2 x-1 \
    &=1-2 sin^2 x. $

  #block(breakable: false)[
    #example("5.10", title: "Doubling a rotation", solution: [
      The horizontal coordinate becomes $(3/5)^2-(4/5)^2=-7/25$. The vertical coordinate becomes $2(4/5)(3/5)=24/25$. The new point lies in quadrant II. Check that $49/625+576/625=1$.
    ])[At a particular instant the original point is $(3/5,4/5)$. Find the point for the faster motor if both started on the positive horizontal axis.]
  ]

  #frame((l,t,p)=>{
    for (x,y) in ((3/5,4/5),(-7/25,24/25)) {
      l(0,0,x,y)
      l(x,0,x,y,col:rust,dash:true)
      p(x,y)
    }
    t(0.67,0.95,[$P(x)$])
    t(-0.81,1.17,[$P(2x)$])
    t(0.26,0.21,[$x$])
    t(-0.18,-0.05,[O])
  })

  #block(breakable: false)[
    #activity([5.10])[Suppose $sin x=3/5$ and $x$ is in quadrant II. Find $sin(2x)$ and $cos(2x)$. Which of these can you still determine if the quadrant information is removed?]
  ]

  #pagebreak(weak:true)
  #h3[Doubling a slope]

  Taking equal angles in the tangent addition formula gives
  $ tan(2x)=(2 tan x)/(1-tan^2 x). $
  This expression requires $cos x!=0$ and $tan x!=plus.minus 1$. If the first condition fails, go back to sine and cosine to decide whether the final slope exists.

  #block(breakable: false)[
    #example("5.11", title: "Doubling without recovering the angle", solution: [
      Insert $tan x=1/3$. The result is $(2/3)/(1-1/9)=(2/3)/(8/9)=3/4$. Doubling the angle does not simply double the slope.
    ])[A line has slope $1/3$. Find the slope of a ray making twice its angle with the positive horizontal axis.]
  ]

  #block(breakable: false)[
    #activity([5.11])[A ray makes angle $x=pi/2$. Explain why the tangent double-angle fraction is unusable and evaluate $tan(2x)$ directly. Compare with $x=pi/4$.]
  ]

  #pagebreak(weak:true)
  #h3[Halving an angle]

  Read the double-angle cosine formulas backwards. Replace $x$ by $u/2$ and solve for each square,
  $ sin^2(u/2)=(1-cos u)/2, quad cos^2(u/2)=(1+cos u)/2. $
  Taking a square root gives the magnitude. Select the sign by locating $u/2$ on the circle. Reducing $u$ by a full turn before halving it changes the half-angle by $pi$, which can reverse both signs.

  #block(breakable: false)[
    #example("5.12", title: "An exact value between familiar angles", solution: [
      Use $u=pi/4$ and $cos u=sqrt(2)/2$. The half-angle is in quadrant I, so both roots are positive,
      $ sin(pi/8)=sqrt(2-sqrt(2))/2, quad cos(pi/8)=sqrt(2+sqrt(2))/2. $
      Squaring and adding gives $(2-sqrt(2)+2+sqrt(2))/4=1$.
    ])[Find $sin(pi/8)$ and $cos(pi/8)$.]
  ]

  #frame((l,t,p)=>{
    let a=calc.sqrt(3)/2
    l(-a,0.5,a,-0.5,col:rust)
    l(0,0,0.5,-a,dash:true)
    p(-a,0.5)
    p(a,-0.5)
    p(0.5,-a)
    t(-1.4,0.79,[$5 pi/6$])
    t(0.93,-0.54,[$-pi/6$])
    t(0.57,-0.93,[P])
    t(0.03,0.22,[O])
  })

  Two different turns end at P on the dashed ray. Halving the turns gives the opposite ends of the orange diameter. Use the labelled angles to check the signs in the next activity.

  #block(breakable: false)[
    #activity([5.12])[Use $u=5 pi/3$ to find the sine and cosine of $u/2$. Repeat with $u=-pi/3$. Why do the same squared values lead to different answers?]
  ]

  #pagebreak(weak:true)
  #h2[Manipulating trigonometric expressions]

  How do you choose an identity when several are available? Look at the expression you want to obtain. A target involving only sine suggests removing squared cosines. A fraction involving several reciprocal functions often becomes simpler if every term is written in sine and cosine.

  #h3[Rewrite, factor and cancel]

  Start by listing the original denominators. Convert the less familiar functions and look for common factors. Only a factor multiplying the whole numerator and denominator can be cancelled.

  #block(breakable: false)[
    #example("5.13", title: "When a simpler expression has a larger domain", solution: [
      Secant and tangent require $cos x!=0$. The denominator must also be non-zero, so $sin x!=0$. On this domain,
      $ (sec x-cos x)/(tan x)
        =((1-cos^2 x)/(cos x))/((sin x)/(cos x))
        =(sin^2 x)/(sin x)=sin x. $
      The answer is $sin x$ with $x!=k pi/2$ for every integer $k$. Substituting $x=0$ in the original would give $0/0$.
    ])[Simplify $(sec x-cos x)/(tan x)$ and state the exact domain of the original quotient.]
  ]

  #block(breakable: false)[
    #activity([5.13])[Simplify $(csc x-sin x)/(cot x)$, keeping all restrictions. Give an input where the simplified expression has a value but the original does not.]
  ]

  #h3[Choosing a useful algebraic form]

  The difference of two squares connects algebra with the unit circle,
  $ (1-cos x)(1+cos x)=1-cos^2 x=sin^2 x. $
  If you see one factor in a denominator, multiplying by its partner may help. It can also introduce a division by zero at a previously valid angle. Check before using that step.

  #block(breakable: false)[
    #example("5.14", title: "A proof that keeps every valid input", solution: [
      The only original restriction is $cos x!=1$. Factor the numerator as $(1-cos x)(1+cos x)$ and cancel $1-cos x$. At $pi$ the original fraction is $0/2=0$, matching $1+cos pi=0$. Dividing by $1+cos x$ during the proof would have lost this valid case.
    ])[Prove $(sin^2 x)/(1-cos x)=1+cos x$ wherever the left side is defined. Is the equality valid at $x=pi$?]
  ]

  #block(breakable: false)[
    #activity([5.14])[Prove $(1-sin x)/(cos x)=(cos x)/(1+sin x)$ on the common domain. Explain why multiplying the left side by $(1+sin x)/(1+sin x)$ is legitimate there.]
  ]

  #h3[Working towards a target]

  In a proof you may use the proposed result to guide your search. When writing the proof, start from a known fact or one side and justify each step. Squaring an equation and obtaining a true statement can lose information about signs.

  #block(breakable: false)[
    #example("5.15", title: "Combining two measurements", solution: [
      Expand the left side. The two terms $cos x sin a$ and $-cos x sin a$ cancel. The remaining terms are $sin x cos a+sin x cos a=2 sin x cos a$. The addition formulas require no exclusions.
    ])[Prove $sin(x+a)+sin(x-a)=2 sin x cos a$ for all real $x$ and $a$.]
  ]

  #block(breakable: false)[
    #activity([5.15])[Prove $cos(x-a)-cos(x+a)=2 sin x sin a$. What happens when $a=0$? Why would dividing both sides by $sin a$ be a poor first step?]
  ]

  #pagebreak(weak:true)
  #h2(numbered:false)[Summary of Section 5]

  An identity must hold throughout its stated domain. Numerical tests can reveal a counterexample. A proof explains why every allowed input works.

  #panel([A short list from which to rebuild the formulas])[
    $ sin^2 x+cos^2 x&=1, \
      cos(-x)&=cos x, quad sin(-x)=-sin x, \
      sin(pi/2-x)&=cos x, \
      cos(a-b)&=cos a cos b+sin a sin b, \
      sin(a+b)&=sin a cos b+cos a sin b. $
  ]

  Change $b$ to $-b$ to obtain the other addition and subtraction formulas. Take the quotient of sine and cosine to obtain tangent, checking all denominators. Set the two angles equal to obtain
  $ sin(2x)&=2 sin x cos x, \
    cos(2x)&=cos^2 x-sin^2 x=2 cos^2 x-1=1-2 sin^2 x. $
  Rearrange the last line for the squared half-angle values. Pick the sign of a square root from the quadrant of the half-angle. When cancelling factors, retain the restrictions of the original expression.

  #h2(numbered:false)[Exercises for Section 5]

  Give exact values. In proofs, state the domain and justify cancellations.

  #block(breakable: false)[
    #prompt([5.1])[A student tests $sqrt(1-sin^2 x)=cos x$ at three acute angles. Give a counterexample, then write an identity valid for every real angle.]
  ]

  #block(breakable: false)[
    #prompt([5.2])[Suppose $sec x=-13/5$ and $tan x>0$. Find $sin x$, $cos x$ and $tan x$. Explain which sign choice your inequalities force.]
  ]

  #block(breakable: false)[
    #prompt([5.3])[Simplify $sin(2 pi-x)+cos(pi/2-x)$ and $tan(x+pi) cos(-x)$. Which answer needs a domain restriction?]
  ]

  #block(breakable: false)[
    #prompt([5.4])[Compute $cos 105 degree$ and $tan 15 degree$ exactly. Predict the signs from the circle first.]
  ]

  #pagebreak(weak:true)
  #block(breakable: false)[
    #prompt([5.5])[Let $P(a)=(4/5,3/5)$ and $P(b)=(-5/13,12/13)$. Find the coordinates of $P(a+b)$ and verify that they satisfy the circle equation.]
  ]

  #block(breakable: false)[
    #prompt([5.6])[Given $tan x=-2$, find $sin(2x)$, $cos(2x)$ and $tan(2x)$ without deciding which quadrant contains the original ray.]
  ]

  #block(breakable: false)[
    #prompt([5.7])[Use a half-angle formula to find $cos(5 pi/12)$ exactly. Check your result by writing $5 pi/12=pi/4+pi/6$.]
  ]

  #block(breakable: false)[
    #prompt([5.8])[Prove $1/(1-sin x)+1/(1+sin x)=2 sec^2 x$. Describe the excluded inputs in two equivalent ways.]
  ]

  #h3(numbered:false)[Averaging two harbour readings]

  Two synchronised sensors report the vertical coordinates of spots on a circular wall of radius 30 m. Their phases are $x+a$ and $x-a$ where $x=pi t/6$ and $t$ is time in seconds. A recorder displays the arithmetic mean.

  #block(breakable: false)[
    #prompt([5.9])[Derive a formula for the displayed reading. Find its amplitude and fundamental period when $a=pi/3$. Compare with a single spot at phase $x$.]
  ]

  #block(breakable: false)[
    #prompt([5.10])[The recorder now reads zero at every instant. Find every possible value of $a$. Explain geometrically why neither spot needs to be stationary. Would a single zero at $t=0$ establish the same conclusion?]
  ]

]
