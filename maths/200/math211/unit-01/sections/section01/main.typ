#import "../../../../../../template/unit.typ": *
#import "../../../../../../template/headings.typ": h1, h2

#h1[Euclidean space and coordinates]

A field team has buried a vibration sensor. The field notebook says “three metres east and four metres north”. You have a compass and a tape measure. Can you recover the instrument?

The note gives a perfectly good instruction for moving. To find a particular place, you still need to know where the walk starts. This distinction will matter whenever we write a function at a point and then change its input.

#h2[Points and displacements]

Fix an origin $O$ at the gate. Choose perpendicular axes pointing east and north, in that order, with metres on both axes. The point $P=(2,1)$ is two metres east and one metre north of the gate. We call the plane with these coordinates $RR^2$. The superscript counts the number of real coordinates.

Suppose the note refers to a walk from $P$. Write the displacement as $h=(3,4)$. The destination $Q$ has coordinates
$ Q=P+h=(2+3,1+4)=(5,5). $
Conversely, subtract the starting coordinates from the ending coordinates to recover the step, $h=Q-P$. Reversing the walk changes the signs of both components.

#diagram(image("../../figures/walk.svg",width:92%),[The same displacement can start at different points. Each grid interval represents one metre.])

The pairs for $P$ and $h$ look alike. Imagine moving the origin to $P$ while keeping the axes parallel. Now $P$ has coordinates $(0,0)$ and $Q$ has coordinates $(3,4)$. The difference is still $(3,4)$. A change of origin cancels in a difference.

#block(breakable:false)[
#example("1.1",title:"Recovering a missing landmark",solution:[
  The final step was $(-2,3)$, so the missing start is $(5,5)-(-2,3)=(7,2)$. Walking two metres west and three north from $(7,2)$ returns us to the sensor.
])[A second team reached the sensor at $(5,5)$ by walking two metres west and three north from a post. Where is the post?]
]

#activity("1.1")[A drone starts at $A=(-1,2)$ and makes successive moves $(4,-3)$ and $(-2,5)$. Find its final position and net displacement. A colleague uses $A$ as the origin, with the same axis directions and scale. Which of your answers changes?]

#h2[Distance, length and units]

The two legs of the survey walk are perpendicular. Pythagoras’ theorem gives a straight-line distance of $sqrt(3^2+4^2)=5$ metres. The team would walk seven metres if it followed the two legs in succession. A displacement records the difference between endpoints. It cannot recover the route.

We write $norm(h)$ for the *Euclidean norm*, or length, of a displacement. For $h=(h_1,h_2)$ and points $P,Q$,
$ norm(h)=sqrt(h_1^2+h_2^2), quad d(P,Q)=norm(Q-P). $
The norm takes one vector. The distance takes two points. In particular $d(O,Q)=norm(Q-O)$ depends on the chosen origin, whereas the distance from the post to the sensor stays fixed when the origin moves.

#block(breakable:false)[
#example("1.2",title:"Two scales on one map",solution:[
  In metres the step is $(300,400)$, giving $sqrt(300^2+400^2)=500$ metres. In kilometres it is $(0.3,0.4)$, giving $0.5$ kilometres. The numerical value has changed by a factor of a thousand. The physical distance is unchanged.
  
  Squaring the mixed entries and adding them directly would combine square kilometres and square metres as though they were the same unit.
])[A survey file uses kilometres east and metres north. What is the length of the displacement recorded as $(0.3,400)$?]
]

More generally, if one horizontal coordinate unit represents $s_1$ metres and one vertical unit represents $s_2$ metres, the length in metres is
$ sqrt((s_1 h_1)^2 + (s_2 h_2)^2). $
This conversion assumes perpendicular axes. A grid with sloping axes needs further geometric information.

#activity("1.2")[A microscope image has pixels 2 micrometres wide and 3 micrometres high. A cell moves 6 pixels to the right and 3 pixels up. Compute the physical distance. Explain why multiplying the pixel distance by 2 gives a different answer.]

#h2[From the plane to several dimensions]

To locate a sensor underground, add a third coordinate for depth, measured positively downwards. For a displacement $(3,4,12)$ metres, the horizontal projection has length 5 metres. A second right triangle gives the total length $sqrt(5^2+12^2)=13$ metres.

The calculation suggests a rule that works even when a picture is unavailable. For any positive integer $n$, the set $RR^n$ consists of ordered lists of $n$ real numbers. We use subscripts to name the entries. If $x=(x_1,dots,x_n)$ and $y=(y_1,dots,y_n)$, then
$ d(x,y) = norm(y-x) = sqrt(sum_(i=1)^n (y_i-x_i)^2). $
For $n=1$ this gives $sqrt((y_1-x_1)^2)=abs(y_1-x_1)$, the familiar distance on a line. For $n=4$ we perform four subtractions even though we cannot draw four mutually perpendicular axes on the page.

#block(breakable:false)[
#example("1.3",title:"Comparing two sound recordings",solution:[
  Subtract in time order to get $y-x=(1,-2,0,2)$. The distance is $sqrt(1+4+0+4)=3$ millivolts. The second and fourth samples contribute equally to the squared distance, although the changes have opposite signs.
])[A microphone records four voltage samples at fixed times. Two trials give $x=(2,5,1,3)$ and $y=(3,3,1,5)$ in millivolts. How far apart are the recordings in $RR^4$?]
]

Here each coordinate refers to a time slot. Swapping two samples in one recording can change the distance. If a record combines temperature, pressure and humidity, we also need a reason for the relative weight of each variable. Choosing a scale is part of the model.

#activity("1.3")[A reference signal is $x=(1,1,1,1)$. One instrument adds 1 to every sample. Another adds 2 to the last sample only. Which result is closer to $x$? Which has the larger maximum error?]

#h2[What does nearby mean?]

Suppose a position estimate $x$ is acceptable when its distance from a target $a$ is strictly less than $r$, where $r>0$. All acceptable positions together form the *open ball*
$ B_r(a)= { x in RR^n : norm(x-a) < r }. $
Read the colon as “such that”. The centre belongs to the ball because its distance from itself is zero. Points exactly $r$ away form the *sphere* and are excluded. Replacing $<$ by $<=$ includes the sphere and gives the *closed ball*.

#diagram(image("../../figures/balls.svg",width:100%),[An open interval in one dimension and an open disc in two. The hollow endpoints and dashed circle are excluded.])

On a line, $abs(x-a)<r$ means $a-r<x<a+r$. In the plane, the condition describes the interior of a circle. In three dimensions it describes the interior of a solid ball. The inequality still makes sense for a thousand coordinates.

#block(breakable:false)[
#example("1.4",title:"Testing the boundary",solution:[
  Compare squared distances with $5^2=25$. For $P$ we obtain $3^2+3^2=18$, for $Q$ we obtain $3^2+4^2=25$, and for $R$ we obtain $4^2+4^2=32$. Only $P$ is inside. The closed ball would also accept $Q$.
])[Which of $P=(5,2)$, $Q=(5,3)$ and $R=(6,3)$ belong to $B_5((2,-1))$?]
]

Notice that both components of the error at $R$ are smaller than 5. Checking each coordinate separately would accept $R$. In two dimensions that rule produces a square.

#activity("1.4")[A robot must stay in $B_2((1,1))$. Is $(2.5,2.5)$ allowed? Find the largest $s$ such that every point satisfying $abs(x-1)<s$ and $abs(y-1)<s$ is allowed. Sketch the square and the disc.]

How can we be sure there is room to move around any point inside a ball? If $x$ is inside, the unused distance $delta=r-d(a,x)$ is positive. For any $y$ with $d(x,y)<delta$, the triangle inequality gives
$ d(a,y) <= d(a,x)+d(x,y) < d(a,x)+delta=r. $
Thus a whole smaller ball around $x$ fits inside the original ball. This is the reason for the word *open*. Later, we will use such balls to describe an input approaching a point from any direction.

#h2[Length and direction from the inner product]

Two moves can have the same length and very different effects. To measure how much a step follows a given direction, recall the *Euclidean inner product* from linear algebra,
$ u dot v = sum_(i=1)^n u_i v_i. $
Taking $v=u$ gives $u dot u=norm(u)^2$. Expanding the square of a difference gives a second useful identity,
$ norm(u-v)^2 &= (u-v) dot (u-v) \
 &= norm(u)^2 + norm(v)^2 - 2 u dot v. $
For nonzero vectors, comparison with the cosine rule (or direct calculation for parallel vectors) gives $u dot v=norm(u) norm(v) cos theta$, where $theta$ is the angle between them. A positive product means an acute angle or the same direction. A negative one means an obtuse angle or opposite directions. Perpendicular vectors have product zero. The zero vector has zero product with every vector and no direction of its own.

#block(breakable:false)[
#example("1.5",title:"Progress along a survey line",solution:[
  Divide the direction by its length to get the unit vector $e=(3/5,4/5)$. The signed distance along the line is $h dot e = 6(3/5)+2(4/5)=26/5$ metres. This is the length of the shadow on the line, with a sign recording the direction. The remaining displacement $h-(h dot e)e$ is perpendicular to $e$, since $e dot e=1$.
])[A survey line points in the direction $(3,4)$. A technician walks $h=(6,2)$ metres. How far has the technician advanced along the line?]
]

#activity("1.5")[Use the same direction $e$. Find the signed progress for the moves $(-4,3)$ and $(-3,-4)$. Explain geometrically why their equal lengths produce different answers.]

There is a useful bound here. For a unit vector $e$, expand the squared length of the perpendicular part:
$ 0 <= norm(h-(h dot e)e)^2 = norm(h)^2-(h dot e)^2. $
Hence $abs(h dot e)<=norm(h)$. Choosing $e=v/norm(v)$ for nonzero $v$ gives the *Cauchy–Schwarz inequality*
$ abs(h dot v) <= norm(h) norm(v). $
It also holds when $v=0$. This argument uses only inner products, so the bound holds in every dimension. We will use it to control a change even when the direction of the step is unknown.

#activity("1.6")[Expand $norm(u+v)^2$ and use Cauchy–Schwarz to prove $norm(u+v)<=norm(u)+norm(v)$. Which two vectors give the triangle inequality used in the open-ball argument?]

#h2(numbered:false)[Summary]
- A point locates an input. A displacement $h$ takes it from $x$ to $x+h$.
- In perpendicular coordinates with a common scale, $d(x,y)=norm(y-x)$. Check scales before adding squared changes.
- The open ball $B_r(a)$ contains precisely the points less than $r$ from $a$. Its boundary is excluded.
- For a unit vector $e$, the signed component $h dot e$ lies between $-norm(h)$ and $norm(h)$.

#pagebreak(weak:true)
#h2(numbered:false)[Exercises]
#prompt("1.1")[A buoy at $(4,-2)$ drifts to $(-2,6)$ in kilometres. Find the drift vector, its length and a unit vector in its direction. Recalculate the endpoint coordinates using $(1,3)$ as the new origin.]
#prompt("1.2")[A map uses kilometres east and metres north. From the origin, which station is nearer, $A=(0.6,100)$ or $B=(0.2,500)$? Show how a calculation on the raw entries can reverse the ranking.]
#prompt("1.3")[A tunnel goes from $(1,2,3)$ to $(5,6,10)$ in metres. Compare the straight distance with a route that first travels horizontally along the direct projection and then vertically.]
#prompt("1.4")[Write $B_3((-1,2))$ as an inequality in $x,y$. Determine the interval cut out on the line $y=4$. What happens on the line $y=5$?]
#prompt("1.5")[A drone is at $(3,4)$ inside $B_8((0,0))$. Find the largest radius of an open ball centred on the drone that stays inside the allowed region. Prove that a larger radius fails.]
#prompt("1.6")[For $u=(1,2,-2)$ and $v=(2,1,2)$, compute $u dot v$ and $norm(u-v)$. Explain the result using a right triangle.]
#prompt("1.7")[A four-channel device reports an error vector $h$. Each component has magnitude at most $0.1$. Give the sharpest possible bound on $norm(h)$. Generalise to $n$ channels and tolerance $epsilon>0$.]
#prompt("1.8")[A sensor responds to a displacement $h=(h_1,h_2,h_3)$ by changing its reading by $2h_1-h_2+2h_3$. Among steps of length at most $0.1$, find the greatest possible increase and a step that achieves it. Find a nonzero allowed step that gives no change.]
