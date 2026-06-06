function main(): void {
  let arr = [1, 2, 3, 4, 5]
  let first = arr[0]
  arktest.assertTrue(first == 1)
  let last = arr[arr.length - 1]
  arktest.assertTrue(last == 5)
  arr[2] = 10
  arktest.assertTrue(arr[2] == 10)
}
