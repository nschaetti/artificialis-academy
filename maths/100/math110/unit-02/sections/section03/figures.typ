#let area-change = align(center,block(width:120mm,height:59mm,{
  let cell(x,y,w,h,bg,c) = place(top+left,dx:x*1mm,dy:y*1mm,
    block(width:w*1mm,height:h*1mm,fill:rgb(bg),stroke:0.55pt+rgb("#34536B"),
      align(center+horizon,c)))
  let tag(x,y,c) = place(top+left,dx:x*1mm,dy:y*1mm,text(size:10pt,c))
  cell(18,19,60,31,"#E6F0FA",[$u v$])
  cell(78,19,26,31,"#BDE5D9",[$v Delta u$])
  cell(18,6,60,13,"#BDE5D9",[$u Delta v$])
  cell(78,6,26,13,"#F6D3A9",[$Delta u Delta v$])
  tag(10,32,[$v$])
  tag(7,10,[$Delta v$])
  tag(47,52,[$u$])
  tag(88,52,[$Delta u$])
}))
