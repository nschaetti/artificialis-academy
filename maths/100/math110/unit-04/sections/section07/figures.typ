#import "../section01/figures.typ": line2, dot2, label, grey, blue, red
#let rate-plot=align(center,box(width:140mm,height:65mm,{
  let p(t,r)=(18mm + 25mm*t,54mm - 4.6mm*(r - 98))
  label(1mm,0mm,[Rate (cycles/s)])
  label(68mm,0mm,[Left-endpoint heights],c:blue)
  label(96mm,60mm,[Time (seconds)])
  for i in range(4) {
    let (u,v)=p(i,100 + 2*i)
    place(dx:u,dy:v,rect(width:25mm,height:54mm - v,fill:rgb("#DDECF9")))
  }
  for r in range(98,109,step:2) {
    line2(p(0,r),p(4,r),rgb("#B9C8D6"),w:0.4pt)
    label(7mm,p(0,r).at(1) - 2mm,[#r])
  }
  line2(p(0,98),p(4,98),grey)
  line2(p(0,98),p(0,108),grey)
  for i in range(5) {
    label(17mm + i*25mm,55mm,[#i])
    if i < 4 {
      let r=100 + 2*i
      line2(p(i,r),p(i+1,r),blue,w:1.2pt)
      line2(p(i+1,98),p(i+1,r),blue,w:0.55pt)
    }
  }
  line2(p(0,100),p(4,108),red,w:1.3pt)
  for i in range(5) { dot2(p(i,100 + 2*i),red) }
  label(120mm,6mm,[$N'(t)$],c:red)
}))
