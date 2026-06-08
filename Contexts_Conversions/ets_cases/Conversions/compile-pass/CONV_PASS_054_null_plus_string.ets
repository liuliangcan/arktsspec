function main(): void {
  let s: string = "" + null
  arktest.assertTrue(s == "null")
}
