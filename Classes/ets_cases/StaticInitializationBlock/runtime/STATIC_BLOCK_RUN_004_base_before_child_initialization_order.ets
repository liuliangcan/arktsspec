class StaticBlockRun004Recorder {
  static trace: string = ""
}

class StaticBlockRun004Base {
  static {
    StaticBlockRun004Recorder.trace += "B"
  }
}

class StaticBlockRun004Child extends StaticBlockRun004Base {
  static {
    StaticBlockRun004Recorder.trace += "C"
  }

  static touch(): int {
    return 1
  }
}

function main(): void {
  arktest.assertEQ(StaticBlockRun004Child.touch(), 1)
  arktest.assertEQ(StaticBlockRun004Recorder.trace, "BC")
}
