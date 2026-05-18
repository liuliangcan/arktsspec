function fail(): never {
  throw new Error("x")
}

function main(): void {
  try {
    let x: Any = fail()
    arktest.assertTrue(x == 0)
  } catch (_e) {
    arktest.assertTrue(true)
  }
}
