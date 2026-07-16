class StaticBlockPass005Base {
  static value: int = 0

  static {
    StaticBlockPass005Base.value = 5
  }
}

class StaticBlockPass005Child extends StaticBlockPass005Base {
  static value: int = 0

  static {
    StaticBlockPass005Child.value = 6
  }
}

function main(): void {
  arktest.assertEQ(StaticBlockPass005Base.value, 5)
  arktest.assertEQ(StaticBlockPass005Child.value, 6)
}
