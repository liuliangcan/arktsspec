// @expect-error: Unresolved static method foo in StaticFail001Child; static methods are not inherited from superclasses
class StaticFail001Base {
  static foo(): int {
    return 1
  }
}

class StaticFail001Child extends StaticFail001Base {}

function main(): void {
  StaticFail001Child.foo()
}
