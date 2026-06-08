function main(): void {
  let a = 2 + 3 * 4
  arktest.assertTrue(a == 14)
  let b = (2 + 3) * 4
  arktest.assertTrue(b == 20)
  let c = 1 < 2 && 3 < 4
  arktest.assertTrue(c)
  let d: number, e: number
  e = d = 5
  arktest.assertTrue(d == 5 && e == 5)
  let f = 2 ** 3 ** 2
  arktest.assertTrue(f == 512)
}
