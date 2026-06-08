class StaticPass005Base {
  static foo(): int {
    return 1
  }
}

class StaticPass005Child extends StaticPass005Base {
  static foo(p: string): int {
    return p.length
  }
}

function main(): void {
  arktest.assertTrue(StaticPass005Child.foo("abc") == 3)
}
