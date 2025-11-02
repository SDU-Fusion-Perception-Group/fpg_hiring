#import "@preview/cetz:0.2.2"
#cetz.canvas({
  import cetz.draw: *
  let rt = (0,0)
  let len = 1
  line((x: -len), (x: len), stroke: .5pt + blue)
  mark(rt, (len + .1, 0), symbol: ">", fill: blue, stroke: blue + .1pt)
  line((y: -len), (y: len), stroke: .5pt + red)
  mark(rt, (0, len + .1), symbol: ">", fill: red, stroke: red + .1pt)
  line((z: -len), (z: len), stroke: .5pt + green)
  mark(rt, (z: len + .1), symbol: ">", fill: green, stroke: green + .1pt)
  circle(rt, radius: .5pt)
})
