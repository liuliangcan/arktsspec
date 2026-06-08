function main(): void {
  let v: string | undefined = undefined
  try {
    let s = v!
    arktest.assertTrue(false)
  } catch (e) {
    arktest.assertTrue(true)
  }
}
