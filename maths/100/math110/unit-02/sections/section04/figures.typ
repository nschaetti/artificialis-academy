#let blue=rgb("#225B94")
#let green=rgb("#13654F")
#let rust=rgb("#A63E15")

#let node(name,value,colour) = block(width:32mm,height:18mm,radius:2pt,
  fill:colour.lighten(92%),stroke:0.65pt+colour,
  align(center+horizon,stack(dir:ttb,spacing:2pt,
    text(size:9pt,fill:colour,weight:"bold",name),value)))

#let link(body)=block(width:16mm,height:18mm,
  align(center+horizon,stack(dir:ttb,spacing:0pt,text(size:9pt,body),[$arrow.r.long$])))

#let path(rates:false) = align(center,grid(columns:5,
  node([Time],if rates {[$1$ s]} else {[$t$]},blue),
  link(if rates {[$2$]} else {[$g$]}),
  node([Side length],if rates {[$3$ cm]} else {[$u$]},green),
  link(if rates {[$6$]} else {[$f$]}),
  node([Area],if rates {[$9$ cm²]} else {[$A$]},rust)))

#let nested = align(center,grid(columns:7,align:center+horizon,
  ..([$x$],[$arrow.r$],[$x^2+1$],[$arrow.r$],[$sqrt(x^2+1)$],[$arrow.r$],[$(2+sqrt(x^2+1))^3$]).enumerate().map(pair=>{
    let (i,c)=pair
    if calc.odd(i) {block(width:8mm,align(center,c))} else {
      block(inset:2.5mm,fill:rgb("#E6EFF8"),radius:2pt,c)
    }
  })))
