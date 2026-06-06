function main(): void {
  let a = 1
  let result = a > 0 ? "positive" : a < 0 ? "negative" : "zero"
  arktest.assertTrue(result == "positive")
}
