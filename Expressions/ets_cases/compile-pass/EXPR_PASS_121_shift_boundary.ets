function main(): void {
  let a = 1 << 0
  arktest.assertTrue(a == 1)
  let b = 1 << 31
  arktest.assertTrue(b != 0)
}
