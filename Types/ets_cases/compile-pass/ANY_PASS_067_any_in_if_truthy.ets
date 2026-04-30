function main(): void {
  let x: Any = 1
  let flag: boolean = false
  if (x) {
    flag = true
  }
  arktest.assertTrue(flag)
}
