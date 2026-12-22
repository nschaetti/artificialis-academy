#let blue = rgb("#225B94")
#let rust = rgb("#A63E15")
#let pale = rgb("#D9EAF8")
#let axis(a,b,pen:0.5pt) = place(top+left,line(start:a,end:b,stroke:pen))
#let label(x,y,body) = place(top+left,dx:x*1mm,dy:y*1mm,text(size:9pt,body))

#let envelope = align(center,block(width:126mm,height:45mm,{
  let p(x,y) = ((63+55*x)*1mm,(21-17*y)*1mm)
  for s in (-1,1) {
    place(top+left,polygon(p(0,0),p(s,1),p(s,-1),fill:pale,stroke:none))
    axis(p(-1,-s),p(1,s),pen:0.8pt+blue)
  }
  axis(p(-1.08,0),p(1.08,0))
  axis(p(0,-1.15),p(0,1.15))
  for s in (-1,1) {
    // Uniform phase increments keep successive peaks resolved near zero.
    let point(i) = p(s*40/i,40/i*calc.sin(180deg*i/40))
    place(top+left,curve(curve.move(point(40)),..range(41,2401).map(i=>curve.line(point(i))),stroke:0.85pt+rust))
  }
  place(top+left,dx:62.25mm,dy:20.25mm,circle(radius:0.75mm,stroke:0.6pt+rust,fill:white))
  label(123,20,[$x$])
  label(64,0,[$y$])
  label(5,22,[$-1$])
  label(117,22,[1])
  label(90,1,[$abs(x)$])
  label(90,38,[$-abs(x)$])
}))

#let sector = align(center,block(width:113mm,height:60mm,{
  let angle = 40deg
  let p(x,y) = ((25+51*x)*1mm,(52-51*y)*1mm)
  let polar(t,r:1) = p(r*calc.cos(t),r*calc.sin(t))
  let o=p(0,0)
  let a=p(1,0)
  let b=polar(angle)
  let t=p(1,calc.tan(angle))
  place(top+left,polygon(o,a,t,fill:rgb("#FBE5CE"),stroke:none))
  place(top+left,polygon(o,..range(81).map(i=>polar(angle*i/80)),fill:pale,stroke:none))
  place(top+left,polygon(o,a,b,fill:rgb("#A2C9E9"),stroke:none))
  place(top+left,curve(curve.move(a),..range(1,101).map(i=>curve.line(polar(angle*i/80))),stroke:1.1pt+blue))
  axis(o,a,pen:0.8pt)
  axis(o,t,pen:0.8pt)
  axis(a,t,pen:1pt+rust)
  axis(a,b,pen:0.8pt+blue)
  axis(b,p(calc.cos(angle),0),pen:(dash:"dashed",thickness:0.65pt))
  place(top+left,curve(curve.move(p(0.19,0)),..range(1,21).map(i=>curve.line(polar(angle*i/20,r:0.19))),stroke:0.6pt))
  for q in (o,a,b,t) {
    place(top+left,dx:q.at(0) - 0.7mm,dy:q.at(1) - 0.7mm,circle(radius:0.7mm,fill:black))
  }
  label(21,52,[$O$])
  label(75,53,[$A$])
  label(56,15,[$B$])
  label(77,6,[$T$])
  label(36,46,[$x$])
  label(44,53,[1])
  label(52,34,[$sin x$])
  label(78,29,[$tan x$])
}))
