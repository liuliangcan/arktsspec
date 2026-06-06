function main(): void {
  let v: string | null = null
  try {
    let s = v!
    arktest.assertTrue(false)
  } catch (e) {
    arktest.assertTrue(true)
  }
}
