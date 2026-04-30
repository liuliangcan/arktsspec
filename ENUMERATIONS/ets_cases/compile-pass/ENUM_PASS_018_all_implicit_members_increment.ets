enum AllImplicitEnum {
  A,
  B,
  C
}

function main(): void {
  arktest.assertTrue((AllImplicitEnum.A as int) == 0 && (AllImplicitEnum.B as int) == 1 && (AllImplicitEnum.C as int) == 2)
}