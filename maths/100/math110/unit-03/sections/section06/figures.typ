#let blue=rgb("#195B91")
#let red=rgb("#A33D17")
#let green=rgb("#126651")
#let grey=rgb("#627585")
#let line2(a,b,c,w:0.75pt)=place(line(start:a,end:b,stroke:w+c))
#let dot2(a,c)=place(dx:a.at(0) - 0.9mm,dy:a.at(1) - 0.9mm,circle(radius:0.9mm,fill:c))
#let label(x,y,t,c:grey)=place(dx:x,dy:y,text(size:9pt,fill:c,t))
#let tangent=align(center,box(width:131mm,height:66mm,{
  let p(x,y)=(8mm + (x - 0.5)*195mm,46mm - y*37mm)
  let f(x)=x*x*x+x - 1
  let node(i)=p(i/200,f(i/200))
  line2(p(0.5,0),p(1.09,0),grey)
  place(line(start:p(1,0),end:p(1,1),stroke:(dash:"dashed",paint:grey)))
  place(curve(stroke:1.45pt+blue,curve.move(node(100)),..range(101,211).map(i=>curve.line(node(i)))))
  line2(p(0.64,-0.44),p(1.04,1.16),red,w:1.1pt)
  dot2(p(1,1),red)
  dot2(p(0.75,0),red)
  dot2(p(0.6823278,0),blue)
  label(83mm,4mm,[$(1,1)$],c:red)
  label(39mm,38mm,[$r$],c:blue)
  label(60mm,49mm,[$x_1=0.75$],c:red)
  label(99mm,48mm,[$x_0=1$])
  label(124mm,44mm,[$x$])
  label(8mm,16mm,[$y=x^3+x-1$],c:blue)
  label(8mm,23mm,[$y=4x-3$],c:red)
}))
#let cobweb=align(center,box(width:131mm,height:70mm,{
  let p(x,y)=(12mm + (x - 0.45)*130mm,61mm - (y - 0.45)*130mm)
  let g(x)=1/(1+x*x)
  let node(i)=p(i/200,g(i/200))
  line2(p(0.45,0.45),p(0.9,0.45),grey)
  line2(p(0.45,0.45),p(0.45,0.9),grey)
  line2(p(0.45,0.45),p(0.9,0.9),green,w:1pt)
  for k in (0.5,0.6,0.7,0.8,0.9){
    let (u,v)=p(k,k)
    label(u - 2.5mm,63mm,[#k])
    label(3mm,v - 1.5mm,[#k])
  }
  place(curve(stroke:1.35pt+blue,curve.move(node(90)),..range(91,181).map(i=>curve.line(node(i)))))
  let x=0.5
  let y=0.45
  for i in range(6) {
    let z=g(x)
    line2(p(x,y),p(x,z),red)
    line2(p(x,z),p(z,z),red)
    dot2(p(x,z),red)
    x=z
    y=z
  }
  dot2(p(0.6823278,0.6823278),green)
  label(81mm,10mm,[$y=1/(1+x^2)$],c:blue)
  label(81mm,20mm,[$y=x$],c:green)
  label(81mm,30mm,[Six steps from $x_0=0.5$],c:red)
  label(81mm,43mm,[Vertical · apply $g$])
  label(81mm,50mm,[Horizontal · copy to $x$])
}))
