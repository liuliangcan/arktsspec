function main(): void {
  let v: string | null = "hello"
  let s: string = v!
  arktest.assertTrue(s == "hello")
}
