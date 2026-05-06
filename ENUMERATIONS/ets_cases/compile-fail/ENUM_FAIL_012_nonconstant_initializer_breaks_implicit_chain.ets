// @expect-error: Type of enumeration constants must be any integer or string type or explicitly defined and they must be of the same type.
function foo(): int {
  return 1
}

enum BrokenImplicitChain {
  A,
  B = foo(),
  C
}
