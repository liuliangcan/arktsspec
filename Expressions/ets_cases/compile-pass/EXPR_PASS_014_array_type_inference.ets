function main(): void {
  let a = [1, 2, 3]
  arktest.assertTrue(a.length == 3)
  let b = [1, 2.5, 3]
  arktest.assertTrue(b.length == 3)
  let c = ["a", 1, true]
  arktest.assertTrue(c.length == 3)
}
