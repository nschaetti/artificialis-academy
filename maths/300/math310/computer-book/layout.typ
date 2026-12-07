#import "../../../../template/unit.typ": *
#let computer(body) = {
  show: unit.with(course: "MATH310 / CB", course-title: "Differential Geometry / Computer Book", title: "Computer Book / Getting started with Geomstats")
  body
}
#let sub(title) = heading(level: 3, numbering: none, outlined: false, title)
#let code(file, tag, size: 9.2pt) = {
  let content = read("labs/" + file).split("# %% [" + tag + "]").at(1).split("# %%").first().trim()
  block(fill: rgb("#F3F6F5"), inset: 8pt, width: 100%, breakable: true)[
    #set text(font: "DejaVu Sans Mono", size: size)
    #raw(content, lang: "python", block: true)
  ]
}
#let output(body) = block(stroke: (left: .8pt + accent), inset: (left: 8pt))[#text(size: 10pt, fill: muted, body)]
#let answer(id) = [#metadata(none) #label(id)]
#let check(id) = [#link(label(id))[Check the worked answers →]]
