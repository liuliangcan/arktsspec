function main(): void {
  let a = 5 ^ 3
  arktest.assertTrue(a == 6)
  let b = 0xFF ^ 0xFF
  arktest.assertTrue(b == 0)
}
