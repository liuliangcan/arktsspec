function main(): void {
  let f: (p: int, ...rest: int[]) => int = (p: int, ...rest: int[]): int => p + rest[0]
  arktest.assertEQ(f(9, 1), 10)
}
