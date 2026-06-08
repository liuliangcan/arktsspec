function main(): void {
  let arr: number[] | null = [3, 4]
  let value = arr?.[1]
  arktest.assertTrue(value == 4)
}
