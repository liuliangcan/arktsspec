function main(): void {
  let matrix: number[][] = [[1, 2], [3, 4]]
  matrix[1][0] = 9
  arktest.assertTrue(matrix[1][0] == 9)
}
