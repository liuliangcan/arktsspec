// @expect-error: Semantic error ESE0143: Unresolved reference value
class StaticBlockFail003 {
  value: int = 3
  static result: int = 0

  static {
    StaticBlockFail003.result = value
  }
}

function main(): void {}
