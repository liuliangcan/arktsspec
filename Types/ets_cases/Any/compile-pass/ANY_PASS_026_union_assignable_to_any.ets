function main(): void {
  let u: int | string = 1
  let x: Any = u
  arktest.assertTrue(x == 1)
}
