// @expect-error: Type CallableFail013Child is not callable; static $_instantiate is not inherited from superclass (known issue: current toolchain compiles successfully)
class CallableFail013Base {
  static $_instantiate(factory: () => CallableFail013Base): CallableFail013Base {
    return factory()
  }
}

class CallableFail013Child extends CallableFail013Base {}

function main(): void {
  CallableFail013Child()
}
