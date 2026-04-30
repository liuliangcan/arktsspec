type R = ReturnType<Function>

function main(): void {
  let x: R = 1
  arktest.assertTrue(x == 1)
}
