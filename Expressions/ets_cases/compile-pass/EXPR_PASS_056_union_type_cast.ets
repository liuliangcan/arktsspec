function main(): void {
  let v: string | number = "hello"
  let s = v as string
  arktest.assertTrue(s == "hello")
}
