function main(): void {
  const a = 5 & 3
  arktest.assertTrue(a == 1)
  const b = 5 | 3
  arktest.assertTrue(b == 7)
  const c = 5 ^ 3
  arktest.assertTrue(c == 6)
  const d = ~5
  arktest.assertTrue(d == -6)
  const e = 1 << 3
  arktest.assertTrue(e == 8)
  const f = 8 >> 2
  arktest.assertTrue(f == 2)
}
