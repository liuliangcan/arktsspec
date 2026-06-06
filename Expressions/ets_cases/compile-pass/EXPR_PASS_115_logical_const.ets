function main(): void {
  const a = true && false
  arktest.assertTrue(!a)
  const b = true || false
  arktest.assertTrue(b)
  const c = !true
  arktest.assertTrue(!c)
}
