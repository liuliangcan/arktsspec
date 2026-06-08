// Expected runtime:
// true
class CallableRt001 {
  static $_instantiate(factory: () => CallableRt001): CallableRt001 {
    return factory()
  }
}

let x: CallableRt001 = CallableRt001()
console.info(`${x instanceof CallableRt001}`)
