// @expect-error: Static member $_instantiate is not inherited and cannot be accessed through Child. Known issue: current toolchain compiles and runs successfully.
class CallableInheritFail007Base {
  static $_instantiate(factory: () => CallableInheritFail007Base): CallableInheritFail007Base {
    return factory()
  }
}

class CallableInheritFail007Child extends CallableInheritFail007Base {}

function main(): void {
  CallableInheritFail007Child.$_instantiate(() => new CallableInheritFail007Child())
}
