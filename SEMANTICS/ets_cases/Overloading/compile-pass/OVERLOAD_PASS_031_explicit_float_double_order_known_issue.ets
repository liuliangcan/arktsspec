class OverloadPass031ExplicitFloatDouble {
  static fooFloat(x: float): string {
    return 'float'
  }

  static fooDouble(x: double): string {
    return 'double'
  }

  static overload foo { fooFloat, fooDouble }
}

class OverloadPass031ExplicitDoubleFloat {
  static fooFloat(x: float): string {
    return 'float'
  }

  static fooDouble(x: double): string {
    return 'double'
  }

  static overload foo { fooDouble, fooFloat }
}

function main(): void {
  // KNOWN_ISSUE: Explicit overload list order should not make 1.0 assignable
  // to float if the same literal is rejected by `let f: float = 1.0`.
  arktest.assertEQ(OverloadPass031ExplicitFloatDouble.foo(1.0), 'double')

  arktest.assertEQ(OverloadPass031ExplicitDoubleFloat.foo(1.0), 'double')
  arktest.assertEQ(OverloadPass031ExplicitFloatDouble.foo(1.0f), 'float')
}

