// @expect-error: ESE0077 Invalid method modifier(s): a static method can't have abstract, final or override modifier.
class CallableInheritFail005Base {
  static $_instantiate(factory: () => CallableInheritFail005Base): CallableInheritFail005Base {
    return factory()
  }
}

class CallableInheritFail005Child extends CallableInheritFail005Base {
  static override $_instantiate(factory: () => CallableInheritFail005Child): CallableInheritFail005Child {
    return factory()
  }
}
