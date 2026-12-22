#let blue = rgb("#225B94")
#let rust = rgb("#A63E15")
#let seg(a,b,pen:0.5pt) = place(top+left,line(start:a,end:b,stroke:pen))
#let tag(x,y,c,ink:black) = place(top+left,dx:x*1mm,dy:y*1mm,text(size:8pt,fill:ink,c))
#let dot(x,y,ink:rust) = place(top+left,dx:x*1mm - 0.85mm,dy:y*1mm - 0.85mm,circle(radius:0.85mm,fill:ink))

// Height in metres at time t minutes. The three crossings are exact.
#let tank = align(center,block(width:123mm,height:53mm,{
  let p(t,h)=((12+16*t)*1mm,(44-10*h)*1mm)
  seg(p(0,0),p(6.25,0))
  seg(p(0,0),p(0,3.85))
  tag(1,0,[$H$ (m)])
  tag(110,46,[$t$ (min)])
  for j in range(1,4) {
    seg(p(-0.07,j),p(0,j))
    tag(7,42.5-10*j,str(j))
  }
  seg(p(0,2),p(6.1,2),pen:(paint:rust,dash:"dashed",thickness:0.8pt))
  for t in range(7) {
    seg(p(t,-0.1),p(t,0))
    tag(11+16*t,46,str(t))
  }
  let point(i) = {
    let t=i/50
    p(t,2+(t - 1)*(t - 3)*(t - 5)/10)
  }
  place(top+left,curve(curve.move(point(0)),..range(1,301).map(i=>curve.line(point(i))),stroke:1.2pt+blue))
  for t in (1,3,5) {
    seg(p(t,0),p(t,2),pen:(paint:gray,dash:"dotted",thickness:0.6pt))
    dot(12+16*t,24)
  }
  dot(12,39,ink:blue)
  dot(108,9,ink:blue)
  tag(18,8,[Target level $H=2$],ink:rust)
}))
#let brackets = align(center,block(width:125mm,height:52mm,{
  let a=1.0
  let b=2.0
  let X(x)=17+98*(x - 1)
  for n in range(5) {
    let y=5+9*n
    tag(0,y - 1.5,[$I_#n$])
    seg((17mm,y*1mm),(115mm,y*1mm),pen:0.45pt+rgb("#CBD5E1"))
    seg((X(a)*1mm,y*1mm),(X(b)*1mm,y*1mm),pen:1.6pt+blue)
    for v in (a,b) {dot(X(v),y,ink:blue)}
    let m=(a+b)/2
    dot(X(m),y)
    if m*m < 2 {a=m} else {b=m}
  }
  for v in (1,1.25,1.5,1.75,2) {tag(X(v) - 2.5,45,str(v))}
}))
