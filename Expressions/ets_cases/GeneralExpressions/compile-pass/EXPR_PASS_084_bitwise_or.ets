function main(): void {
  let a = 5 | 3
  arktest.assertTrue(a == 7)
  let b = 0xF0 | 0x0F
  arktest.assertTrue(b == 255)
}
