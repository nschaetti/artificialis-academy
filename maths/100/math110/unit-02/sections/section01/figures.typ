#let blue = rgb("#225B94")
#let rust = rgb("#A63E15")
#let teal = rgb("#16735C")
#let seg(a,b,pen:0.5pt) = place(top+left,line(start:a,end:b,stroke:pen))
#let label(x,y,c,ink:black) = place(top+left,dx:x*1mm,dy:y*1mm,text(size:8pt,fill:ink,c))
#let dot(p,ink) = place(top+left,dx:p.at(0) - 0.85mm,dy:p.at(1) - 0.85mm,circle(radius:0.85mm,fill:ink))
#let trace(q,n) = place(top+left,curve(curve.move(q(0)),..range(1,n+1).map(i=>curve.line(q(i))),stroke:1.15pt+blue))

// The same axis scales and fixed point appear in all three panels.
#let secant(h) = block(width:42mm,height:51mm,{
  let p(x,y)=((4+16*x)*1mm,(41-8.5*y)*1mm)
  seg(p(0,0),p(2.2,0))
  seg(p(0,0),p(0,4.6))
  for i in (1,2) {
    seg(p(i,0),p(i,-0.1))
    label(3+16*i,42,str(i))
  }
  for i in (1,4) {
    seg(p(-0.06,i),p(0,i))
    label(0,39.5-8.5*i,str(i))
  }
  let q(i)={let x=i/50; p(x,x*x)}
  trace(q,105)
  let m=2+h
  seg(p(1-1/m,0),p(2.1,1+1.1*m),pen:0.9pt+rust)
  dot(p(1,1),blue)
  if h!=0 {dot(p(1+h,(1+h)*(1+h)),rust)}
  place(top+left,dy:46mm,block(width:42mm,align(center,text(size:9pt,if h==0 {[Tangent]} else {[$h=#h$]}))))
})
#let approach = align(center,grid(columns:3,secant(1),secant(0.5),secant(0)))

// Identical scales on the two axes preserve the right angle.
#let normals = align(center,block(width:106mm,height:61mm,{
  let p(x,y)=((41+15*x)*1mm,(47-15*y)*1mm)
  seg(p(-2.2,0),p(3.6,0))
  seg(p(0,-0.65),p(0,2.9))
  let q(i)={let x=(i - 80)/50; p(x,x*x)}
  trace(q,160)
  seg(p(0.25,-0.5),p(1.9,2.8),pen:1pt+rust)
  seg(p(-1.9,2.45),p(3.6,-0.3),pen:1pt+teal)
  seg(p(1.1,1.2),p(1.3,1.1))
  seg(p(1.3,1.1),p(1.2,0.9))
  dot(p(1,1),blue)
  label(50,30,[$P$])
  label(70,3,[Tangent],ink:rust)
  label(79,39,[Normal],ink:teal)
  label(10,2,[$y=x^2$],ink:blue)
  label(96,46,[$x$])
  label(37,1,[$y$])
  label(55,48,[1])
  label(37,30.5,[1])
  seg(p(1,0),p(1,-0.06))
  seg(p(-0.06,1),p(0,1))
}))

#let shape(kind,title) = block(width:42mm,height:43mm,{
  let p(x,y)=((21+15*x)*1mm,(19-14*y)*1mm)
  seg(p(-1.26,0),p(1.26,0))
  seg(p(0,-1.2),p(0,1.2))
  if kind=="vertical" {seg(p(0,-1.2),p(0,1.2),pen:1pt+rust)}
  if kind=="horizontal" {seg(p(-1.26,0),p(1.26,0),pen:1pt+rust)}
  let q(i)={
    let t=(i - 100)/100
    if kind=="vertical" {p(t*t*t,t)} else if kind=="corner" {p(t,calc.abs(t))} else {p(t,t*t*t)}
  }
  trace(q,200)
  dot(p(0,0),blue)
  place(top+left,dy:37mm,block(width:42mm,align(center,text(size:9pt,title))))
})
#let directions = align(center,grid(columns:3,shape("horizontal",[$y=x^3$]),shape("vertical",[$y=root(3,x)$]),shape("corner",[$y=abs(x)$])))
