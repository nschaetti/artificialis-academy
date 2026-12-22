#let ink = rgb("#225B94")
#let guide = (paint:rgb("#A63E15"),dash:"dashed",thickness:0.8pt)
#let segment(a,b,pen:0.45pt) = place(top+left,line(start:a,end:b,stroke:pen))
#let lab(x,y,body) = place(top+left,dx:x*1mm,dy:y*1mm,text(size:8pt,body))

// Draw branches separately. No segment joins points across a pole.
#let panel-plot(power,offset:0) = block(width:61mm,height:54mm,{
  let p(x,y) = ((29+6*x)*1mm,(23-5*y)*1mm)
  segment(p(-4.4,0),p(4.5,0))
  segment(p(0,-4.2),p(0,4.2),pen:guide)
  lab(57,22,[$x$])
  lab(30,0,[$y$])
  for k in (-4,-2,2,4) {
    segment(p(k,-0.1),p(k,0.1))
    segment(p(-0.09,k),p(0.09,k))
    lab(28+6*k,if k < 0 and power==1 {18.5} else {24},str(k))
    lab(if k < 0 {31} else if power==2 {19} else {24},21.5-5*k,str(k))
  }
  if offset!=0 {segment(p(-4.4,offset),p(4.4,offset),pen:guide)}
  for s in (-1,1) {
    let start = if power==2 {0.5} else {1/(4-s*offset)}
    let point(i) = {
      let x=s*(start+(4.25-start)*i/220)
      p(x,offset+1/calc.pow(x,power))
    }
    place(top+left,curve(curve.move(point(0)),..range(1,221).map(i=>curve.line(point(i))),stroke:1.1pt+ink))
  }
  place(top+left,dy:46mm,block(width:58mm,align(center,if offset!=0 {[$y=1+1/x$]} else if power==1 {[$y=1/x$]} else {[$y=1/x^2$]})))
})
#let poles = align(center,grid(columns:2,gutter:4mm,panel-plot(1),panel-plot(2)))
#let slant = align(center,block(width:108mm,height:58mm,{
  let p(x,y)=((53+9*x)*1mm,(32-4*y)*1mm)
  segment(p(-5.5,0),p(5.5,0))
  segment(p(0,-5.7),p(0,7))
  segment(p(-5.5,-4.5),p(5.5,6.5),pen:guide)
  for s in (-1,1) {
    let point(i)={
      let x=s*(0.18+5.12*i/300)
      p(x,x+1+1/x)
    }
    place(top+left,curve(curve.move(point(0)),..range(1,301).map(i=>curve.line(point(i))),stroke:1.1pt+ink))
    for k in (2,4) {
      segment(p(s*k,-0.15),p(s*k,0.15))
      lab(51+9*s*k,33,str(s*k))
    }
  }
  lab(103,31,[$x$])
  lab(54,1,[$y$])
  lab(69,3,[$y=x+1$])
  lab(47,26,[$1$])
}))
