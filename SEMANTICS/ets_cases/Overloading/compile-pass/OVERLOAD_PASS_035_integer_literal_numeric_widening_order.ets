class OverloadPass035DoubleFirst {
  static foo(x: double): string {
    return 'double'
  }

  static foo(x: int): string {
    return 'int'
  }
}

class OverloadPass035IntFirst {
  static foo(x: int): string {
    return 'int'
  }

  static foo(x: double): string {
    return 'double'
  }
}

function main(): void {
  arktest.assertEQ(OverloadPass035DoubleFirst.foo(1), 'double')
  arktest.assertEQ(OverloadPass035IntFirst.foo(1), 'int')
}
