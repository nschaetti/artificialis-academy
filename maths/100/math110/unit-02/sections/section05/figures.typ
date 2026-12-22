#let blue=rgb("#195B91")
#let red=rgb("#AC431F")
#let ink=rgb("#53697A")
#let reflection=align(center,box(width:106mm,height:47mm,{
  let pt(x,y)=(4mm+x*9mm,43mm-y*9mm)
  let seg(a,b,c)=place(line(start:a,end:b,stroke:0.8pt+c))
  seg(pt(0,0),pt(4.6,0),ink)
  seg(pt(0,0),pt(0,4.6),ink)
  place(line(start:pt(0,0),end:pt(4.5,4.5),stroke:(paint:ink,dash:"dashed")))
  for (i,col) in (blue,red).enumerate(){
    let p(x,y)=if i==0 {pt(x,y)} else {pt(y,x)}
    for j in range(42) {seg(p(j/20,calc.pow(j/20,2)),p((j+1)/20,calc.pow((j+1)/20,2)),col)}
    seg(p(0.8,0.15),p(2.1,4.05),col)
    let (x,y)=p(1.5,2.25)
    place(dx:x - 1mm,dy:y - 1mm,circle(radius:1mm,fill:col))
  }
  place(dx:49mm,dy:6mm,text(fill:blue,weight:"bold")[$y=x^2$ at $(3/2,9/4)$])
  place(dx:49mm,dy:13mm,[Tangent slope $3$])
  place(dx:49mm,dy:24mm,text(fill:red,weight:"bold")[$y=sqrt(x)$ at $(9/4,3/2)$])
  place(dx:49mm,dy:31mm,[Tangent slope $1/3$])
  place(dx:49mm,dy:40mm,text(size:9pt,fill:ink)[Dashed mirror line $y=x$])
}))
#let cable=align(center,box(width:106mm,height:36mm,{
  let pt(x,y)=(53mm+15mm*x,31mm-15mm*y)
  for x in (-3,3) {
    place(line(start:pt(x,0),end:pt(x,2*(calc.cosh(1.5)-1)),stroke:2pt+ink))
  }
  place(line(start:pt(-3.3,0),end:pt(3.3,0),stroke:0.6pt+ink))
  let q(i)=pt(i/20,2*(calc.cosh(i/40)-1))
  for j in range(-60,60){place(line(start:q(j),end:q(j+1),stroke:1.5pt+blue))}
  let m=calc.sinh(1)
  let y=2*(calc.cosh(1)-1)
  place(line(start:pt(1.2,y - 0.8*m),end:pt(2.8,y+0.8*m),stroke:1pt+red))
  place(dx:82mm,dy:30mm-15mm*y,circle(radius:1mm,fill:red))
  place(dx:35mm,dy:5mm,text(fill:red)[Slope at $x=2$])
  place(dx:51mm,dy:32mm,[$0$])
}))
