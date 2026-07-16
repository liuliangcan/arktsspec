// @expect-error: Syntax error ESY0287: Unexpected return value.
class StaticBlockFail005 {
  static {
    return 1
  }
}

function main(): void {}
