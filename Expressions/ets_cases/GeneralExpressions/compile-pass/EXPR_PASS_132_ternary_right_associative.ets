function main(): void {
  let value = false ? 1 : true ? 2 : 3
  arktest.assertTrue(value == 2)
}
