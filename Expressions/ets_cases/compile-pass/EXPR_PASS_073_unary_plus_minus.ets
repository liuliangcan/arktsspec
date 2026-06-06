function main(): void {
  let a = 5
  let b = +a
  arktest.assertTrue(b == 5)
  let c = -a
  arktest.assertTrue(c == -5)
  let x: byte = 5
  let y = +x
  arktest.assertTrue(y == 5)
}
