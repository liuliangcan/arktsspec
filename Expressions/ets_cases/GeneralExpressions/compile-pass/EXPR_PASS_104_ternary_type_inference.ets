function main(): void {
  let a = true ? 1 : 2
  arktest.assertTrue(a == 1)
  let b = true ? 1 : 2.5
  arktest.assertTrue(b > 0)
  let c = true ? "a" : "b"
  arktest.assertTrue(c == "a")
}
