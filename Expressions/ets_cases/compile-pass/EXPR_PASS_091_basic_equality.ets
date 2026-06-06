function main(): void {
  let a = 5 == 5
  arktest.assertTrue(a)
  let b = 5 == 6
  arktest.assertTrue(!b)
  let c = 5 != 5
  arktest.assertTrue(!c)
  let d = 5 != 6
  arktest.assertTrue(d)
}
