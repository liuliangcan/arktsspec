// @expect-error: Semantic error ESE0202: 'super' cannot be referenced from a static context
class StaticBlockFail006Base {
  static value: int = 6
}

class StaticBlockFail006Child extends StaticBlockFail006Base {
  static result: int = 0

  static {
    StaticBlockFail006Child.result = super.value
  }
}

function main(): void {}
