// @expect-error: ESE0130 Function $_instantiate is already declared.
class CallableFail006 {
  static $_instantiate(factory: () => CallableFail006): CallableFail006 {
    return factory()
  }

  static $_instantiate(factory: () => CallableFail006): int {
    return 1
  }
}
