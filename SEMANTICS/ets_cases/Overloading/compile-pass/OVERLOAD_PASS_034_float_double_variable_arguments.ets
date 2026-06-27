class OverloadPass034VariableArguments {
  static foo(x: float): string {
    return 'float'
  }

  static foo(x: double): string {
    return 'double'
  }
}

function main(): void {
  let f: float = 1.0f
  let d: double = 1.0
  let n: number = 1.0

  arktest.assertEQ(OverloadPass034VariableArguments.foo(f), 'float')
  arktest.assertEQ(OverloadPass034VariableArguments.foo(d), 'double')
  arktest.assertEQ(OverloadPass034VariableArguments.foo(n), 'double')
}
