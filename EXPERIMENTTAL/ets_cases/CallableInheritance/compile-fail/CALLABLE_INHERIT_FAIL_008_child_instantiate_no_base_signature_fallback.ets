// @expect-error: Child callable signatures contain only Child declarations; int must not match Base.$_instantiate. Known issue: current toolchain falls back to the base signature.
class CallableInheritFail008Base {
  static $_instantiate(factory: () => CallableInheritFail008Base, value: int): CallableInheritFail008Base {
    return factory()
  }
}

class CallableInheritFail008Child extends CallableInheritFail008Base {
  static $_instantiate(factory: () => CallableInheritFail008Child, value: string): CallableInheritFail008Child {
    return factory()
  }
}

function main(): void {
  CallableInheritFail008Child(1)
}
