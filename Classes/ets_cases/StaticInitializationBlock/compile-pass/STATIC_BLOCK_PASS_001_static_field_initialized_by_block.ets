class StaticBlockPass001 {
  static value: int = 0
  static text: string = ""

  static {
    StaticBlockPass001.value = 100
    StaticBlockPass001.text = "initialized"
  }
}

function main(): void {
  arktest.assertEQ(StaticBlockPass001.value, 100)
  arktest.assertEQ(StaticBlockPass001.text, "initialized")
}
