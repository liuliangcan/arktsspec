// @expect-error: ESE0077 Invalid method modifier(s): a static method can't have abstract, final or override modifier.
class StaticFail007Base {
  static foo(): int {
    return 1
  }
}

class StaticFail007Child extends StaticFail007Base {
  static override foo(): int {
    return 2
  }
}
