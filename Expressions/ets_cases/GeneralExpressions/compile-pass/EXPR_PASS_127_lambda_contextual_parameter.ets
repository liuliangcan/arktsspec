function apply_127(f: (n: number) => number, value: number): number {
  return f(value)
}

function main(): void {
  let result = apply_127(n => n + 1, 4)
  arktest.assertTrue(result == 5)
}
