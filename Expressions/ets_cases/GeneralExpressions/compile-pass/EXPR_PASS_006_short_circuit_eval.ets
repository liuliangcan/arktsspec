function main(): void {
  let evaluated = false
  let result1 = true || (evaluated = true)
  arktest.assertTrue(result1)
  arktest.assertTrue(!evaluated)

  evaluated = false
  let result2 = false && (evaluated = true)
  arktest.assertTrue(!result2)
  arktest.assertTrue(!evaluated)

  evaluated = false
  let result3 = false || (evaluated = true)
  arktest.assertTrue(result3)
  arktest.assertTrue(evaluated)

  evaluated = false
  let result4 = true && (evaluated = true)
  arktest.assertTrue(result4)
  arktest.assertTrue(evaluated)
}
