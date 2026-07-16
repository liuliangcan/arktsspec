// @expect-error: Syntax error ESY0034: Only one static block is allowed in one namespace or class.
class StaticBlockFail001 {
  static value: int = 0

  static {
    StaticBlockFail001.value = 1
  }

  static {
    StaticBlockFail001.value = 2
  }
}

function main(): void {}
