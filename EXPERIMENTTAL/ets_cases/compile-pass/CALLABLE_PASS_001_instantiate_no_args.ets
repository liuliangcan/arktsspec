class CallablePass001 {
  static $_instantiate(factory: () => CallablePass001): CallablePass001 {
    return factory()
  }
}

function main(): void {
  let x: CallablePass001 = CallablePass001()
  arktest.assertTrue(x instanceof CallablePass001)
}
