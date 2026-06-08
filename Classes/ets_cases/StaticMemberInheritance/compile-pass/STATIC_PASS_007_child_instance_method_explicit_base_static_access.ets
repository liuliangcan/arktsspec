class StaticPass007Base {
  static foo(): int {
    return 7
  }
}

class StaticPass007Child extends StaticPass007Base {
  callBase(): int {
    return StaticPass007Base.foo()
  }
}

function main(): void {
  let c = new StaticPass007Child()
  arktest.assertTrue(c.callBase() == 7)
}
