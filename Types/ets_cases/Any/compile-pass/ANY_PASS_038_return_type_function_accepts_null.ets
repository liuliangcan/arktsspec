type R = ReturnType<Function>

function main(): void {
  let x: R = null
  arktest.assertTrue(x == null)
}
