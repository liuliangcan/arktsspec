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
