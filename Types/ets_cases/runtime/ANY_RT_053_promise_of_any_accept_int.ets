// Expected runtime:
// true
async function f(): Promise<Any> {
  return 1
}

function main(): void {
  let p: Promise<Any> = f()
  console.info(`${p != null}`)
}
