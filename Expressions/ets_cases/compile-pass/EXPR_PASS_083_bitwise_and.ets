function main(): void {
  let a = 5 & 3
  arktest.assertTrue(a == 1)
  let b = 0xFF & 0x0F
  arktest.assertTrue(b == 15)
}
