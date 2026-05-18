// Expected runtime:
// true
async function f(): Promise<Any> {
  return null
}

function main(): void {
  let p: Promise<Any> = f()
  console.info(`${p != null}`)
}
