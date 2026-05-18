function main(): void {
  let x: Any = undefined
  let flag: boolean = false
  if (x) {
    flag = true
  }
  arktest.assertTrue(!flag)
}
