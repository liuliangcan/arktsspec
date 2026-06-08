function main(): void {
  let a: string | null = null
  let b = (a ?? "fallback") == "fallback" && true
  arktest.assertTrue(b)

  let c: string | undefined = "value"
  let d = false || ((c ?? "fallback") == "value")
  arktest.assertTrue(d)
}
