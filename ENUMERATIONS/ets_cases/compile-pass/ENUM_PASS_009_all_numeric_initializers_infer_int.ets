enum NumericInitEnum {
  A = 1,
  B = 2,
  C = 3
}

function main(): void {
  let sum: int = NumericInitEnum.A + NumericInitEnum.B + NumericInitEnum.C
  arktest.assertTrue(sum == 6)
}