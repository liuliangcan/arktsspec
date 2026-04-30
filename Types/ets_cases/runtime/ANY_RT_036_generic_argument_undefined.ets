// Expected runtime:
// undefined
function id<T>(x: T): T {
  return x
}

console.info(`${id<undefined>(undefined)}`)
