let executed = false
function throwError(): number {
  throw new Error("test error")
}
function markExecuted(): number {
  executed = true
  return 1
}
function main(): void {
  try {
    let result = throwError() + markExecuted()
  } catch (e) {
    arktest.assertTrue(!executed)
  }
}
