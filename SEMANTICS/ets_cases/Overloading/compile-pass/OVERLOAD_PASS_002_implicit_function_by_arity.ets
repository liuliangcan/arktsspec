function overloadPass002Value(): int {
  return 2
}

function overloadPass002Value(p: int): int {
  return p + 2
}

function main(): void {
  arktest.assertEQ(overloadPass002Value(), 2)
  arktest.assertEQ(overloadPass002Value(3), 5)
}
