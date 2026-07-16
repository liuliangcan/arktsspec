class StaticBlockRun002Base {
  static value: int = 0

  static {
    StaticBlockRun002Base.value = 7
  }
}

class StaticBlockRun002Child extends StaticBlockRun002Base {}

function main(): void {
  arktest.assertEQ(StaticBlockRun002Base.value, 7)
}
