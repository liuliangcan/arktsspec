class StaticFail001Base {
  static foo(): int {
    return 1
  }
}

class StaticFail001Child extends StaticFail001Base {}

function main(): void {
  StaticFail001Child.foo()
}
