class CallablePass008 {
  value: int

  constructor(value: int) {
    this.value = value
  }

  static $_instantiate(factory: () => CallablePass008): CallablePass008 {
    return factory()
  }
}

function main(): void {
  let x: CallablePass008 = CallablePass008.$_instantiate(() => new CallablePass008(8))
  arktest.assertTrue(x.value == 8)
}
