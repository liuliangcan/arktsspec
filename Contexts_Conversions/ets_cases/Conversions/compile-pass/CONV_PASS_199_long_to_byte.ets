function main(): void {
  let value: long = 10
  let result: byte = value.toByte()
  arktest.assertTrue(result == 10)
}
