function main(): void {
  let readonly_arr: readonly number[] = [1, 2, 3]
  let copied = [...readonly_arr]
  arktest.assertTrue(copied.length == 3)
  arktest.assertTrue(copied[0] == 1)
}
