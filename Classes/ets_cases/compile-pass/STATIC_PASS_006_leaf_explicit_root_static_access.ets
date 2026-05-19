class StaticPass006Root {
  static foo(): int {
    return 6
  }
}

class StaticPass006Mid extends StaticPass006Root {}
class StaticPass006Leaf extends StaticPass006Mid {}

function main(): void {
  arktest.assertTrue(StaticPass006Root.foo() == 6)
}
