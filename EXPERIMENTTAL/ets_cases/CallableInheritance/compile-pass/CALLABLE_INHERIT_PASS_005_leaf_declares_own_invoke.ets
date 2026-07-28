class CallableInheritPass005Root {
  static $_invoke(): string {
    return "root"
  }
}

class CallableInheritPass005Middle extends CallableInheritPass005Root {}

class CallableInheritPass005Leaf extends CallableInheritPass005Middle {
  static $_invoke(): string {
    return "leaf"
  }
}

function main(): void {
  arktest.assertEQ(CallableInheritPass005Root(), "root")
  arktest.assertEQ(CallableInheritPass005Leaf(), "leaf")
}
