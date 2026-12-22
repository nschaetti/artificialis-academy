#let blue=rgb("#195B91")
#let red=rgb("#A33D17")
#let green=rgb("#126651")
#let grey=rgb("#63798B")

#let bends=align(center,box(width:140mm,height:62mm,{
  let p(x,y)=(70mm + x*29mm,31mm - y*10mm)
  let seg(a,b,c,w:0.6pt)=place(line(start:a,end:b,stroke:w+c))
  let q(i)={
    let x=i/50
    p(x,x*x*x - 3*x)
  }
  seg(p(-2.25,0),p(2.25,0),grey)
  seg(p(0,-2.65),p(0,2.65),grey)
  for j in (-1,1){
    place(line(start:p(j,0),end:p(j,-2*j),stroke:(paint:grey,dash:"dashed")))
    seg(p(j - 0.35,-2*j),p(j + 0.35,-2*j),red,w:1pt)
  }
  for i in range(-100,100) {seg(q(i),q(i+1),if i < 0 {blue} else {green},w:1.45pt)}
  for j in (-1,0,1){
    let (a,b)=p(j,-2*j)
    place(dx:a - 0.9mm,dy:b - 0.9mm,circle(radius:0.9mm,fill:if j==0 {grey} else {red}))
  }
  place(dx:32mm,dy:3mm,[$(-1,2)$])
  place(dx:92mm,dy:54mm,[$(1,-2)$])
  place(dx:73mm,dy:24mm,[$(0,0)$])
  place(dx:136mm,dy:29mm,[$x$])
  place(dx:5mm,dy:55mm,text(fill:blue,size:10pt)[Concave down])
  place(dx:101mm,dy:2mm,text(fill:green,size:10pt)[Concave up])
}))

#let signs(rows)=align(center,table(columns:6,align:center,inset:5pt,stroke:none,
  fill:(i,j)=>if calc.even(j){rgb("#E8F1FA")},..rows))
