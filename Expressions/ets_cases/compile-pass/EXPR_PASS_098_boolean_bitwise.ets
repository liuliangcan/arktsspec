function main(): void {
  let a = true & false
  arktest.assertTrue(!a)
  let b = true | false
  arktest.assertTrue(b)
  let c = true ^ false
  arktest.assertTrue(c)
}
