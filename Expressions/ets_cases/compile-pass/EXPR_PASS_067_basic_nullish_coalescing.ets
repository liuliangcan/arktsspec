function main(): void {
  let leftNull: string | null = null
  let a = leftNull ?? "default"
  arktest.assertTrue(a == "default")
  let leftUndef: string | undefined = undefined
  let b = leftUndef ?? "default"
  arktest.assertTrue(b == "default")
  let leftValue: string | undefined = "value"
  let c = leftValue ?? "default"
  arktest.assertTrue(c == "value")
}
