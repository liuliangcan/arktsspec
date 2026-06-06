function main(): void {
  let s1: string = "" + NaN
  arktest.assertTrue(s1 == "NaN")
}
