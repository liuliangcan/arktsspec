function main(): void {
  let value: long = 100
  let result: short = value.toShort()
  arktest.assertTrue(result == 100)
}
