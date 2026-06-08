class StaticPass001Base {
  static foo(): int {
    return 1
  }
}

class StaticPass001Child extends StaticPass001Base {}

function main(): void {
  arktest.assertTrue(StaticPass001Base.foo() == 1)
}
