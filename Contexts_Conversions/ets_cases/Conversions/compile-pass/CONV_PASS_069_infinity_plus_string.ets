function main(): void {
  let s1: string = "" + Infinity
  arktest.assertTrue(s1 == "Infinity")
}
