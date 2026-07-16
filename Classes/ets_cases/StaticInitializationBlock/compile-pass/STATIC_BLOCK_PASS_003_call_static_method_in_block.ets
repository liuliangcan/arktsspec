class StaticBlockPass003 {
  static readonly value: int

  private static buildValue(): int {
    return 33
  }

  static {
    StaticBlockPass003.value = StaticBlockPass003.buildValue()
  }
}

function main(): void {
  arktest.assertEQ(StaticBlockPass003.value, 33)
}
