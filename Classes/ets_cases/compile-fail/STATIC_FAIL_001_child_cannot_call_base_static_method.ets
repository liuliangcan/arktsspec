// @expect-error: ESE696291 Class static member foo must be accessed with the class name StaticFail001Base qualification only.
class StaticFail001Base {
  static foo(): int {
    return 1
  }
}

class StaticFail001Child extends StaticFail001Base {}

function main(): void {
  StaticFail001Child.foo()
}
