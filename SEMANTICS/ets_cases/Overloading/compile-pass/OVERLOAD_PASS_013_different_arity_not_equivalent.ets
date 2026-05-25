function overloadPass013Value(p: int): string {
  return 'one:' + p.toString()
}

function overloadPass013Value(p: int, q: int): string {
  return 'two:' + (p + q).toString()
}

function main(): void {
  arktest.assertEQ(overloadPass013Value(1), 'one:1')
  arktest.assertEQ(overloadPass013Value(1, 2), 'two:3')
}
