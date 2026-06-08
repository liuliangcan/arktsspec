// @expect-error: enum initializer is not a compile-time constant
let x = 5
enum E {
  A = x,
  B
}
