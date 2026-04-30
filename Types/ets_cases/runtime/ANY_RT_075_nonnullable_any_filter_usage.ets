// Expected runtime:
// 1
function takeNonNullish(x: NonNullable<Any>): NonNullable<Any> {
  return x
}

console.info(`${takeNonNullish(1)}`)
