#import "../section01/figures.typ": line2, dot2, label, grey, blue, red
// Base-ten logarithms of the absolute errors measured by Code 6.1.
#let samples=(
  (-1.28643234, -2.77793411),
  (-2.29958114, -4.77814908),
  (-3.30088522, -6.77815121),
  (-4.30101552, -8.77809313),
  (-5.30102939, -10.91713140),
  (-6.30106284, -10.57258714),
  (-7.30597706, -9.27872055),
  (-8.21627711, -8.21627711),
  (-7.08228254, -7.56496480),
  (-7.08228254, -7.08228254),
  (-7.08228254, -7.08228254),
  (-4.05109539, -4.47639098),
  (-3.09730223, -3.61231423),
  (-3.09730223, -3.09730223),
  (-0.95772768, -1.26191841),
  (0.00000000, -0.35174883),
  (0.00000000, 0.00000000),
)
#let error-plot=align(center,box(width:142mm,height:72mm,{
  let pt(k,v)=(19mm + (k - 1)*7.25mm,11mm - v*3.8mm)
  label(2mm,0mm,[Absolute error])
  line2((58mm,2mm),(65mm,2mm),red)
  label(67mm,0mm,[Forward],c:red)
  line2((95mm,2mm),(102mm,2mm),blue)
  label(104mm,0mm,[Central],c:blue)
  for y in (0,-3,-6,-9,-12) {
    line2(pt(1,y),pt(17,y),rgb("#CAD5DE"),w:0.45pt)
    label(3mm,9mm - y*3.8mm,[$10^(#y)$])
  }
  for k in range(1,18,step:2) {
    label(17.5mm + (k - 1)*7.25mm,59mm,[#k])
  }
  label(40mm,65mm,[Step index $k$  (step size $h=10^(-k)$)])
  for (j,col) in (red,blue).enumerate() {
    let point(i)=pt(i + 1,samples.at(i).at(j))
    for i in range(17) {
      if i>0 {line2(point(i - 1),point(i),col,w:1pt)}
      dot2(point(i),col)
    }
  }
}))
