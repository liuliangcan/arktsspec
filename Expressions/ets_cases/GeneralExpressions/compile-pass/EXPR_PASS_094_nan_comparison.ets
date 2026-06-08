function main(): void {
  let nan = NaN
  let a = nan == nan
  arktest.assertTrue(!a)
  let b = nan === nan
  arktest.assertTrue(!b)
  let c = nan != nan
  arktest.assertTrue(c)
}
