enum ExplicitThenImplicitEnum {
  A = 10,
  B,
  C
}

function main(): void {
  arktest.assertTrue((ExplicitThenImplicitEnum.A as int) == 10 && (ExplicitThenImplicitEnum.B as int) == 11 && (ExplicitThenImplicitEnum.C as int) == 12)
}