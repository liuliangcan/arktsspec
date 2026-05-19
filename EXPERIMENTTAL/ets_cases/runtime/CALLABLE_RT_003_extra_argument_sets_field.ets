// Expected runtime:
// Bob
class CallableRt003 {
  name: string = ""

  static $_instantiate(factory: () => CallableRt003, name: string): CallableRt003 {
    let x = factory()
    x.name = name
    return x
  }
}

let x: CallableRt003 = CallableRt003("Bob")
console.info(x.name)
