function main(): void {
  let a = 10
  a += 5
  arktest.assertTrue(a == 15)
  a -= 3
  arktest.assertTrue(a == 12)
  a *= 2
  arktest.assertTrue(a == 24)
  a /= 4
  arktest.assertTrue(a == 6)
  a %= 4
  arktest.assertTrue(a == 2)
  let b = 0xF0
  b &= 0x0F
  arktest.assertTrue(b == 0)
  b |= 0xFF
  arktest.assertTrue(b == 0xFF)
  b ^= 0xF0
  arktest.assertTrue(b == 0x0F)
  b <<= 4
  arktest.assertTrue(b == 0xF0)
  b >>= 4
  arktest.assertTrue(b == 0x0F)
}
