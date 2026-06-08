function main(): void {
  try {
    let a: int = 10
    let b: int = 0
    let c = a / b
    arktest.assertTrue(false)
  } catch (e) {
    arktest.assertTrue(true)
  }
}
