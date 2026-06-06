function sum(...nums: number[]): number {
  let total: number = 0
  for (let n of nums) {
    total += n
  }
  return total
}
function main(): void {
  let nums = [1, 2, 3, 4]
  let result = sum(...nums)
  arktest.assertTrue(result == 10)
}
