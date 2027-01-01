#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#h1[Graphs and level sets]

A walking map lies flat on the table. How can you tell whether the path ahead climbs steeply, runs along a hillside or crosses a pass? The numbers printed on the contour lines tell you the heights. Their arrangement tells you how those heights change as you move.

In Section 2 we asked which inputs give a chosen output. Here we turn that question into a way of drawing a function.

#h2[From an input pair to a surface]

Take the function $f(x,y)=x^2+y^2$. At $(1,2)$ its value is 5. Mark the point $(1,2)$ in the input plane, then go vertically up by 5 units. The resulting point $(1,2,5)$ records both the question and its answer.

Repeat this construction for every allowed pair. For a function $f:D -> RR$ with $D subset.eq RR^2$, its *graph* is the set
$ G_f = { (x,y,z) in RR^3 : (x,y) in D, z=f(x,y) }. $
Each point of $D$ has exactly one graph point above it, allowing negative heights below the plane. Outside $D$ there is no graph point. You can test a proposed surface by imagining a vertical line through each input.

#block(breakable:false)[
#example("3.1",title:"Can a sphere be a graph?",solution:[
  Above $(0,0)$ the equation reduces to $z^2=9$. The vertical line meets the sphere at $z=3$ and $z=-3$. A scalar function cannot assign both values to this input.

  Taking just the upper half gives $z=sqrt(9-x^2-y^2)$ on $x^2+y^2<=9$, the dome from Section 2. The lower half is a second graph. They share the rim where $z=0$.
])[Can the entire sphere $x^2+y^2+z^2=9$ be drawn as the graph of one function of $x$ and $y$?]
]

#activity("3.1")[Which of $(1,-2,5)$, $(2,1,4)$ and $(-1,0,1)$ lie on the graph of $f(x,y)=x^2+y^2$? Repeat with the domain restricted to $x>=0$. Explain why checking the formula alone can fail.]

A general map from $RR^n$ to $RR^m$ needs $n+m$ coordinates to record an input together with its output. For example, the wind map of Section 2 has a graph in $RR^4$. Drawing an arrow at each position lets us display that information on a plane.

#h2[Vertical slices]

A surface can be hard to sketch all at once. Imagine walking in a straight line across the input plane and recording a height profile. Holding $y=b$ fixed gives a function of one variable,
$ g_b(x)=f(x,b). $
Its ordinary graph uses coordinates $(x,z)$. To put it back in space, restore the fixed coordinate and plot $(x,b,g_b(x))$. We call this intersection with the vertical plane $y=b$ a *trace*.

#block(breakable:false)[
#example("3.2",title:"Building a bowl from parabolas",solution:[
  Setting $y=0$ gives $z=x^2$. For $y=1$ and $y=-1$ we obtain $z=x^2+1$. Both profiles have the same shape, but they lie in different vertical planes. Their lowest points are $(0,1,1)$ and $(0,-1,1)$.

  For general $b$ the lowest point is $(0,b,b^2)$. These low points themselves trace a parabola in the plane $x=0$. Slicing instead at $x=a$ gives $z=a^2+y^2$, also opening upwards. Together the profiles suggest a bowl, called a *paraboloid*.
])[Sketch the traces of $z=x^2+y^2$ at $y=0,1,-1$. How do they fit together?]
]

Now change just one sign. The surface $z=x^2-y^2$ passes through the origin, and its profile along the $x$-axis still opens upwards. Turning through a right angle reveals a different picture.

#diagram(image("../../figures/profiles.svg",width:92%),[Vertical profiles through the origin of the same saddle surface. The horizontal axis changes between panels.])

#activity("3.2")[For $z=x^2-y^2$, follow the straight paths $y=x$, $y=2x$ and $y=x/2$. Write the height as a function of $x$ in each case. Along which path do you stay at the same height?]

Two profiles alone do not determine a surface. For example, adding $3x y$ to $x^2+y^2$ leaves both coordinate-axis profiles unchanged. Along $y=-x$, however, the new height is $-x^2$. Before trusting a sketch, try a direction between the axes.

#h2[Horizontal slices and level sets]

Instead of choosing a path, choose a height $c$. The horizontal plane $z=c$ cuts the graph wherever $f(x,y)=c$. Looking straight down, we see the *level set*
$ L_c = { (x,y) in D : f(x,y)=c }. $
The horizontal trace consists of triples $(x,y,c)$ in space. The level set consists of pairs $(x,y)$ in the input plane. Keeping this distinction in mind helps when switching between the two views.

#diagram(image("../../figures/bowl.svg",width:100%),[Horizontal cuts of the paraboloid and their projections. Matching colours identify the same height. The surface view is a wireframe cut off at height 4.])

#block(breakable:false)[
#example("3.3",title:"When a level is not a curve",solution:[
  The equation is $x^2+y^2=c$. For $c>0$ the level is a circle of radius $sqrt(c)$. For $c=0$ only the origin works. For $c<0$ there are no solutions because squares are nonnegative. A single rule produces a curve, a point or the empty set.
])[Describe every level set of $f(x,y)=x^2+y^2$, including heights missing from the figure.]
]

#activity("3.3")[Return to $H(x,y)=sqrt(9-x^2-y^2)$. Describe the levels $c=0,2,3,-2$. A student squares both sides and concludes that $2$ and $-2$ give the same circle. Locate the mistake.]

A collection of labelled level curves is a *contour map*. Different levels cannot meet. If a point belonged to both $L_c$ and $L_d$, its unique output would satisfy $c=f(x,y)=d$. Parts of the same level, however, can meet.

#h2[Reading a saddle from its contours]

For $s(x,y)=x^2-y^2$, consider what happens as the height passes through zero. At level 1 we have $x^2=1+y^2$. Thus $x$ is either at least 1 or at most $-1$. The two branches of this hyperbola open to the right and left. At level $-1$ the roles of the axes are reversed.

#diagram(image("../../figures/saddle.svg",width:88%),[Positive and negative levels open in different directions. Both dashed lines belong to the single level zero.])

#block(breakable:false)[
#example("3.4",title:"A crossing on a contour map",solution:[
  Factor $x^2-y^2=(x-y)(x+y)$. The product vanishes on $y=x$ or $y=-x$. Both lines carry the value zero, including at their crossing.

  For every small positive $t$, the points $(t,0)$ and $(0,t)$ have heights $t^2$ and $-t^2$. They can be as close to the origin as we like. The origin is neither a local high point nor a local low point.
])[Explain the crossing in the figure. What does the surrounding terrain tell us about the origin?]
]

#activity("3.4")[A map shows the level 4 of $s$. Find its intersections with the axes. Find all points on the same level with $y=3$. Repeat the axis test for level $-4$.]

The same reasoning extends to three input coordinates. For $T(x,y,z)=x^2+y^2+z^2$, the level $T=9$ is a sphere in input space. That sphere failed the graph test in Example 3.1. It works perfectly well as a level surface of a function of three variables.

#pagebreak(weak:true)
#h2[Contour spacing and change along a route]

Suppose neighbouring contours on a survey map differ by 10 metres in elevation. On one straight route you travel 50 horizontal metres between crossings. On another you travel 200. The average climbs are $10/50=0.20$ and $10/200=0.05$ metres per horizontal metre. The first route climbs four times as steeply on average.

To use this comparison, check the contour labels, the map scale and the direction of travel. A path nearly parallel to a contour may take a long time to reach the next one. A path following a contour exactly stays at constant height.

#block(breakable:false)[
#example("3.5",title:"Why do the circles crowd together?",solution:[
  On the positive $x$-axis the levels occur at $1,sqrt(2),sqrt(3),2$. The three horizontal gaps are approximately $0.414$, $0.318$ and $0.268$. Equal rises of one unit therefore take successively shorter steps.

  More generally, the gap from level $c$ to level $c+1$ on this ray is
  $ sqrt(c+1)-sqrt(c)=1/(sqrt(c+1)+sqrt(c)). $
  The denominator grows with $c$, so the gap shrinks. This explains the pattern without estimating distances on the drawing.
])[Follow the positive $x$-axis across the levels $1,2,3,4$ in the bowl diagram. What happens to the spacing?]
]

#activity("3.5")[A trail crosses the 500 m, 520 m and 530 m contours after horizontal travel distances of 0 m, 100 m and 160 m. On which segment is the average climb steeper? Why would comparing distances alone give the wrong answer?]

The ratio measures change over a finite interval. Even a very detailed map leaves us uncertain about the slope at an individual point. We will return to that question when we study directional derivatives.

#pagebreak(weak:true)
#h2[Reconstructing a possible surface]

The following map has three labelled ellipses. Both axes use the same scale. Before reading on, locate their common centre. Which direction requires more travel to achieve the same change in height?

#diagram(image("../../figures/ellipses.svg",width:82%),[Three measured levels. Each grid interval represents one unit. The dot marks the common centre.])

#block(breakable:false)[
#example("3.6",title:"Recovering the horizontal scale",solution:[
  The centre is $(1,-1)$. At level 1 the horizontal semiaxis is 2 and the vertical semiaxis is 1. Subtract the centre and divide each coordinate by its corresponding semiaxis. The level 1 equation becomes
  $ ((x-1)/2)^2+(y+1)^2=1. $
  Try the left side as a height function $q(x,y)$. At level $c>0$ its semiaxes are $2sqrt(c)$ and $sqrt(c)$. These give 4 and 2 at level 4, then 6 and 3 at level 9, as required. Starting at the centre, a horizontal journey is twice as long as a vertical one for the same rise.
])[Find a quadratic function consistent with all three contours. Check your formula against the two outer curves.]
]

A finite map leaves freedom between contours. For example, replace each height $t$ between 0 and 1 by $t^2$ and leave heights above 1 unchanged. All three labelled contours stay exactly where they were, yet the new surface differs inside the smallest ellipse.

#activity("3.6")[At $(2,-1)$ compare the original and modified heights. For each surface find the point of level $1/4$ directly to the right of the centre. Which additional measurement would distinguish the surfaces?]

#pagebreak(weak:true)
#h2(numbered:false)[Summary]
- A graph records inputs together with their outputs. A vertical slice fixes an input coordinate and displays a profile.
- A level set fixes the output and keeps every input that produces it. Depending on the function, it may be empty, a single point, several curves or an entire region.
- Compare contour spacings using the actual changes in height and the horizontal distances along the chosen route.
- Test a proposed surface against all available labels. Several different surfaces can agree on a finite set of contours.

#h2(numbered:false)[Exercises]
#prompt("3.1")[Decide whether each equation defines a single height $z$ for every point of the plane. For any that fails, describe exactly which inputs give no height, one height or several heights. (a) $z=2x-y$. (b) $z^2=x+y$. (c) $z^3=x-y$.]
#prompt("3.2")[Sketch the profiles of $f(x,y)=4-x^2-2y^2$ at $y=0$, $y=1$ and $x=0$. Use them to suggest the highest point. Prove that it is the unique maximum.]
#prompt("3.3")[For $f(x,y)=x^2+y^2$ restricted to $x>=0$ and $y>=0$, draw the levels 0, 1 and 4. Write the horizontal trace at height 4 as a set of triples.]
#prompt("3.4")[Sketch the levels $-1,0,1$ of $g(x,y)=x y$. Compare the signs in the four quadrants. Explain how the zero level differs from that of $x^2-y^2$.]
#prompt("3.5")[A temperature field is $T(x,y)=20+2x-y$ in degrees Celsius with distances in kilometres. Draw the levels 18, 20 and 22. From the origin, compare the distances to level 22 travelling east and travelling south. Find a direction of constant temperature.]
#prompt("3.6")[A survey map has circular contours of radii 1, 2 and 3 km labelled 100, 400 and 900 m. Compare the two average outward climbs. Suggest a height function of the horizontal coordinates in kilometres. State the output unit.]
#prompt("3.7")[Ellipses centred at $(-2,1)$ have axes parallel to the coordinate axes. At level 2 their horizontal and vertical semiaxes are 3 and 1. At level 8 they are 6 and 2. Find a compatible quadratic model and predict its level 18.]
#prompt("3.8")[Consider $h(x,y)=max(0,x^2+y^2-1)$. Describe the zero level and all positive levels. Sketch the profile at $y=0$. Explain why drawing only the circle of radius 1 for level zero would lose information.]
