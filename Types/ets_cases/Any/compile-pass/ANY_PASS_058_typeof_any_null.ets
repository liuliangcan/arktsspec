function main(): void {
  let x: Any = null
  let t: string = typeof x
  arktest.assertTrue(t.length > 0)
}
