// Expected runtime:
// true
class A {}

async function f(): Promise<Any> {
  return new A()
}

function main(): void {
  let p: Promise<Any> = f()
  console.info(`${p != null}`)
}
