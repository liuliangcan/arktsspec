class StaticBlockPass004 {
  private static seed: int = 4
  static value: int = 0

  private static twice(v: int): int {
    return v * 2
  }

  static {
    StaticBlockPass004.value = StaticBlockPass004.twice(StaticBlockPass004.seed)
  }
}

function main(): void {
  arktest.assertEQ(StaticBlockPass004.value, 8)
}
