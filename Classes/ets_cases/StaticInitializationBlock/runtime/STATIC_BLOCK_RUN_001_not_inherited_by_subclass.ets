class StaticBlockRun001Base {
  static value: int = 0

  static {
    StaticBlockRun001Base.value = 10
  }
}

class StaticBlockRun001Child extends StaticBlockRun001Base {
  static value: int = 0

  static {
    StaticBlockRun001Child.value = 20
  }
}

function main(): void {
  arktest.assertEQ(StaticBlockRun001Base.value, 10)
  arktest.assertEQ(StaticBlockRun001Child.value, 20)
}
