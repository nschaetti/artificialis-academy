#let blue=rgb("#225B94")
#let rust=rgb("#A63E15")
#let green=rgb("#126A58")
#let line-at(a,b,pen:0.5pt)=place(top+left,line(start:a,end:b,stroke:pen))
#let label(x,y,c,ink:black)=place(top+left,dx:x*1mm,dy:y*1mm,text(size:8pt,fill:ink,c))
#let dot(p,ink)=place(top+left,dx:p.at(0) - 0.85mm,dy:p.at(1) - 0.85mm,circle(radius:0.85mm,fill:ink))

#let paired = align(center,block(width:126mm,height:91mm,{
  let X(x)=(63+21*x)*1mm
  let p(x,y)=(X(x),(29-7*y)*1mm)
  let d(x,y)=(X(x),(65-5*y)*1mm)
  for x in (-1,1) {
    line-at(p(x,3.5),d(x,-4.1),pen:(paint:gray,dash:"dotted",thickness:0.6pt))
  }
  for fn in (p,d) {
    line-at(fn(-2.25,0),fn(2.25,0))
    line-at(fn(0,if fn(0,0)==p(0,0) {3.6} else {4.3}),fn(0,if fn(0,0)==p(0,0) {-1.6} else {-4.3}))
    for x in (-2,-1,1,2) {line-at(fn(x,-0.1),fn(x,0.1))}
  }
  let q(i)={let x=i/50 - 2; p(x,x*x - 1)}
  place(top+left,curve(curve.move(q(0)),..range(1,201).map(i=>curve.line(q(i))),stroke:1.2pt+blue))
  line-at(d(-2,-4),d(2,4),pen:1.2pt+green)
  for x in (-1,0,1) {
    let y=x*x - 1
    line-at(p(x - 0.54,y - 1.08*x),p(x+0.54,y+1.08*x),pen:1.05pt+rust)
    dot(p(x,y),blue)
    dot(d(x,2*x),green)
  }
  for x in (-2,-1,1,2) {
    label(61+21*x,30.5,str(x))
    label(61+21*x,66.5,str(x))
  }
  for y in (-2,2) {
    line-at(d(-0.05,y),d(0.05,y))
    label(56,63.5-5*y,str(y))
  }
  label(56,39,[$-1$])
  label(3,1,[$f(x)=x^2-1$],ink:blue)
  label(3,45,[$f'(x)=2x$],ink:green)
  label(112,28,[$x$])
  label(112,64,[$x$])
  label(31,9,[$m=-2$],ink:rust)
  label(87,9,[$m=2$],ink:rust)
  label(66,39,[$m=0$],ink:rust)
}))

#let shape(kind,caption)=block(width:42mm,height:42mm,{
  let p(x,y)=((21+16*x)*1mm,(18-14*y)*1mm)
  line-at(p(-1.2,0),p(1.2,0))
  line-at(p(0,-1.1),p(0,1.15))
  let q(i)={
    let t=i/100 - 1
    if kind==0 {p(t,calc.abs(t))} else if kind==1 {p(t*t*t,t*t)} else {p(t*t*t,t)}
  }
  place(top+left,curve(curve.move(q(0)),..range(1,201).map(i=>curve.line(q(i))),stroke:1.1pt+blue))
  dot(p(0,0),rust)
  place(top+left,dy:35mm,block(width:42mm,align(center,text(size:9pt,caption))))
})
#let failures=align(center,grid(columns:3,shape(0,[Corner]),shape(1,[Cusp]),shape(2,[Vertical tangent])))
