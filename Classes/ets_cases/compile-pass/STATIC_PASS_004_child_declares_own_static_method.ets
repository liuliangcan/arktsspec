class StaticPass004Base {
  static foo(): int {
    return 1
  }
}

class StaticPass004Child extends StaticPass004Base {
  static foo(p: string): int {
    return 2
  }
}

function main(): void {
  arktest.assertTrue(StaticPass004Base.foo() == 1)
  arktest.assertTrue(StaticPass004Child.foo("x") == 2)
}
