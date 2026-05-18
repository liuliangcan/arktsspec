function main(): void {
  let o: Object = "abc"
  let x: Any = o
  arktest.assertTrue(x == "abc")
}
