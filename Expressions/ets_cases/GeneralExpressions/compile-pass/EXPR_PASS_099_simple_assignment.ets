function main(): void {
  let a: number
  a = 5
  arktest.assertTrue(a == 5)
  let x: number, y: number, z: number
  x = y = z = 10
  arktest.assertTrue(x == 10 && y == 10 && z == 10)
}
