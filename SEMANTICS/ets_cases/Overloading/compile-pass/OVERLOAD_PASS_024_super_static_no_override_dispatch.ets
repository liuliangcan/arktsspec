class OverloadPass024A {
  foo(): string {
    return 'A.foo'
  }

  static stat(): string {
    return 'A.stat'
  }
}

class OverloadPass024B extends OverloadPass024A {
  override foo(): string {
    return 'B.foo'
  }

  callSuper(): string {
    return super.foo()
  }

  static stat(): string {
    return 'B.stat'
  }
}

class OverloadPass024C extends OverloadPass024B {
  override foo(): string {
    return 'C.foo'
  }
}

function main(): void {
  let c: OverloadPass024C = new OverloadPass024C()
  arktest.assertEQ(c.foo(), 'C.foo')
  arktest.assertEQ(c.callSuper(), 'A.foo')
  arktest.assertEQ(OverloadPass024A.stat(), 'A.stat')
  arktest.assertEQ(OverloadPass024B.stat(), 'B.stat')
}
