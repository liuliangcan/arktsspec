enum IntegerEnum { A, B, C }

function getEnumValue(): int {
  return IntegerEnum.B
}

function main(): void {
  let result: int = getEnumValue()
  arktest.assertTrue(result == 1)
}
