class StaticBlockRun003 {
  static trace: string = "A"

  static {
    StaticBlockRun003.trace += "B"
  }

  static tail: string = StaticBlockRun003.trace + "C"
}

function main(): void {
  arktest.assertEQ(StaticBlockRun003.trace, "AB")
  arktest.assertEQ(StaticBlockRun003.tail, "AC")
}
