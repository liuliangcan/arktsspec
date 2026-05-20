// @expect-error: ESE0202 'super' cannot be referenced from a static context
class StaticFail009Base {
  static foo(): int {
    return 9
  }
}

class StaticFail009Child extends StaticFail009Base {
  static bar(): int {
    return super.foo()
  }
}
