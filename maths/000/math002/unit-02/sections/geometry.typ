// Coordinates are millimetres from the top left. Positive turns are anticlockwise.
#let ink = rgb("#21644b")
#let accent = rgb("#a4421c")
#let diagram(height, draw, width: 112) = {
  let pos(p) = (p.at(0)*1mm, p.at(1)*1mm)
  let polar(p,r,a) = (p.at(0)+r*calc.cos(a*1deg), p.at(1)-r*calc.sin(a*1deg))
  let edge(a,b,c: ink, dashed: false) = place(top+left, line(
    start: pos(a), end: pos(b),
    stroke: if dashed { (paint:c,thickness:0.85pt,dash:"dashed") } else { c+1.15pt }))
  let mark(p,body) = place(top+left,dx:pos(p).first()-7mm,dy:pos(p).last()-2.3mm,
    box(width:14mm,align(center,text(size:10pt,body))))
  let dot(p) = place(top+left,dx:pos(p).first()-0.85mm,dy:pos(p).last()-0.85mm,
    circle(radius:0.85mm,fill:ink))
  let arrow(p,a) = {
    for d in (155,205) { edge(p,polar(p,3,a+d)) }
  }
  let arc(p,r,a,b,c:accent) = {
    let n=calc.ceil(calc.abs(b - a)/5)
    for i in range(n) {
      edge(polar(p,r,a+(b - a)*i/n),polar(p,r,a+(b - a)*(i+1)/n),c:c)
    }
  }
  align(center,box(width:width*1mm,height:height*1mm,
    draw(edge,mark,dot,arrow,arc,polar)))
}
