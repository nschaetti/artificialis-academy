// A cell is identified by its column and row, starting at (0,0).
// Draw each edge once, even when two cells share it.
#let sticks(cells, side: 10mm, shared: false, checked: false) = {
  let w = cells.map(c => c.first()).sorted().last() + 1
  let h = cells.map(c => c.last()).sorted().last() + 1
  let edges = ()
  for (x,y) in cells {
    edges.push((x,y,true))
    edges.push((x,y + 1,true))
    edges.push((x,y,false))
    edges.push((x + 1,y,false))
  }
  block(width:w*side, height:h*side, {
    if checked {
      for (x,y) in cells {
        place(top+left,dx:x*side,dy:y*side,rect(width:side,height:side,stroke:none,fill:if calc.even(x+y) {rgb("#67a68b")} else {rgb("#f1f7f3")}))
      }
    }
    for edge in edges.dedup() {
      let (x,y,flat) = edge
      let colour = if shared and edges.filter(e=>e==edge).len()==2 {rgb("#b55423")} else {rgb("#235b46")}
      let d = if flat {(side,0pt)} else {(0pt,side)}
      place(top+left,dx:x*side,dy:y*side,line(
        start:(0pt,0pt),end:d,stroke:(paint:colour,thickness:1.7pt,cap:"round")))
      place(top+left,dx:x*side + d.first()*0.82 - 1.7pt,dy:y*side + d.last()*0.82 - 1.7pt,
        circle(radius:1.7pt,fill:colour))
    }
  })
}
#let row(n) = range(n).map(i => (i,0))
#let bend = ((0,0),(0,1),(1,1),(2,1))
#let square = ((0,0),(0,1),(1,0),(1,1))
#let diagrams(..items) = align(center,grid(
  columns:items.pos().len(),column-gutter:9mm,row-gutter:3mm,
  align:center+horizon,
  ..items.pos().map(it=>it.first()),..items.pos().map(it=>it.last()),
))
