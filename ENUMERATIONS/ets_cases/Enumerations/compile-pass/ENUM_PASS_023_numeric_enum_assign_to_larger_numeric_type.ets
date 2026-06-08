enum AssignToDoubleEnum {
  A,
  B
}

function main(): void {
  let raw: double = AssignToDoubleEnum.B
  arktest.assertTrue(raw == 1.0)
}