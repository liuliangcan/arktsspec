class CallableFail002 {
  static $_invoke(): int {
    return 1
  }

  static $_instantiate(factory: () => CallableFail002): CallableFail002 {
    return factory()
  }
}
