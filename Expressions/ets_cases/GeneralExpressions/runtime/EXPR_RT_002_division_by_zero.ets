// Expected runtime:
// caught int div
// caught int mod
try {
  let a: int = 10
  let b: int = 0
  let c = a / b
} catch (e) {
  console.info("caught int div")
}
try {
  let a: int = 10
  let b: int = 0
  let c = a % b
} catch (e) {
  console.info("caught int mod")
}
