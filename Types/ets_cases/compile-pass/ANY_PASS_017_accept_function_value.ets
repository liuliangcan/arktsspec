function main(): void {
  let x: Any = (): int => { return 1 }
  arktest.assertTrue(x != null)
}
