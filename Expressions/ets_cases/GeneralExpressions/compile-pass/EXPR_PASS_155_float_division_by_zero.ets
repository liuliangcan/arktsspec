function main(): void {
  let positive = 1.0 / 0.0
  let negative = -1.0 / 0.0
  arktest.assertTrue(positive > 0.0)
  arktest.assertTrue(negative < 0.0)
}
