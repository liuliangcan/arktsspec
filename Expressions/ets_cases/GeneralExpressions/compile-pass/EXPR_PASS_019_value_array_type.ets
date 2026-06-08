function main(): void {
  let value1: ValueArray<int> = [1, 2]
  arktest.assertTrue(value1.length == 2)
  let value2: ValueArray<double> = [1.0, 2.0]
  arktest.assertTrue(value2.length == 2)
}
