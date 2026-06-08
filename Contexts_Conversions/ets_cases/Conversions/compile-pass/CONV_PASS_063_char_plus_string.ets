function main(): void {
  let ch: char = c'A'
  let ch2: char = c'a'
  let s1: string = "char is " + ch
  let s2: string = "" + ch2
  arktest.assertTrue(s1 == "char is A")
  arktest.assertTrue(s2 == "a")
}
