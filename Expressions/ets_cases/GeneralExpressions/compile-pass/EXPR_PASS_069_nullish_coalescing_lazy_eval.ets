function main(): void {
  let evaluated = false
  let result = "value" ?? (evaluated = true)
  arktest.assertTrue(result == "value")
  arktest.assertTrue(!evaluated)
}
