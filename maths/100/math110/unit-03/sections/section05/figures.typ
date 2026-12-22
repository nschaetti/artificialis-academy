#let blue=rgb("#195B91")
#let rust=rgb("#A33D17")
#let green=rgb("#126651")
#let grey=rgb("#63798B")
#let seg(a,b,c,w:0.65pt)=place(line(start:a,end:b,stroke:w+c))
#let label(x,y,t,c:grey)=place(dx:x,dy:y,text(size:9pt,fill:c,t))
#let traces=align(center,box(width:141mm,height:87mm,{
  let px(t)=31mm + t*25mm
  for k in (1,2,3,4) {
    place(line(start:(px(k),2mm),end:(px(k),78mm),stroke:(dash:"dashed",paint:rgb("#B6C2D0"),thickness:0.5pt)))
  }
  for (y,scale,f,c,name,vals) in (
    (23mm,5mm,t=>t*(t - 3)*(t - 3),blue,[$s$ (m)],(0,4)),
    (46mm,1.8mm,t=>3*(t - 1)*(t - 3),rust,[$v$ (m/s)],(-3,0,9)),
    (68mm,0.85mm,t=>6*t - 12,green,[$a$ (m/s²)],(-12,0,12))) {
    let p(t)=(px(t),y - scale*f(t))
    seg((31mm,y),(134mm,y),grey)
    seg((31mm,y - scale*vals.last()),(31mm,y - scale*vals.first()),grey)
    label(0mm,y - 4mm,name,c:c)
    for k in vals {
      place(dx:19mm,dy:y - scale*k - 1.6mm,box(width:10mm,align(right,text(size:8pt,fill:grey,str(k)))))
    }
    place(curve(stroke:1.35pt+c,curve.move(p(0)),..range(1,161).map(i=>curve.line(p(i/40)))))
    for i in (1,2,3) {
      let (x,z)=p(i)
      place(dx:x - 0.8mm,dy:z - 0.8mm,circle(radius:0.8mm,fill:c))
    }
  }
  for i in range(5) {label(px(i) - 1mm,81mm,[#i])}
  label(135mm,81mm,[$t$ (s)])
}))
#let tank=align(center,box(width:123mm,height:59mm,{
  place(polygon((44mm,54mm),(32mm,30mm),(56mm,30mm),fill:rgb("#C9E7FA")))
  seg((20mm,6mm),(44mm,54mm),grey,w:1.25pt)
  seg((68mm,6mm),(44mm,54mm),grey,w:1.25pt)
  seg((20mm,6mm),(68mm,6mm),grey)
  seg((32mm,30mm),(56mm,30mm),blue,w:1.1pt)
  seg((44mm,6mm),(44mm,30mm),grey)
  seg((44mm,30mm),(44mm,54mm),blue,w:1.1pt)
  label(53mm,0mm,[2 m])
  label(47mm,24mm,[$r$],c:blue)
  label(39mm,37mm,[$h$],c:blue)
  seg((14mm,6mm),(14mm,54mm),grey)
  for y in (6mm,54mm){seg((12mm,y),(16mm,y),grey)}
  label(4mm,28mm,[4 m])
  label(74mm,12mm,[Vertical cross-section])
  label(74mm,23mm,[Water radius $r$],c:blue)
  label(74mm,30mm,[Water depth $h$],c:blue)
  label(74mm,41mm,[$r/h=2/4$])
}))
