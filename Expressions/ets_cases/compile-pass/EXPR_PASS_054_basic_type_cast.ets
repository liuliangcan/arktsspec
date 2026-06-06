function main(): void {
  let a = 42 as number
  arktest.assertTrue(a == 42)
  let b = "hello" as string
  arktest.assertTrue(b == "hello")
  let c = true as boolean
  arktest.assertTrue(c)
}
