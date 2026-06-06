function main(): void {
  let b: byte = 5
  let s: short = 3
  let result: int = b | s
  arktest.assertTrue(result == 7)
}
