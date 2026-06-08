function main(): void {
  let a = 5 - 3
  arktest.assertTrue(a == 2)
  let b = 1.5 - 0.5
  arktest.assertTrue(b > 0.9 && b < 1.1)
  let c = 10 - 3.5
  arktest.assertTrue(c > 6.4 && c < 6.6)
}
