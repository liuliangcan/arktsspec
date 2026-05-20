// @expect-error: Keyword super cannot be used inside a static method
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
