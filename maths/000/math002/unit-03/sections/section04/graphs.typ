#let ink = rgb("#18654e")
#let rust = rgb("#be562c")
#let seg(a,b,hidden:false,c:ink) = place(top+left,line(start:a,end:b,stroke:if hidden { (paint:c,thickness:0.85pt,dash:"dashed") } else {1.15pt+c}))
#let tag(x,y,t) = place(top+left,dx:x,dy:y,text(size:10pt,t))

#let edge(x,y,u,v,col:ink,dash:false) = seg((x*1mm,y*1mm),(u*1mm,v*1mm),c:col,hidden:dash)
#let mark(x,y,t) = tag(x*1mm,y*1mm,t)

// Labels sit outside the plotting rectangle so curves cannot obscure them.
// Each curve has its own interval, in particular each branch of tangent.
#let plot(lo,hi,bottom,topval,ticks,levels,curves,poles:(),dots:(),axis:[$x$],guide:none) = align(center,block(breakable:false,width:128mm,height:53mm,{
  let X(x)=11+108*(x - lo)/(hi - lo)
  let Y(y)=43 - 39*(y - bottom)/(topval - bottom)
  let gridcol=rgb("#d3e2dc")
  let grey=rgb("#68807a")
  for (x,lab) in ticks {
    edge(X(x),4,X(x),43,col:if x==0 {grey} else {gridcol})
    place(top+left,dx:X(x)*1mm - 6mm,dy:45mm,block(width:12mm,align(center,text(size:9pt,lab))))
  }
  for y in levels {
    edge(11,Y(y),119,Y(y),col:if y==0 {grey} else {gridcol})
    place(top+left,dy:Y(y)*1mm - 1.6mm,block(width:9mm,align(right,text(size:9pt,str(y)))))
  }
  if guide!=none {edge(11,Y(guide),119,Y(guide),col:rust,dash:true)}
  for x in poles {edge(X(x),4,X(x),43,col:rust,dash:true)}
  for (a,b,f,col) in curves {
    let pts=range(241).map(i=>{
      let x=a+(b - a)*i/240
      (X(x)*1mm,Y(f(x))*1mm)
    })
    for (u,v) in pts.slice(0,-1).zip(pts.slice(1)) {seg(u,v,c:col)}
  }
  for (x,y) in dots {
    place(top+left,dx:X(x)*1mm - 0.95mm,dy:Y(y)*1mm - 0.95mm,circle(radius:0.95mm,fill:ink))
  }
  mark(122,44,axis)
}))
#let halfturn=calc.pi
#let sn(x)=calc.sin(x*1rad)
#let cs(x)=calc.cos(x*1rad)
#let cycle=((0,[0]),(halfturn/2,[$pi/2$]),(halfturn,[$pi$]),(3*halfturn/2,[$3 pi/2$]),(2*halfturn,[$2 pi$]))
#let both=((-halfturn,[$-pi$]),(-halfturn/2,[$-pi/2$]))+cycle

