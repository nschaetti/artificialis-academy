#import "../section01/figures.typ": line2, dot2, label, grey, blue, green, red

// Nested intervals for H(t) = t^3 - 2t^2, with x = 2.
#let rolle-steps = align(center, box(width: 141mm, height: 40mm, {
  let x(i) = 35mm + 30mm * i
  for (i, name) in ([$0$], [$xi=2/3$], [$c=4/3$], [$2$]).enumerate() {
    place(dx:x(i) - 10mm, dy:0mm, box(width:20mm, align(center,text(size:9pt, name))))
    let bottom = (25mm, 33mm, 24mm, 14mm).at(i)
    place(line(start:(x(i),8mm), end:(x(i),bottom), stroke:(paint:grey, thickness:0.45pt, dash:"dotted")))
  }
  for (row, name, col) in ((0,[$H=0$],blue),(1,[$H'=0$],green),(2,[$H''=0$],red)) {
    let y = 14mm + row*10mm
    label(6mm,y - 2mm,name,c:col)
    if row < 2 {
      line2((x(0),y),(x(3 - row),y),col)
      dot2((x(0),y),col)
    }
    dot2((x(3 - row),y),col)
  }
}))
