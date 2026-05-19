// @expect-error: No matching call signature for foo(Int); static method overload set must exclude superclass static methods (known issue: current toolchain compiles successfully)
class StaticFail006Base {
  static foo(p: int): int {
    return p
  }
}

class StaticFail006Child extends StaticFail006Base {
  static foo(p: string): string {
    return p
  }
}

function main(): void {
  StaticFail006Child.foo(1)
}
