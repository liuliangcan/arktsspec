class CallablePass010 {
  value: int = 1

  constructor() {
    this.value = 10
  }

  static $_instantiate(factory: () => CallablePass010): CallablePass010 {
    let x = factory()
    x.value = 20
    return x
  }
}

function main(): void {
  let x = new CallablePass010()
  arktest.assertTrue(x.value == 10)
}
