function main(): void {
  let a = 5
  let b = ++a
  arktest.assertTrue(a == 6 && b == 6)
  let c = 5
  let d = --c
  arktest.assertTrue(c == 4 && d == 4)
}
