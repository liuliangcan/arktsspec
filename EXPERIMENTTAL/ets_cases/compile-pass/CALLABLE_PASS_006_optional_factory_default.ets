class CallablePass006 {
  marker: string = "default"

  static $_instantiate(factory: () => CallablePass006 = () => new CallablePass006()): CallablePass006 {
    return factory()
  }
}

function main(): void {
  let x: CallablePass006 = CallablePass006()
  arktest.assertTrue(x.marker == "default")
}
