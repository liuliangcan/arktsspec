class StaticBlockPass002 {
  static first: int = 1

  static {
    StaticBlockPass002.first = 2
    StaticBlockPass002.second = 3
  }

  static second: int = 0

  static sum(): int {
    return StaticBlockPass002.first + StaticBlockPass002.second
  }
}

function main(): void {
  arktest.assertEQ(StaticBlockPass002.sum(), 5)
}
