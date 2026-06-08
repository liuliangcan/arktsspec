function main(): void {
  let x = 3
  let old = x++
  arktest.assertTrue(old == 3)
  arktest.assertTrue(x == 4)
}
