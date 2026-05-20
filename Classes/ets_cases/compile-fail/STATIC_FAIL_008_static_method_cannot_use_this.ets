// @expect-error: Keyword this cannot be used inside a static method
class StaticFail008 {
  static value: int = 8

  static foo(): int {
    return this.value
  }
}
