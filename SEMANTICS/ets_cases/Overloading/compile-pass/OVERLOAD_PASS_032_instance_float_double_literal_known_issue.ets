class OverloadPass032InstanceFloatFirst {
  foo(x: float): string {
    return 'float'
  }

  foo(x: double): string {
    return 'double'
  }
}

function main(): void {
  let obj: OverloadPass032InstanceFloatFirst = new OverloadPass032InstanceFloatFirst()

  // KNOWN_ISSUE: Unsuffixed floating-point literal 1.0 is double.
  // Instance method overload resolution should be consistent with assignment.
  arktest.assertEQ(obj.foo(1.0), 'double')

  arktest.assertEQ(obj.foo(1.0f), 'float')
}
