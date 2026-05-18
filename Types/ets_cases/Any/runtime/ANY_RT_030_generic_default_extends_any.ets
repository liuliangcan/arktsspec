// Expected runtime:
// 1
function id<T>(x: T): T {
  return x
}

console.info(`${id<int>(1)}`)
