function main(): void {
  let maxInt = 2147483647
  let minInt = -2147483648
  arktest.assertTrue(maxInt == 2147483647)
  arktest.assertTrue(minInt == -2147483648)
  let inf = 1.0 / 0.0
  arktest.assertTrue(inf > 0)
  let negInf = -1.0 / 0.0
  arktest.assertTrue(negInf < 0)
  let nan = 0.0 / 0.0
  arktest.assertTrue(nan != nan)
}
