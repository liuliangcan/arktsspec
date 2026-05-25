function overloadPass001Value(p: int): int {
  return p + 1
}

function overloadPass001Value(p: string): string {
  return p + '_ok'
}

function main(): void {
  arktest.assertEQ(overloadPass001Value(1), 2)
  arktest.assertEQ(overloadPass001Value('ark'), 'ark_ok')
}
