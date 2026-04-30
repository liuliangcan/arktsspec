// Expected: compile fail
function foo(): int {
  return 1
}

enum BrokenImplicitChain {
  A,
  B = foo(),
  C
}

