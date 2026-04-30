function main(): void {
  let x: Any = 1
  let t: string = typeof x
  arktest.assertTrue(t == "int")
}
