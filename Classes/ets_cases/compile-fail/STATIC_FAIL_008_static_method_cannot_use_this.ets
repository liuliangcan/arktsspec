// @expect-error: ESE0202 'this' cannot be referenced from a static context
class StaticFail008 {
  static value: int = 8

  static foo(): int {
    return this.value
  }
}
