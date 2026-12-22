#let blue=rgb("#195B91")
#let red=rgb("#A33D17")
#let green=rgb("#126651")
#let grey=rgb("#63798B")
#let plot(gap:false)=box(width:70mm,height:57mm,{
  let p(t,y)=(10mm + (t - 1)*26mm,if gap {12mm - y*30mm} else {50mm - y*4.6mm})
  let seg(a,b,c,w:0.7pt)=place(line(start:a,end:b,stroke:w+c))
  let dot(t,y,c)={
    let (x,z)=p(t,y)
    place(dx:x - 0.9mm,dy:z - 0.9mm,circle(radius:0.9mm,fill:c))
  }
  let f(t)=if gap {(t - 2)*(t - 2) - 1} else {t*t}
  let q(i)=p(i/40,f(i/40))
  seg(p(1,0),p(3.18,0),grey)
  seg(p(1,if gap {-1.15} else {0}),p(1,if gap {0.12} else {9.5}),grey)
  for i in range(40,120) {seg(q(i),q(i+1),blue,w:1.4pt)}
  if gap {
    seg(p(1.4,-1),p(2.6,-1),red,w:1.1pt)
    place(dx:1mm,dy:40mm,[$-1$])
    place(dx:4mm,dy:10mm,[$0$])
    place(dx:18mm,dy:0mm,[$s(t)-(4t-3)$])
  } else {
    seg(p(1,1),p(3,9),green,w:1.1pt)
    seg(p(1.24,0.96),p(2.9,7.6),red,w:1.1pt)
    place(dx:4mm,dy:43mm,[$1$])
    place(dx:4mm,dy:7mm,[$9$])
    place(dx:18mm,dy:0mm,[$s(t)=t^2$])
  }
  for t in (1,2,3) {
    let (x,y)=p(t,0)
    place(dx:x - 1mm,dy:if gap {6mm} else {51mm},[#t])
    dot(t,f(t),if t==2 {red} else {blue})
  }
  place(dx:66mm,dy:if gap {10mm} else {48mm},[$t$])
})
#let journeys=align(center,grid(columns:2,gutter:3mm,plot(),plot(gap:true)))
