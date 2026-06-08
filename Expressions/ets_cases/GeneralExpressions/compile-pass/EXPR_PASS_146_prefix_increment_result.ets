function main(): void {
  let x = 3
  let now = ++x
  arktest.assertTrue(now == 4)
  arktest.assertTrue(x == 4)
}
