function main(): void {
  let a = 10 % 3
  arktest.assertTrue(a == 1)
  let b = -10 % 3
  arktest.assertTrue(b == -1)
  let c = 10 % -3
  arktest.assertTrue(c == 1)
  let d = -10.5 % 3
  arktest.assertTrue(d > -1.6 && d < -1.4)
}
