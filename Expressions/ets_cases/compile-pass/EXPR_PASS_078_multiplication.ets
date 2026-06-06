function main(): void {
  let a = 3 * 4
  arktest.assertTrue(a == 12)
  let b = 2.5 * 2
  arktest.assertTrue(b > 4.9 && b < 5.1)
  let c = -3 * 4
  arktest.assertTrue(c == -12)
}
