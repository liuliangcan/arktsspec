function main(): void {
  let b = 10.0 / 3
  arktest.assertTrue(b > 3.3 && b < 3.4)
  let c = 10 / 3.0
  arktest.assertTrue(c > 3.3 && c < 3.4)
}
