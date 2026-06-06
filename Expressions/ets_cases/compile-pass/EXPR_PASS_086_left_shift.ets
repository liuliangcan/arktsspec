function main(): void {
  let a = 1 << 3
  arktest.assertTrue(a == 8)
  let b = 1 << 31
  arktest.assertTrue(b != 0)
}
