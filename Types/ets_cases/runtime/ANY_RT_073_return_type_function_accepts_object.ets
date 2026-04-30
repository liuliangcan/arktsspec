// Expected runtime:
// true
type R = ReturnType<Function>

class AnyRt073A {}

let x: R = new AnyRt073A()
console.info(`${x instanceof AnyRt073A}`)
