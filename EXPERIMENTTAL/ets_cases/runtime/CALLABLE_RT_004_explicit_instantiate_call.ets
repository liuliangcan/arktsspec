// Expected runtime:
// true
class CallableRt004 {
  static $_instantiate(factory: () => CallableRt004): CallableRt004 {
    return factory()
  }
}

let x: CallableRt004 = CallableRt004.$_instantiate(() => new CallableRt004())
console.info(`${x instanceof CallableRt004}`)
