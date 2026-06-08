// @expect-error: ESE696291 Class static member foo must be accessed with the class name StaticFail004Root qualification only.
class StaticFail004Root {
  static foo(): int {
    return 4
  }
}

class StaticFail004Mid extends StaticFail004Root {}
class StaticFail004Leaf extends StaticFail004Mid {}

function main(): void {
  StaticFail004Leaf.foo()
}
