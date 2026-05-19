class CallablePass003 {
  name: string = ""

  static $_instantiate(factory: () => CallablePass003, name: string): CallablePass003 {
    let x = factory()
    x.name = name
    return x
  }
}

function main(): void {
  let x: CallablePass003 = CallablePass003("Bob")
  arktest.assertTrue(x.name == "Bob")
}
