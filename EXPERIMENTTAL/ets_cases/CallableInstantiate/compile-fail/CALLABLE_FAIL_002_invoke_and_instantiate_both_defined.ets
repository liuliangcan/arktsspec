// @expect-error: ESE0221 Static $_invoke method and static $_instantiate method both exist in class/interface CallableFail002 is not allowed.
class CallableFail002 {
  static $_invoke(): int {
    return 1
  }

  static $_instantiate(factory: () => CallableFail002): CallableFail002 {
    return factory()
  }
}
