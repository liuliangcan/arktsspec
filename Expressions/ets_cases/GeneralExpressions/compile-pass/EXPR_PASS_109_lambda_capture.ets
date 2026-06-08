function main(): void {
  let multiplier = 2
  let multiply = (x: number): number => x * multiplier
  let result = multiply(5)
  arktest.assertTrue(result == 10)
}
