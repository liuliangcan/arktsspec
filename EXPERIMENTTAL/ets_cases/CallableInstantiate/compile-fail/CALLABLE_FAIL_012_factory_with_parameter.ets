// @expect-error: Expected wrong $_instantiate factory parameter; first parameter must be a parameterless function returning the declaring class type. Known issue: current toolchain compiles successfully, pending developer feedback.
class CallableFail012 {
  static $_instantiate(factory: (value: int) => CallableFail012): CallableFail012 {
    return new CallableFail012()
  }
}

function main(): void {
  CallableFail012()
}
