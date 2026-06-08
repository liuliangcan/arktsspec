function main(): void {
  let add = (a: number, b: number) => a + b
  let result = add(1, 2)
  arktest.assertTrue(result == 3)
  let isPositive = (n: number) => n > 0
  arktest.assertTrue(isPositive(5))
  arktest.assertTrue(!isPositive(-1))
}
