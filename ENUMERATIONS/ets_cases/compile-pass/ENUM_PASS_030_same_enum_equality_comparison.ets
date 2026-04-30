enum EqualityEnum {
  A,
  B
}

function main(): void {
  let result: boolean = EqualityEnum.A == EqualityEnum.B
  arktest.assertTrue(result == false)
}