function main(): void {
  let x: Any = null
  let flag: boolean = false
  if (x) {
    flag = true
  }
  arktest.assertTrue(!flag)
}
