function main(): void {
  let a: Any = "x"
  let x: string = a as string
  arktest.assertTrue(x == "x")
}
