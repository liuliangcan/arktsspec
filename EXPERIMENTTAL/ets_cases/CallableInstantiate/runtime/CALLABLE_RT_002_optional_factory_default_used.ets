// Expected runtime:
// default
class CallableRt002 {
  marker: string = "default"

  static $_instantiate(factory: () => CallableRt002 = () => new CallableRt002()): CallableRt002 {
    return factory()
  }
}

let x: CallableRt002 = CallableRt002()
console.info(x.marker)
