function main(): void {
  let a = 10 - 3 - 2
  arktest.assertTrue(a == 5)
  let b = 100 / 10 / 2
  arktest.assertTrue(b == 5)
  let x: number, y: number, z: number
  x = y = z = 10
  arktest.assertTrue(x == 10 && y == 10 && z == 10)
  let c = false ? 1 : true ? 2 : 3
  arktest.assertTrue(c == 2)
}
