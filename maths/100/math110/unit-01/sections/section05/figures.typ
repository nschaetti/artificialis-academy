#let blue = rgb("#225B94")
#let rust = rgb("#A63E15")
#let seg(a,b,pen:0.55pt) = place(top+left,line(start:a,end:b,stroke:pen))
#let tag(x,y,body,ink:black) = place(top+left,dx:x*1mm,dy:y*1mm,text(size:9pt,fill:ink,body))

// Local window in input and output coordinates, centred at (2,7).
#let bands = align(center,block(width:126mm,height:68mm,{
  let p(x,y)=((63+42*(x - 2))*1mm,(30-8*(y - 7))*1mm)
  place(top+left,dx:21mm,dy:18mm,rect(width:84mm,height:24mm,fill:rgb("#FCE6D2")))
  place(top+left,dx:42mm,dy:6mm,rect(width:42mm,height:48mm,fill:rgb("#DEEDFA")))
  place(top+left,dx:42mm,dy:18mm,rect(width:42mm,height:24mm,fill:rgb("#C7E5DD")))
  for s in (-1,1) {
    let x=2+s*0.5
    let y=7+s*1.5
    seg(p(x,4),p(x,10),pen:(paint:blue,dash:"dashed",thickness:0.7pt))
    seg(p(1,y),p(3,y),pen:(paint:rust,dash:"dashed",thickness:0.7pt))
  }
  seg(p(1,4),p(3,4))
  seg(p(1,4),p(1,10))
  seg(p(1,7),p(3,7),pen:0.5pt+gray)
  seg(p(2,4),p(2,10),pen:0.5pt+gray)
  seg(p(1,4),p(3,10),pen:1.2pt+black)
  seg(p(1.5,5.5),p(2.5,8.5),pen:1.8pt+rgb("#116555"))
  for s in (-1,1) {
    place(top+left,dx:(62+21*s)*1mm,dy:(29-12*s)*1mm,circle(radius:1mm,fill:white,stroke:0.8pt+black))
  }
  tag(5,16.5,[$8.5$],ink:rust)
  tag(14,28.5,[$7$])
  tag(5,40.5,[$5.5$],ink:rust)
  tag(39,55,[$1.5$],ink:blue)
  tag(62,55,[$2$])
  tag(81,55,[$2.5$],ink:blue)
  tag(106,54,[$x$])
  tag(15,2,[$y$])
  tag(89,1,[$y=3x+1$])
  tag(48,61,[$delta=0.5$],ink:blue)
  tag(107,22,[$epsilon=1.5$],ink:rust)
}))
