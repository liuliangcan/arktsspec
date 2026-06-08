function main(): void {
  let a = +0
  let b = -0
  let c = a == b
  arktest.assertTrue(c)
  let d = a === b
  arktest.assertTrue(d)
}
