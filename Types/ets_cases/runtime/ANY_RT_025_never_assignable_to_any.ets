// Expected runtime:
// caught
function fail(): never {
  throw new Error("x")
}

try {
  let x: Any = fail()
  console.info(`${x}`)
} catch (_e) {
  console.info("caught")
}
