// Each axis is specified by its first tick, last tick and tick spacing.
#let graph(xs, ys, xlabel, ylabel, draw, width: 100mm, height: 53mm) = {
  let (xmin, xmax, dx) = xs
  let (ymin, ymax, dy) = ys
  let point(x, y) = (
    12mm + width * (x - xmin) / (xmax - xmin),
    8mm + height * (ymax - y) / (ymax - ymin),
  )
  let green = rgb("#21644b")
  let rust = rgb("#a4421c")
  let label(x, y, body, offset: (0mm, 0mm)) = {
    let (u, v) = point(x, y)
    place(top + left, dx: u + offset.at(0) - 6mm, dy: v + offset.at(1) - 1.7mm,
      box(width: 12mm, align(center, text(size: 9pt, body))))
  }
  let segment(a, b, stroke) = place(top + left, line(start: point(..a), end: point(..b), stroke: stroke))
  let dot(x, y, open: false, color: green) = {
    let (u, v) = point(x, y)
    place(top + left, dx: u - 1.1mm, dy: v - 1.1mm,
      circle(radius: 1.1mm, fill: if open { white } else { color }, stroke: 0.85pt + color))
  }
  let path(points, dashed: false) = {
    if dashed {
      segment(points.first(), points.last(), (paint: rust, thickness: 1.4pt, dash: "dashed"))
    } else {
      for (a, b) in points.slice(0, -1).zip(points.slice(1)) {
        segment(a, b, green + 1.4pt)
      }
    }
  }
  align(center, box(width: width + 22mm, height: height + 22mm)[
    #place(top + left, dx: 12mm, text(size: 9pt, weight: "bold", ylabel))
    #place(top + left, dx: 12mm, dy: height + 16mm,
      box(width: width, align(center, text(size: 9pt, weight: "bold", xlabel))))
    #let grid = 0.4pt + rgb("#cddbd5")
    #for x in range(xmin, xmax + 1, step: dx) {
      segment((x, ymin), (x, ymax), grid)
      label(x, ymin, str(x), offset: (0mm, 4mm))
    }
    #for y in range(ymin, ymax + 1, step: dy) {
      segment((xmin, y), (xmax, y), grid)
      label(xmin, y, str(y), offset: (-6mm, 0mm))
    }
    #segment((xmin, 0), (xmax, 0), 0.85pt + black)
    #segment((0, ymin), (0, ymax), 0.85pt + black)
    #draw(path, dot, label)
  ])
}
