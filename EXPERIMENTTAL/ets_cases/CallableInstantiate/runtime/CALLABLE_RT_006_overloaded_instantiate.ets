// Expected runtime:
//
// Bob
class CallableRt006 {
  name: string = ""

  static $_instantiate(factory: () => CallableRt006): CallableRt006 {
    return factory()
  }

  static $_instantiate(factory: () => CallableRt006, name: string): CallableRt006 {
    let x = factory()
    x.name = name
    return x
  }
}

let a: CallableRt006 = CallableRt006()
let b: CallableRt006 = CallableRt006("Bob")
console.info(a.name)
console.info(b.name)
