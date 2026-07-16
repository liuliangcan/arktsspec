class StaticBlockRun005Recorder {
  static trace: string = ""
}

class StaticBlockRun005 {
  static value: int = 1

  static {
    StaticBlockRun005Recorder.trace += "S"
    StaticBlockRun005.value = 2
  }
}

function main(): void {
  arktest.assertEQ(StaticBlockRun005Recorder.trace, "")
  arktest.assertEQ(StaticBlockRun005.value, 2)
  arktest.assertEQ(StaticBlockRun005Recorder.trace, "S")
}
