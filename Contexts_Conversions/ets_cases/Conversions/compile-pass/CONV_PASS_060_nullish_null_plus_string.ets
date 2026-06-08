function main(): void {
  let x: string | null | undefined = null
  let s: string = "string is " + x
  arktest.assertTrue(s == "string is null")
}
