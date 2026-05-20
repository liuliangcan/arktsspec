// @expect-error: Duplicate $_instantiate parameter set with different return types
class CallableFail006 {
  static $_instantiate(factory: () => CallableFail006): CallableFail006 {
    return factory()
  }

  static $_instantiate(factory: () => CallableFail006): int {
    return 1
  }
}
