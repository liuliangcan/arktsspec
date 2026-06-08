function main(): void {
  let a = true ? 1 : 2
  arktest.assertTrue(a == 1)
  let b = false ? 1 : 2
  arktest.assertTrue(b == 2)
}
