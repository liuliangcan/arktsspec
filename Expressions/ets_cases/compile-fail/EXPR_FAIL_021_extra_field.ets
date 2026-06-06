// @expect-error: extra field z
class Point_21e {
  x: number = 0
  y: number = 0
}
let p: Point_21e = { x: 1, y: 2, z: 3 }
