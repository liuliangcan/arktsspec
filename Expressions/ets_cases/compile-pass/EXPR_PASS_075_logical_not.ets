function main(): void {
  let a = true
  let b = !a
  arktest.assertTrue(!b)
  let c = false
  let d = !c
  arktest.assertTrue(d)
}
