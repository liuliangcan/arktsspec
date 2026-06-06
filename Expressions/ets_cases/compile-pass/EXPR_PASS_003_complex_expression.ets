function main(): void {
  let result = 1 + 2 * 3 > 5 && 10 / 2 == 5 || false
  arktest.assertTrue(result)
  let shift = 1 << 2 + 1
  arktest.assertTrue(shift == 8)
  let bitwise = 5 & 3 | 2
  arktest.assertTrue(bitwise == 3)
}
