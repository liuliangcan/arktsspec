// @expect-error: Expected CallableFail013Child is not callable; static $_instantiate is not inherited from superclass. Known issue: current toolchain compiles successfully, pending developer feedback.
class CallableFail013Base {
  static $_instantiate(factory: () => CallableFail013Base): CallableFail013Base {
    return factory()
  }
}

class CallableFail013Child extends CallableFail013Base {}

function main(): void {
  CallableFail013Child()
}
