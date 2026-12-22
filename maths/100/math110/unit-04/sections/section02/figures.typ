#import "../section01/figures.typ": line2, dot2, label, grey, blue, green, red
#let comparison=align(center,box(width:135mm,height:78mm,{
  let plum=rgb("#803786")
  let p(x,y)=(52mm + x*90mm,68mm - y*31mm)
  let plot(f,c)={
    let pt(i)=p(i/200,f(i/200))
    place(curve(stroke:1.15pt+c,curve.move(pt(-100)),..range(-99,101).map(i=>curve.line(pt(i)))))
  }
  line2(p(-0.54,0),p(0.56,0),grey)
  line2(p(0,0),p(0,2.1),grey)
  for i in range(-2,3) {
    let (u,v)=p(i/5,0)
    line2((u,v),(u,v + 1mm),grey)
    label(u - 2.5mm,70mm,[#(i/5)])
  }
  for y in (1,2) {
    let (u,v)=p(0,y)
    label(u - 5mm,v - 5mm,[#y])
  }
  label(105mm,66mm,[$h$])
  plot(x=>1,green)
  plot(x=>1+x,red)
  plot(x=>1+x+x*x,plum)
  plot(x=>1/(1 - x),blue)
  dot2(p(0,1),blue)
  label(100mm,3mm,[$F(h)=1/(1-h)$],c:blue)
  label(100mm,12mm,[$1+h+h^2$],c:plum)
  label(100mm,20mm,[$1+h$],c:red)
  label(100mm,35mm,[$1$],c:green)
}))
