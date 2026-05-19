class CallablePass007 {
  value: int

  constructor(value: int) {
    this.value = value
  }

  static $_instantiate(factory: () => CallablePass007 = () => new CallablePass007(7)): CallablePass007 {
    return factory()
  }
}

function main(): void {
  let x: CallablePass007 = CallablePass007()
  arktest.assertTrue(x.value == 7)
}
