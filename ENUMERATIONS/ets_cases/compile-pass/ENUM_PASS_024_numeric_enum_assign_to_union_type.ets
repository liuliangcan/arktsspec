enum AssignToUnionEnum {
  A,
  B
}

function main(): void {
  let value: int | string = AssignToUnionEnum.A
  arktest.assertTrue(value == 0)
}