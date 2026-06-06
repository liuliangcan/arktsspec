function main(): void {
  let flag = true
  let value: string | number = flag ? "yes" : 1
  arktest.assertTrue(value == "yes")
}
