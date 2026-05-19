class StaticFail008 {
  static value: int = 8

  static foo(): int {
    return this.value
  }
}
