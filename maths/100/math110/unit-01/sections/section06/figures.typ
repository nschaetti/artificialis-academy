#let blue = rgb("#225B94")
#let rust = rgb("#A63E15")
#let seg(a,b,pen:0.45pt) = place(top+left,line(start:a,end:b,stroke:pen))
#let dot(p,solid:false) = place(top+left,dx:p.at(0) - 0.95mm,dy:p.at(1) - 0.95mm,
  circle(radius:0.95mm,fill:if solid {rust} else {white},stroke:0.8pt+rust))
#let tag(x,y,c) = place(top+left,dx:x*1mm,dy:y*1mm,text(size:8pt,c))

// Common window, with the input zero at the centre of each panel.
#let sample(kind,caption) = block(width:60mm,height:39mm,{
  let p(x,y)=((29+22*x)*1mm,(16-8*y)*1mm)
  seg(p(-1.16,0),p(1.16,0))
  seg(p(0,-1.8),p(0,1.8))
  tag(55,16,[$x$])
  tag(30.5,0,[$y$])
  if kind=="hole" {
    seg(p(-1,-1),p(1,1),pen:1pt+blue)
    dot(p(0,0))
    dot(p(0,1),solid:true)
  } else if kind=="jump" {
    seg(p(-1,-1),p(0,-1),pen:1pt+blue)
    seg(p(0,1),p(1,1),pen:1pt+blue)
    dot(p(0,-1))
    dot(p(0,1),solid:true)
  } else {
    for s in (-1,1) {
      if kind=="pole" {
        let q(i) = {let x=s*(0.2+0.8*i/160); p(x,1/(16*x*x))}
        place(top+left,curve(curve.move(q(0)),..range(1,161).map(i=>curve.line(q(i))),stroke:1pt+blue))
      } else {
        let q(i)=p(s*40/i,s*calc.sin(180deg*i/40))
        place(top+left,curve(curve.move(q(40)),..range(41,2001).map(i=>curve.line(q(i))),stroke:0.65pt+blue))
      }
    }
  }
  place(top+left,dy:31mm,block(width:58mm,align(center,text(size:9pt,caption))))
})
#let gallery = align(center,grid(columns:2,column-gutter:5mm,
  sample("hole",[A · Removable]),sample("jump",[B · Jump]),
  sample("pole",[C · Infinite]),sample("waves",[D · Oscillatory])))
