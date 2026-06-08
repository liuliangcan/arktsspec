function main(): void {
  let result: short = (1000.9).toShort()
  arktest.assertTrue(result == 1000)
}
