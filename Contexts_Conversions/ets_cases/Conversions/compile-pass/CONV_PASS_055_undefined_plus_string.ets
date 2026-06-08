function main(): void {
  let s: string = "" + undefined
  arktest.assertTrue(s == "undefined")
}
