#let blue=rgb("#195B91")
#let red=rgb("#A33D17")
#let green=rgb("#126651")
#let grey=rgb("#566A80")

// Paths are sampled separately on each continuous branch.
#let chart(xmin,xmax,ymin,ymax,f,intervals,xt,yt,
  w:133mm,h:62mm,points:(),guides:(),links:())=box(width:w,height:h,{
  let px(x)=7mm+(w - 10mm)*((x - xmin)/(xmax - xmin))
  let py(y)=3mm+(h - 9mm)*((ymax - y)/(ymax - ymin))
  let p(x,y)=(px(x),py(y))
  let seg(a,b,c)=place(line(start:a,end:b,stroke:0.55pt+c))
  for (a,b) in guides {
    place(line(start:p(..a),end:p(..b),stroke:(paint:green,thickness:0.85pt,dash:"dashed")))
  }
  seg(p(xmin,0),p(xmax,0),grey)
  seg(p(0,ymin),p(0,ymax),grey)
  for x in xt {
    place(dx:px(x),dy:py(0) - 0.8mm,line(length:1.6mm,angle:90deg,stroke:0.6pt+grey))
    place(dx:px(x) - 4mm,dy:if w < 80mm and x < 0 {py(0) - 5mm} else {py(0) + 1.1mm},box(width:8mm,align(center,text(size:8pt,fill:grey,str(x)))))
  }
  for y in yt {
    place(dx:px(0) - 0.8mm,dy:py(y),line(length:1.6mm,stroke:0.6pt+grey))
    place(dx:px(0) - 10mm,dy:py(y) - 1.7mm,box(width:8.5mm,align(right,text(size:8pt,fill:grey,str(y)))))
  }
  for (a,b,n) in intervals {
    let node(i)={
      let x=a+(b - a)*i/n
      p(x,f(x))
    }
    place(curve(stroke:1.3pt+blue,curve.move(node(0)),..range(1,n+1).map(i=>curve.line(node(i)))))
  }
  for (a,b) in links {
    place(line(start:p(a,f(a)),end:p(b,f(b)),stroke:1.25pt+red))
  }
  for x in points {
    place(dx:px(x) - 0.9mm,dy:py(f(x)) - 0.9mm,circle(radius:0.9mm,fill:red))
  }
})

#let rat(x)=x*x*x/(x*x - 1)
#let r=calc.sqrt(3)
#let rational=align(center,chart(-4,4,-5,5,rat,
  ((-4,-1.14,220),(-0.91,0.91,200),(1.14,4,220)),(-3,-2,-1,1,2,3),(-4,-2,2,4),
  h:82mm,points:(-r,0,r),guides:(((-1,-5),(-1,5)),((1,-5),(1,5)),((-4,-4),(4,4)))))
#let polynomial=align(center,chart(-1.65,1.65,-1.3,2.2,x=>calc.pow(x,4)-2*x*x,
  ((-1.65,1.65,220),),(-1,1),(-1,1,2),points:(-1,0,1)))
#let exponential=align(center,chart(-0.6,6,-1.2,0.55,x=>x*calc.exp(-x),
  ((-0.6,6,240),),(1,2,3,4,5),(-1,-0.5,0.4),points:(1,2)))
#let ratnear(x)=rat(1+x)
#let sampling=align(center,grid(columns:2,gutter:4mm,
  ..(true,false).map(bad=>chart(-0.4,0.4,-7.5,7.5,ratnear,
    if bad {((-0.4,-0.12,7),(0.12,0.4,7))} else {((-0.4,-0.06,90),(0.085,0.4,90))},
    (-0.3,0.3),(-4,4),w:66mm,h:52mm,
    links:if bad {((-0.12,0.12),)} else {()}))))
