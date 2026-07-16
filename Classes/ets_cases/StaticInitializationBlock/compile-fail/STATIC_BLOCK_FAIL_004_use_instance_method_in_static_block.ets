// @expect-error: Semantic error ESE0143: Unresolved reference value
class StaticBlockFail004 {
  static result: int = 0

  value(): int {
    return 4
  }

  static {
    StaticBlockFail004.result = value()
  }
}

function main(): void {}
