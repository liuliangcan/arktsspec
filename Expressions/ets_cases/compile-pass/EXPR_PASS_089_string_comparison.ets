function main(): void {
  let a = "a" < "b"
  arktest.assertTrue(a)
  let b = "abc" < "abd"
  arktest.assertTrue(b)
  let c = "abc" < "ab"
  arktest.assertTrue(!c)
}
