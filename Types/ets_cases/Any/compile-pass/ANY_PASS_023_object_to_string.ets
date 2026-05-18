function main(): void {
  let x: Object = "abc"
  let s: string = x.toString()
  arktest.assertTrue(s == "abc")
}
