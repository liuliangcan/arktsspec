function main(): void {
  let a = 2 ** 3
  arktest.assertTrue(a == 8)
  let b = 2 ** 0
  arktest.assertTrue(b == 1)
  let c = 2 ** -1
  arktest.assertTrue(c > 0.4 && c < 0.6)
}
