class OverloadFail010Class {
  static readInt(p: int): int {
    return p
  }

  readString(p: string): string {
    return p
  }

  // @expect-error: ESE0387 Overload alias and overloaded method name must have exactly the same modifiers (static, async).
  static overload read { readInt, readString }
}
