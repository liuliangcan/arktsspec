// @expect-error: Semantic error ESE4002: Cannot assign to a readonly field value
class StaticBlockFail007 {
  static readonly value: int

  static {
    StaticBlockFail007.value = 7
  }

  static change(): void {
    StaticBlockFail007.value = 8
  }
}

function main(): void {
  StaticBlockFail007.change()
}
