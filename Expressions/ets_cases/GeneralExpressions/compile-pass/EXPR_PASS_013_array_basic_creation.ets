function main(): void {
  let arr1: number[] = [1, 2, 3]
  arktest.assertTrue(arr1.length == 3)
  arktest.assertTrue(arr1[0] == 1)
  let arr2: string[] = ["a", "b", "c"]
  arktest.assertTrue(arr2.length == 3)
  let arr3: boolean[] = [true, false]
  arktest.assertTrue(arr3.length == 2)
  let arr4: number[] = [1, 2, 3,]
  arktest.assertTrue(arr4.length == 3)
}
