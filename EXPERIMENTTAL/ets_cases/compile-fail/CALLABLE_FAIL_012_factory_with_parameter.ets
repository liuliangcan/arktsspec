// @expect-error: Wrong $_instantiate factory parameter; the first parameter for type call must be a parameterless function returning the declaring class type (known issue: current toolchain compiles successfully)
class CallableFail012 {
  static $_instantiate(factory: (value: int) => CallableFail012): CallableFail012 {
    return new CallableFail012()
  }
}

function main(): void {
  CallableFail012()
}
