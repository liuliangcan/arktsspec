function main(): void {
  let b: byte = 3
  let s: short = 4
  let result: int = b * s
  arktest.assertTrue(result == 12)
}
