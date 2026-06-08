function main(): void {
  let a = 8 >> 3
  arktest.assertTrue(a == 1)
  let b = -8 >> 3
  arktest.assertTrue(b == -1)
  let c = -8 >>> 3
  arktest.assertTrue(c > 0)
}
