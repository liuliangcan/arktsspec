function main(): void {
  let a: string | null = null
  a = a ?? "default"
  arktest.assertTrue(a == "default")
  let b: string | null = "value"
  b = b ?? "default"
  arktest.assertTrue(b == "value")
}
