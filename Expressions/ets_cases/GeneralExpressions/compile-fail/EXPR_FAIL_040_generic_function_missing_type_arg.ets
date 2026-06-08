// @expect-error: generic function requires explicit type argument
function gen<T>(x: T): T {
  return x
}
let f = gen
