enum DoubleBaseEnum: double {
  A = 1.0,
  B = 2.5
}

function main(): void {
  let raw: double = DoubleBaseEnum.B
  arktest.assertTrue(raw == 2.5)
}