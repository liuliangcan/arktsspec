// Expected runtime:
// abc
function stringify<T extends Object>(x: T): string {
  return x.toString()
}

console.info(`${stringify<string>("abc")}`)
