function main(): void {
  let arr1 = [1, 2, 3]
  let arr2 = [...arr1, 4, 5]
  arktest.assertTrue(arr2.length == 5)
  arktest.assertTrue(arr2[0] == 1 && arr2[4] == 5)
  let arr3 = [0, ...arr1]
  arktest.assertTrue(arr3[0] == 0 && arr3[1] == 1)
  let combined = [...arr1, ...arr2]
  arktest.assertTrue(combined.length == 8)
}
