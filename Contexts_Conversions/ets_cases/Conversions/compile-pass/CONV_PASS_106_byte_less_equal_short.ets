function main(): void {
  let b: byte = 1
  let s: short = 1
  let result: boolean = b <= s
  arktest.assertTrue(result == true)
}
