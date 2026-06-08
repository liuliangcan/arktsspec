function main(): void {
  const a = 1 + 2
  arktest.assertTrue(a == 3)
  const b = 10 - 3
  arktest.assertTrue(b == 7)
  const c = 4 * 5
  arktest.assertTrue(c == 20)
  const d = 15 / 3
  arktest.assertTrue(d == 5)
  const e = 17 % 5
  arktest.assertTrue(e == 2)
  const f = 2 ** 10
  arktest.assertTrue(f == 1024)
}
