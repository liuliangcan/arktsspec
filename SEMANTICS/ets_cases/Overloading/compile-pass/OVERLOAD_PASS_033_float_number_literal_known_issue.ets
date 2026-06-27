class OverloadPass033FloatNumberFirst {
  static foo(x: float): string {
    return 'float'
  }

  static foo(x: number): string {
    return 'number'
  }
}

function main(): void {
  let n: number = 1.0

  // KNOWN_ISSUE: number is an alias to double for floating-point literals.
  // The unsuffixed literal 1.0 should select number, not float.
  arktest.assertEQ(OverloadPass033FloatNumberFirst.foo(1.0), 'number')

  arktest.assertEQ(OverloadPass033FloatNumberFirst.foo(1.0f), 'float')
  arktest.assertEQ(OverloadPass033FloatNumberFirst.foo(n), 'number')
}
