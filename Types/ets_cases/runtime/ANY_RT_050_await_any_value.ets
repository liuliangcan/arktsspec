// Expected runtime:
// true
async function f(v: Any): Promise<Any> {
  let x: Any = await v
  return x
}

function main(): void {
  let p: Promise<Any> = f(1)
  console.info(`${p != null}`)
}
