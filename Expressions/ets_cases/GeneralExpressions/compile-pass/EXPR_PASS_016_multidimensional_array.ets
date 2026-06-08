function main(): void {
  let matrix: number[][] = [
    [1, 2],
    [3, 4]
  ]
  arktest.assertTrue(matrix.length == 2)
  arktest.assertTrue(matrix[0][0] == 1)
  arktest.assertTrue(matrix[1][1] == 4)
}
