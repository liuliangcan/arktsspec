type R = ReturnType<Function>

function main(): void {
  let x: R = undefined
  arktest.assertTrue(x == undefined)
}
