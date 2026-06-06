// @expect-error: Type 'int' is not assignable to type 'byte'.
function foo(): byte {
  let i: int = 300
  return i
}
