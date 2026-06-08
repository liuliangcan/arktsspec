class CallablePass002 {
  static $_instantiate(factory: () => CallablePass002): CallablePass002 {
    return factory()
  }
}

function main(): void {
  let x: CallablePass002 = CallablePass002.$_instantiate(() => new CallablePass002())
  arktest.assertTrue(x instanceof CallablePass002)
}
