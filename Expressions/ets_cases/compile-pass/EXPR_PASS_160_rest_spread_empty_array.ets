function sum_160(...values: number[]): number {
  let result = 0
  for (let v of values) {
    result += v
  }
  return result
}

function main(): void {
  let empty: number[] = []
  arktest.assertTrue(sum_160(...empty) == 0)
}
