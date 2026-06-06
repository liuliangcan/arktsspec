// @expect-error: field type mismatch
class Point_22e {
  x: number = 0
  y: number = 0
}
let p: Point_22e = { x: "a", y: 2 }
