// @expect-error: Semantic error ESE0202: 'this' cannot be referenced from a static context
class StaticBlockFail002 {
  static value: Object | undefined = undefined

  static {
    StaticBlockFail002.value = this
  }
}

function main(): void {}
