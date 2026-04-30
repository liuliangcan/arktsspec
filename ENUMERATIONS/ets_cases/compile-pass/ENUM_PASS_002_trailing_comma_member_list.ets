enum TrailingCommaEnum {
  A,
  B,
}

function main(): void {
  let value: TrailingCommaEnum = TrailingCommaEnum.B
  let raw: int = value
  arktest.assertTrue(raw == 1)
}