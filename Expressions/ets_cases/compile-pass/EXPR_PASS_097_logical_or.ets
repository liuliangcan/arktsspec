function main(): void {
  let a = true || false
  arktest.assertTrue(a)
  let b = false || true
  arktest.assertTrue(b)
  let c = false || false
  arktest.assertTrue(!c)
}
