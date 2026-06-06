function main(): void {
  let readonly_arr: readonly number[] = [1, 2, 3]
  arktest.assertTrue(readonly_arr.length == 3)
  arktest.assertTrue(readonly_arr[0] == 1)
}
