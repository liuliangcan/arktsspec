class CallablePass005 {
  name: string = ""

  static $_instantiate(factory: () => CallablePass005): CallablePass005 {
    return factory()
  }

  static $_instantiate(factory: () => CallablePass005, name: string): CallablePass005 {
    let x = factory()
    x.name = name
    return x
  }
}

function main(): void {
  let a: CallablePass005 = CallablePass005()
  let b: CallablePass005 = CallablePass005("Bob")
  arktest.assertTrue(a.name == "")
  arktest.assertTrue(b.name == "Bob")
}
