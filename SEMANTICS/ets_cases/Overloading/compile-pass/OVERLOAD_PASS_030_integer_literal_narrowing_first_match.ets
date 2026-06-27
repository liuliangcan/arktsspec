class OverloadPass030ByteFirst {
  static foo(x: byte): string {
    return 'byte'
  }

  static foo(x: int): string {
    return 'int'
  }
}

class OverloadPass030IntFirst {
  static foo(x: int): string {
    return 'int'
  }

  static foo(x: byte): string {
    return 'byte'
  }
}

function main(): void {
  arktest.assertEQ(OverloadPass030ByteFirst.foo(1), 'byte')
  arktest.assertEQ(OverloadPass030ByteFirst.foo(127), 'byte')
  arktest.assertEQ(OverloadPass030ByteFirst.foo(128), 'int')
  arktest.assertEQ(OverloadPass030IntFirst.foo(1), 'int')
}

