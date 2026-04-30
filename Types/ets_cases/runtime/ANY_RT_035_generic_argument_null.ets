// Expected runtime:
// null
function id<T>(x: T): T {
  return x
}

console.info(`${id<null>(null)}`)
