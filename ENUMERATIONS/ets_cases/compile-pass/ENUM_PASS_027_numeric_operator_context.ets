enum NumericContextEnum {
  A,
  B
}

function main(): void {
  let result: int = NumericContextEnum.A + 1
  arktest.assertTrue(result == 1)
}