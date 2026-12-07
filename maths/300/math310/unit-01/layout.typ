#import "../../../../template/unit.typ": *
#let book(body, workbook: false) = {
  show: unit.with(course: "MATH310", course-title: if workbook { "Differential Geometry / Exercise Book" } else { "Differential Geometry" }, title: if workbook { "Maps, Coordinates and Curved Spaces / Exercise Book" } else { "Maps, Coordinates and Curved Spaces" })
  body
}
#let cover(workbook: false) = {
  v(16mm)
  kicker[THE ARTIFICIALIS ACADEMY]
  v(13mm)
  line(length: 100%, stroke: 1.2pt + accent)
  v(6mm)
  kicker[MATH310 / DIFFERENTIAL GEOMETRY / UNIT 1]
  v(6mm)
  text(font: heading-font, weight: "bold", size: 32pt)[Maps, Coordinates and Curved Spaces]
  v(5mm)
  text(size: 17pt, fill: muted)[#if workbook [Exercise Book] else [Course Text]]
  v(8mm)
  image("figures/cover.svg", width: 100%, alt: "A gridded sphere next to a plane grid, suggesting the problem of transferring measurements from a curved world to a map.")
  v(1fr)
  text(size: 12pt, style: "italic")[A lifetime of learning, from foundations to frontiers.]
}
#let sub(title) = heading(level: 3, numbering: none, outlined: false, title)
#let endlink(id) = [#v(2mm)#link(label(id))[Check the activities and exercises →]]
#let response(id) = [#metadata(none) #label(id)]
#let task(id, title, body) = prompt(id, title, body)
