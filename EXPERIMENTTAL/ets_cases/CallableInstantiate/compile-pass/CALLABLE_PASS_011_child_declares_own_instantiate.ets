class CallablePass011Base {
  static $_instantiate(factory: () => CallablePass011Base): CallablePass011Base {
    return factory()
  }
}

class CallablePass011Child extends CallablePass011Base {
  static $_instantiate(factory: () => CallablePass011Child): CallablePass011Child {
    return factory()
  }
}

function main(): void {
  let x: CallablePass011Child = CallablePass011Child()
  arktest.assertTrue(x instanceof CallablePass011Child)
}
