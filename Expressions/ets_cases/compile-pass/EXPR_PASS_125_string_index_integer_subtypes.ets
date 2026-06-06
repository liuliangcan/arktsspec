function main(): void {
  let s: string = "abcd"
  let i: int = 1
  let b: byte = 2
  let sh: short = 3
  arktest.assertTrue(s[i] == "b")
  arktest.assertTrue(s[b] == "c")
  arktest.assertTrue(s[sh] == "d")
}
