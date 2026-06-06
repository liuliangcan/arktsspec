function main(): void {
  let s: string = "BigInt is " + 123n
  arktest.assertTrue(s == "BigInt is 123")
}
