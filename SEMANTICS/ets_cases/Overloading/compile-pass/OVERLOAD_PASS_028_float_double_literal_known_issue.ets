class OverloadPass028FloatFirst {
  static foo(x: float): string {
    return 'float'
  }

  static foo(x: double): string {
    return 'double'
  }
}

function main(): void {
  let d: double = 1.0

  // KNOWN_ISSUE: According to assignment-like context consistency, unsuffixed
  // floating-point literal 1.0 is double and cannot be assigned to float.
  // Therefore overload resolution should skip foo(float) and select foo(double).
  arktest.assertEQ(OverloadPass028FloatFirst.foo(1.0), 'double')

  arktest.assertEQ(OverloadPass028FloatFirst.foo(1.11), 'double')
  arktest.assertEQ(OverloadPass028FloatFirst.foo(1.0f), 'float')
  arktest.assertEQ(OverloadPass028FloatFirst.foo(d), 'double')
}

