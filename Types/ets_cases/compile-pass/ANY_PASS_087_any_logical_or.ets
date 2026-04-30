function main(): void {
  let a: Any = null
  let r = a || "default"
  arktest.assertTrue(r == "default")
}
