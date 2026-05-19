// @expect-error: No matching call signature for foo(); static methods are not inherited from superclasses (known issue: current toolchain compiles successfully)
class StaticFail005Base {
  static foo(): int {
    return 1
  }
}

class StaticFail005Child extends StaticFail005Base {
  static foo(p: string): int {
    return p.length
  }
}

function main(): void {
  StaticFail005Child.foo()
}
