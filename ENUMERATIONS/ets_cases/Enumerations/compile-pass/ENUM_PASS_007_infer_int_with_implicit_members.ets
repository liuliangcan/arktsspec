enum AutoIntEnum {
  A,
  B
}

function main(): void {
  let av: int = AutoIntEnum.A
  let bv: int = AutoIntEnum.B
  arktest.assertTrue(av == 0 && bv == 1)
}