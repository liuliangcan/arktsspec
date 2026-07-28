class CallableInheritPass002Base {
  static $_invoke(value: int): int {
    return value + 1
  }
}

class CallableInheritPass002Child extends CallableInheritPass002Base {
  static $_invoke(value: string): string {
    return value + "-child"
  }
}

function main(): void {
  arktest.assertEQ(CallableInheritPass002Base(1), 2)
  arktest.assertEQ(CallableInheritPass002Child("value"), "value-child")
}
