class CallableInheritPass001Base {
  static $_invoke(value: int): string {
    return `base-${value}`
  }
}

class CallableInheritPass001Child extends CallableInheritPass001Base {
  static $_invoke(value: int): string {
    return `child-${value}`
  }
}

function main(): void {
  arktest.assertEQ(CallableInheritPass001Base(1), "base-1")
  arktest.assertEQ(CallableInheritPass001Child(2), "child-2")
}
