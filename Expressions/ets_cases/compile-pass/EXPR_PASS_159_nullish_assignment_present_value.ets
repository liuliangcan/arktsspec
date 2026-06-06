function main(): void {
  let value: string | null = "set"
  value = value ?? "default"
  arktest.assertTrue(value == "set")
}
