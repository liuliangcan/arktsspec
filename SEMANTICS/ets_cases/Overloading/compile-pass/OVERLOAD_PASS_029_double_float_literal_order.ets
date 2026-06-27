class OverloadPass029DoubleFirst {
  static foo(x: double): string {
    return 'double'
  }

  static foo(x: float): string {
    return 'float'
  }
}

function main(): void {
  arktest.assertEQ(OverloadPass029DoubleFirst.foo(1.0), 'double')
  arktest.assertEQ(OverloadPass029DoubleFirst.foo(1.11), 'double')
  arktest.assertEQ(OverloadPass029DoubleFirst.foo(1.0f), 'double')
}

