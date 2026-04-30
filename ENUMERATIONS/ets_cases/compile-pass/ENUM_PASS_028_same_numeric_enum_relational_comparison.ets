enum NumericRelationalEnum {
  A,
  B
}

function main(): void {
  let result: boolean = NumericRelationalEnum.A < NumericRelationalEnum.B
  arktest.assertTrue(result)
}