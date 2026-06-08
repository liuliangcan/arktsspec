function main(): void {
  let a = 1 + 2
  arktest.assertTrue(a == 3)
  let b = 1.5 + 2.5
  arktest.assertTrue(b > 3.9 && b < 4.1)
  let c = "hello" + " world"
  arktest.assertTrue(c == "hello world")
  let d = "num: " + 42
  arktest.assertTrue(d == "num: 42")
}
