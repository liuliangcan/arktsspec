class StaticPass008Base {
  static foo(): int {
    return 8
  }
}

class StaticPass008Child extends StaticPass008Base {
  static callBase(): int {
    return StaticPass008Base.foo()
  }
}

function main(): void {
  arktest.assertTrue(StaticPass008Child.callBase() == 8)
}
