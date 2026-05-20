// @expect-error: Class cannot declare both static $_invoke and static $_instantiate
class CallableFail002 {
  static $_invoke(): int {
    return 1
  }

  static $_instantiate(factory: () => CallableFail002): CallableFail002 {
    return factory()
  }
}
