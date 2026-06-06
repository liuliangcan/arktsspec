function main(): void {
  let evaluated = false
  let result = true ? 1 : (evaluated = true)
  arktest.assertTrue(result == 1)
  arktest.assertTrue(!evaluated)
}
