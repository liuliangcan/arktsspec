enum AssignToIntEnum {
  A,
  B
}

function main(): void {
  let raw: int = AssignToIntEnum.B
  arktest.assertTrue(raw == 1)
}