function main(): void {
  let a = true && true
  arktest.assertTrue(a)
  let b = true && false
  arktest.assertTrue(!b)
  let c = false && true
  arktest.assertTrue(!c)
}
