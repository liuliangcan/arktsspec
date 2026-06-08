// @expect-error: field does not exist
class Point_30 {
  x: number = 0
  y: number = 0
}
let p = new Point_30()
let z = p.z
